import 'package:flutter_test/flutter_test.dart';
import 'package:ironpin/domain/market.dart';
import 'package:ironpin/domain/source_catalog.dart';
import 'package:ironpin/domain/workbook_products.dart';

Quote quote({
  required String title,
  required String category,
  Map<String, String> details = const {},
  String endpoint = 'source-a',
  double? amount,
}) =>
    Quote(
      id: title,
      endpoint: endpoint,
      seller: 'فروشنده آزمون',
      title: title,
      category: category,
      unit: 'kg',
      amount: amount,
      sourceUrl: 'https://example.test/item',
      fetchedAt: DateTime.utc(2026, 12, 10),
      details: details,
    );

void main() {
  test('workbook taxonomy is shared and keeps distinct IPE and H groups', () {
    expect(workbookProducts.keys.toList(), [
      'plate',
      'cut_plate',
      'channel',
      'rebar',
      'angle',
      'stud',
      'beam',
      'hbeam',
      'wallpost',
      'rhs',
      'tee',
    ]);
  });

  test('all workbook product families have an independent source matcher', () {
    final examples = <String, Quote>{
      'plate': quote(title: 'ورق سیاه ST37 ضخامت 3', category: 'ورق'),
      'cut_plate': quote(title: 'لچکی مثلثی ST37 ضخامت 10', category: 'ورق'),
      'channel': quote(title: 'ناودانی 8 سبک', category: 'ناودانی'),
      'rebar': quote(title: 'میلگرد آجدار A3 سایز 16', category: 'میلگرد'),
      'angle': quote(title: 'نبشی 40*40 ضخامت 4', category: 'نبشی'),
      'stud': quote(title: 'گل میخ عرشه فولادی 19*100', category: 'گل‌میخ'),
      'beam': quote(title: 'تیرآهن IPE 14', category: 'تیرآهن'),
      'hbeam': quote(title: 'تیرآهن هاش HEB 20', category: 'تیرآهن'),
      'wallpost': quote(title: 'وال پست 10*20', category: 'وال‌پست'),
      'rhs': quote(title: 'قوطی 40*40 ضخامت 2', category: 'پروفیل'),
      'tee': quote(title: 'سپری 3 لبه گرد', category: 'سپری'),
    };

    for (final entry in examples.entries) {
      expect(SourceCatalog.matchesProduct(entry.value, entry.key), isTrue,
          reason: 'should match ${workbookProducts[entry.key]}');
    }
  });

  test('gusset plate is not classified as generic sheet', () {
    final gusset = quote(
      title: 'لچکی مثلثی ورق ST37 ضخامت 10',
      category: 'ورق',
      details: const {'ضخامت': '10', 'جنس ورق': 'ST37'},
    );

    expect(SourceCatalog.matchesProduct(gusset, 'cut_plate'), isTrue);
    expect(SourceCatalog.matchesProduct(gusset, 'plate'), isFalse);
  });

  test('H beam and IPE rows never cross into each other', () {
    final ipe = quote(title: 'تیرآهن IPE 14 ذوب آهن', category: 'تیرآهن');
    final heb = quote(title: 'تیرآهن هاش HEB سایز 20', category: 'تیرآهن');

    expect(SourceCatalog.matchesProduct(ipe, 'beam'), isTrue);
    expect(SourceCatalog.matchesProduct(ipe, 'hbeam'), isFalse);
    expect(SourceCatalog.matchesProduct(heb, 'hbeam'), isTrue);
    expect(SourceCatalog.matchesProduct(heb, 'beam'), isFalse);
  });

  test(
      'source list derives only from matching stored rows and preserves null price',
      () {
    final rebar = quote(
      title: 'میلگرد آجدار A3 سایز 16',
      category: 'میلگرد',
      endpoint: 'rebar-source',
      amount: null,
      details: const {'قطر': '16', 'طول شاخه': '12 متر'},
    );
    final sheet = quote(
      title: 'ورق سیاه 3 میل فولاد مبارکه',
      category: 'ورق',
      endpoint: 'sheet-source',
      amount: 100000,
    );

    final result = SourceCatalog.forProduct([rebar, sheet], 'rebar');
    expect(result, [same(rebar)]);
    expect(result.single.amount, isNull);
    expect(result.single.endpoint, 'rebar-source');
  });

  test('missing direct specification stays empty instead of inferred', () {
    final wallPost = quote(
      title: 'وال پست ضخامت 2 سایز 10*20',
      category: 'وال‌پست',
      details: const {'بال': '7'},
    );

    expect(SourceCatalog.matchesProduct(wallPost, 'wallpost'), isTrue);
    expect(SourceCatalog.web(wallPost), isEmpty);
    expect(SourceCatalog.flange(wallPost), '7');
  });
}
