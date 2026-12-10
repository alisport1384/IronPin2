import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ironpin/ui/quick_calculator_view.dart';

void main() {
  testWidgets('bolt uses rebar dimensions and shows 15 cm M16 thread deduction',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: QuickCalculatorView()),
    ));

    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('بلت / بولت رزوه‌دار').last);
    await tester.pumpAndSettle();

    Finder field(String label) => find.byWidgetPredicate(
          (widget) =>
              widget is TextField && widget.decoration?.labelText == label,
        );

    await tester.ensureVisible(field('قطر میلگرد قامه / بولت'));
    await tester.enterText(field('قطر میلگرد قامه / بولت'), '16');
    await tester.ensureVisible(field('طول رزوه'));
    await tester.enterText(field('طول رزوه'), '15');
    await tester.pumpAndSettle();
    expect(find.textContaining('۶۷٫۰۵ گرم از هر بلت'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('workbook catalog exposes tee and joist as selectable products',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: QuickCalculatorView()),
    ));

    final productDropdown = find.byType(DropdownButtonFormField<String>).first;
    await tester.tap(productDropdown);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('سپری'),
      240,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(find.text('سپری').last);
    await tester.pumpAndSettle();
    expect(find.text('انتخاب از داده‌های workbook اکسل'), findsOneWidget);

    await tester.tap(find.text('انتخاب از داده‌های workbook اکسل'));
    await tester.pumpAndSettle();
    expect(find.textContaining('مرجع اکسل (جدا از وزن نظری هندسی)'),
        findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('تیرچه / قطعه با وزن هر عدد').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('انتخاب از داده‌های workbook اکسل'));
    await tester.pumpAndSettle();
    expect(find.textContaining('مرجع اکسل (جدا از وزن نظری هندسی)'),
        findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('IPE beam table switches between Excel theory and market sample',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: QuickCalculatorView()),
    ));

    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('تیرآهن IPE').last);
    await tester.pumpAndSettle();

    expect(find.text('وزن این ردیف: ۱۵۴٫۸۰۰ کیلوگرم'), findsOneWidget);
    await tester.tap(find.text('نمونه بازار (غیرهمسان)'));
    await tester.pumpAndSettle();
    expect(find.text('وزن این ردیف: ۱۳۰٫۰۰۰ کیلوگرم'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
