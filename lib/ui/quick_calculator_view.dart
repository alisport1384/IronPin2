import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../domain/market.dart';
import '../domain/market_tables.dart';
import '../domain/product_converter.dart';
import '../domain/quick_calculator_tables.dart';
import '../domain/quick_calculator_excel_catalog.dart';
import 'common.dart';

bool _isQuickDimension(String key) =>
    key.endsWith('Mm') || key == 'pieceLengthM' || key == 'threadLengthCm';

String _canonicalDimensionUnit(String key) => switch (key) {
      'pieceLengthM' => 'm',
      'threadLengthCm' => 'cm',
      _ => 'mm',
    };

class _QuickServiceDraft {
  final TextEditingController name;
  final TextEditingController quantity;
  final TextEditingController rate;
  String unit;

  _QuickServiceDraft(String label, this.unit)
      : name = TextEditingController(text: label),
        quantity = TextEditingController(text: '۱'),
        rate = TextEditingController();

  void dispose() {
    name.dispose();
    quantity.dispose();
    rate.dispose();
  }
}

class _QuickItemDraft {
  String productId;
  bool heavy = false;
  bool useTable = false;
  bool useExcelCatalog = false;
  String? excelPresetId;
  String? presetId;
  final Map<String, TextEditingController> fields = {};
  final Map<String, String> dimensionUnits = {};
  final TextEditingController threadLength = TextEditingController(text: '۰');
  final TextEditingController count = TextEditingController(text: '۱');
  final TextEditingController pricePerKg = TextEditingController();
  final List<_QuickServiceDraft> services = [];

  _QuickItemDraft(this.productId) {
    _initFields();
  }

  ConverterProductSpec get spec =>
      converterProducts.firstWhere((p) => p.id == productId);
  MarketPresetGroup? get presetGroup =>
      quickCalculatorPresetGroups[productId] ?? marketPresetGroups[productId];
  List<QuickCalculatorExcelPreset> get excelPresets =>
      quickCalculatorExcelPresets[productId] ?? const [];
  QuickCalculatorExcelPreset? get excelPreset =>
      excelPresets.where((p) => p.id == excelPresetId).firstOrNull ??
      (excelPresets.isEmpty ? null : excelPresets.first);

  List<MarketPresetItem> get presets {
    final group = presetGroup;
    if (group == null) return const [];
    return heavy && group.heavyItems.isNotEmpty
        ? group.heavyItems
        : group.lightItems;
  }

  MarketPresetItem? get preset {
    for (final p in presets) {
      if (p.id == presetId) return p;
    }
    return presets.isEmpty ? null : presets.first;
  }

  String? _preferredPresetId(List<MarketPresetItem> items) {
    final preferred = switch (productId) {
      'angle' => '30x30x3',
      'channel' => '12',
      'rhs' => '40x40',
      'rebar' => '16',
      'beam' => '14',
      'stud' => '19x100',
      _ => null,
    };
    return items.any((p) => p.id == preferred)
        ? preferred
        : items.firstOrNull?.id;
  }

  void _initFields() {
    for (final c in fields.values) {
      c.dispose();
    }
    fields.clear();
    dimensionUnits.clear();
    for (final f in spec.fields) {
      fields[f.key] = TextEditingController(
          text: fmt(f.initial, decimals: f.integerOnly ? 0 : 2));
      if (_isQuickDimension(f.key)) {
        dimensionUnits[f.key] = f.key == 'pieceLengthM' ? 'm' : 'mm';
      }
    }
    if (productId == 'plate') {
      // Keep the quick tab's familiar sheet defaults, now with explicit units.
      fields['widthMm']!.text = '۱۰۰';
      fields['pieceLengthM']!.text = '۲۰۰';
      dimensionUnits['widthMm'] = 'cm';
      dimensionUnits['pieceLengthM'] = 'cm';
    }
    dimensionUnits['threadLengthCm'] = 'cm';
    threadLength.text = '۰';
    final group = presetGroup;
    useExcelCatalog = false;
    excelPresetId = excelPresets.firstOrNull?.id;
    useTable = const {'angle', 'channel', 'rebar', 'stud', 'beam'}
            .contains(productId) &&
        group != null &&
        group.lightItems.isNotEmpty;
    heavy = false;
    presetId = _preferredPresetId(group?.lightItems ?? const []);
    if (productId == 'rebar' || productId == 'ghameh') {
      fields['pieceLengthM']?.text = '۶';
    }
    count.text = '۱';
    pricePerKg.clear();
  }

  void changeProduct(String id) {
    productId = id;
    _initFields();
    for (final s in services) {
      s.dispose();
    }
    services.clear();
  }

  void dispose() {
    for (final c in fields.values) {
      c.dispose();
    }
    threadLength.dispose();
    count.dispose();
    pricePerKg.dispose();
    for (final s in services) {
      s.dispose();
    }
  }
}

class _QuickItemEvaluation {
  final ProductConversionResult conversion;
  final OrderCostResult? cost;
  final String formula;
  const _QuickItemEvaluation(this.conversion, this.cost, this.formula);
}

/// Quick multi-line steel estimator. Uses the calculator's established product
/// and service engine; market weights remain visibly identified as references.
class QuickCalculatorView extends StatefulWidget {
  const QuickCalculatorView({super.key});

  @override
  State<QuickCalculatorView> createState() => _QuickCalculatorViewState();
}

class _QuickCalculatorViewState extends State<QuickCalculatorView> {
  final List<_QuickItemDraft> _items = [_QuickItemDraft('plate')];
  final TextEditingController _shipping = TextEditingController(text: '۰');
  final TextEditingController _tax = TextEditingController(text: '۰');
  bool _taxOnServices = true;

  static const _products = <String, String>{
    'plate': 'ورق',
    'angle': 'نبشی',
    'channel': 'ناودانی',
    'rebar': 'میلگرد',
    'beam': 'تیرآهن IPE',
    'hbeam': 'تیرآهن هاش (HEA / HEB) ',
    'stud': 'گل‌میخ',
    'ghameh': 'بلت / بولت رزوه‌دار',
    'wallpost': 'وال‌پست ورقی',
    'cut_plate': 'لچکی مثلثی',
    'rhs': 'پروفیل / قوطی',
    'tee': 'سپری',
    'unit_item': 'تیرچه / قطعه با وزن هر عدد',
  };

  @override
  void dispose() {
    for (final item in _items) {
      item.dispose();
    }
    _shipping.dispose();
    _tax.dispose();
    super.dispose();
  }

  double _read(TextEditingController ctl, String label, {double? emptyValue}) {
    if (ctl.text.trim().isEmpty && emptyValue != null) return emptyValue;
    final v = number(ctl.text);
    if (v == null || !v.isFinite) {
      throw FormatException('$label: عدد معتبر وارد کنید.');
    }
    return v;
  }

  double _normaliseDimension(_QuickItemDraft item, String key, double value) {
    final canonical = _canonicalDimensionUnit(key);
    return ProductConverter.convertLengthUnit(
      value,
      fromUnit: item.dimensionUnits[key] ?? canonical,
      toUnit: canonical,
    );
  }

  _QuickItemEvaluation _evaluate(_QuickItemDraft item) {
    final selected = item.preset;
    final excelSelected = item.useExcelCatalog ? item.excelPreset : null;
    final useTable = item.useTable && selected != null;
    final useExcel = excelSelected != null;
    final values = <String, double>{};
    for (final field in item.spec.fields) {
      final neededForTable = field.key == 'piecesPerBundle' ||
          (item.spec.hasMetres && field.key == 'pieceLengthM');
      final valueFromExcel =
          useExcel && excelSelected.fieldValues.containsKey(field.key);
      var value = valueFromExcel
          ? excelSelected.fieldValues[field.key]!
          : useTable && !neededForTable
              ? field.initial
              : _read(item.fields[field.key]!, field.label);
      if (item.productId == 'ghameh' && field.key == 'accessoriesKg') {
        // The quick-tab bolt model matches rebar: body weight only.
        value = 0;
      }
      if (_isQuickDimension(field.key) && !valueFromExcel) {
        value = _normaliseDimension(item, field.key, value);
      }
      values[field.key] = value;
    }
    final qty = _read(item.count, 'تعداد');
    if (qty <= 0 || qty != qty.roundToDouble()) {
      throw const FormatException('تعداد هر ردیف باید عدد صحیح و مثبت باشد.');
    }
    double? overrideKgm;
    double? overrideKgPiece;
    double? overrideArea;
    if (useExcel) {
      overrideKgm = excelSelected.kgPerMetre;
      overrideKgPiece = excelSelected.kgPerPiece;
      overrideArea = excelSelected.areaPerPieceM2;
    } else if (item.useTable && selected != null) {
      overrideKgm = selected.kgPerMetre;
      overrideKgPiece = selected.kgPerPiece;
      overrideArea = selected.areaPerPieceM2;
      if (overrideKgm == null && overrideKgPiece == null) {
        throw const FormatException('برای این ردیف وزن مرجع جدول موجود نیست.');
      }
    }

    var result = ProductConverter.convert(
      productId: item.productId,
      fields: values,
      density: 7850,
      inputUnit: 'piece',
      inputValue: qty,
      overrideKgPerMetre: overrideKgm,
      overrideKgPerPiece: overrideKgPiece,
      overrideAreaPerPiece: overrideArea,
    );

    if (item.productId == 'cut_plate') {
      // First calculate it exactly like a rectangular sheet, then halve both
      // the sheet mass and area for the triangular gusset.
      final kgPerTriangle = result.kgPerPiece / 2.0;
      final areaPerTriangle = result.areaPerPiece / 2.0;
      result = ProductConversionResult(
        spec: result.spec,
        density: result.density,
        kgPerMetre: 0,
        kgPerPiece: kgPerTriangle,
        kgPerBundle: kgPerTriangle * result.piecesPerBundle,
        areaPerPiece: areaPerTriangle,
        piecesPerBundle: result.piecesPerBundle,
        pieceLengthM: 0,
        totalKg: kgPerTriangle * qty,
        totalTon: kgPerTriangle * qty / 1000,
        totalMetres: 0,
        totalAreaM2: areaPerTriangle * qty,
        totalPieces: qty,
        totalBundles: qty / result.piecesPerBundle,
      );
    }

    var formula = useExcel
        ? 'مرجع اکسل (جدا از وزن نظری هندسی): ${excelSelected.label}. ${excelSelected.sourceNote}'
        : item.useTable && selected != null
            ? 'مرجع جدول: ${selected.label}'
            : item.spec.note;

    if (item.productId == 'ghameh') {
      final threadLengthCm = _normaliseDimension(
        item,
        'threadLengthCm',
        _read(item.threadLength, 'طول رزوه'),
      );
      final threadLengthMm = threadLengthCm * 10.0;
      final boltLengthMm = values['pieceLengthM']! * 1000.0;
      if (threadLengthMm > boltLengthMm + 1e-8) {
        throw const FormatException(
            'طول رزوه نمی‌تواند از طول کل بلت بیشتر باشد.');
      }
      final lossKg = ProductConverter.metricThreadRemovalKg(
        nominalDiameterMm: values['diameterMm']!,
        threadLengthMm: threadLengthMm,
        density: 7850,
      );
      final adjustedKgPerPiece = result.kgPerPiece - lossKg;
      if (adjustedKgPerPiece <= 0) {
        throw const FormatException('کاهش رزوه از وزن بدنه بیشتر شده است.');
      }
      result = ProductConversionResult(
        spec: result.spec,
        density: result.density,
        kgPerMetre: adjustedKgPerPiece / result.pieceLengthM,
        kgPerPiece: adjustedKgPerPiece,
        kgPerBundle: adjustedKgPerPiece * result.piecesPerBundle,
        areaPerPiece: result.areaPerPiece,
        piecesPerBundle: result.piecesPerBundle,
        pieceLengthM: result.pieceLengthM,
        totalKg: adjustedKgPerPiece * qty,
        totalTon: adjustedKgPerPiece * qty / 1000.0,
        totalMetres: result.totalMetres,
        totalAreaM2: result.totalAreaM2,
        totalPieces: result.totalPieces,
        totalBundles: result.totalBundles,
        kgPerCut: result.kgPerCut,
        totalCuts: result.totalCuts,
        cutAllocation: result.cutAllocation,
      );
      formula =
          'کسر تقریبی رزوه متریک برشی: ${fmt(threadLengthMm / 10, decimals: 2)} cm، '
          'حدود ${fmt(lossKg * 1000, decimals: 2)} گرم از هر بلت. '
          'فرض: گام رزوه متریک درشت و کاهش از قطر اسمی تا ریشه؛ رزوه رول‌شده وزن مشابه بدنه دارد.';
    }

    if (item.productId == 'cut_plate') {
      formula =
          'لچکی: وزن ورق مستطیلی با همین ضخامت، عرض و طول محاسبه و بر ۲ تقسیم می‌شود؛ چگالی ۷٬۸۵۰ kg/m³.';
    } else if (item.productId == 'plate') {
      formula =
          'وزن ورق از ضخامت × عرض × طول و چگالی ۷٬۸۵۰ kg/m³؛ واحدهای طول و عرض به‌صورت خودکار تبدیل می‌شوند.';
    } else if (item.productId == 'rebar' && !item.useTable) {
      formula =
          'میلگرد: سطح مقطع دایره × طول × چگالی فولاد؛ طول پیش‌فرض شاخه ۶ متر است.';
    } else if (item.productId == 'beam' && item.useTable && selected != null) {
      formula =
          'وزن مرجع تیرآهن از جدول انتخابی و وزن هر متر × طول شاخه محاسبه می‌شود: ${selected.label}';
    } else if (item.productId == 'wallpost') {
      formula =
          'برآورد وال‌پست ورقی: ضخامت × عرض بازشده × طول؛ خم‌ها و شکل مقطع باید در عرض بازشده لحاظ شوند.';
    } else if (item.productId == 'stud' && !item.useTable) {
      formula =
          'برآورد هندسی گل‌میخ با سر؛ برای خرید، وزن جدول محصول یا باسکول دقیق‌تر است.';
    }

    final unitPrice = _read(item.pricePerKg, 'قیمت هر کیلو', emptyValue: 0);
    if (unitPrice < 0) {
      throw const FormatException('قیمت پایه نمی‌تواند منفی باشد.');
    }
    final services = <OrderServiceInput>[];
    for (final service in item.services) {
      final rate = _read(service.rate, 'نرخ خدمت', emptyValue: 0);
      if (rate < 0) {
        throw FormatException(
            'نرخ خدمت «${service.name.text}» نمی‌تواند منفی باشد.');
      }
      final manualQty = service.unit == 'manual'
          ? _read(service.quantity, 'مقدار خدمت')
          : null;
      services.add(OrderServiceInput(
        name: service.name.text,
        unit: service.unit,
        manualQuantity: manualQty,
        unitPrice: rate,
      ));
    }
    final hasCostInputs = unitPrice > 0 || item.services.isNotEmpty;
    final cost = hasCostInputs
        ? ProductConverter.calculateOrderCost(
            conversion: result,
            basePriceUnit: 'kg',
            baseUnitPrice: unitPrice,
            services: services,
          )
        : null;
    return _QuickItemEvaluation(result, cost, formula);
  }

  List<MarketPresetItem> _presetsFor(_QuickItemDraft item) => item.presets;

  void _addService(_QuickItemDraft item, String name, String unit) {
    setState(() => item.services.add(_QuickServiceDraft(name, unit)));
  }

  Widget _numberField(String label, TextEditingController controller,
          {String? helper}) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 9),
        child: TextField(
          controller: controller,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          decoration: InputDecoration(labelText: label, helperText: helper),
          onChanged: (_) => setState(() {}),
        ),
      );

  Widget _dimensionField(
    _QuickItemDraft item,
    String key,
    String label,
    TextEditingController controller,
  ) {
    const units = <String, String>{
      'mm': 'میلی‌متر',
      'cm': 'سانتی‌متر',
      'm': 'متر',
    };
    final cleanLabel = label
        .replaceFirst(RegExp(r'\s*\((?:میلی‌متر|متر|سانتی‌متر)[^)]*\)'), '')
        .trim();
    return Padding(
      padding: const EdgeInsets.only(bottom: 9),
      child: Row(children: [
        Expanded(
          child: TextField(
            controller: controller,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: cleanLabel),
            onChanged: (_) => setState(() {}),
          ),
        ),
        const SizedBox(width: 8),
        SizedBox(
          width: 104,
          child: DropdownButtonFormField<String>(
            value: item.dimensionUnits[key] ?? _canonicalDimensionUnit(key),
            isExpanded: true,
            decoration: const InputDecoration(labelText: 'واحد'),
            items: units.entries
                .map((entry) => DropdownMenuItem<String>(
                      value: entry.key,
                      child: Text(entry.value, overflow: TextOverflow.ellipsis),
                    ))
                .toList(),
            onChanged: (unit) {
              if (unit != null) {
                setState(() => item.dimensionUnits[key] = unit);
              }
            },
          ),
        ),
      ]),
    );
  }

  Widget _select<T>({
    required String label,
    required T value,
    required Map<T, String> options,
    required ValueChanged<T> onChanged,
  }) =>
      Padding(
        padding: const EdgeInsets.only(bottom: 9),
        child: DropdownButtonFormField<T>(
          value: value,
          isExpanded: true,
          decoration: InputDecoration(labelText: label),
          items: options.entries
              .map((e) => DropdownMenuItem<T>(
                  value: e.key,
                  child: Text(e.value,
                      maxLines: 2, overflow: TextOverflow.ellipsis)))
              .toList(),
          onChanged: (v) {
            if (v != null) onChanged(v);
          },
        ),
      );

  void _applyExcelPreset(
      _QuickItemDraft item, QuickCalculatorExcelPreset? preset) {
    if (preset == null) return;
    for (final entry in preset.fieldValues.entries) {
      final ctl = item.fields[entry.key];
      if (ctl != null) ctl.text = fmt(entry.value, decimals: 3);
      if (_isQuickDimension(entry.key)) {
        item.dimensionUnits[entry.key] = _canonicalDimensionUnit(entry.key);
      }
    }
    final length = preset.defaultPieceLengthM;
    if (length != null && item.fields['pieceLengthM'] != null) {
      item.fields['pieceLengthM']!.text = fmt(length, decimals: 3);
    }
  }

  Widget _excelCatalogControls(_QuickItemDraft item) {
    final options = item.excelPresets;
    if (options.isEmpty) return const SizedBox.shrink();
    final chosen = item.excelPreset;
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('انتخاب از داده‌های workbook اکسل'),
        subtitle: const Text(
            'یادداشت هر ردیف نوع مرجع را مشخص می‌کند؛ جدا از وزن نظری هندسی.'),
        value: item.useExcelCatalog,
        onChanged: (value) => setState(() {
          item.useExcelCatalog = value;
          if (value) {
            item.useTable = false;
            _applyExcelPreset(item, item.excelPreset);
          }
        }),
      ),
      if (item.useExcelCatalog && chosen != null) ...[
        _select<String>(
          label: 'ردیف اکسل — نوع، استاندارد، ابعاد و وزن',
          value: chosen.id,
          options: {for (final p in options) p.id: p.label},
          onChanged: (id) => setState(() {
            item.excelPresetId = id;
            _applyExcelPreset(item, item.excelPreset);
          }),
        ),
        infoBox('منبع و محدودیت داده', chosen.sourceNote),
      ],
    ]);
  }

  Widget _presetControls(_QuickItemDraft item) {
    final group = item.presetGroup;
    if (group == null || group.lightItems.isEmpty) {
      return const SizedBox.shrink();
    }
    final options = _presetsFor(item);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (group.hasLightHeavy)
        SegmentedButton<bool>(
          segments: [
            ButtonSegment<bool>(value: false, label: Text(group.lightLabel)),
            ButtonSegment<bool>(value: true, label: Text(group.heavyLabel)),
          ],
          selected: {item.heavy},
          onSelectionChanged: (v) => setState(() {
            item.heavy = v.first;
            item.presetId = item.presets.any((p) => p.id == item.presetId)
                ? item.presetId
                : item._preferredPresetId(item.presets);
          }),
        ),
      const SizedBox(height: 8),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: const Text('استفاده از وزن مرجع جدول'),
        subtitle: Text(group.variantLabel),
        value: item.useTable,
        onChanged: (v) => setState(() => item.useTable = v),
      ),
      if (item.useTable && options.isNotEmpty)
        _select<String>(
          label: 'سایز / ردیف جدول',
          value: options.any((p) => p.id == item.presetId)
              ? item.presetId!
              : options.first.id,
          options: {for (final p in options) p.id: p.label},
          onChanged: (v) => setState(() => item.presetId = v),
        ),
      if (item.useTable && group.lightHeavyReason.isNotEmpty)
        infoBox('تفاوت جدول‌ها', group.lightHeavyReason),
    ]);
  }

  Widget _itemCard(_QuickItemDraft item, int index) {
    _QuickItemEvaluation? evaluation;
    String? error;
    try {
      evaluation = _evaluate(item);
    } on FormatException catch (e) {
      error = e.message;
    } catch (_) {
      error = 'ورودی این ردیف کامل یا معتبر نیست.';
    }

    final usesExcelPreset = item.useExcelCatalog && item.excelPreset != null;
    final usesPreset =
        (item.useTable && item.preset != null) || usesExcelPreset;
    final fieldsToShow = item.spec.fields.where((f) {
      if (usesExcelPreset) {
        return item.spec.hasMetres && f.key == 'pieceLengthM';
      }
      if (f.key == 'piecesPerBundle' ||
          (item.productId == 'ghameh' && f.key == 'accessoriesKg')) {
        return false;
      }
      if (usesPreset && item.spec.hasMetres) return f.key == 'pieceLengthM';
      if (usesPreset && item.productId == 'stud') return false;
      return true;
    }).toList();

    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Row(children: [
            CircleAvatar(radius: 15, child: Text(fmt(index + 1))),
            const SizedBox(width: 8),
            const Expanded(
                child: Text('قلم فولادی',
                    style: TextStyle(fontWeight: FontWeight.bold))),
            if (_items.length > 1)
              IconButton(
                tooltip: 'حذف قلم',
                onPressed: () => setState(() {
                  _items.remove(item);
                  item.dispose();
                }),
                icon: const Icon(Icons.delete_outline),
              ),
          ]),
          _select<String>(
            label: 'نوع قلم',
            value: item.productId,
            options: _products,
            onChanged: (v) => setState(() => item.changeProduct(v)),
          ),
          if (item.presetGroup != null) _presetControls(item),
          _excelCatalogControls(item),
          if (item.productId == 'ghameh')
            infoBox('فرض محاسبه بلت',
                'مشخصات بدنه مانند میلگرد است. طول رزوه را جداگانه وارد کنید؛ کاهش تقریبی برای رزوه متریک برشی از قطر اسمی تا ریشه محاسبه می‌شود. در رزوه رول‌شده این کسر تقریباً اعمال نمی‌شود.'),
          if (item.productId == 'wallpost')
            infoBox('فرض مقطع وال‌پست',
                'این محاسبه برای ورق خم‌شده است و عرض بازشده (مجموع جان و بال‌ها) را می‌خواهد؛ برای U/قوطی، مقطع واقعی یا وزن هر متر را وارد کنید.'),
          if (item.productId == 'cut_plate')
            infoBox('قاعده محاسبه',
                'ابعاد را مثل یک ورق مستطیلی وارد کنید؛ وزن ورق کامل با همان روش محاسبه و سپس بر ۲ تقسیم می‌شود.'),
          for (final f in fieldsToShow)
            if (_isQuickDimension(f.key))
              _dimensionField(
                item,
                f.key,
                item.productId == 'plate' && f.key == 'widthMm'
                    ? 'عرض شیت'
                    : item.productId == 'plate' && f.key == 'pieceLengthM'
                        ? 'طول شیت'
                        : f.label,
                item.fields[f.key]!,
              )
            else
              _numberField(f.label, item.fields[f.key]!),
          if (item.productId == 'ghameh')
            _dimensionField(
                item, 'threadLengthCm', 'طول رزوه', item.threadLength),
          if (item.productId == 'rebar' && !usesPreset)
            const Padding(
              padding: EdgeInsets.only(bottom: 8),
              child: Text(
                  'طول پیش‌فرض شاخه ۶ متر است؛ در صورت نیاز قابل ویرایش است.',
                  style: TextStyle(fontSize: 11, color: muted)),
            ),
          _numberField('تعداد ${item.spec.pieceLabel} (پیش‌فرض ۱)', item.count),
          _numberField('قیمت پایه هر کیلو (تومان؛ اختیاری)', item.pricePerKg,
              helper:
                  'نرخ را خودتان وارد کنید؛ قیمت بازار به‌طور خودکار حدس زده نمی‌شود.'),
          if (evaluation != null) ...[
            Container(
              decoration: BoxDecoration(
                color: const Color(0xfff3f8f8),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(12),
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                        'وزن این ردیف: ${fmt(evaluation.conversion.totalKg, decimals: 3)} کیلوگرم',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, color: teal)),
                    Text(
                        'وزن هر ${item.spec.pieceLabel}: ${fmt(evaluation.conversion.kgPerPiece, decimals: 3)} کیلوگرم',
                        style: const TextStyle(fontSize: 12)),
                    Text(evaluation.formula,
                        style: const TextStyle(fontSize: 11, color: muted)),
                    if (evaluation.cost != null)
                      Text(
                          'قیمت پایه این قلم: ${fmt(evaluation.cost!.baseCost)} تومان',
                          style: const TextStyle(fontSize: 12)),
                  ]),
            ),
          ] else if (error != null)
            infoBox('ورودی نامعتبر', error, color: Colors.red),
          const Divider(height: 28),
          const Row(children: [
            Expanded(
                child: Text('عملیات و خدمات همین قلم',
                    style: TextStyle(fontWeight: FontWeight.bold))),
            Icon(Icons.build_outlined, size: 18, color: muted),
          ]),
          const SizedBox(height: 7),
          Wrap(spacing: 6, runSpacing: 2, children: [
            ActionChip(
                label: const Text('+ برش'),
                onPressed: () => _addService(item, 'برش', 'piece')),
            ActionChip(
                label: const Text('+ رزوه و خم'),
                onPressed: () => _addService(item, 'رزوه و خم', 'piece')),
            ActionChip(
                label: const Text('+ پانچ'),
                onPressed: () => _addService(item, 'پانچ', 'manual')),
            ActionChip(
                label: const Text('+ لیزر'),
                onPressed: () => _addService(
                    item, 'لیزر', item.spec.hasMetres ? 'm' : 'piece')),
            ActionChip(
                label: const Text('+ دریل'),
                onPressed: () => _addService(item, 'دریل', 'manual')),
            ActionChip(
                label: const Text('+ خدمت دلخواه'),
                onPressed: () => _addService(item, 'سایر خدمات', 'manual')),
          ]),
          for (final service in item.services) _serviceCard(item, service),
        ]),
      ),
    );
  }

  Widget _serviceCard(_QuickItemDraft item, _QuickServiceDraft service) {
    final unitLabels = <String, String>{
      'kg': 'کیلوگرم',
      'ton': 'تن',
      if (item.spec.hasMetres) 'm': 'متر',
      if (item.spec.hasArea) 'm2': 'مترمربع',
      'piece': item.spec.pieceLabel,
      'manual': 'تعداد عملیات (دستی)',
      'flat': 'مبلغ ثابت کل',
    };
    return Card(
      color: const Color(0xfff7f9fa),
      margin: const EdgeInsets.symmetric(vertical: 5),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(children: [
          Row(children: [
            Expanded(
                child: TextField(
              controller: service.name,
              decoration: const InputDecoration(labelText: 'نام عملیات'),
              onChanged: (_) => setState(() {}),
            )),
            IconButton(
              tooltip: 'حذف عملیات',
              onPressed: () => setState(() {
                item.services.remove(service);
                service.dispose();
              }),
              icon: const Icon(Icons.close),
            ),
          ]),
          _select<String>(
            label: 'مبنای نرخ خدمت',
            value: service.unit,
            options: unitLabels,
            onChanged: (v) => setState(() => service.unit = v),
          ),
          if (service.unit == 'manual')
            _numberField('تعداد عملیات (مثلاً تعداد سوراخ)', service.quantity),
          _numberField(
              'نرخ هر ${unitLabels[service.unit]} (تومان)', service.rate,
              helper: 'تعرفه واردشده توسط شما؛ نرخ پیش‌فرض قرارداده نشده است.'),
        ]),
      ),
    );
  }

  Widget _summaryTable(List<_QuickItemEvaluation?> evaluations) {
    final valid = evaluations.whereType<_QuickItemEvaluation>().toList();
    final totalKg =
        valid.fold<double>(0, (sum, e) => sum + e.conversion.totalKg);
    final base =
        valid.fold<double>(0, (sum, e) => sum + (e.cost?.baseCost ?? 0));
    final services =
        valid.fold<double>(0, (sum, e) => sum + (e.cost?.servicesTotal ?? 0));
    final ship = _read(_shipping, 'کرایه حمل', emptyValue: 0);
    final taxPercent = _read(_tax, 'مالیات', emptyValue: 0);
    if (ship < 0 || taxPercent < 0) {
      throw const FormatException('کرایه و مالیات نمی‌توانند منفی باشند.');
    }
    final taxable = _taxOnServices ? base + services : base;
    final tax = taxable * taxPercent / 100;
    final totalCost = base + services + ship + tax;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          const Text('جدول مقادیر و جمع سفارش',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text(
              'اقلام فقط با ورودی‌های معتبر در جمع محاسبه می‌شوند؛ خدمات به قلم مربوط متصل‌اند.',
              style: TextStyle(fontSize: 11, color: muted)),
          const SizedBox(height: 8),
          for (var i = 0; i < _items.length; i++)
            if (i < evaluations.length && evaluations[i] != null)
              _summaryRow(i, _items[i], evaluations[i]!),
          const Divider(height: 24),
          _totalLine('جمع وزن نظری', '${fmt(totalKg, decimals: 3)} کیلوگرم',
              strong: true),
          _totalLine('جمع کالا', '${fmt(base)} تومان'),
          _totalLine('جمع خدمات', '${fmt(services)} تومان'),
          _numberField('کرایه حمل کل (تومان)', _shipping),
          _numberField('مالیات (٪)', _tax),
          if (taxPercent > 0)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('مالیات روی جمع کالا و خدمات اعمال شود'),
              value: _taxOnServices,
              onChanged: (v) => setState(() => _taxOnServices = v),
            ),
          _totalLine('مالیات', '${fmt(tax)} تومان'),
          const Divider(),
          _totalLine('جمع نهایی', '${fmt(totalCost)} تومان', strong: true),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () async {
                final text = _makeSummary(
                    evaluations, totalKg, base, services, ship, tax, totalCost);
                await Clipboard.setData(ClipboardData(text: text));
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('جدول مقادیر کپی شد.')));
                }
              },
              icon: const Icon(Icons.copy),
              label: const Text('کپی ریز محاسبات'),
            ),
          ),
        ]),
      ),
    );
  }

  Widget _summaryRow(int index, _QuickItemDraft item, _QuickItemEvaluation e) {
    final selectedId = item.useExcelCatalog
        ? item.excelPreset?.id
        : item.useTable
            ? item.preset?.id
            : null;
    final servicesCost = e.cost?.servicesTotal ?? 0;
    final rowCost = (e.cost?.baseCost ?? 0) + servicesCost;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
          color: const Color(0xfff6f8f9),
          borderRadius: BorderRadius.circular(10)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(
            '${fmt(index + 1)}. ${_products[item.productId]}${selectedId == null ? '' : ' — $selectedId'}',
            style: const TextStyle(fontWeight: FontWeight.w700)),
        Text(
            'تعداد ${fmt(e.conversion.totalPieces, decimals: 0)} ${item.spec.pieceLabel} × ${fmt(e.conversion.kgPerPiece, decimals: 3)} kg = ${fmt(e.conversion.totalKg, decimals: 3)} kg',
            style: const TextStyle(fontSize: 12)),
        if (e.cost != null)
          Text(
              'کالا ${fmt(e.cost!.baseCost)} + عملیات ${fmt(servicesCost)} = ${fmt(rowCost)} تومان',
              style: const TextStyle(fontSize: 12)),
        for (final service
            in e.cost?.serviceLines ?? const <OrderServiceLine>[])
          Text(
              '• ${service.name}: ${fmt(service.effectiveQuantity, decimals: 2)} × ${fmt(service.unitPrice)} = ${fmt(service.lineTotal)} تومان',
              style: const TextStyle(fontSize: 11, color: muted)),
      ]),
    );
  }

  Widget _totalLine(String label, String value, {bool strong = false}) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Row(children: [
          Expanded(
              child: Text(label,
                  style: TextStyle(
                      fontWeight:
                          strong ? FontWeight.bold : FontWeight.normal))),
          Text(value,
              style: TextStyle(
                  fontWeight: strong ? FontWeight.bold : FontWeight.normal,
                  color: strong ? teal : null)),
        ]),
      );

  String _makeSummary(List<_QuickItemEvaluation?> evaluations, double kg,
      double base, double service, double ship, double tax, double total) {
    final out = StringBuffer('حساب سریع آیرون‌پین\n');
    for (var i = 0; i < _items.length; i++) {
      final e = i < evaluations.length ? evaluations[i] : null;
      if (e == null) continue;
      out.writeln(
          '${i + 1}. ${_products[_items[i].productId]}: ${fmt(e.conversion.totalKg, decimals: 3)} kg');
      for (final service
          in e.cost?.serviceLines ?? const <OrderServiceLine>[]) {
        out.writeln(
            '   ${service.name}: ${fmt(service.effectiveQuantity, decimals: 2)} × ${fmt(service.unitPrice)} = ${fmt(service.lineTotal)} تومان');
      }
    }
    out
      ..writeln('جمع وزن نظری: ${fmt(kg, decimals: 3)} kg')
      ..writeln('جمع کالا: ${fmt(base)} تومان')
      ..writeln('جمع خدمات: ${fmt(service)} تومان')
      ..writeln('حمل: ${fmt(ship)} تومان')
      ..writeln('مالیات: ${fmt(tax)} تومان')
      ..writeln('جمع نهایی: ${fmt(total)} تومان');
    return out.toString();
  }

  @override
  Widget build(BuildContext context) {
    final evaluations = <_QuickItemEvaluation?>[];
    for (final item in _items) {
      try {
        evaluations.add(_evaluate(item));
      } catch (_) {
        evaluations.add(null);
      }
    }
    Widget summary;
    try {
      summary = _summaryTable(evaluations);
    } on FormatException catch (e) {
      summary =
          infoBox('ورودی جمع سفارش نامعتبر', e.message, color: Colors.red);
    }

    return ListView(padding: const EdgeInsets.all(16), children: [
      const Text('حساب سریع',
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      const Text(
          'وزن نظری چند قلم فولادی، عملیات هر قلم و جمع سفارش؛ نرخ خدمات را دستی وارد کنید.',
          style: TextStyle(fontSize: 12, color: muted)),
      infoBox('مبنای محاسبه',
          'ابعاد و وزن‌های مرجع با منبع/فرض در هر قلم مشخص‌اند. نتیجه برآورد نظری است و وزن باسکول یا فاکتور کارخانه برای تسویه اولویت دارد.'),
      for (var i = 0; i < _items.length; i++) _itemCard(_items[i], i),
      OutlinedButton.icon(
        onPressed: () => setState(() => _items.add(_QuickItemDraft('rebar'))),
        icon: const Icon(Icons.add),
        label: const Text('افزودن قلم'),
      ),
      const SizedBox(height: 12),
      summary,
      const SizedBox(height: 30),
    ]);
  }
}
