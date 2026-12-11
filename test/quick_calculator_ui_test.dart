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

  testWidgets(
      'manual rebar formula reports comparison with selected workbook row',
      (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: QuickCalculatorView()),
    ));

    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('میلگرد').last);
    await tester.pumpAndSettle();

    await tester.tap(find.text('استفاده از وزن مرجع جدول'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('انتخاب از داده‌های workbook اکسل'));
    await tester.pumpAndSettle();
    expect(find.textContaining('مشخصات و وزن مرجع workbook'), findsOneWidget);

    await tester.tap(find.text('انتخاب از داده‌های workbook اکسل'));
    await tester.pumpAndSettle();
    expect(find.textContaining('۰٫۰۰۶۱۷'), findsOneWidget);
    expect(find.textContaining('مقایسه با ردیف اکسل'), findsOneWidget);
    expect(find.textContaining('وزن این ردیف:'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('beam workbook rows expose manufacturer selection',
      (tester) async {
    tester.view.physicalSize = const Size(1000, 1600);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: QuickCalculatorView()),
    ));

    await tester.tap(find.byType(DropdownButtonFormField<String>).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('تیرآهن IPE').last);
    await tester.pumpAndSettle();
    final excelSwitch = find.text('انتخاب از داده‌های workbook اکسل');
    await tester.scrollUntilVisible(
      excelSwitch,
      300,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(excelSwitch);
    await tester.pumpAndSettle();
    final factoryLabel = find.text('کارخانه / برند (دادهٔ بازار اکسل)');
    expect(factoryLabel, findsOneWidget);
    final factoryDropdown = find.ancestor(
      of: factoryLabel,
      matching: find.byType(DropdownButtonFormField<String>),
    );
    await tester.tap(factoryDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('فایکو').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('کارخانه: فایکو'), findsOneWidget);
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
