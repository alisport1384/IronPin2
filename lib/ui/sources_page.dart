import 'package:flutter/material.dart';

import '../data/controller.dart';
import '../data/sources.dart';
import '../domain/market.dart';
import '../domain/product_text.dart';
import '../domain/source_catalog.dart';
import '../domain/workbook_products.dart';
import 'common.dart';

class SourcesPage extends StatefulWidget {
  final MarketController c;
  const SourcesPage({super.key, required this.c});

  @override
  State<SourcesPage> createState() => _SourcesPageState();
}

class _SourcesPageState extends State<SourcesPage> {
  String _productId = 'plate';
  String? _endpointId;
  String? _factory;
  String? _location;
  String? _productName;
  String _query = '';

  String _known(String value) {
    final normalized = ProductText.normalize(value).toLowerCase();
    return const {'', 'نامشخص', 'نامعلوم', 'unknown', '-'}.contains(normalized)
        ? ''
        : ProductText.normalize(value);
  }

  String _factoryOf(Quote q) => _known(SourceCatalog.evidence(
      q, ['کارخانه', 'تولیدکننده', 'برند', 'نام کارخانه'],
      fallback: q.brand));

  String _locationOf(Quote q) => _known(SourceCatalog.evidence(
      q, ['محل تولید', 'محل بارگیری', 'بارگیری', 'محل تحویل'],
      fallback: [q.loadingCity, q.loading, q.sellerCity]
          .map(_known)
          .firstWhere((s) => s.isNotEmpty, orElse: () => '')));

  List<String> _options(Iterable<Quote> rows, String Function(Quote) read) =>
      rows.map(read).where((s) => s.trim().isNotEmpty).toSet().toList()..sort();

  void _selectProduct(String id) {
    setState(() {
      _productId = id;
      _endpointId = null;
      _factory = null;
      _location = null;
      _productName = null;
      _query = '';
    });
  }

  void _selectEndpoint(String id) {
    setState(() {
      _endpointId = id;
      _factory = null;
      _location = null;
      _productName = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final matching = SourceCatalog.forProduct(widget.c.quotes, _productId);
    final sourceIds = matching.map((q) => q.endpoint).toSet();
    final endpoints = widget.c.availableEndpoints;
    final sources = [
      for (final id in sourceIds)
        endpoints.where((e) => e.id == id).firstOrNull ??
            SourceEndpoint(id, id, '', '', '', 'نامشخص')
    ]..sort((a, b) => a.name.compareTo(b.name));
    if (_endpointId != null && !sourceIds.contains(_endpointId)) {
      _endpointId = null;
    }
    final sourceRows = matching
        .where((q) => _endpointId == null || q.endpoint == _endpointId)
        .toList(growable: false);
    final factories = _options(sourceRows, _factoryOf);
    final locations = _options(sourceRows, _locationOf);
    final productNames = sourceRows.map((q) => q.title).toSet().toList()
      ..sort();
    final query = ProductText.normalize(_query).toLowerCase();
    final rows = sourceRows.where((q) {
      if (_factory != null && _factoryOf(q) != _factory) return false;
      if (_location != null && _locationOf(q) != _location) return false;
      if (_productName != null && q.title != _productName) return false;
      if (query.isEmpty) return true;
      final text = ProductText.normalize([
        q.title,
        q.category,
        q.productSearchText,
        q.brand,
        q.seller,
        q.loading,
        q.loadingCity,
        q.sellerCity,
        ...q.details.entries.map((e) => '${e.key} ${e.value}'),
      ].join(' '))
          .toLowerCase();
      return text.contains(query);
    }).toList(growable: false);

    return CustomScrollView(
      slivers: [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('جست‌وجوی منابع',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                const Text(
                  'فقط ردیف‌هایی که روی این دستگاه از منبع دریافت شده‌اند؛ قیمت یا مشخصات بیرون از منبع ساخته نمی‌شود.',
                  style: TextStyle(fontSize: 12, color: muted),
                ),
                const SizedBox(height: 14),
                const Text('کالا',
                    style: TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: workbookProducts.entries.map((entry) {
                    final selected = entry.key == _productId;
                    return ChoiceChip(
                      label: Text(entry.value,
                          style: const TextStyle(fontSize: 12)),
                      selected: selected,
                      onSelected: (_) => _selectProduct(entry.key),
                    );
                  }).toList(growable: false),
                ),
                const SizedBox(height: 14),
                _sectionLabel(
                    'منبع‌های دارای این کالا (${fmt(sources.length)})'),
                const SizedBox(height: 7),
                if (sources.isEmpty)
                  _notice(
                      'برای این کالا هنوز ردیف دریافت‌شده‌ای در آرشیو دستگاه نیست.')
                else
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: sources.map((source) {
                      final selected = source.id == _endpointId;
                      return ChoiceChip(
                        avatar: Icon(Icons.storefront_outlined,
                            size: 16, color: selected ? teal : muted),
                        label: Text(source.name, maxLines: 1),
                        selected: selected,
                        onSelected: (_) => _selectEndpoint(source.id),
                      );
                    }).toList(growable: false),
                  ),
                if (_endpointId != null) ...[
                  const SizedBox(height: 14),
                  TextField(
                    key: const ValueKey('source-spec-search'),
                    decoration: const InputDecoration(
                      labelText: 'جست‌وجو در مشخصات و نام محصول',
                      hintText: 'مثلاً سایز، ضخامت، کارخانه یا نوع',
                      prefixIcon: Icon(Icons.search),
                      isDense: true,
                    ),
                    onChanged: (value) => setState(() => _query = value),
                  ),
                  if (factories.isNotEmpty || locations.isNotEmpty) ...[
                    const SizedBox(height: 9),
                    Row(children: [
                      if (factories.isNotEmpty)
                        Expanded(
                          child: _filterDropdown(
                            label: 'برند / کارخانه طبق منبع',
                            value: _factory,
                            options: factories,
                            onChanged: (value) =>
                                setState(() => _factory = value),
                          ),
                        ),
                      if (factories.isNotEmpty && locations.isNotEmpty)
                        const SizedBox(width: 8),
                      if (locations.isNotEmpty)
                        Expanded(
                          child: _filterDropdown(
                            label: 'محل ثبت‌شده',
                            value: _location,
                            options: locations,
                            onChanged: (value) =>
                                setState(() => _location = value),
                          ),
                        ),
                    ]),
                  ],
                  if (productNames.isNotEmpty) ...[
                    const SizedBox(height: 9),
                    _filterDropdown(
                      label: 'نام محصول طبق منبع',
                      value: _productName,
                      options: productNames,
                      onChanged: (value) =>
                          setState(() => _productName = value),
                    ),
                  ],
                  const SizedBox(height: 12),
                  _sectionLabel('ردیف‌های منبع (${fmt(rows.length)})'),
                  const SizedBox(height: 7),
                  if (rows.isEmpty) _notice('با این فیلترها ردیفی پیدا نشد.'),
                ] else if (sources.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  _notice(
                      'یک منبع را انتخاب کنید تا مشخصات همان کالا نمایش داده شود.'),
                ],
              ],
            ),
          ),
        ),
        if (_endpointId != null && rows.isNotEmpty)
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            sliver: SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _quoteCard(rows[index]),
                childCount: rows.length,
              ),
            ),
          ),
      ],
    );
  }

  Widget _filterDropdown({
    required String label,
    required String? value,
    required List<String> options,
    required ValueChanged<String?> onChanged,
  }) =>
      DropdownButtonFormField<String>(
        value: value,
        isExpanded: true,
        decoration: InputDecoration(labelText: label, isDense: true),
        items: [
          const DropdownMenuItem<String>(value: null, child: Text('همه')),
          ...options.map((option) => DropdownMenuItem<String>(
                value: option,
                child: Text(option, overflow: TextOverflow.ellipsis),
              )),
        ],
        onChanged: onChanged,
      );

  Widget _quoteCard(Quote q) {
    final facts = _facts(q);
    final amount = q.amount;
    final amountText = amount == null
        ? (q.status.toLowerCase().contains('contact') ||
                q.status.contains('تماس')
            ? 'تماس برای قیمت'
            : q.status.contains('ناموجود')
                ? 'ناموجود'
                : 'قیمت در منبع ثبت نشده')
        : '${fmt(amount, decimals: amount % 1 == 0 ? 0 : 2)} ${q.currency.isNotEmpty ? q.currency : 'ارز نامشخص'}'
            '${q.unit.isNotEmpty ? ' / ${unitLabel(q.unit)}' : ''}';
    final dateLabelText = q.sourceDateRaw.trim().isEmpty
        ? 'تاریخ منبع اعلام نشده • دریافت روی دستگاه: ${dateLabel(q.fetchedAt)}'
        : 'تاریخ منبع: ${q.sourceDateRaw}';

    return Card(
      margin: const EdgeInsets.only(bottom: 9),
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(q.title,
              style:
                  const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          const SizedBox(height: 7),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final entry in facts.entries)
                if (entry.value.isNotEmpty) _factChip(entry.key, entry.value),
            ],
          ),
          if (facts.values.every((value) => value.isEmpty))
            const Text('مشخصات ساختاریافتهٔ بیشتری در این ردیف نیست.',
                style: TextStyle(fontSize: 11, color: muted)),
          const SizedBox(height: 10),
          Text(amountText,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: amount == null ? muted : teal,
              )),
          const SizedBox(height: 5),
          Text(dateLabelText,
              style: const TextStyle(fontSize: 11, color: muted)),
          if (q.loading.isNotEmpty || q.loadingCity.isNotEmpty)
            Text(
                'بارگیری: ${[
                  q.loading,
                  q.loadingCity
                ].where((e) => e.isNotEmpty).join('، ')}',
                style: const TextStyle(fontSize: 11, color: muted)),
          if (q.sourceUrl.isNotEmpty)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                onPressed: () => openLink(context, q.sourceUrl),
                icon: const Icon(Icons.open_in_new, size: 16),
                label: const Text('بازکردن ردیف منبع'),
              ),
            ),
        ]),
      ),
    );
  }

  Map<String, String> _facts(Quote q) {
    String direct(List<String> labels, [String fallback = '']) =>
        SourceCatalog.evidence(q, labels, fallback: fallback);
    switch (_productId) {
      case 'plate':
      case 'cut_plate':
        return {
          'نوع / جنس': SourceCatalog.productType(q, _productId),
          'ضخامت': SourceCatalog.thickness(q),
        };
      case 'channel':
        return {
          'ارتفاع': SourceCatalog.size(q),
          'وزن': SourceCatalog.weight(q),
        };
      case 'rebar':
        return {
          'نوع': SourceCatalog.productType(q, _productId),
          'قطر': SourceCatalog.size(q),
          'طول': SourceCatalog.length(q),
        };
      case 'angle':
        return {
          'ضخامت': SourceCatalog.thickness(q),
          'طول × عرض': SourceCatalog.dimensions(q),
          'طول شاخه': SourceCatalog.length(q),
        };
      case 'stud':
        return {
          'قطر': direct(['قطر'], SourceCatalog.size(q)),
          'طول': direct(['طول', 'ارتفاع'], SourceCatalog.length(q)),
        };
      case 'wallpost':
        return {
          'جان': SourceCatalog.web(q),
          'بال': SourceCatalog.flange(q),
        };
      case 'rhs':
        return {
          'طول': SourceCatalog.length(q),
          'ارتفاع': direct(['ارتفاع', 'ارتفاع مقطع']),
          'ضخامت': SourceCatalog.thickness(q),
          'ابعاد مقطع': SourceCatalog.dimensions(q),
        };
      case 'tee':
        return {
          'نوع لبه': SourceCatalog.productType(q, _productId),
          'نمره': SourceCatalog.size(q),
        };
      case 'beam':
      case 'hbeam':
        return {
          'نوع': SourceCatalog.productType(q, _productId),
          'سایز': SourceCatalog.size(q),
          'وزن': SourceCatalog.weight(q),
        };
      default:
        return const {};
    }
  }

  Widget _factChip(String label, String value) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xfff1f6f7),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text('$label: $value', style: const TextStyle(fontSize: 11)),
      );

  Widget _sectionLabel(String text) => Text(text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700));

  Widget _notice(String text) => Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xffe2e9ed)),
        ),
        child: Text(text, style: const TextStyle(fontSize: 12, color: muted)),
      );
}
