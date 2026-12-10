import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:ironpin/domain/product_converter.dart';
import 'package:ironpin/domain/market_tables.dart';
import 'package:ironpin/domain/quick_calculator_tables.dart';
import 'package:ironpin/domain/quick_calculator_excel_catalog.dart';

void main() {
  group('Excel workbook catalog', () {
    test('keeps all supported workbook rows with source and weight metadata',
        () {
      expect(
        quickCalculatorExcelPresets
            .map((key, rows) => MapEntry(key, rows.length)),
        {
          'plate': 120,
          'rebar': 145,
          'angle': 38,
          'channel': 86,
          'rhs': 314,
          'beam': 60,
          'hbeam': 72,
          'tee': 15,
          'stud': 11,
          'wallpost': 18,
          'unit_item': 7,
        },
      );
      for (final rows in quickCalculatorExcelPresets.values) {
        expect(rows.map((row) => row.id).toSet(), hasLength(rows.length));
        for (final row in rows) {
          expect(row.sourceNote, isNotEmpty);
          expect(
            row.kgPerMetre != null || row.kgPerPiece != null,
            isTrue,
            reason: row.id,
          );
        }
      }
    });

    test('joist unit weights and tee market rows use supported converter paths',
        () {
      final joist = quickCalculatorExcelPresets['unit_item']!.first;
      final joistResult = ProductConverter.convert(
        productId: 'unit_item',
        fields: {'kgPerPiece': joist.kgPerPiece!, 'piecesPerBundle': 1},
        density: 7850,
        inputUnit: 'piece',
        inputValue: 2,
        overrideKgPerPiece: joist.kgPerPiece,
      );
      expect(joistResult.totalKg, closeTo(18, 1e-12));

      final tee = quickCalculatorExcelPresets['tee']!.first;
      final teeResult = ProductConverter.convert(
        productId: 'tee',
        fields: {...tee.fieldValues, 'piecesPerBundle': 1},
        density: 7850,
        inputUnit: 'piece',
        inputValue: 1,
        overrideKgPerMetre: tee.kgPerMetre,
        overrideKgPerPiece: tee.kgPerPiece,
      );
      expect(teeResult.totalKg, greaterThan(0));
    });
  });

  group('Quick calculator weight estimates', () {
    test('steel sheet cm inputs normalize to the theoretical 7850 density', () {
      // 2 mm × 100 cm × 200 cm; the UI converts cm to mm/m before this call.
      final result = ProductConverter.convert(
        productId: 'plate',
        fields: {
          'thicknessMm': 2,
          'widthMm': 1000,
          'pieceLengthM': 2,
          'coatGsm': 0,
          'piecesPerBundle': 1,
        },
        density: 7850,
        inputUnit: 'piece',
        inputValue: 1,
      );
      expect(result.totalKg, closeTo(31.4, 1e-8));
    });

    test('6 m rebar uses circular section and 7850 kg per cubic metre', () {
      final result = ProductConverter.convert(
        productId: 'rebar',
        fields: {
          'diameterMm': 16,
          'pieceLengthM': 6,
          'piecesPerBundle': 1,
        },
        density: 7850,
        inputUnit: 'piece',
        inputValue: 1,
      );
      const expected = math.pi * 16 * 16 / 4 * 6 * 7850 / 1e6;
      expect(result.totalKg, closeTo(expected, 1e-8));
      expect(result.totalKg, closeTo(9.47, 0.02));
    });

    test('length units normalize correctly for mm, cm and m input', () {
      expect(
        ProductConverter.convertLengthUnit(15, fromUnit: 'cm', toUnit: 'mm'),
        150,
      );
      expect(
        ProductConverter.convertLengthUnit(150, fromUnit: 'cm', toUnit: 'm'),
        closeTo(1.5, 1e-12),
      );
      expect(
        ProductConverter.convertLengthUnit(1500, fromUnit: 'mm', toUnit: 'm'),
        closeTo(1.5, 1e-12),
      );
    });

    test('15 cm M16 coarse cut-thread estimates about 67 grams removed', () {
      final lossKg = ProductConverter.metricThreadRemovalKg(
        nominalDiameterMm: 16,
        threadLengthMm: 150,
      );
      expect(lossKg * 1000, closeTo(67.05, 0.02));
      expect(
        ProductConverter.metricThreadRemovalKg(
          nominalDiameterMm: 16,
          threadLengthMm: 0,
        ),
        0,
      );
      expect(
        () => ProductConverter.metricThreadRemovalKg(
          nominalDiameterMm: 16,
          threadLengthMm: -1,
        ),
        throwsFormatException,
      );
    });

    test(
        'beam preset mirrors Excel IPE theory and separates sampled market data',
        () {
      final group = quickCalculatorPresetGroups['beam']!;
      final standard = group.lightItems.firstWhere((p) => p.id == '14');
      final lighter = group.heavyItems.firstWhere((p) => p.id == '14');
      final standardResult = ProductConverter.convert(
        productId: 'beam',
        fields: {'kgPerMetre': 1, 'pieceLengthM': 12, 'piecesPerBundle': 1},
        density: 7850,
        inputUnit: 'piece',
        inputValue: 1,
        overrideKgPerMetre: standard.kgPerMetre,
      );
      final lighterResult = ProductConverter.convert(
        productId: 'beam',
        fields: {'kgPerMetre': 1, 'pieceLengthM': 12, 'piecesPerBundle': 1},
        density: 7850,
        inputUnit: 'piece',
        inputValue: 1,
        overrideKgPerMetre: lighter.kgPerMetre,
      );
      expect(standard.kgPerMetre, closeTo(12.9, 1e-12));
      expect(standardResult.totalKg, closeTo(154.8, 1e-8));
      expect(lighterResult.totalKg, closeTo(130, 1e-8));
    });

    test(
        'Excel-derived rebar, angle and stud references match their source rows',
        () {
      final rebar16 = quickCalculatorPresetGroups['rebar']!
          .lightItems
          .firstWhere((p) => p.id == '16');
      expect(rebar16.kgPerMetre, closeTo(1.58, 1e-12));
      expect(rebar16.kgPerPiece, closeTo(18.95, 1e-12));
      expect(quickCalculatorPresetGroups['rebar']!.lightItems, hasLength(14));

      final angle30 = quickCalculatorPresetGroups['angle']!
          .lightItems
          .firstWhere((p) => p.id == '30x30x3');
      expect(angle30.kgPerMetre, closeTo(1.342, 1e-12));
      expect(quickCalculatorPresetGroups['angle']!.lightItems, hasLength(38));

      final stud = quickCalculatorPresetGroups['stud']!
          .lightItems
          .firstWhere((p) => p.id == '19x120');
      expect(stud.kgPerPiece, closeTo(0.3, 1e-12));
      expect(quickCalculatorPresetGroups['stud']!.lightItems, hasLength(11));
    });

    test('angle and channel preset estimates use explicit table kg per metre',
        () {
      final angle3 = quickCalculatorPresetGroups['angle']!
          .lightItems
          .firstWhere((p) => p.id == '30x30x3');
      final angle = ProductConverter.convert(
        productId: 'angle',
        fields: {'pieceLengthM': 6, 'piecesPerBundle': 1},
        density: 7850,
        inputUnit: 'piece',
        inputValue: 25,
        overrideKgPerMetre: angle3.kgPerMetre,
      );
      expect(angle.totalKg, closeTo(25 * 6 * 1.342, 1e-8));
      // Excel's geometric row L30x30x3 is 1.342 kg/m; it does not imply
      // all items called "angle 3" have one universal market weight.
      expect(angle.totalKg, closeTo(201.3, 1e-8));
      expect(angle.totalKg, isNot(180));

      final channel12 = marketPresetGroups['channel']!
          .lightItems
          .firstWhere((p) => p.id == '12');
      final channel = ProductConverter.convert(
        productId: 'channel',
        fields: {'pieceLengthM': 1.53, 'piecesPerBundle': 1},
        density: 7850,
        inputUnit: 'piece',
        inputValue: 1,
        overrideKgPerMetre: channel12.kgPerMetre,
      );
      expect(channel.totalKg, closeTo(125 / 12 * 1.53, 1e-8));
      // This table's light channel is not enough to prove the 14.8 kg example.
      expect(channel.totalKg, isNot(closeTo(14.8, 0.01)));
    });

    test('triangular gusset equals rectangular sheet calculation divided by 2',
        () {
      final sheet = ProductConverter.convert(
        productId: 'cut_plate',
        fields: {
          'thicknessMm': 10,
          'widthMm': 300,
          'lengthMm': 200,
          'piecesPerBundle': 1,
        },
        density: 7850,
        inputUnit: 'piece',
        inputValue: 1,
      );
      final kg = ProductConverter.triangularPlateKg(
        baseMm: 300,
        heightMm: 200,
        thicknessMm: 10,
      );
      expect(sheet.kgPerPiece / 2, closeTo(2.355, 1e-9));
      expect(kg, closeTo(sheet.kgPerPiece / 2, 1e-9));
      expect(
        () => ProductConverter.triangularPlateKg(
            baseMm: 300, heightMm: 0, thicknessMm: 10),
        throwsFormatException,
      );
    });

    test('service costs are counted at the entered manual operation quantity',
        () {
      final conversion = ProductConverter.convert(
        productId: 'rebar',
        fields: {
          'diameterMm': 16,
          'pieceLengthM': 6,
          'piecesPerBundle': 1,
        },
        density: 7850,
        inputUnit: 'piece',
        inputValue: 2,
      );
      final result = ProductConverter.calculateOrderCost(
        conversion: conversion,
        basePriceUnit: 'kg',
        baseUnitPrice: 1000,
        services: const [
          OrderServiceInput(
            name: 'سوراخ‌کاری',
            unit: 'manual',
            manualQuantity: 30,
            unitPrice: 1200,
          ),
        ],
      );
      expect(result.serviceLines.single.effectiveQuantity, 30);
      expect(result.servicesTotal, 36000);
      expect(
          result.grandTotal, closeTo(conversion.totalKg * 1000 + 36000, 1e-8));
    });
  });
}
