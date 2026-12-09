import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:ironpin/domain/product_converter.dart';
import 'package:ironpin/domain/market_tables.dart';

void main() {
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
      final expected = math.pi * 16 * 16 / 4 * 6 * 7850 / 1e6;
      expect(result.totalKg, closeTo(expected, 1e-8));
      expect(result.totalKg, closeTo(9.47, 0.02));
    });

    test('angle and channel preset estimates use explicit table kg per metre', () {
      final angle3 = marketPresetGroups['angle']!.lightItems
          .firstWhere((p) => p.id == '3');
      final angle = ProductConverter.convert(
        productId: 'angle',
        fields: {'pieceLengthM': 6, 'piecesPerBundle': 1},
        density: 7850,
        inputUnit: 'piece',
        inputValue: 25,
        overrideKgPerMetre: angle3.kgPerMetre,
      );
      expect(angle.totalKg, closeTo(210, 1e-8));
      // The user's 25-piece / 180 kg example is not the same as this catalog row;
      // do not silently use it as a universal calibration.
      expect(angle.totalKg, isNot(180));

      final channel12 = marketPresetGroups['channel']!.lightItems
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

    test('triangular gusset uses half-area volume and rejects bad dimensions', () {
      final kg = ProductConverter.triangularPlateKg(
        baseMm: 300,
        heightMm: 200,
        thicknessMm: 10,
      );
      expect(kg, closeTo(2.355, 1e-9));
      expect(
        () => ProductConverter.triangularPlateKg(
            baseMm: 300, heightMm: 0, thicknessMm: 10),
        throwsFormatException,
      );
    });

    test('service costs are counted at the entered manual operation quantity', () {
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
      expect(result.grandTotal,
          closeTo(conversion.totalKg * 1000 + 36000, 1e-8));
    });
  });
}
