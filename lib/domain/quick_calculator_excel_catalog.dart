/// One source row from the uploaded Iranian steel-weight workbook.
class QuickCalculatorExcelPreset {
  final String id;
  final String label;
  final Map<String, double> fieldValues;
  final double? kgPerMetre;
  final double? kgPerPiece;
  final double? defaultPieceLengthM;
  final double? areaPerPieceM2;
  final String sourceNote;

  /// Workbook manufacturer for rows in the market-sample sheet, if present.
  String? get manufacturer {
    final parts = label.split(' | ');
    return parts.length > 2 && parts.first.trim() == 'نمونه بازار'
        ? parts[1].trim()
        : null;
  }

  const QuickCalculatorExcelPreset({
    required this.id,
    required this.label,
    this.fieldValues = const {},
    this.kgPerMetre,
    this.kgPerPiece,
    this.defaultPieceLengthM,
    this.areaPerPieceM2,
    this.sourceNote = '',
  });
}

/// All numeric rows from the workbook's product sheets and its 126 market
/// examples, normalized to calculator inputs/weights. 886 source records.
const quickCalculatorExcelPresets = <String, List<QuickCalculatorExcelPreset>>{
  "plate": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "plate:0.4:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۴mm، ۱۰۰۰×۲۰۰۰mm | ۶٫۲۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.4,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 3.14,
        kgPerPiece: 6.28,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 5؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.4:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۴mm، ۱۲۵۰×۲۵۰۰mm | ۹٫۸۱kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.4,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 3.924,
        kgPerPiece: 9.81,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 6؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.4:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۴mm، ۱۵۰۰×۶۰۰۰mm | ۲۸٫۲۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.4,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 4.71,
        kgPerPiece: 28.26,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 7؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.4:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۴mm، ۲۰۰۰×۶۰۰۰mm | ۳۷٫۶۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.4,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 6.28,
        kgPerPiece: 37.68,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 8؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.5:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۵mm، ۱۰۰۰×۲۰۰۰mm | ۷٫۸۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.5,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 3.925,
        kgPerPiece: 7.85,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 9؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.5:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۵mm، ۱۲۵۰×۲۵۰۰mm | ۱۲٫۲۷kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.5,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 4.908,
        kgPerPiece: 12.27,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 10؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.5:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۵mm، ۱۵۰۰×۶۰۰۰mm | ۳۵٫۳۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.5,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 5.88666666667,
        kgPerPiece: 35.32,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 11؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.5:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۵mm، ۲۰۰۰×۶۰۰۰mm | ۴۷٫۱kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.5,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 7.85,
        kgPerPiece: 47.1,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 12؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.6:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۶mm، ۱۰۰۰×۲۰۰۰mm | ۹٫۴۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.6,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 4.71,
        kgPerPiece: 9.42,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 13؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.6:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۶mm، ۱۲۵۰×۲۵۰۰mm | ۱۴٫۷۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.6,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 5.888,
        kgPerPiece: 14.72,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 14؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.6:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۶mm، ۱۵۰۰×۶۰۰۰mm | ۴۲٫۳۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.6,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 7.065,
        kgPerPiece: 42.39,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 15؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.6:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۶mm، ۲۰۰۰×۶۰۰۰mm | ۵۶٫۵۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.6,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 9.42,
        kgPerPiece: 56.52,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 16؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.7:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۷mm، ۱۰۰۰×۲۰۰۰mm | ۱۰٫۹۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.7,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 5.495,
        kgPerPiece: 10.99,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 17؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.7:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۷mm، ۱۲۵۰×۲۵۰۰mm | ۱۷٫۱۷kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.7,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 6.868,
        kgPerPiece: 17.17,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 18؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.7:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۷mm، ۱۵۰۰×۶۰۰۰mm | ۴۹٫۴۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.7,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 8.24166666667,
        kgPerPiece: 49.45,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 19؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.7:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۷mm، ۲۰۰۰×۶۰۰۰mm | ۶۵٫۹۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.7,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 10.99,
        kgPerPiece: 65.94,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 20؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.8:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۸mm، ۱۰۰۰×۲۰۰۰mm | ۱۲٫۵۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.8,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 6.28,
        kgPerPiece: 12.56,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 21؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.8:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۸mm، ۱۲۵۰×۲۵۰۰mm | ۱۹٫۶۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.8,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 7.848,
        kgPerPiece: 19.62,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 22؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.8:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۸mm، ۱۵۰۰×۶۰۰۰mm | ۵۶٫۵۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.8,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 9.42,
        kgPerPiece: 56.52,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 23؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.8:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۸mm، ۲۰۰۰×۶۰۰۰mm | ۷۵٫۳۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.8,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 12.56,
        kgPerPiece: 75.36,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 24؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.9:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۹mm، ۱۰۰۰×۲۰۰۰mm | ۱۴٫۱۳kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.9,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 7.065,
        kgPerPiece: 14.13,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 25؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.9:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۹mm، ۱۲۵۰×۲۵۰۰mm | ۲۲٫۰۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.9,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 8.832,
        kgPerPiece: 22.08,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 26؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.9:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۹mm، ۱۵۰۰×۶۰۰۰mm | ۶۳٫۵۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.9,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 10.5983333333,
        kgPerPiece: 63.59,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 27؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:0.9:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۰٫۹mm، ۲۰۰۰×۶۰۰۰mm | ۸۴٫۷۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 0.9,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 14.13,
        kgPerPiece: 84.78,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 28؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱mm، ۱۰۰۰×۲۰۰۰mm | ۱۵٫۷kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 7.85,
        kgPerPiece: 15.7,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 29؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱mm، ۱۲۵۰×۲۵۰۰mm | ۲۴٫۵۳kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 9.812,
        kgPerPiece: 24.53,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 30؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱mm، ۱۵۰۰×۶۰۰۰mm | ۷۰٫۶۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 11.775,
        kgPerPiece: 70.65,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 31؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱mm، ۲۰۰۰×۶۰۰۰mm | ۹۴٫۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 15.7,
        kgPerPiece: 94.2,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 32؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.2:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۲mm، ۱۰۰۰×۲۰۰۰mm | ۱۸٫۸۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.2,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 9.42,
        kgPerPiece: 18.84,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 33؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.2:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۲mm، ۱۲۵۰×۲۵۰۰mm | ۲۹٫۴۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.2,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 11.776,
        kgPerPiece: 29.44,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 34؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.2:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۲mm، ۱۵۰۰×۶۰۰۰mm | ۸۴٫۷۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.2,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 14.13,
        kgPerPiece: 84.78,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 35؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.2:2:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۲mm، ۲۰۰۰×۶۰۰۰mm | ۱۱۳٫۰۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.2,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 18.84,
        kgPerPiece: 113.04,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 36؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.25:1:2",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۲۵mm، ۱۰۰۰×۲۰۰۰mm | ۱۹٫۶۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.25,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 9.81,
        kgPerPiece: 19.62,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 37؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.25:1.25:2.5",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۲۵mm، ۱۲۵۰×۲۵۰۰mm | ۳۰٫۶۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.25,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 12.264,
        kgPerPiece: 30.66,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 38؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.25:1.5:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۲۵mm، ۱۵۰۰×۶۰۰۰mm | ۸۸٫۳۱kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.25,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 14.7183333333,
        kgPerPiece: 88.31,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 39؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.25:2:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۲۵mm، ۲۰۰۰×۶۰۰۰mm | ۱۱۷٫۷۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.25,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 19.625,
        kgPerPiece: 117.75,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 40؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.5:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۵mm، ۱۰۰۰×۲۰۰۰mm | ۲۳٫۵۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.5,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 11.775,
        kgPerPiece: 23.55,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 41؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.5:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۵mm، ۱۲۵۰×۲۵۰۰mm | ۳۶٫۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.5,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 14.72,
        kgPerPiece: 36.8,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 42؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.5:1.5:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۵mm، ۱۵۰۰×۶۰۰۰mm | ۱۰۵٫۹۷kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.5,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 17.6616666667,
        kgPerPiece: 105.97,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 43؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:1.5:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱٫۵mm، ۲۰۰۰×۶۰۰۰mm | ۱۴۱٫۳kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 1.5,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 23.55,
        kgPerPiece: 141.3,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 44؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:2:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲mm، ۱۰۰۰×۲۰۰۰mm | ۳۱٫۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 2.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 15.7,
        kgPerPiece: 31.4,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 45؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:2:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲mm، ۱۲۵۰×۲۵۰۰mm | ۴۹٫۰۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 2.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 19.624,
        kgPerPiece: 49.06,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 46؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:2:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲mm، ۱۵۰۰×۶۰۰۰mm | ۱۴۱٫۳kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 2.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 23.55,
        kgPerPiece: 141.3,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 47؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:2:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲mm، ۲۰۰۰×۶۰۰۰mm | ۱۸۸٫۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 2.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 31.4,
        kgPerPiece: 188.4,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 48؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:2.5:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲٫۵mm، ۱۰۰۰×۲۰۰۰mm | ۳۹٫۲۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 2.5,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 19.625,
        kgPerPiece: 39.25,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 49؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:2.5:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲٫۵mm، ۱۲۵۰×۲۵۰۰mm | ۶۱٫۳۳kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 2.5,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 24.532,
        kgPerPiece: 61.33,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 50؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:2.5:1.5:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۲٫۵mm، ۱۵۰۰×۶۰۰۰mm | ۱۷۶٫۶۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 2.5,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 29.4366666667,
        kgPerPiece: 176.62,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 51؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:2.5:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲٫۵mm، ۲۰۰۰×۶۰۰۰mm | ۲۳۵٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 2.5,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 39.25,
        kgPerPiece: 235.5,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 52؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:3:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳mm، ۱۰۰۰×۲۰۰۰mm | ۴۷٫۱kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 3.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 23.55,
        kgPerPiece: 47.1,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 53؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:3:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳mm، ۱۲۵۰×۲۵۰۰mm | ۷۳٫۵۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 3.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 29.436,
        kgPerPiece: 73.59,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 54؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:3:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳mm، ۱۵۰۰×۶۰۰۰mm | ۲۱۱٫۹۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 3.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 35.325,
        kgPerPiece: 211.95,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 55؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:3:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳mm، ۲۰۰۰×۶۰۰۰mm | ۲۸۲٫۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 3.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 47.1,
        kgPerPiece: 282.6,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 56؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:4:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴mm، ۱۰۰۰×۲۰۰۰mm | ۶۲٫۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 4.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 31.4,
        kgPerPiece: 62.8,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 57؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:4:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴mm، ۱۲۵۰×۲۵۰۰mm | ۹۸٫۱۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 4.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 39.248,
        kgPerPiece: 98.12,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 58؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:4:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴mm، ۱۵۰۰×۶۰۰۰mm | ۲۸۲٫۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 4.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 47.1,
        kgPerPiece: 282.6,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 59؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:4:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴mm، ۲۰۰۰×۶۰۰۰mm | ۳۷۶٫۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 4.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 62.8,
        kgPerPiece: 376.8,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 60؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:4.8:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴٫۸mm، ۱۰۰۰×۲۰۰۰mm | ۷۵٫۳۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 4.8,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 37.68,
        kgPerPiece: 75.36,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 61؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:4.8:1.25:2.5",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۴٫۸mm، ۱۲۵۰×۲۵۰۰mm | ۱۱۷٫۷۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 4.8,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 47.1,
        kgPerPiece: 117.75,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 62؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:4.8:1.5:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۴٫۸mm، ۱۵۰۰×۶۰۰۰mm | ۳۳۹٫۱۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 4.8,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 56.52,
        kgPerPiece: 339.12,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 63؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:4.8:2:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۴٫۸mm، ۲۰۰۰×۶۰۰۰mm | ۴۵۲٫۱۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 4.8,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 75.36,
        kgPerPiece: 452.16,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 64؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:5:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۵mm، ۱۰۰۰×۲۰۰۰mm | ۷۸٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 5.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 39.25,
        kgPerPiece: 78.5,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 65؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:5:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۵mm، ۱۲۵۰×۲۵۰۰mm | ۱۲۲٫۶۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 5.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 49.064,
        kgPerPiece: 122.66,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 66؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:5:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۵mm، ۱۵۰۰×۶۰۰۰mm | ۳۵۳٫۲۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 5.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 58.875,
        kgPerPiece: 353.25,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 67؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:5:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۵mm، ۲۰۰۰×۶۰۰۰mm | ۴۷۱kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 5.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 78.5,
        kgPerPiece: 471.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 68؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:6:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۶mm، ۱۰۰۰×۲۰۰۰mm | ۹۴٫۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 6.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 47.1,
        kgPerPiece: 94.2,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 69؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:6:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۶mm، ۱۲۵۰×۲۵۰۰mm | ۱۴۷٫۱۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 6.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 58.876,
        kgPerPiece: 147.19,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 70؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:6:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۶mm، ۱۵۰۰×۶۰۰۰mm | ۴۲۳٫۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 6.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 70.65,
        kgPerPiece: 423.9,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 71؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:6:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۶mm، ۲۰۰۰×۶۰۰۰mm | ۵۶۵٫۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 6.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 94.2,
        kgPerPiece: 565.2,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 72؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:8:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۸mm، ۱۰۰۰×۲۰۰۰mm | ۱۲۵٫۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 8.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 62.8,
        kgPerPiece: 125.6,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 73؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:8:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۸mm، ۱۲۵۰×۲۵۰۰mm | ۱۹۶٫۲۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 8.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 78.5,
        kgPerPiece: 196.25,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 74؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:8:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۸mm، ۱۵۰۰×۶۰۰۰mm | ۵۶۵٫۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 8.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 94.2,
        kgPerPiece: 565.2,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 75؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:8:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۸mm، ۲۰۰۰×۶۰۰۰mm | ۷۵۳٫۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 8.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 125.6,
        kgPerPiece: 753.6,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 76؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:10:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۰mm، ۱۰۰۰×۲۰۰۰mm | ۱۵۷kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 10.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 78.5,
        kgPerPiece: 157.0,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 77؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:10:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۰mm، ۱۲۵۰×۲۵۰۰mm | ۲۴۵٫۳۱kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 10.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 98.124,
        kgPerPiece: 245.31,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 78؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:10:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۰mm، ۱۵۰۰×۶۰۰۰mm | ۷۰۶٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 10.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 117.75,
        kgPerPiece: 706.5,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 79؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:10:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۰mm، ۲۰۰۰×۶۰۰۰mm | ۹۴۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 10.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 157.0,
        kgPerPiece: 942.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 80؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:12:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۲mm، ۱۰۰۰×۲۰۰۰mm | ۱۸۸٫۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 12.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 94.2,
        kgPerPiece: 188.4,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 81؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:12:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۲mm، ۱۲۵۰×۲۵۰۰mm | ۲۹۴٫۳۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 12.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 117.752,
        kgPerPiece: 294.38,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 82؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:12:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۲mm، ۱۵۰۰×۶۰۰۰mm | ۸۴۷٫۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 12.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 141.3,
        kgPerPiece: 847.8,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 83؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:12:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۲mm، ۲۰۰۰×۶۰۰۰mm | ۱۱۳۰٫۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 12.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 188.4,
        kgPerPiece: 1130.4,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 84؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:15:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۵mm، ۱۰۰۰×۲۰۰۰mm | ۲۳۵٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 15.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 117.75,
        kgPerPiece: 235.5,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 85؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:15:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۵mm، ۱۲۵۰×۲۵۰۰mm | ۳۶۷٫۹۷kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 15.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 147.188,
        kgPerPiece: 367.97,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 86؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:15:1.5:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۱۵mm، ۱۵۰۰×۶۰۰۰mm | ۱۰۵۹٫۷۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 15.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 176.625,
        kgPerPiece: 1059.75,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 87؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:15:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۱۵mm، ۲۰۰۰×۶۰۰۰mm | ۱۴۱۳kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 15.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 235.5,
        kgPerPiece: 1413.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 88؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:20:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲۰mm، ۱۰۰۰×۲۰۰۰mm | ۳۱۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 20.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 157.0,
        kgPerPiece: 314.0,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 89؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:20:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲۰mm، ۱۲۵۰×۲۵۰۰mm | ۴۹۰٫۶۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 20.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 196.248,
        kgPerPiece: 490.62,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 90؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:20:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲۰mm، ۱۵۰۰×۶۰۰۰mm | ۱۴۱۳kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 20.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 235.5,
        kgPerPiece: 1413.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 91؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:20:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲۰mm، ۲۰۰۰×۶۰۰۰mm | ۱۸۸۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 20.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 314.0,
        kgPerPiece: 1884.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 92؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:25:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲۵mm، ۱۰۰۰×۲۰۰۰mm | ۳۹۲٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 25.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 196.25,
        kgPerPiece: 392.5,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 93؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:25:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲۵mm، ۱۲۵۰×۲۵۰۰mm | ۶۱۳٫۲۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 25.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 245.312,
        kgPerPiece: 613.28,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 94؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:25:1.5:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۲۵mm، ۱۵۰۰×۶۰۰۰mm | ۱۷۶۶٫۲۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 25.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 294.375,
        kgPerPiece: 1766.25,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 95؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:25:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۲۵mm، ۲۰۰۰×۶۰۰۰mm | ۲۳۵۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 25.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 392.5,
        kgPerPiece: 2355.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 96؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:30:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳۰mm، ۱۰۰۰×۲۰۰۰mm | ۴۷۱kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 30.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 235.5,
        kgPerPiece: 471.0,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 97؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:30:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳۰mm، ۱۲۵۰×۲۵۰۰mm | ۷۳۵٫۹۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 30.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 294.376,
        kgPerPiece: 735.94,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 98؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:30:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳۰mm، ۱۵۰۰×۶۰۰۰mm | ۲۱۱۹٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 30.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 353.25,
        kgPerPiece: 2119.5,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 99؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:30:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳۰mm، ۲۰۰۰×۶۰۰۰mm | ۲۸۲۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 30.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 471.0,
        kgPerPiece: 2826.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 100؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:35:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳۵mm، ۱۰۰۰×۲۰۰۰mm | ۵۴۹٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 35.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 274.75,
        kgPerPiece: 549.5,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 101؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:35:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳۵mm، ۱۲۵۰×۲۵۰۰mm | ۸۵۸٫۵۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 35.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 343.436,
        kgPerPiece: 858.59,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 102؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:35:1.5:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۳۵mm، ۱۵۰۰×۶۰۰۰mm | ۲۴۷۲٫۷۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 35.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 412.125,
        kgPerPiece: 2472.75,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 103؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:35:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۳۵mm، ۲۰۰۰×۶۰۰۰mm | ۳۲۹۷kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 35.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 549.5,
        kgPerPiece: 3297.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 104؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:40:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴۰mm، ۱۰۰۰×۲۰۰۰mm | ۶۲۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 40.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 314.0,
        kgPerPiece: 628.0,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 105؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:40:1.25:2.5",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴۰mm، ۱۲۵۰×۲۵۰۰mm | ۹۸۱٫۲۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 40.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 392.5,
        kgPerPiece: 981.25,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 106؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:40:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴۰mm، ۱۵۰۰×۶۰۰۰mm | ۲۸۲۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 40.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 471.0,
        kgPerPiece: 2826.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 107؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:40:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴۰mm، ۲۰۰۰×۶۰۰۰mm | ۳۷۶۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 40.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 628.0,
        kgPerPiece: 3768.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 108؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:45:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴۵mm، ۱۰۰۰×۲۰۰۰mm | ۷۰۶٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 45.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 353.25,
        kgPerPiece: 706.5,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 109؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:45:1.25:2.5",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۴۵mm، ۱۲۵۰×۲۵۰۰mm | ۱۱۰۳٫۹۱kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 45.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 441.564,
        kgPerPiece: 1103.91,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 110؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:45:1.5:6",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۴۵mm، ۱۵۰۰×۶۰۰۰mm | ۳۱۷۹٫۲۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 45.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 529.875,
        kgPerPiece: 3179.25,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 111؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:45:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۴۵mm، ۲۰۰۰×۶۰۰۰mm | ۴۲۳۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 45.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 706.5,
        kgPerPiece: 4239.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 112؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:50:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۵۰mm، ۱۰۰۰×۲۰۰۰mm | ۷۸۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 50.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 392.5,
        kgPerPiece: 785.0,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 113؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:50:1.25:2.5",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۵۰mm، ۱۲۵۰×۲۵۰۰mm | ۱۲۲۶٫۵۶kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 50.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 490.624,
        kgPerPiece: 1226.56,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 114؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:50:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۵۰mm، ۱۵۰۰×۶۰۰۰mm | ۳۵۳۲٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 50.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 588.75,
        kgPerPiece: 3532.5,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 115؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:50:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۵۰mm، ۲۰۰۰×۶۰۰۰mm | ۴۷۱۰kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 50.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 785.0,
        kgPerPiece: 4710.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 116؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:60:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۶۰mm، ۱۰۰۰×۲۰۰۰mm | ۹۴۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 60.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 471.0,
        kgPerPiece: 942.0,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 117؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:60:1.25:2.5",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۶۰mm، ۱۲۵۰×۲۵۰۰mm | ۱۴۷۱٫۸۸kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 60.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 588.752,
        kgPerPiece: 1471.88,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 118؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:60:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۶۰mm، ۱۵۰۰×۶۰۰۰mm | ۴۲۳۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 60.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 706.5,
        kgPerPiece: 4239.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 119؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:60:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۶۰mm، ۲۰۰۰×۶۰۰۰mm | ۵۶۵۲kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 60.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 942.0,
        kgPerPiece: 5652.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 120؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:70:1:2",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۷۰mm، ۱۰۰۰×۲۰۰۰mm | ۱۰۹۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 70.0,
          "widthMm": 1000.0,
          "pieceLengthM": 2.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 549.5,
        kgPerPiece: 1099.0,
        defaultPieceLengthM: 2.0,
        areaPerPieceM2: 2.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 121؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:70:1.25:2.5",
        label:
            "سیاه/روغنی/گالوانیزه* — ضخامت ۷۰mm، ۱۲۵۰×۲۵۰۰mm | ۱۷۱۷٫۱۹kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 70.0,
          "widthMm": 1250.0,
          "pieceLengthM": 2.5,
          "coatGsm": 0.0
        },
        kgPerMetre: 686.876,
        kgPerPiece: 1717.19,
        defaultPieceLengthM: 2.5,
        areaPerPieceM2: 3.125,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 122؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:70:1.5:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۷۰mm، ۱۵۰۰×۶۰۰۰mm | ۴۹۴۵٫۵kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 70.0,
          "widthMm": 1500.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 824.25,
        kgPerPiece: 4945.5,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 9.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 123؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "plate:70:2:6",
        label: "سیاه/روغنی/گالوانیزه* — ضخامت ۷۰mm، ۲۰۰۰×۶۰۰۰mm | ۶۵۹۴kg/برگ",
        fieldValues: <String, double>{
          "thicknessMm": 70.0,
          "widthMm": 2000.0,
          "pieceLengthM": 6.0,
          "coatGsm": 0.0
        },
        kgPerMetre: 1099.0,
        kgPerPiece: 6594.0,
        defaultPieceLengthM: 6.0,
        areaPerPieceM2: 12.0,
        sourceNote:
            "منبع: شیت «ورق»، ردیف 124؛ S03,S16 | *پوشش و آج/تلرانس لحاظ نشده"),
  ],
  "rebar": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "rebar:A1:6",
        label: "A1 ساده — قطر ۶ mm | ۶m: ۱٫۳۳kg، ۱۲m: ۲٫۶۷kg",
        fieldValues: <String, double>{"diameterMm": 6.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.222,
        kgPerPiece: 2.67,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 5؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:8",
        label: "A1 ساده — قطر ۸ mm | ۶m: ۲٫۳۷kg، ۱۲m: ۴٫۷۴kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.395,
        kgPerPiece: 4.74,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 6؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:10",
        label: "A1 ساده — قطر ۱۰ mm | ۶m: ۳٫۷kg، ۱۲m: ۷٫۴kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.617,
        kgPerPiece: 7.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 7؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:12",
        label: "A1 ساده — قطر ۱۲ mm | ۶m: ۵٫۳۳kg، ۱۲m: ۱۰٫۶۶kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.888,
        kgPerPiece: 10.66,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 8؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:14",
        label: "A1 ساده — قطر ۱۴ mm | ۶m: ۷٫۲۶kg، ۱۲m: ۱۴٫۵۱kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.209,
        kgPerPiece: 14.51,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 9؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:16",
        label: "A1 ساده — قطر ۱۶ mm | ۶m: ۹٫۴۸kg، ۱۲m: ۱۸٫۹۵kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.58,
        kgPerPiece: 18.95,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 10؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:18",
        label: "A1 ساده — قطر ۱۸ mm | ۶m: ۱۱٫۹۹kg، ۱۲m: ۲۳٫۹۹kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.999,
        kgPerPiece: 23.99,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 11؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:20",
        label: "A1 ساده — قطر ۲۰ mm | ۶m: ۱۴٫۸۱kg، ۱۲m: ۲۹٫۶۲kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.468,
        kgPerPiece: 29.62,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 12؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:22",
        label: "A1 ساده — قطر ۲۲ mm | ۶m: ۱۷٫۹۲kg، ۱۲m: ۳۵٫۸۴kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.986,
        kgPerPiece: 35.84,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 13؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:25",
        label: "A1 ساده — قطر ۲۵ mm | ۶m: ۲۳٫۱۴kg، ۱۲m: ۴۶٫۲۸kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.856,
        kgPerPiece: 46.28,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 14؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:28",
        label: "A1 ساده — قطر ۲۸ mm | ۶m: ۲۹٫۰۲kg، ۱۲m: ۵۸٫۰۵kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.837,
        kgPerPiece: 58.05,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 15؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:32",
        label: "A1 ساده — قطر ۳۲ mm | ۶m: ۳۷٫۹۱kg، ۱۲m: ۷۵٫۸۲kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.318,
        kgPerPiece: 75.82,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 16؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:36",
        label: "A1 ساده — قطر ۳۶ mm | ۶m: ۴۷٫۹۸kg، ۱۲m: ۹۵٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 36.0, "pieceLengthM": 12.0},
        kgPerMetre: 7.996,
        kgPerPiece: 95.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 17؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A1:40",
        label: "A1 ساده — قطر ۴۰ mm | ۶m: ۵۹٫۲۳kg، ۱۲m: ۱۱۸٫۴۶kg",
        fieldValues: <String, double>{"diameterMm": 40.0, "pieceLengthM": 12.0},
        kgPerMetre: 9.872,
        kgPerPiece: 118.46,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 18؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:6",
        label: "A2 آجدار — قطر ۶ mm | ۶m: ۱٫۳۳kg، ۱۲m: ۲٫۶۷kg",
        fieldValues: <String, double>{"diameterMm": 6.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.222,
        kgPerPiece: 2.67,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 19؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:8",
        label: "A2 آجدار — قطر ۸ mm | ۶m: ۲٫۳۷kg، ۱۲m: ۴٫۷۴kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.395,
        kgPerPiece: 4.74,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 20؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:10",
        label: "A2 آجدار — قطر ۱۰ mm | ۶m: ۳٫۷kg، ۱۲m: ۷٫۴kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.617,
        kgPerPiece: 7.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 21؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:12",
        label: "A2 آجدار — قطر ۱۲ mm | ۶m: ۵٫۳۳kg، ۱۲m: ۱۰٫۶۶kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.888,
        kgPerPiece: 10.66,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 22؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:14",
        label: "A2 آجدار — قطر ۱۴ mm | ۶m: ۷٫۲۶kg، ۱۲m: ۱۴٫۵۱kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.209,
        kgPerPiece: 14.51,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 23؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:16",
        label: "A2 آجدار — قطر ۱۶ mm | ۶m: ۹٫۴۸kg، ۱۲m: ۱۸٫۹۵kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.58,
        kgPerPiece: 18.95,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 24؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:18",
        label: "A2 آجدار — قطر ۱۸ mm | ۶m: ۱۱٫۹۹kg، ۱۲m: ۲۳٫۹۹kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.999,
        kgPerPiece: 23.99,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 25؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:20",
        label: "A2 آجدار — قطر ۲۰ mm | ۶m: ۱۴٫۸۱kg، ۱۲m: ۲۹٫۶۲kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.468,
        kgPerPiece: 29.62,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 26؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:22",
        label: "A2 آجدار — قطر ۲۲ mm | ۶m: ۱۷٫۹۲kg، ۱۲m: ۳۵٫۸۴kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.986,
        kgPerPiece: 35.84,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 27؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:25",
        label: "A2 آجدار — قطر ۲۵ mm | ۶m: ۲۳٫۱۴kg، ۱۲m: ۴۶٫۲۸kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.856,
        kgPerPiece: 46.28,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 28؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:28",
        label: "A2 آجدار — قطر ۲۸ mm | ۶m: ۲۹٫۰۲kg، ۱۲m: ۵۸٫۰۵kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.837,
        kgPerPiece: 58.05,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 29؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:32",
        label: "A2 آجدار — قطر ۳۲ mm | ۶m: ۳۷٫۹۱kg، ۱۲m: ۷۵٫۸۲kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.318,
        kgPerPiece: 75.82,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 30؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:36",
        label: "A2 آجدار — قطر ۳۶ mm | ۶m: ۴۷٫۹۸kg، ۱۲m: ۹۵٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 36.0, "pieceLengthM": 12.0},
        kgPerMetre: 7.996,
        kgPerPiece: 95.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 31؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A2:40",
        label: "A2 آجدار — قطر ۴۰ mm | ۶m: ۵۹٫۲۳kg، ۱۲m: ۱۱۸٫۴۶kg",
        fieldValues: <String, double>{"diameterMm": 40.0, "pieceLengthM": 12.0},
        kgPerMetre: 9.872,
        kgPerPiece: 118.46,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 32؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:6",
        label: "A3 آجدار — قطر ۶ mm | ۶m: ۱٫۳۳kg، ۱۲m: ۲٫۶۷kg",
        fieldValues: <String, double>{"diameterMm": 6.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.222,
        kgPerPiece: 2.67,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 33؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:8",
        label: "A3 آجدار — قطر ۸ mm | ۶m: ۲٫۳۷kg، ۱۲m: ۴٫۷۴kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.395,
        kgPerPiece: 4.74,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 34؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:10",
        label: "A3 آجدار — قطر ۱۰ mm | ۶m: ۳٫۷kg، ۱۲m: ۷٫۴kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.617,
        kgPerPiece: 7.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 35؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:12",
        label: "A3 آجدار — قطر ۱۲ mm | ۶m: ۵٫۳۳kg، ۱۲m: ۱۰٫۶۶kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.888,
        kgPerPiece: 10.66,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 36؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:14",
        label: "A3 آجدار — قطر ۱۴ mm | ۶m: ۷٫۲۶kg، ۱۲m: ۱۴٫۵۱kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.209,
        kgPerPiece: 14.51,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 37؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:16",
        label: "A3 آجدار — قطر ۱۶ mm | ۶m: ۹٫۴۸kg، ۱۲m: ۱۸٫۹۵kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.58,
        kgPerPiece: 18.95,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 38؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:18",
        label: "A3 آجدار — قطر ۱۸ mm | ۶m: ۱۱٫۹۹kg، ۱۲m: ۲۳٫۹۹kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.999,
        kgPerPiece: 23.99,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 39؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:20",
        label: "A3 آجدار — قطر ۲۰ mm | ۶m: ۱۴٫۸۱kg، ۱۲m: ۲۹٫۶۲kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.468,
        kgPerPiece: 29.62,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 40؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:22",
        label: "A3 آجدار — قطر ۲۲ mm | ۶m: ۱۷٫۹۲kg، ۱۲m: ۳۵٫۸۴kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.986,
        kgPerPiece: 35.84,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 41؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:25",
        label: "A3 آجدار — قطر ۲۵ mm | ۶m: ۲۳٫۱۴kg، ۱۲m: ۴۶٫۲۸kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.856,
        kgPerPiece: 46.28,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 42؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:28",
        label: "A3 آجدار — قطر ۲۸ mm | ۶m: ۲۹٫۰۲kg، ۱۲m: ۵۸٫۰۵kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.837,
        kgPerPiece: 58.05,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 43؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:32",
        label: "A3 آجدار — قطر ۳۲ mm | ۶m: ۳۷٫۹۱kg، ۱۲m: ۷۵٫۸۲kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.318,
        kgPerPiece: 75.82,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 44؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:36",
        label: "A3 آجدار — قطر ۳۶ mm | ۶m: ۴۷٫۹۸kg، ۱۲m: ۹۵٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 36.0, "pieceLengthM": 12.0},
        kgPerMetre: 7.996,
        kgPerPiece: 95.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 45؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A3:40",
        label: "A3 آجدار — قطر ۴۰ mm | ۶m: ۵۹٫۲۳kg، ۱۲m: ۱۱۸٫۴۶kg",
        fieldValues: <String, double>{"diameterMm": 40.0, "pieceLengthM": 12.0},
        kgPerMetre: 9.872,
        kgPerPiece: 118.46,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 46؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:6",
        label: "A4 آجدار — قطر ۶ mm | ۶m: ۱٫۳۳kg، ۱۲m: ۲٫۶۷kg",
        fieldValues: <String, double>{"diameterMm": 6.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.222,
        kgPerPiece: 2.67,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 47؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:8",
        label: "A4 آجدار — قطر ۸ mm | ۶m: ۲٫۳۷kg، ۱۲m: ۴٫۷۴kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.395,
        kgPerPiece: 4.74,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 48؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:10",
        label: "A4 آجدار — قطر ۱۰ mm | ۶m: ۳٫۷kg، ۱۲m: ۷٫۴kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.617,
        kgPerPiece: 7.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 49؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:12",
        label: "A4 آجدار — قطر ۱۲ mm | ۶m: ۵٫۳۳kg، ۱۲m: ۱۰٫۶۶kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.888,
        kgPerPiece: 10.66,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 50؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:14",
        label: "A4 آجدار — قطر ۱۴ mm | ۶m: ۷٫۲۶kg، ۱۲m: ۱۴٫۵۱kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.209,
        kgPerPiece: 14.51,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 51؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:16",
        label: "A4 آجدار — قطر ۱۶ mm | ۶m: ۹٫۴۸kg، ۱۲m: ۱۸٫۹۵kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.58,
        kgPerPiece: 18.95,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 52؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:18",
        label: "A4 آجدار — قطر ۱۸ mm | ۶m: ۱۱٫۹۹kg، ۱۲m: ۲۳٫۹۹kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.999,
        kgPerPiece: 23.99,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 53؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:20",
        label: "A4 آجدار — قطر ۲۰ mm | ۶m: ۱۴٫۸۱kg، ۱۲m: ۲۹٫۶۲kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.468,
        kgPerPiece: 29.62,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 54؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:22",
        label: "A4 آجدار — قطر ۲۲ mm | ۶m: ۱۷٫۹۲kg، ۱۲m: ۳۵٫۸۴kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.986,
        kgPerPiece: 35.84,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 55؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:25",
        label: "A4 آجدار — قطر ۲۵ mm | ۶m: ۲۳٫۱۴kg، ۱۲m: ۴۶٫۲۸kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.856,
        kgPerPiece: 46.28,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 56؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:28",
        label: "A4 آجدار — قطر ۲۸ mm | ۶m: ۲۹٫۰۲kg، ۱۲m: ۵۸٫۰۵kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.837,
        kgPerPiece: 58.05,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 57؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:32",
        label: "A4 آجدار — قطر ۳۲ mm | ۶m: ۳۷٫۹۱kg، ۱۲m: ۷۵٫۸۲kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.318,
        kgPerPiece: 75.82,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 58؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:36",
        label: "A4 آجدار — قطر ۳۶ mm | ۶m: ۴۷٫۹۸kg، ۱۲m: ۹۵٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 36.0, "pieceLengthM": 12.0},
        kgPerMetre: 7.996,
        kgPerPiece: 95.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 59؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "rebar:A4:40",
        label: "A4 آجدار — قطر ۴۰ mm | ۶m: ۵۹٫۲۳kg، ۱۲m: ۱۱۸٫۴۶kg",
        fieldValues: <String, double>{"diameterMm": 40.0, "pieceLengthM": 12.0},
        kgPerMetre: 9.872,
        kgPerPiece: 118.46,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «میلگرد»، ردیف 60؛ S02 | وزن واقعی تابع کارخانه/طول/تلرانس؛ بررسی گواهی و باسکول"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:5",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۱۲mm، شاخه ۱۲m: ۱۰٫۶۶kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.888333333333,
        kgPerPiece: 10.66,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 5؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:6",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۴٫۵۲kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.21,
        kgPerPiece: 14.52,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 6؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:7",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۸٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.58,
        kgPerPiece: 18.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 7؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:8",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۴kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.0,
        kgPerPiece: 24.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 8؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:9",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۲۰mm، شاخه ۱۲m: ۲۹٫۶۴kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.47,
        kgPerPiece: 29.64,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 9؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:10",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۵٫۷۶kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.98,
        kgPerPiece: 35.76,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 10؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:11",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۶٫۲kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.85,
        kgPerPiece: 46.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 11؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:12",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۲۸mm، شاخه ۱۲m: ۵۷٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.83,
        kgPerPiece: 57.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 12؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:13",
        label: "نمونه بازار | ذوب‌آهن اصفهان | میلگرد Ø۳۲mm، شاخه ۱۲m: ۷۵٫۷۲kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.31,
        kgPerPiece: 75.72,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 13؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:14",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۱۰mm، شاخه ۱۲m: ۶٫۵kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.541666666667,
        kgPerPiece: 6.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 14؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:15",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۱۲mm، شاخه ۱۲m: ۱۰٫۶۶kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.888333333333,
        kgPerPiece: 10.66,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 15؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:16",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۴٫۵۲kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.21,
        kgPerPiece: 14.52,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 16؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:17",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۸٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.58,
        kgPerPiece: 18.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 17؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:18",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۳٫۴kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.95,
        kgPerPiece: 23.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 18؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:19",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۲۰mm، شاخه ۱۲m: ۲۸٫۹۲kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.41,
        kgPerPiece: 28.92,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 19؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:20",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۵٫۷۶kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.98,
        kgPerPiece: 35.76,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 20؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:21",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۶٫۵kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.875,
        kgPerPiece: 46.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 21؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:22",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۲۸mm، شاخه ۱۲m: ۵۷٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.83,
        kgPerPiece: 57.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 22؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:23",
        label: "نمونه بازار | هیربد زرندیه | میلگرد Ø۳۲mm، شاخه ۱۲m: ۷۵kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.25,
        kgPerPiece: 75.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 23؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:24",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۸mm، شاخه ۱۲m: ۴٫۷kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.391666666667,
        kgPerPiece: 4.7,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 24؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:25",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۱۰mm، شاخه ۱۲m: ۷٫۵kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.625,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 25؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:26",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۱۲mm، شاخه ۱۲m: ۱۱kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.916666666667,
        kgPerPiece: 11.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 26؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:27",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۴٫۸kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.23333333333,
        kgPerPiece: 14.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 27؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:28",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۹٫۲kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.6,
        kgPerPiece: 19.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 28؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:29",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۴٫۶kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.05,
        kgPerPiece: 24.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 29؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:30",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۲۰mm، شاخه ۱۲m: ۳۰kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.5,
        kgPerPiece: 30.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 30؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:31",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۶kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.0,
        kgPerPiece: 36.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 31؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:32",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۶٫۴kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.86666666667,
        kgPerPiece: 46.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 32؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:33",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۲۸mm، شاخه ۱۲m: ۵۸٫۵kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.875,
        kgPerPiece: 58.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 33؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:34",
        label: "نمونه بازار | کویر کاشان | میلگرد Ø۳۲mm، شاخه ۱۲m: ۷۶kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.33333333333,
        kgPerPiece: 76.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 34؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:35",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۸mm، شاخه ۱۲m: ۴٫۴kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.366666666667,
        kgPerPiece: 4.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 35؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:36",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۱۰mm، شاخه ۱۲m: ۷kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.583333333333,
        kgPerPiece: 7.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 36؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:37",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۱۲mm، شاخه ۱۲m: ۱۰٫۲kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.85,
        kgPerPiece: 10.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 37؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:38",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۳٫۹kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.15833333333,
        kgPerPiece: 13.9,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 38؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:39",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۸٫۳kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.525,
        kgPerPiece: 18.3,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 39؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:40",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۳٫۲kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.93333333333,
        kgPerPiece: 23.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 40؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:41",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۲۰mm، شاخه ۱۲m: ۲۸٫۶kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.38333333333,
        kgPerPiece: 28.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 41؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:42",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۴٫۵kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.875,
        kgPerPiece: 34.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 42؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:43",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۵kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.75,
        kgPerPiece: 45.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 43؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:44",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۲۸mm، شاخه ۱۲m: ۵۷kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.75,
        kgPerPiece: 57.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 44؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:45",
        label: "نمونه بازار | شاهین بناب | میلگرد Ø۳۲mm، شاخه ۱۲m: ۷۴kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.16666666667,
        kgPerPiece: 74.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 45؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:46",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۸mm، شاخه ۱۲m: ۴٫۲kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.35,
        kgPerPiece: 4.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 46؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:47",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۱۰mm، شاخه ۱۲m: ۶٫۲kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.516666666667,
        kgPerPiece: 6.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 47؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:48",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۱۲mm، شاخه ۱۲m: ۱۰٫۲kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.85,
        kgPerPiece: 10.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 48؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:49",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۳٫۶kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.13333333333,
        kgPerPiece: 13.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 49؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:50",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۸kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.5,
        kgPerPiece: 18.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 50؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:51",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۲٫۸kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.9,
        kgPerPiece: 22.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 51؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:52",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۲۰mm، شاخه ۱۲m: ۲۸kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.33333333333,
        kgPerPiece: 28.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 52؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:53",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۴kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.83333333333,
        kgPerPiece: 34.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 53؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:54",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۶٫۲kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.85,
        kgPerPiece: 46.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 54؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:55",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۲۸mm، شاخه ۱۲m: ۵۷٫۹۶kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.83,
        kgPerPiece: 57.96,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 55؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:56",
        label: "نمونه بازار | ظفر بناب | میلگرد Ø۳۲mm، شاخه ۱۲m: ۷۵٫۷۲kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.31,
        kgPerPiece: 75.72,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 56؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:57",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۸mm، شاخه ۱۲m: ۴٫۴kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.366666666667,
        kgPerPiece: 4.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 57؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:58",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۱۰mm، شاخه ۱۲m: ۷kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.583333333333,
        kgPerPiece: 7.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 58؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:59",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۱۲mm، شاخه ۱۲m: ۱۰٫۱۳kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.844166666667,
        kgPerPiece: 10.13,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 59؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:60",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۳٫۹kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.15833333333,
        kgPerPiece: 13.9,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 60؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:61",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۸٫۱۳kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.51083333333,
        kgPerPiece: 18.13,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 61؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:62",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۳kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.91666666667,
        kgPerPiece: 23.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 62؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:63",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۲۰mm، شاخه ۱۲m: ۲۸٫۳kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.35833333333,
        kgPerPiece: 28.3,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 63؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:64",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۴٫۲kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.85,
        kgPerPiece: 34.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 64؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:65",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۴٫۶kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.71666666667,
        kgPerPiece: 44.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 65؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:66",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۲۸mm، شاخه ۱۲m: ۵۶kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.66666666667,
        kgPerPiece: 56.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 66؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:67",
        label: "نمونه بازار | آذر فولاد امین | میلگرد Ø۳۲mm، شاخه ۱۲m: ۷۳٫۱kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.09166666667,
        kgPerPiece: 73.1,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 67؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:68",
        label: "نمونه بازار | فولاد میانه | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۴٫۵kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.20833333333,
        kgPerPiece: 14.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 68؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:69",
        label: "نمونه بازار | فولاد میانه | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۹kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.58333333333,
        kgPerPiece: 19.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 69؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:70",
        label: "نمونه بازار | فولاد میانه | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۴kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.0,
        kgPerPiece: 24.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 70؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:71",
        label: "نمونه بازار | فولاد میانه | میلگرد Ø۲۰mm، شاخه ۱۲m: ۲۹٫۵kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.45833333333,
        kgPerPiece: 29.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 71؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:72",
        label: "نمونه بازار | فولاد میانه | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۶kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.0,
        kgPerPiece: 36.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 72؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:73",
        label: "نمونه بازار | فولاد میانه | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۶٫۵kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.875,
        kgPerPiece: 46.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 73؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:74",
        label: "نمونه بازار | راد همدان | میلگرد Ø۸mm، شاخه ۱۲m: ۳٫۸kg",
        fieldValues: <String, double>{"diameterMm": 8.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.316666666667,
        kgPerPiece: 3.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 74؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:75",
        label: "نمونه بازار | راد همدان | میلگرد Ø۱۰mm، شاخه ۱۲m: ۶٫۵kg",
        fieldValues: <String, double>{"diameterMm": 10.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.541666666667,
        kgPerPiece: 6.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 75؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:76",
        label: "نمونه بازار | راد همدان | میلگرد Ø۱۲mm، شاخه ۱۲m: ۱۰kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.833333333333,
        kgPerPiece: 10.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 76؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:77",
        label: "نمونه بازار | راد همدان | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۳٫۸kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.15,
        kgPerPiece: 13.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 77؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:78",
        label: "نمونه بازار | راد همدان | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۸kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.5,
        kgPerPiece: 18.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 78؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:79",
        label: "نمونه بازار | راد همدان | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۲kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.83333333333,
        kgPerPiece: 22.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 79؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:80",
        label: "نمونه بازار | راد همدان | میلگرد Ø۲۰mm، شاخه ۱۲m: ۲۸kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.33333333333,
        kgPerPiece: 28.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 80؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:81",
        label: "نمونه بازار | راد همدان | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۴٫۵kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.875,
        kgPerPiece: 34.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 81؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:82",
        label: "نمونه بازار | راد همدان | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۴٫۵kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.70833333333,
        kgPerPiece: 44.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 82؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:83",
        label: "نمونه بازار | راد همدان | میلگرد Ø۲۸mm، شاخه ۱۲m: ۵۶kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.66666666667,
        kgPerPiece: 56.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 83؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:84",
        label: "نمونه بازار | راد همدان | میلگرد Ø۳۲mm، شاخه ۱۲m: ۷۱kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 5.91666666667,
        kgPerPiece: 71.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 84؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:85",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۱۲mm، شاخه ۱۲m: ۱۰٫۵kg",
        fieldValues: <String, double>{"diameterMm": 12.0, "pieceLengthM": 12.0},
        kgPerMetre: 0.875,
        kgPerPiece: 10.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 85؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:86",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۱۴mm، شاخه ۱۲m: ۱۴٫۵kg",
        fieldValues: <String, double>{"diameterMm": 14.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.20833333333,
        kgPerPiece: 14.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 86؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:87",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۱۶mm، شاخه ۱۲m: ۱۹kg",
        fieldValues: <String, double>{"diameterMm": 16.0, "pieceLengthM": 12.0},
        kgPerMetre: 1.58333333333,
        kgPerPiece: 19.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 87؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:88",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۱۸mm، شاخه ۱۲m: ۲۴kg",
        fieldValues: <String, double>{"diameterMm": 18.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.0,
        kgPerPiece: 24.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 88؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:89",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۲۰mm، شاخه ۱۲m: ۲۹٫۵kg",
        fieldValues: <String, double>{"diameterMm": 20.0, "pieceLengthM": 12.0},
        kgPerMetre: 2.45833333333,
        kgPerPiece: 29.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 89؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:90",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۲۲mm، شاخه ۱۲m: ۳۶kg",
        fieldValues: <String, double>{"diameterMm": 22.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.0,
        kgPerPiece: 36.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 90؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:91",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۲۵mm، شاخه ۱۲m: ۴۶٫۵kg",
        fieldValues: <String, double>{"diameterMm": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 3.875,
        kgPerPiece: 46.5,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 91؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:92",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۲۸mm، شاخه ۱۲m: ۵۸kg",
        fieldValues: <String, double>{"diameterMm": 28.0, "pieceLengthM": 12.0},
        kgPerMetre: 4.83333333333,
        kgPerPiece: 58.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 92؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:rebar:93",
        label: "نمونه بازار | آناهیتا گیلان | میلگرد Ø۳۲mm، شاخه ۱۲m: ۷۵kg",
        fieldValues: <String, double>{"diameterMm": 32.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.25,
        kgPerPiece: 75.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 93؛ S17 | وزن منتشرشده فروشگاهی؛ سایز/گرید/طول و بار واقعی را جداگانه کنترل کنید"),
  ],
  "angle": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "angle:30:30:3",
        label: "بال مساوی — L 30×30×3 | ۶m: ۸٫۰۵kg، ۱٫۳۴۲kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 30.0,
          "leg2Mm": 30.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.342,
        kgPerPiece: 8.05,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 5؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:30:30:4",
        label: "بال مساوی — L 30×30×4 | ۶m: ۱۰٫۵۵kg، ۱٫۷۵۸kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 30.0,
          "leg2Mm": 30.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.758,
        kgPerPiece: 10.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 6؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:35:35:4",
        label: "بال مساوی — L 35×35×4 | ۶m: ۱۲٫۴۳kg، ۲٫۰۷۲kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 35.0,
          "leg2Mm": 35.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.072,
        kgPerPiece: 12.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 7؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:40:40:4",
        label: "بال مساوی — L 40×40×4 | ۶m: ۱۴٫۳۲kg، ۲٫۳۸۶kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 40.0,
          "leg2Mm": 40.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.386,
        kgPerPiece: 14.32,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 8؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:40:40:5",
        label: "بال مساوی — L 40×40×5 | ۶m: ۱۷٫۶۶kg، ۲٫۹۴۴kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 40.0,
          "leg2Mm": 40.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.944,
        kgPerPiece: 17.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 9؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:45:45:4.5",
        label: "بال مساوی — L 45×45×4.5 | ۶m: ۱۸٫۱۲kg، ۳٫۰۲kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 45.0,
          "leg2Mm": 45.0,
          "thicknessMm": 4.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.02,
        kgPerPiece: 18.12,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 10؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:50:50:4",
        label: "بال مساوی — L 50×50×4 | ۶m: ۱۸٫۰۹kg، ۳٫۰۱۴kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 50.0,
          "leg2Mm": 50.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.014,
        kgPerPiece: 18.09,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 11؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:50:50:5",
        label: "بال مساوی — L 50×50×5 | ۶m: ۲۲٫۳۷kg، ۳٫۷۲۹kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 50.0,
          "leg2Mm": 50.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.729,
        kgPerPiece: 22.37,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 12؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:50:50:6",
        label: "بال مساوی — L 50×50×6 | ۶m: ۲۶٫۵۶kg، ۴٫۴۲۷kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 50.0,
          "leg2Mm": 50.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.427,
        kgPerPiece: 26.56,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 13؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:60:60:5",
        label: "بال مساوی — L 60×60×5 | ۶m: ۲۷٫۰۸kg، ۴٫۵۱۴kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 60.0,
          "leg2Mm": 60.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.514,
        kgPerPiece: 27.08,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 14؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:60:60:6",
        label: "بال مساوی — L 60×60×6 | ۶m: ۳۲٫۲۲kg، ۵٫۳۶۹kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 60.0,
          "leg2Mm": 60.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.369,
        kgPerPiece: 32.22,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 15؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:60:60:8",
        label: "بال مساوی — L 60×60×8 | ۶m: ۴۲٫۲kg، ۷٫۰۳۴kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 60.0,
          "leg2Mm": 60.0,
          "thicknessMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.034,
        kgPerPiece: 42.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 16؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:65:65:7",
        label: "بال مساوی — L 65×65×7 | ۶m: ۴۰٫۵۵kg، ۶٫۷۵۹kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 65.0,
          "leg2Mm": 65.0,
          "thicknessMm": 7.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.759,
        kgPerPiece: 40.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 17؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:70:70:6",
        label: "بال مساوی — L 70×70×6 | ۶m: ۳۷٫۸۷kg، ۶٫۳۱۱kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 70.0,
          "leg2Mm": 70.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.311,
        kgPerPiece: 37.87,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 18؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:70:70:7",
        label: "بال مساوی — L 70×70×7 | ۶m: ۴۳٫۸۵kg، ۷٫۳۰۸kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 70.0,
          "leg2Mm": 70.0,
          "thicknessMm": 7.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.308,
        kgPerPiece: 43.85,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 19؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:75:75:6",
        label: "بال مساوی — L 75×75×6 | ۶m: ۴۰٫۶۹kg، ۶٫۷۸۲kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 75.0,
          "leg2Mm": 75.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.782,
        kgPerPiece: 40.69,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 20؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:75:75:8",
        label: "بال مساوی — L 75×75×8 | ۶m: ۵۳٫۵۱kg، ۸٫۹۱۸kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 75.0,
          "leg2Mm": 75.0,
          "thicknessMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.918,
        kgPerPiece: 53.51,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 21؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:80:80:8",
        label: "بال مساوی — L 80×80×8 | ۶m: ۵۷٫۲۷kg، ۹٫۵۴۶kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 80.0,
          "leg2Mm": 80.0,
          "thicknessMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 9.546,
        kgPerPiece: 57.27,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 22؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:80:80:10",
        label: "بال مساوی — L 80×80×10 | ۶m: ۷۰٫۶۵kg، ۱۱٫۷۷۵kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 80.0,
          "leg2Mm": 80.0,
          "thicknessMm": 10.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 11.775,
        kgPerPiece: 70.65,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 23؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:90:90:7",
        label: "بال مساوی — L 90×90×7 | ۶m: ۵۷٫۰۴kg، ۹٫۵۰۶kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 90.0,
          "leg2Mm": 90.0,
          "thicknessMm": 7.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 9.506,
        kgPerPiece: 57.04,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 24؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:90:90:8",
        label: "بال مساوی — L 90×90×8 | ۶m: ۶۴٫۸۱kg، ۱۰٫۸۰۲kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 90.0,
          "leg2Mm": 90.0,
          "thicknessMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.802,
        kgPerPiece: 64.81,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 25؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:90:90:9",
        label: "بال مساوی — L 90×90×9 | ۶m: ۷۲٫۴۹kg، ۱۲٫۰۸۱kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 90.0,
          "leg2Mm": 90.0,
          "thicknessMm": 9.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.081,
        kgPerPiece: 72.49,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 26؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:90:90:10",
        label: "بال مساوی — L 90×90×10 | ۶m: ۸۰٫۰۷kg، ۱۳٫۳۴۵kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 90.0,
          "leg2Mm": 90.0,
          "thicknessMm": 10.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 13.345,
        kgPerPiece: 80.07,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 27؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:100:100:8",
        label: "بال مساوی — L 100×100×8 | ۶m: ۷۲٫۳۵kg، ۱۲٫۰۵۸kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 100.0,
          "leg2Mm": 100.0,
          "thicknessMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.058,
        kgPerPiece: 72.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 28؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:100:100:10",
        label: "بال مساوی — L 100×100×10 | ۶m: ۸۹٫۴۹kg، ۱۴٫۹۱۵kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 100.0,
          "leg2Mm": 100.0,
          "thicknessMm": 10.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 14.915,
        kgPerPiece: 89.49,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 29؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:100:100:12",
        label: "بال مساوی — L 100×100×12 | ۶m: ۱۰۶٫۲۶kg، ۱۷٫۷۱kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 100.0,
          "leg2Mm": 100.0,
          "thicknessMm": 12.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 17.71,
        kgPerPiece: 106.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 30؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:40:30:4",
        label: "بال نامساوی — L 40×30×4 | ۶m: ۱۲٫۴۳kg، ۲٫۰۷۲kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 40.0,
          "leg2Mm": 30.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.072,
        kgPerPiece: 12.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 31؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:40:30:5",
        label: "بال نامساوی — L 40×30×5 | ۶m: ۱۵٫۳۱kg، ۲٫۵۵۱kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 40.0,
          "leg2Mm": 30.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.551,
        kgPerPiece: 15.31,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 32؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:50:30:5",
        label: "بال نامساوی — L 50×30×5 | ۶m: ۱۷٫۶۶kg، ۲٫۹۴۴kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 50.0,
          "leg2Mm": 30.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.944,
        kgPerPiece: 17.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 33؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:60:40:5",
        label: "بال نامساوی — L 60×40×5 | ۶m: ۲۲٫۳۷kg، ۳٫۷۲۹kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 60.0,
          "leg2Mm": 40.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.729,
        kgPerPiece: 22.37,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 34؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:60:40:6",
        label: "بال نامساوی — L 60×40×6 | ۶m: ۲۶٫۵۶kg، ۴٫۴۲۷kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 60.0,
          "leg2Mm": 40.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.427,
        kgPerPiece: 26.56,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 35؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:75:50:5",
        label: "بال نامساوی — L 75×50×5 | ۶m: ۲۸٫۲۶kg، ۴٫۷۱kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 75.0,
          "leg2Mm": 50.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.71,
        kgPerPiece: 28.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 36؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:75:50:6",
        label: "بال نامساوی — L 75×50×6 | ۶m: ۳۳٫۶۳kg، ۵٫۶۰۵kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 75.0,
          "leg2Mm": 50.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.605,
        kgPerPiece: 33.63,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 37؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:75:50:8",
        label: "بال نامساوی — L 75×50×8 | ۶m: ۴۴٫۰۹kg، ۷٫۳۴۸kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 75.0,
          "leg2Mm": 50.0,
          "thicknessMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.348,
        kgPerPiece: 44.09,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 38؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:80:40:6",
        label: "بال نامساوی — L 80×40×6 | ۶m: ۳۲٫۲۲kg، ۵٫۳۶۹kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 80.0,
          "leg2Mm": 40.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.369,
        kgPerPiece: 32.22,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 39؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:80:40:8",
        label: "بال نامساوی — L 80×40×8 | ۶m: ۴۲٫۲kg، ۷٫۰۳۴kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 80.0,
          "leg2Mm": 40.0,
          "thicknessMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.034,
        kgPerPiece: 42.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 40؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:100:75:8",
        label: "بال نامساوی — L 100×75×8 | ۶m: ۶۲٫۹۳kg، ۱۰٫۴۸۸kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 100.0,
          "leg2Mm": 75.0,
          "thicknessMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.488,
        kgPerPiece: 62.93,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 41؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
    QuickCalculatorExcelPreset(
        id: "angle:100:75:10",
        label: "بال نامساوی — L 100×75×10 | ۶m: ۷۷٫۷۱kg، ۱۲٫۹۵۲kg/m",
        fieldValues: <String, double>{
          "leg1Mm": 100.0,
          "leg2Mm": 75.0,
          "thicknessMm": 10.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.952,
        kgPerPiece: 77.71,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نبشی»، ردیف 42؛ S04 | هندسی، بدون شعاع گوشه/تلرانس؛ وزن محصول نوردی را باسکول کنید"),
  ],
  "channel": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "channel:upn:40:6",
        label: "UPN/استاندارد — ارتفاع ۴۰mm، شاخه ۶m | ۲۹٫۲۲kg (۴٫۸۷kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 4.87,
        kgPerPiece: 29.22,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 5؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:40:12",
        label: "UPN/استاندارد — ارتفاع ۴۰mm، شاخه ۱۲m | ۵۸٫۴۴kg (۴٫۸۷kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 4.87,
        kgPerPiece: 58.44,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 6؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:50:6",
        label: "UPN/استاندارد — ارتفاع ۵۰mm، شاخه ۶m | ۳۳٫۵۴kg (۵٫۵۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 5.59,
        kgPerPiece: 33.54,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 7؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:50:12",
        label: "UPN/استاندارد — ارتفاع ۵۰mm، شاخه ۱۲m | ۶۷٫۰۸kg (۵٫۵۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 5.59,
        kgPerPiece: 67.08,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 8؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:65:6",
        label: "UPN/استاندارد — ارتفاع ۶۵mm، شاخه ۶m | ۴۲٫۵۴kg (۷٫۰۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 7.09,
        kgPerPiece: 42.54,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 9؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:65:12",
        label: "UPN/استاندارد — ارتفاع ۶۵mm، شاخه ۱۲m | ۸۵٫۰۸kg (۷٫۰۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 7.09,
        kgPerPiece: 85.08,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 10؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:80:6",
        label: "UPN/استاندارد — ارتفاع ۸۰mm، شاخه ۶m | ۵۱٫۸۴kg (۸٫۶۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 8.64,
        kgPerPiece: 51.84,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 11؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:80:12",
        label: "UPN/استاندارد — ارتفاع ۸۰mm، شاخه ۱۲m | ۱۰۳٫۶۸kg (۸٫۶۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 8.64,
        kgPerPiece: 103.68,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 12؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:100:6",
        label: "UPN/استاندارد — ارتفاع ۱۰۰mm، شاخه ۶m | ۶۳٫۶kg (۱۰٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 10.6,
        kgPerPiece: 63.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 13؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:100:12",
        label: "UPN/استاندارد — ارتفاع ۱۰۰mm، شاخه ۱۲m | ۱۲۷٫۲kg (۱۰٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 10.6,
        kgPerPiece: 127.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 14؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:120:6",
        label: "UPN/استاندارد — ارتفاع ۱۲۰mm، شاخه ۶m | ۸۰٫۴kg (۱۳٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 13.4,
        kgPerPiece: 80.4,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 15؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:120:12",
        label: "UPN/استاندارد — ارتفاع ۱۲۰mm، شاخه ۱۲m | ۱۶۰٫۸kg (۱۳٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 13.4,
        kgPerPiece: 160.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 16؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:140:6",
        label: "UPN/استاندارد — ارتفاع ۱۴۰mm، شاخه ۶m | ۹۶kg (۱۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 16.0,
        kgPerPiece: 96.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 17؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:140:12",
        label: "UPN/استاندارد — ارتفاع ۱۴۰mm، شاخه ۱۲m | ۱۹۲kg (۱۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 16.0,
        kgPerPiece: 192.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 18؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:160:6",
        label: "UPN/استاندارد — ارتفاع ۱۶۰mm، شاخه ۶m | ۱۱۲٫۸kg (۱۸٫۸kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 18.8,
        kgPerPiece: 112.8,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 19؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:160:12",
        label: "UPN/استاندارد — ارتفاع ۱۶۰mm، شاخه ۱۲m | ۲۲۵٫۶kg (۱۸٫۸kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 18.8,
        kgPerPiece: 225.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 20؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:180:6",
        label: "UPN/استاندارد — ارتفاع ۱۸۰mm، شاخه ۶m | ۱۳۲kg (۲۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 22.0,
        kgPerPiece: 132.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 21؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:180:12",
        label: "UPN/استاندارد — ارتفاع ۱۸۰mm، شاخه ۱۲m | ۲۶۴kg (۲۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 22.0,
        kgPerPiece: 264.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 22؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:200:6",
        label: "UPN/استاندارد — ارتفاع ۲۰۰mm، شاخه ۶m | ۱۵۱٫۸kg (۲۵٫۳kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 25.3,
        kgPerPiece: 151.8,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 23؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:200:12",
        label: "UPN/استاندارد — ارتفاع ۲۰۰mm، شاخه ۱۲m | ۳۰۳٫۶kg (۲۵٫۳kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 25.3,
        kgPerPiece: 303.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 24؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:220:6",
        label: "UPN/استاندارد — ارتفاع ۲۲۰mm، شاخه ۶m | ۱۷۶٫۴kg (۲۹٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 29.4,
        kgPerPiece: 176.4,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 25؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:220:12",
        label: "UPN/استاندارد — ارتفاع ۲۲۰mm، شاخه ۱۲m | ۳۵۲٫۸kg (۲۹٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 29.4,
        kgPerPiece: 352.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 26؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:240:6",
        label: "UPN/استاندارد — ارتفاع ۲۴۰mm، شاخه ۶m | ۱۹۹٫۲kg (۳۳٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 33.2,
        kgPerPiece: 199.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 27؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:240:12",
        label: "UPN/استاندارد — ارتفاع ۲۴۰mm، شاخه ۱۲m | ۳۹۸٫۴kg (۳۳٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 33.2,
        kgPerPiece: 398.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 28؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:260:6",
        label: "UPN/استاندارد — ارتفاع ۲۶۰mm، شاخه ۶m | ۲۲۷٫۴kg (۳۷٫۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 37.9,
        kgPerPiece: 227.4,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 29؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:260:12",
        label: "UPN/استاندارد — ارتفاع ۲۶۰mm، شاخه ۱۲m | ۴۵۴٫۸kg (۳۷٫۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 37.9,
        kgPerPiece: 454.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 30؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:280:6",
        label: "UPN/استاندارد — ارتفاع ۲۸۰mm، شاخه ۶m | ۲۵۰٫۸kg (۴۱٫۸kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 41.8,
        kgPerPiece: 250.8,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 31؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:280:12",
        label: "UPN/استاندارد — ارتفاع ۲۸۰mm، شاخه ۱۲m | ۵۰۱٫۶kg (۴۱٫۸kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 41.8,
        kgPerPiece: 501.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 32؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:300:6",
        label: "UPN/استاندارد — ارتفاع ۳۰۰mm، شاخه ۶m | ۲۷۷٫۲kg (۴۶٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 46.2,
        kgPerPiece: 277.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 33؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:300:12",
        label: "UPN/استاندارد — ارتفاع ۳۰۰mm، شاخه ۱۲m | ۵۵۴٫۴kg (۴۶٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 46.2,
        kgPerPiece: 554.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 34؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:320:6",
        label: "UPN/استاندارد — ارتفاع ۳۲۰mm، شاخه ۶m | ۳۵۷kg (۵۹٫۵kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 59.5,
        kgPerPiece: 357.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 35؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:320:12",
        label: "UPN/استاندارد — ارتفاع ۳۲۰mm، شاخه ۱۲m | ۷۱۴kg (۵۹٫۵kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 59.5,
        kgPerPiece: 714.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 36؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:350:6",
        label: "UPN/استاندارد — ارتفاع ۳۵۰mm، شاخه ۶m | ۳۶۳٫۶kg (۶۰٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 60.6,
        kgPerPiece: 363.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 37؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:350:12",
        label: "UPN/استاندارد — ارتفاع ۳۵۰mm، شاخه ۱۲m | ۷۲۷٫۲kg (۶۰٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 60.6,
        kgPerPiece: 727.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 38؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:380:6",
        label: "UPN/استاندارد — ارتفاع ۳۸۰mm، شاخه ۶m | ۳۷۸٫۶kg (۶۳٫۱kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 63.1,
        kgPerPiece: 378.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 39؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:380:12",
        label: "UPN/استاندارد — ارتفاع ۳۸۰mm، شاخه ۱۲m | ۷۵۷٫۲kg (۶۳٫۱kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 63.1,
        kgPerPiece: 757.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 40؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:400:6",
        label: "UPN/استاندارد — ارتفاع ۴۰۰mm، شاخه ۶m | ۴۳۰٫۸kg (۷۱٫۸kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 71.8,
        kgPerPiece: 430.8,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 41؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upn:400:12",
        label: "UPN/استاندارد — ارتفاع ۴۰۰mm، شاخه ۱۲m | ۸۶۱٫۶kg (۷۱٫۸kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 71.8,
        kgPerPiece: 861.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 42؛ S05,S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:80:6",
        label: "UPE/استاندارد — ارتفاع ۸۰mm، شاخه ۶m | ۴۷٫۴kg (۷٫۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 7.9,
        kgPerPiece: 47.4,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 43؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:80:12",
        label: "UPE/استاندارد — ارتفاع ۸۰mm، شاخه ۱۲m | ۹۴٫۸kg (۷٫۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 7.9,
        kgPerPiece: 94.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 44؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:100:6",
        label: "UPE/استاندارد — ارتفاع ۱۰۰mm، شاخه ۶m | ۵۸٫۹۲kg (۹٫۸۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 9.82,
        kgPerPiece: 58.92,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 45؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:100:12",
        label: "UPE/استاندارد — ارتفاع ۱۰۰mm، شاخه ۱۲m | ۱۱۷٫۸۴kg (۹٫۸۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 9.82,
        kgPerPiece: 117.84,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 46؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:120:6",
        label: "UPE/استاندارد — ارتفاع ۱۲۰mm، شاخه ۶m | ۷۲٫۶kg (۱۲٫۱kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 12.1,
        kgPerPiece: 72.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 47؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:120:12",
        label: "UPE/استاندارد — ارتفاع ۱۲۰mm، شاخه ۱۲m | ۱۴۵٫۲kg (۱۲٫۱kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 12.1,
        kgPerPiece: 145.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 48؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:140:6",
        label: "UPE/استاندارد — ارتفاع ۱۴۰mm، شاخه ۶m | ۸۷kg (۱۴٫۵kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 14.5,
        kgPerPiece: 87.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 49؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:140:12",
        label: "UPE/استاندارد — ارتفاع ۱۴۰mm، شاخه ۱۲m | ۱۷۴kg (۱۴٫۵kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 14.5,
        kgPerPiece: 174.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 50؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:160:6",
        label: "UPE/استاندارد — ارتفاع ۱۶۰mm، شاخه ۶m | ۱۰۲kg (۱۷kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 17.0,
        kgPerPiece: 102.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 51؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:160:12",
        label: "UPE/استاندارد — ارتفاع ۱۶۰mm، شاخه ۱۲m | ۲۰۴kg (۱۷kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 17.0,
        kgPerPiece: 204.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 52؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:180:6",
        label: "UPE/استاندارد — ارتفاع ۱۸۰mm، شاخه ۶m | ۱۱۸٫۲kg (۱۹٫۷kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 19.7,
        kgPerPiece: 118.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 53؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:180:12",
        label: "UPE/استاندارد — ارتفاع ۱۸۰mm، شاخه ۱۲m | ۲۳۶٫۴kg (۱۹٫۷kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 19.7,
        kgPerPiece: 236.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 54؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:200:6",
        label: "UPE/استاندارد — ارتفاع ۲۰۰mm، شاخه ۶m | ۱۳۶٫۸kg (۲۲٫۸kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 22.8,
        kgPerPiece: 136.8,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 55؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:200:12",
        label: "UPE/استاندارد — ارتفاع ۲۰۰mm، شاخه ۱۲m | ۲۷۳٫۶kg (۲۲٫۸kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 22.8,
        kgPerPiece: 273.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 56؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:220:6",
        label: "UPE/استاندارد — ارتفاع ۲۲۰mm، شاخه ۶m | ۱۵۹٫۶kg (۲۶٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 26.6,
        kgPerPiece: 159.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 57؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:220:12",
        label: "UPE/استاندارد — ارتفاع ۲۲۰mm، شاخه ۱۲m | ۳۱۹٫۲kg (۲۶٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 26.6,
        kgPerPiece: 319.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 58؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:240:6",
        label: "UPE/استاندارد — ارتفاع ۲۴۰mm، شاخه ۶m | ۱۸۱٫۲kg (۳۰٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 30.2,
        kgPerPiece: 181.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 59؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:240:12",
        label: "UPE/استاندارد — ارتفاع ۲۴۰mm، شاخه ۱۲m | ۳۶۲٫۴kg (۳۰٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 30.2,
        kgPerPiece: 362.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 60؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:270:6",
        label: "UPE/استاندارد — ارتفاع ۲۷۰mm، شاخه ۶m | ۲۱۱٫۲kg (۳۵٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 35.2,
        kgPerPiece: 211.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 61؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:270:12",
        label: "UPE/استاندارد — ارتفاع ۲۷۰mm، شاخه ۱۲m | ۴۲۲٫۴kg (۳۵٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 35.2,
        kgPerPiece: 422.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 62؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:300:6",
        label: "UPE/استاندارد — ارتفاع ۳۰۰mm، شاخه ۶m | ۲۶۶٫۴kg (۴۴٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 44.4,
        kgPerPiece: 266.4,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 63؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:300:12",
        label: "UPE/استاندارد — ارتفاع ۳۰۰mm، شاخه ۱۲m | ۵۳۲٫۸kg (۴۴٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 44.4,
        kgPerPiece: 532.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 64؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:330:6",
        label: "UPE/استاندارد — ارتفاع ۳۳۰mm، شاخه ۶m | ۳۱۹٫۲kg (۵۳٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 53.2,
        kgPerPiece: 319.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 65؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:330:12",
        label: "UPE/استاندارد — ارتفاع ۳۳۰mm، شاخه ۱۲m | ۶۳۸٫۴kg (۵۳٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 53.2,
        kgPerPiece: 638.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 66؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:360:6",
        label: "UPE/استاندارد — ارتفاع ۳۶۰mm، شاخه ۶m | ۳۶۷٫۲kg (۶۱٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 61.2,
        kgPerPiece: 367.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 67؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:360:12",
        label: "UPE/استاندارد — ارتفاع ۳۶۰mm، شاخه ۱۲m | ۷۳۴٫۴kg (۶۱٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 61.2,
        kgPerPiece: 734.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 68؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:400:6",
        label: "UPE/استاندارد — ارتفاع ۴۰۰mm، شاخه ۶m | ۴۳۳٫۲kg (۷۲٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 72.2,
        kgPerPiece: 433.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 69؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:upe:400:12",
        label: "UPE/استاندارد — ارتفاع ۴۰۰mm، شاخه ۱۲m | ۸۶۶٫۴kg (۷۲٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 72.2,
        kgPerPiece: 866.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 70؛ S13 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:80:6",
        label: "سبک بازار ایران — ارتفاع ۸۰mm، شاخه ۶m | ۴۲٫۳kg (۷٫۰۵kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 7.05,
        kgPerPiece: 42.3,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 71؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:80:12",
        label: "سبک بازار ایران — ارتفاع ۸۰mm، شاخه ۱۲m | ۸۴٫۶kg (۷٫۰۵kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 7.05,
        kgPerPiece: 84.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 72؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:100:6",
        label: "سبک بازار ایران — ارتفاع ۱۰۰mm، شاخه ۶m | ۵۱٫۵۴kg (۸٫۵۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 8.59,
        kgPerPiece: 51.54,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 73؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:100:12",
        label: "سبک بازار ایران — ارتفاع ۱۰۰mm، شاخه ۱۲m | ۱۰۳٫۰۸kg (۸٫۵۹kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 8.59,
        kgPerPiece: 103.08,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 74؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:120:6",
        label: "سبک بازار ایران — ارتفاع ۱۲۰mm، شاخه ۶m | ۶۲٫۴kg (۱۰٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 10.4,
        kgPerPiece: 62.4,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 75؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:120:12",
        label: "سبک بازار ایران — ارتفاع ۱۲۰mm، شاخه ۱۲m | ۱۲۴٫۸kg (۱۰٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 10.4,
        kgPerPiece: 124.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 76؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:140:6",
        label: "سبک بازار ایران — ارتفاع ۱۴۰mm، شاخه ۶m | ۷۳٫۸kg (۱۲٫۳kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 12.3,
        kgPerPiece: 73.8,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 77؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:140:12",
        label: "سبک بازار ایران — ارتفاع ۱۴۰mm، شاخه ۱۲m | ۱۴۷٫۶kg (۱۲٫۳kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 12.3,
        kgPerPiece: 147.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 78؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:160:6",
        label: "سبک بازار ایران — ارتفاع ۱۶۰mm، شاخه ۶m | ۸۵٫۲kg (۱۴٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 14.2,
        kgPerPiece: 85.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 79؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_light:160:12",
        label: "سبک بازار ایران — ارتفاع ۱۶۰mm، شاخه ۱۲m | ۱۷۰٫۴kg (۱۴٫۲kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 14.2,
        kgPerPiece: 170.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 80؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:80:6",
        label: "سنگین بازار ایران — ارتفاع ۸۰mm، شاخه ۶m | ۵۱٫۹kg (۸٫۶۵kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 8.65,
        kgPerPiece: 51.9,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 81؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:80:12",
        label: "سنگین بازار ایران — ارتفاع ۸۰mm، شاخه ۱۲m | ۱۰۳٫۸kg (۸٫۶۵kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 8.65,
        kgPerPiece: 103.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 82؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:100:6",
        label: "سنگین بازار ایران — ارتفاع ۱۰۰mm، شاخه ۶m | ۶۳٫۶kg (۱۰٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 10.6,
        kgPerPiece: 63.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 83؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:100:12",
        label:
            "سنگین بازار ایران — ارتفاع ۱۰۰mm، شاخه ۱۲m | ۱۲۷٫۲kg (۱۰٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 10.6,
        kgPerPiece: 127.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 84؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:120:6",
        label: "سنگین بازار ایران — ارتفاع ۱۲۰mm، شاخه ۶m | ۸۰٫۴kg (۱۳٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 13.4,
        kgPerPiece: 80.4,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 85؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:120:12",
        label:
            "سنگین بازار ایران — ارتفاع ۱۲۰mm، شاخه ۱۲m | ۱۶۰٫۸kg (۱۳٫۴kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 13.4,
        kgPerPiece: 160.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 86؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:140:6",
        label: "سنگین بازار ایران — ارتفاع ۱۴۰mm، شاخه ۶m | ۹۶kg (۱۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 16.0,
        kgPerPiece: 96.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 87؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:140:12",
        label: "سنگین بازار ایران — ارتفاع ۱۴۰mm، شاخه ۱۲m | ۱۹۲kg (۱۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 16.0,
        kgPerPiece: 192.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 88؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:160:6",
        label: "سنگین بازار ایران — ارتفاع ۱۶۰mm، شاخه ۶m | ۱۱۱٫۶kg (۱۸٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 6.0},
        kgPerMetre: 18.6,
        kgPerPiece: 111.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 89؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
    QuickCalculatorExcelPreset(
        id: "channel:iran_heavy:160:12",
        label:
            "سنگین بازار ایران — ارتفاع ۱۶۰mm، شاخه ۱۲m | ۲۲۳٫۲kg (۱۸٫۶kg/m)",
        fieldValues: <String, double>{"pieceLengthM": 12.0},
        kgPerMetre: 18.6,
        kgPerPiece: 223.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «ناودانی»، ردیف 90؛ S14 | ابعاد/استاندارد سری را پیش از سفارش مشخص کنید"),
  ],
  "rhs": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:1",
        label: "مربع 20×20×۱mm | ۶m: ۳٫۵۸kg، ۱۲m: ۷٫۱۶kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.597,
        kgPerPiece: 3.58,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 5؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:1.25",
        label: "مربع 20×20×۱٫۲۵mm | ۶m: ۴٫۴۲kg، ۱۲m: ۸٫۸۳kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.736,
        kgPerPiece: 4.42,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 6؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:1.5",
        label: "مربع 20×20×۱٫۵mm | ۶m: ۵٫۲۳kg، ۱۲m: ۱۰٫۴۶kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.871,
        kgPerPiece: 5.23,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 7؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:2",
        label: "مربع 20×20×۲mm | ۶m: ۶٫۷۸kg، ۱۲m: ۱۳٫۵۶kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.13,
        kgPerPiece: 6.78,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 8؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:2.5",
        label: "مربع 20×20×۲٫۵mm | ۶m: ۸٫۲۴kg، ۱۲m: ۱۶٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.374,
        kgPerPiece: 8.24,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 9؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:3",
        label: "مربع 20×20×۳mm | ۶m: ۹٫۶۱kg، ۱۲m: ۱۹٫۲۲kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.601,
        kgPerPiece: 9.61,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 10؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:4",
        label: "مربع 20×20×۴mm | ۶m: ۱۲٫۰۶kg، ۱۲m: ۲۴٫۱۲kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.01,
        kgPerPiece: 12.06,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 11؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:5",
        label: "مربع 20×20×۵mm | ۶m: ۱۴٫۱۳kg، ۱۲m: ۲۸٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.355,
        kgPerPiece: 14.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 12؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:20:20:6",
        label: "مربع 20×20×۶mm | ۶m: ۱۵٫۸۳kg، ۱۲m: ۳۱٫۶۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.638,
        kgPerPiece: 15.83,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 13؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:1",
        label: "مربع 25×25×۱mm | ۶m: ۴٫۵۲kg، ۱۲m: ۹٫۰۴kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.754,
        kgPerPiece: 4.52,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 14؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:1.25",
        label: "مربع 25×25×۱٫۲۵mm | ۶m: ۵٫۵۹kg، ۱۲m: ۱۱٫۱۹kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.932,
        kgPerPiece: 5.59,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 15؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:1.5",
        label: "مربع 25×25×۱٫۵mm | ۶m: ۶٫۶۴kg، ۱۲m: ۱۳٫۲۸kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.107,
        kgPerPiece: 6.64,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 16؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:2",
        label: "مربع 25×25×۲mm | ۶m: ۸٫۶۷kg، ۱۲m: ۱۷٫۳۳kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.444,
        kgPerPiece: 8.67,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 17؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:2.5",
        label: "مربع 25×25×۲٫۵mm | ۶m: ۱۰٫۶kg، ۱۲m: ۲۱٫۲kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.766,
        kgPerPiece: 10.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 18؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:3",
        label: "مربع 25×25×۳mm | ۶m: ۱۲٫۴۳kg، ۱۲m: ۲۴٫۸۷kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.072,
        kgPerPiece: 12.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 19؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:4",
        label: "مربع 25×25×۴mm | ۶m: ۱۵٫۸۳kg، ۱۲m: ۳۱٫۶۵kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.638,
        kgPerPiece: 15.83,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 20؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:5",
        label: "مربع 25×25×۵mm | ۶m: ۱۸٫۸۴kg، ۱۲m: ۳۷٫۶۸kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.14,
        kgPerPiece: 18.84,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 21؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:25:25:6",
        label: "مربع 25×25×۶mm | ۶m: ۲۱٫۴۸kg، ۱۲m: ۴۲٫۹۶kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 25.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.58,
        kgPerPiece: 21.48,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 22؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:1",
        label: "مربع 30×30×۱mm | ۶m: ۵٫۴۶kg، ۱۲m: ۱۰٫۹۳kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.911,
        kgPerPiece: 5.46,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 23؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:1.25",
        label: "مربع 30×30×۱٫۲۵mm | ۶m: ۶٫۷۷kg، ۱۲m: ۱۳٫۵۴kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.128,
        kgPerPiece: 6.77,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 24؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:1.5",
        label: "مربع 30×30×۱٫۵mm | ۶m: ۸٫۰۵kg، ۱۲m: ۱۶٫۱۱kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.342,
        kgPerPiece: 8.05,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 25؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:2",
        label: "مربع 30×30×۲mm | ۶m: ۱۰٫۵۵kg، ۱۲m: ۲۱٫۱kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.758,
        kgPerPiece: 10.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 26؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:2.5",
        label: "مربع 30×30×۲٫۵mm | ۶m: ۱۲٫۹۵kg، ۱۲m: ۲۵٫۹۱kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.159,
        kgPerPiece: 12.95,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 27؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:3",
        label: "مربع 30×30×۳mm | ۶m: ۱۵٫۲۶kg، ۱۲m: ۳۰٫۵۲kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.543,
        kgPerPiece: 15.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 28؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:4",
        label: "مربع 30×30×۴mm | ۶m: ۱۹٫۵۹kg، ۱۲m: ۳۹٫۱۹kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.266,
        kgPerPiece: 19.59,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 29؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:5",
        label: "مربع 30×30×۵mm | ۶m: ۲۳٫۵۵kg، ۱۲m: ۴۷٫۱kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.925,
        kgPerPiece: 23.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 30؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:30:30:6",
        label: "مربع 30×30×۶mm | ۶m: ۲۷٫۱۳kg، ۱۲m: ۵۴٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 30.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.522,
        kgPerPiece: 27.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 31؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:1",
        label: "مربع 35×35×۱mm | ۶m: ۶٫۴۱kg، ۱۲m: ۱۲٫۸۱kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.068,
        kgPerPiece: 6.41,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 32؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:1.25",
        label: "مربع 35×35×۱٫۲۵mm | ۶m: ۷٫۹۵kg، ۱۲m: ۱۵٫۹kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.325,
        kgPerPiece: 7.95,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 33؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:1.5",
        label: "مربع 35×35×۱٫۵mm | ۶m: ۹٫۴۷kg، ۱۲m: ۱۸٫۹۳kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.578,
        kgPerPiece: 9.47,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 34؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:2",
        label: "مربع 35×35×۲mm | ۶m: ۱۲٫۴۳kg، ۱۲m: ۲۴٫۸۷kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.072,
        kgPerPiece: 12.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 35؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:2.5",
        label: "مربع 35×35×۲٫۵mm | ۶m: ۱۵٫۳۱kg، ۱۲m: ۳۰٫۶۱kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.551,
        kgPerPiece: 15.31,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 36؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:3",
        label: "مربع 35×35×۳mm | ۶m: ۱۸٫۰۹kg، ۱۲m: ۳۶٫۱۷kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.014,
        kgPerPiece: 18.09,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 37؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:4",
        label: "مربع 35×35×۴mm | ۶m: ۲۳٫۳۶kg، ۱۲m: ۴۶٫۷۲kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.894,
        kgPerPiece: 23.36,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 38؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:5",
        label: "مربع 35×35×۵mm | ۶m: ۲۸٫۲۶kg، ۱۲m: ۵۶٫۵۲kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.71,
        kgPerPiece: 28.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 39؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:35:35:6",
        label: "مربع 35×35×۶mm | ۶m: ۳۲٫۷۸kg، ۱۲m: ۶۵٫۵۶kg",
        fieldValues: <String, double>{
          "widthMm": 35.0,
          "heightMm": 35.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.464,
        kgPerPiece: 32.78,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 40؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:1",
        label: "مربع 40×40×۱mm | ۶m: ۷٫۳۵kg، ۱۲m: ۱۴٫۷kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.225,
        kgPerPiece: 7.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 41؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:1.25",
        label: "مربع 40×40×۱٫۲۵mm | ۶m: ۹٫۱۳kg، ۱۲m: ۱۸٫۲۵kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.521,
        kgPerPiece: 9.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 42؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:1.5",
        label: "مربع 40×40×۱٫۵mm | ۶m: ۱۰٫۸۸kg، ۱۲m: ۲۱٫۷۶kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.813,
        kgPerPiece: 10.88,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 43؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:2",
        label: "مربع 40×40×۲mm | ۶m: ۱۴٫۳۲kg، ۱۲m: ۲۸٫۶۴kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.386,
        kgPerPiece: 14.32,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 44؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:2.5",
        label: "مربع 40×40×۲٫۵mm | ۶m: ۱۷٫۶۶kg، ۱۲m: ۳۵٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.944,
        kgPerPiece: 17.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 45؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:3",
        label: "مربع 40×40×۳mm | ۶m: ۲۰٫۹۱kg، ۱۲m: ۴۱٫۸۲kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.485,
        kgPerPiece: 20.91,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 46؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:4",
        label: "مربع 40×40×۴mm | ۶m: ۲۷٫۱۳kg، ۱۲m: ۵۴٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.522,
        kgPerPiece: 27.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 47؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:5",
        label: "مربع 40×40×۵mm | ۶m: ۳۲٫۹۷kg، ۱۲m: ۶۵٫۹۴kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.495,
        kgPerPiece: 32.97,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 48؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:40:40:6",
        label: "مربع 40×40×۶mm | ۶m: ۳۸٫۴۳kg، ۱۲m: ۷۶٫۸۷kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 40.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.406,
        kgPerPiece: 38.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 49؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:1",
        label: "مربع 45×45×۱mm | ۶m: ۸٫۲۹kg، ۱۲m: ۱۶٫۵۸kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.382,
        kgPerPiece: 8.29,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 50؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:1.25",
        label: "مربع 45×45×۱٫۲۵mm | ۶m: ۱۰٫۳kg، ۱۲m: ۲۰٫۶۱kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.717,
        kgPerPiece: 10.3,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 51؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:1.5",
        label: "مربع 45×45×۱٫۵mm | ۶m: ۱۲٫۲۹kg، ۱۲m: ۲۴٫۵۹kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.049,
        kgPerPiece: 12.29,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 52؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:2",
        label: "مربع 45×45×۲mm | ۶m: ۱۶٫۲kg، ۱۲m: ۳۲٫۴kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.7,
        kgPerPiece: 16.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 53؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:2.5",
        label: "مربع 45×45×۲٫۵mm | ۶m: ۲۰٫۰۲kg، ۱۲m: ۴۰٫۰۳kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.336,
        kgPerPiece: 20.02,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 54؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:3",
        label: "مربع 45×45×۳mm | ۶m: ۲۳٫۷۴kg، ۱۲m: ۴۷٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.956,
        kgPerPiece: 23.74,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 55؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:4",
        label: "مربع 45×45×۴mm | ۶m: ۳۰٫۹kg، ۱۲m: ۶۱٫۸kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.15,
        kgPerPiece: 30.9,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 56؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:5",
        label: "مربع 45×45×۵mm | ۶m: ۳۷٫۶۸kg، ۱۲m: ۷۵٫۳۶kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.28,
        kgPerPiece: 37.68,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 57؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:45:45:6",
        label: "مربع 45×45×۶mm | ۶m: ۴۴٫۰۹kg، ۱۲m: ۸۸٫۱۷kg",
        fieldValues: <String, double>{
          "widthMm": 45.0,
          "heightMm": 45.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.348,
        kgPerPiece: 44.09,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 58؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:1",
        label: "مربع 50×50×۱mm | ۶m: ۹٫۲۳kg، ۱۲m: ۱۸٫۴۶kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.539,
        kgPerPiece: 9.23,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 59؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:1.25",
        label: "مربع 50×50×۱٫۲۵mm | ۶m: ۱۱٫۴۸kg، ۱۲m: ۲۲٫۹۶kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.913,
        kgPerPiece: 11.48,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 60؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:1.5",
        label: "مربع 50×50×۱٫۵mm | ۶m: ۱۳٫۷۱kg، ۱۲m: ۲۷٫۴۱kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.284,
        kgPerPiece: 13.71,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 61؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:2",
        label: "مربع 50×50×۲mm | ۶m: ۱۸٫۰۹kg، ۱۲m: ۳۶٫۱۷kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.014,
        kgPerPiece: 18.09,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 62؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:2.5",
        label: "مربع 50×50×۲٫۵mm | ۶m: ۲۲٫۳۷kg، ۱۲m: ۴۴٫۷۴kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.729,
        kgPerPiece: 22.37,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 63؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:3",
        label: "مربع 50×50×۳mm | ۶m: ۲۶٫۵۶kg، ۱۲m: ۵۳٫۱۳kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.427,
        kgPerPiece: 26.56,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 64؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:4",
        label: "مربع 50×50×۴mm | ۶m: ۳۴٫۶۷kg، ۱۲m: ۶۹٫۳۳kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.778,
        kgPerPiece: 34.67,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 65؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:5",
        label: "مربع 50×50×۵mm | ۶m: ۴۲٫۳۹kg، ۱۲m: ۸۴٫۷۸kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.065,
        kgPerPiece: 42.39,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 66؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:50:50:6",
        label: "مربع 50×50×۶mm | ۶m: ۴۹٫۷۴kg، ۱۲m: ۹۹٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 50.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.29,
        kgPerPiece: 49.74,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 67؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:1",
        label: "مربع 60×60×۱mm | ۶m: ۱۱٫۱۲kg، ۱۲m: ۲۲٫۲۳kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.853,
        kgPerPiece: 11.12,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 68؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:1.25",
        label: "مربع 60×60×۱٫۲۵mm | ۶m: ۱۳٫۸۴kg، ۱۲m: ۲۷٫۶۷kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.306,
        kgPerPiece: 13.84,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 69؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:1.5",
        label: "مربع 60×60×۱٫۵mm | ۶m: ۱۶٫۵۳kg، ۱۲m: ۳۳٫۰۶kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.755,
        kgPerPiece: 16.53,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 70؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:2",
        label: "مربع 60×60×۲mm | ۶m: ۲۱٫۸۵kg، ۱۲m: ۴۳٫۷۱kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.642,
        kgPerPiece: 21.85,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 71؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:2.5",
        label: "مربع 60×60×۲٫۵mm | ۶m: ۲۷٫۰۸kg، ۱۲m: ۵۴٫۱۶kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.514,
        kgPerPiece: 27.08,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 72؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:3",
        label: "مربع 60×60×۳mm | ۶m: ۳۲٫۲۲kg، ۱۲m: ۶۴٫۴۳kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.369,
        kgPerPiece: 32.22,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 73؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:4",
        label: "مربع 60×60×۴mm | ۶m: ۴۲٫۲kg، ۱۲m: ۸۴٫۴kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.034,
        kgPerPiece: 42.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 74؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:5",
        label: "مربع 60×60×۵mm | ۶m: ۵۱٫۸۱kg، ۱۲m: ۱۰۳٫۶۲kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.635,
        kgPerPiece: 51.81,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 75؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:60:60:6",
        label: "مربع 60×60×۶mm | ۶m: ۶۱٫۰۴kg، ۱۲m: ۱۲۲٫۰۸kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 60.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.174,
        kgPerPiece: 61.04,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 76؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:1",
        label: "مربع 70×70×۱mm | ۶m: ۱۳kg، ۱۲m: ۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.167,
        kgPerPiece: 13.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 77؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:1.25",
        label: "مربع 70×70×۱٫۲۵mm | ۶m: ۱۶٫۱۹kg، ۱۲m: ۳۲٫۳۸kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.698,
        kgPerPiece: 16.19,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 78؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:1.5",
        label: "مربع 70×70×۱٫۵mm | ۶m: ۱۹٫۳۶kg، ۱۲m: ۳۸٫۷۲kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.226,
        kgPerPiece: 19.36,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 79؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:2",
        label: "مربع 70×70×۲mm | ۶m: ۲۵٫۶۲kg، ۱۲m: ۵۱٫۲۴kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.27,
        kgPerPiece: 25.62,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 80؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:2.5",
        label: "مربع 70×70×۲٫۵mm | ۶m: ۳۱٫۷۹kg، ۱۲m: ۶۳٫۵۸kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.299,
        kgPerPiece: 31.79,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 81؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:3",
        label: "مربع 70×70×۳mm | ۶m: ۳۷٫۸۷kg، ۱۲m: ۷۵٫۷۴kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.311,
        kgPerPiece: 37.87,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 82؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:4",
        label: "مربع 70×70×۴mm | ۶m: ۴۹٫۷۴kg، ۱۲m: ۹۹٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.29,
        kgPerPiece: 49.74,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 83؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:5",
        label: "مربع 70×70×۵mm | ۶m: ۶۱٫۲۳kg، ۱۲m: ۱۲۲٫۴۶kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.205,
        kgPerPiece: 61.23,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 84؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:70:70:6",
        label: "مربع 70×70×۶mm | ۶m: ۷۲٫۳۵kg، ۱۲m: ۱۴۴٫۶۹kg",
        fieldValues: <String, double>{
          "widthMm": 70.0,
          "heightMm": 70.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.058,
        kgPerPiece: 72.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 85؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:1",
        label: "مربع 80×80×۱mm | ۶m: ۱۴٫۸۸kg، ۱۲m: ۲۹٫۷۷kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.481,
        kgPerPiece: 14.88,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 86؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:1.25",
        label: "مربع 80×80×۱٫۲۵mm | ۶m: ۱۸٫۵۵kg، ۱۲m: ۳۷٫۰۹kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.091,
        kgPerPiece: 18.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 87؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:1.5",
        label: "مربع 80×80×۱٫۵mm | ۶m: ۲۲٫۱۸kg، ۱۲m: ۴۴٫۳۷kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.697,
        kgPerPiece: 22.18,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 88؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:2",
        label: "مربع 80×80×۲mm | ۶m: ۲۹٫۳۹kg، ۱۲m: ۵۸٫۷۸kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.898,
        kgPerPiece: 29.39,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 89؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:2.5",
        label: "مربع 80×80×۲٫۵mm | ۶m: ۳۶٫۵kg، ۱۲m: ۷۳kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.084,
        kgPerPiece: 36.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 90؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:3",
        label: "مربع 80×80×۳mm | ۶m: ۴۳٫۵۲kg، ۱۲m: ۸۷٫۰۴kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.253,
        kgPerPiece: 43.52,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 91؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:4",
        label: "مربع 80×80×۴mm | ۶m: ۵۷٫۲۷kg، ۱۲m: ۱۱۴٫۵۵kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 9.546,
        kgPerPiece: 57.27,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 92؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:5",
        label: "مربع 80×80×۵mm | ۶m: ۷۰٫۶۵kg، ۱۲m: ۱۴۱٫۳kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 11.775,
        kgPerPiece: 70.65,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 93؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:80:80:6",
        label: "مربع 80×80×۶mm | ۶m: ۸۳٫۶۵kg، ۱۲m: ۱۶۷٫۳kg",
        fieldValues: <String, double>{
          "widthMm": 80.0,
          "heightMm": 80.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 13.942,
        kgPerPiece: 83.65,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 94؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:1",
        label: "مربع 90×90×۱mm | ۶m: ۱۶٫۷۷kg، ۱۲m: ۳۳٫۵۴kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.795,
        kgPerPiece: 16.77,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 95؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:1.25",
        label: "مربع 90×90×۱٫۲۵mm | ۶m: ۲۰٫۹kg، ۱۲m: ۴۱٫۸kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.483,
        kgPerPiece: 20.9,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 96؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:1.5",
        label: "مربع 90×90×۱٫۵mm | ۶m: ۲۵٫۰۱kg، ۱۲m: ۵۰٫۰۲kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.168,
        kgPerPiece: 25.01,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 97؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:2",
        label: "مربع 90×90×۲mm | ۶m: ۳۳٫۱۶kg، ۱۲m: ۶۶٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.526,
        kgPerPiece: 33.16,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 98؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:2.5",
        label: "مربع 90×90×۲٫۵mm | ۶m: ۴۱٫۲۱kg، ۱۲m: ۸۲٫۴۲kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.869,
        kgPerPiece: 41.21,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 99؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:3",
        label: "مربع 90×90×۳mm | ۶m: ۴۹٫۱۷kg، ۱۲m: ۹۸٫۳۴kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.195,
        kgPerPiece: 49.17,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 100؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:4",
        label: "مربع 90×90×۴mm | ۶m: ۶۴٫۸۱kg، ۱۲m: ۱۲۹٫۶۲kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.802,
        kgPerPiece: 64.81,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 101؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:5",
        label: "مربع 90×90×۵mm | ۶m: ۸۰٫۰۷kg، ۱۲m: ۱۶۰٫۱۴kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 13.345,
        kgPerPiece: 80.07,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 102؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:90:90:6",
        label: "مربع 90×90×۶mm | ۶m: ۹۴٫۹۵kg، ۱۲m: ۱۸۹٫۹۱kg",
        fieldValues: <String, double>{
          "widthMm": 90.0,
          "heightMm": 90.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 15.826,
        kgPerPiece: 94.95,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 103؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:1",
        label: "مربع 100×100×۱mm | ۶m: ۱۸٫۶۵kg، ۱۲m: ۳۷٫۳kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.109,
        kgPerPiece: 18.65,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 104؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:1.25",
        label: "مربع 100×100×۱٫۲۵mm | ۶m: ۲۳٫۲۶kg، ۱۲m: ۴۶٫۵۱kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.876,
        kgPerPiece: 23.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 105؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:1.5",
        label: "مربع 100×100×۱٫۵mm | ۶m: ۲۷٫۸۴kg، ۱۲m: ۵۵٫۶۷kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.639,
        kgPerPiece: 27.84,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 106؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:2",
        label: "مربع 100×100×۲mm | ۶m: ۳۶٫۹۳kg، ۱۲m: ۷۳٫۸۵kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.154,
        kgPerPiece: 36.93,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 107؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:2.5",
        label: "مربع 100×100×۲٫۵mm | ۶m: ۴۵٫۹۲kg، ۱۲m: ۹۱٫۸۴kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.654,
        kgPerPiece: 45.92,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 108؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:3",
        label: "مربع 100×100×۳mm | ۶m: ۵۴٫۸۲kg، ۱۲m: ۱۰۹٫۶۵kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 9.137,
        kgPerPiece: 54.82,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 109؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:4",
        label: "مربع 100×100×۴mm | ۶m: ۷۲٫۳۵kg، ۱۲m: ۱۴۴٫۶۹kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.058,
        kgPerPiece: 72.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 110؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:5",
        label: "مربع 100×100×۵mm | ۶m: ۸۹٫۴۹kg، ۱۲m: ۱۷۸٫۹۸kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 14.915,
        kgPerPiece: 89.49,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 111؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:100:100:6",
        label: "مربع 100×100×۶mm | ۶m: ۱۰۶٫۲۶kg، ۱۲m: ۲۱۲٫۵۲kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 100.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 17.71,
        kgPerPiece: 106.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 112؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:1",
        label: "مربع 110×110×۱mm | ۶m: ۲۰٫۵۴kg، ۱۲m: ۴۱٫۰۷kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.423,
        kgPerPiece: 20.54,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 113؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:1.25",
        label: "مربع 110×110×۱٫۲۵mm | ۶m: ۲۵٫۶۱kg، ۱۲m: ۵۱٫۲۲kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.268,
        kgPerPiece: 25.61,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 114؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:1.5",
        label: "مربع 110×110×۱٫۵mm | ۶m: ۳۰٫۶۶kg، ۱۲m: ۶۱٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.11,
        kgPerPiece: 30.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 115؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:2",
        label: "مربع 110×110×۲mm | ۶m: ۴۰٫۶۹kg، ۱۲m: ۸۱٫۳۹kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.782,
        kgPerPiece: 40.69,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 116؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:2.5",
        label: "مربع 110×110×۲٫۵mm | ۶m: ۵۰٫۶۳kg، ۱۲m: ۱۰۱٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.439,
        kgPerPiece: 50.63,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 117؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:3",
        label: "مربع 110×110×۳mm | ۶m: ۶۰٫۴۸kg، ۱۲m: ۱۲۰٫۹۵kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.079,
        kgPerPiece: 60.48,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 118؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:4",
        label: "مربع 110×110×۴mm | ۶m: ۷۹٫۸۸kg، ۱۲m: ۱۵۹٫۷۶kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 13.314,
        kgPerPiece: 79.88,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 119؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:5",
        label: "مربع 110×110×۵mm | ۶m: ۹۸٫۹۱kg، ۱۲m: ۱۹۷٫۸۲kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 16.485,
        kgPerPiece: 98.91,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 120؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:110:110:6",
        label: "مربع 110×110×۶mm | ۶m: ۱۱۷٫۵۶kg، ۱۲m: ۲۳۵٫۱۲kg",
        fieldValues: <String, double>{
          "widthMm": 110.0,
          "heightMm": 110.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 19.594,
        kgPerPiece: 117.56,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 121؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:1",
        label: "مربع 120×120×۱mm | ۶m: ۲۲٫۴۲kg، ۱۲m: ۴۴٫۸۴kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.737,
        kgPerPiece: 22.42,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 122؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:1.25",
        label: "مربع 120×120×۱٫۲۵mm | ۶m: ۲۷٫۹۷kg، ۱۲m: ۵۵٫۹۳kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.661,
        kgPerPiece: 27.97,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 123؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:1.5",
        label: "مربع 120×120×۱٫۵mm | ۶m: ۳۳٫۴۹kg، ۱۲m: ۶۶٫۹۸kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.581,
        kgPerPiece: 33.49,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 124؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:2",
        label: "مربع 120×120×۲mm | ۶m: ۴۴٫۴۶kg، ۱۲m: ۸۸٫۹۲kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.41,
        kgPerPiece: 44.46,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 125؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:2.5",
        label: "مربع 120×120×۲٫۵mm | ۶m: ۵۵٫۳۴kg، ۱۲m: ۱۱۰٫۶۸kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 9.224,
        kgPerPiece: 55.34,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 126؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:3",
        label: "مربع 120×120×۳mm | ۶m: ۶۶٫۱۳kg، ۱۲m: ۱۳۲٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 11.021,
        kgPerPiece: 66.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 127؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:4",
        label: "مربع 120×120×۴mm | ۶m: ۸۷٫۴۲kg، ۱۲m: ۱۷۴٫۸۴kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 14.57,
        kgPerPiece: 87.42,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 128؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:5",
        label: "مربع 120×120×۵mm | ۶m: ۱۰۸٫۳۳kg، ۱۲m: ۲۱۶٫۶۶kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 18.055,
        kgPerPiece: 108.33,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 129؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:120:120:6",
        label: "مربع 120×120×۶mm | ۶m: ۱۲۸٫۸۷kg، ۱۲m: ۲۵۷٫۷۳kg",
        fieldValues: <String, double>{
          "widthMm": 120.0,
          "heightMm": 120.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 21.478,
        kgPerPiece: 128.87,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 130؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:1",
        label: "مربع 135×135×۱mm | ۶m: ۲۵٫۲۵kg، ۱۲m: ۵۰٫۴۹kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.208,
        kgPerPiece: 25.25,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 131؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:1.25",
        label: "مربع 135×135×۱٫۲۵mm | ۶m: ۳۱٫۵kg، ۱۲m: ۶۳kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.25,
        kgPerPiece: 31.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 132؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:1.5",
        label: "مربع 135×135×۱٫۵mm | ۶m: ۳۷٫۷۳kg، ۱۲m: ۷۵٫۴۵kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.288,
        kgPerPiece: 37.73,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 133؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:2",
        label: "مربع 135×135×۲mm | ۶m: ۵۰٫۱۱kg، ۱۲m: ۱۰۰٫۲۳kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.352,
        kgPerPiece: 50.11,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 134؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:2.5",
        label: "مربع 135×135×۲٫۵mm | ۶m: ۶۲٫۴۱kg، ۱۲m: ۱۲۴٫۸۱kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.401,
        kgPerPiece: 62.41,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 135؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:3",
        label: "مربع 135×135×۳mm | ۶m: ۷۴٫۶۱kg، ۱۲m: ۱۴۹٫۲۱kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.434,
        kgPerPiece: 74.61,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 136؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:4",
        label: "مربع 135×135×۴mm | ۶m: ۹۸٫۷۲kg، ۱۲m: ۱۹۷٫۴۴kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 16.454,
        kgPerPiece: 98.72,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 137؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:5",
        label: "مربع 135×135×۵mm | ۶m: ۱۲۲٫۴۶kg، ۱۲m: ۲۴۴٫۹۲kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 20.41,
        kgPerPiece: 122.46,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 138؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:135:135:6",
        label: "مربع 135×135×۶mm | ۶m: ۱۴۵٫۸۲kg، ۱۲m: ۲۹۱٫۶۴kg",
        fieldValues: <String, double>{
          "widthMm": 135.0,
          "heightMm": 135.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 24.304,
        kgPerPiece: 145.82,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 139؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:1",
        label: "مربع 140×140×۱mm | ۶m: ۲۶٫۱۹kg، ۱۲m: ۵۲٫۳۸kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.365,
        kgPerPiece: 26.19,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 140؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:1.25",
        label: "مربع 140×140×۱٫۲۵mm | ۶m: ۳۲٫۶۸kg، ۱۲m: ۶۵٫۳۵kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.446,
        kgPerPiece: 32.68,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 141؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:1.5",
        label: "مربع 140×140×۱٫۵mm | ۶m: ۳۹٫۱۴kg، ۱۲m: ۷۸٫۲۸kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.523,
        kgPerPiece: 39.14,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 142؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:2",
        label: "مربع 140×140×۲mm | ۶m: ۵۲kg، ۱۲m: ۱۰۴kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.666,
        kgPerPiece: 52.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 143؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:2.5",
        label: "مربع 140×140×۲٫۵mm | ۶m: ۶۴٫۷۶kg، ۱۲m: ۱۲۹٫۵۲kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.794,
        kgPerPiece: 64.76,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 144؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:3",
        label: "مربع 140×140×۳mm | ۶m: ۷۷٫۴۳kg، ۱۲m: ۱۵۴٫۸۶kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.905,
        kgPerPiece: 77.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 145؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:4",
        label: "مربع 140×140×۴mm | ۶m: ۱۰۲٫۴۹kg، ۱۲m: ۲۰۴٫۹۸kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 17.082,
        kgPerPiece: 102.49,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 146؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:5",
        label: "مربع 140×140×۵mm | ۶m: ۱۲۷٫۱۷kg، ۱۲m: ۲۵۴٫۳۴kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 21.195,
        kgPerPiece: 127.17,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 147؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:square:140:140:6",
        label: "مربع 140×140×۶mm | ۶m: ۱۵۱٫۴۷kg، ۱۲m: ۳۰۲٫۹۵kg",
        fieldValues: <String, double>{
          "widthMm": 140.0,
          "heightMm": 140.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 25.246,
        kgPerPiece: 151.47,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 148؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:20:1",
        label: "مستطیل 10×20×۱mm | ۶m: ۲٫۶۴kg، ۱۲m: ۵٫۲۸kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 20.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.44,
        kgPerPiece: 2.64,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 149؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:20:1.25",
        label: "مستطیل 10×20×۱٫۲۵mm | ۶m: ۳٫۲۴kg، ۱۲m: ۶٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 20.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.54,
        kgPerPiece: 3.24,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 150؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:20:1.5",
        label: "مستطیل 10×20×۱٫۵mm | ۶m: ۳٫۸۲kg، ۱۲m: ۷٫۶۳kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 20.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.636,
        kgPerPiece: 3.82,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 151؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:20:2",
        label: "مستطیل 10×20×۲mm | ۶m: ۴٫۹kg، ۱۲m: ۹٫۸kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.816,
        kgPerPiece: 4.9,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 152؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:20:2.5",
        label: "مستطیل 10×20×۲٫۵mm | ۶m: ۵٫۸۹kg، ۱۲m: ۱۱٫۷۷kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 20.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.981,
        kgPerPiece: 5.89,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 153؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:20:3",
        label: "مستطیل 10×20×۳mm | ۶m: ۶٫۷۸kg، ۱۲m: ۱۳٫۵۶kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 20.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.13,
        kgPerPiece: 6.78,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 154؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:20:4",
        label: "مستطیل 10×20×۴mm | ۶m: ۸٫۲۹kg، ۱۲m: ۱۶٫۵۸kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 20.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.382,
        kgPerPiece: 8.29,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 155؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:20:5",
        label: "مستطیل 10×20×۵mm | ۶m: ۹٫۴۲kg، ۱۲m: ۱۸٫۸۴kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 20.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.57,
        kgPerPiece: 9.42,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 156؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:25:1",
        label: "مستطیل 10×25×۱mm | ۶m: ۳٫۱۱kg، ۱۲m: ۶٫۲۲kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 25.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.518,
        kgPerPiece: 3.11,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 157؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:25:1.25",
        label: "مستطیل 10×25×۱٫۲۵mm | ۶m: ۳٫۸۳kg، ۱۲m: ۷٫۶۵kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 25.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.638,
        kgPerPiece: 3.83,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 158؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:25:1.5",
        label: "مستطیل 10×25×۱٫۵mm | ۶m: ۴٫۵۲kg، ۱۲m: ۹٫۰۴kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 25.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.754,
        kgPerPiece: 4.52,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 159؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:25:2",
        label: "مستطیل 10×25×۲mm | ۶m: ۵٫۸۴kg، ۱۲m: ۱۱٫۶۸kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 25.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.973,
        kgPerPiece: 5.84,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 160؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:25:2.5",
        label: "مستطیل 10×25×۲٫۵mm | ۶m: ۷٫۰۶kg، ۱۲m: ۱۴٫۱۳kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 25.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.177,
        kgPerPiece: 7.06,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 161؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:25:3",
        label: "مستطیل 10×25×۳mm | ۶m: ۸٫۲kg، ۱۲m: ۱۶٫۳۹kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 25.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.366,
        kgPerPiece: 8.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 162؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:25:4",
        label: "مستطیل 10×25×۴mm | ۶m: ۱۰٫۱۷kg، ۱۲m: ۲۰٫۳۵kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 25.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.696,
        kgPerPiece: 10.17,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 163؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:25:5",
        label: "مستطیل 10×25×۵mm | ۶m: ۱۱٫۷۷kg، ۱۲m: ۲۳٫۵۵kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 25.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.962,
        kgPerPiece: 11.77,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 164؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:30:1",
        label: "مستطیل 10×30×۱mm | ۶m: ۳٫۵۸kg، ۱۲m: ۷٫۱۶kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 30.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.597,
        kgPerPiece: 3.58,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 165؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:30:1.25",
        label: "مستطیل 10×30×۱٫۲۵mm | ۶m: ۴٫۴۲kg، ۱۲m: ۸٫۸۳kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 30.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.736,
        kgPerPiece: 4.42,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 166؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:30:1.5",
        label: "مستطیل 10×30×۱٫۵mm | ۶m: ۵٫۲۳kg، ۱۲m: ۱۰٫۴۶kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 30.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.871,
        kgPerPiece: 5.23,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 167؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:30:2",
        label: "مستطیل 10×30×۲mm | ۶m: ۶٫۷۸kg، ۱۲m: ۱۳٫۵۶kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 30.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.13,
        kgPerPiece: 6.78,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 168؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:30:2.5",
        label: "مستطیل 10×30×۲٫۵mm | ۶m: ۸٫۲۴kg، ۱۲m: ۱۶٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 30.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.374,
        kgPerPiece: 8.24,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 169؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:30:3",
        label: "مستطیل 10×30×۳mm | ۶m: ۹٫۶۱kg، ۱۲m: ۱۹٫۲۲kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 30.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.601,
        kgPerPiece: 9.61,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 170؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:30:4",
        label: "مستطیل 10×30×۴mm | ۶m: ۱۲٫۰۶kg، ۱۲m: ۲۴٫۱۲kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 30.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.01,
        kgPerPiece: 12.06,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 171؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:10:30:5",
        label: "مستطیل 10×30×۵mm | ۶m: ۱۴٫۱۳kg، ۱۲m: ۲۸٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 10.0,
          "heightMm": 30.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.355,
        kgPerPiece: 14.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 172؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:1",
        label: "مستطیل 20×30×۱mm | ۶m: ۴٫۵۲kg، ۱۲m: ۹٫۰۴kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.754,
        kgPerPiece: 4.52,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 173؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:1.25",
        label: "مستطیل 20×30×۱٫۲۵mm | ۶m: ۵٫۵۹kg، ۱۲m: ۱۱٫۱۹kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.932,
        kgPerPiece: 5.59,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 174؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:1.5",
        label: "مستطیل 20×30×۱٫۵mm | ۶m: ۶٫۶۴kg، ۱۲m: ۱۳٫۲۸kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.107,
        kgPerPiece: 6.64,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 175؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:2",
        label: "مستطیل 20×30×۲mm | ۶m: ۸٫۶۷kg، ۱۲m: ۱۷٫۳۳kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.444,
        kgPerPiece: 8.67,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 176؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:2.5",
        label: "مستطیل 20×30×۲٫۵mm | ۶m: ۱۰٫۶kg، ۱۲m: ۲۱٫۲kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.766,
        kgPerPiece: 10.6,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 177؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:3",
        label: "مستطیل 20×30×۳mm | ۶m: ۱۲٫۴۳kg، ۱۲m: ۲۴٫۸۷kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.072,
        kgPerPiece: 12.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 178؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:4",
        label: "مستطیل 20×30×۴mm | ۶m: ۱۵٫۸۳kg، ۱۲m: ۳۱٫۶۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.638,
        kgPerPiece: 15.83,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 179؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:5",
        label: "مستطیل 20×30×۵mm | ۶m: ۱۸٫۸۴kg، ۱۲m: ۳۷٫۶۸kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.14,
        kgPerPiece: 18.84,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 180؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:30:6",
        label: "مستطیل 20×30×۶mm | ۶m: ۲۱٫۴۸kg، ۱۲m: ۴۲٫۹۶kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 30.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.58,
        kgPerPiece: 21.48,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 181؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:1",
        label: "مستطیل 20×40×۱mm | ۶m: ۵٫۴۶kg، ۱۲m: ۱۰٫۹۳kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.911,
        kgPerPiece: 5.46,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 182؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:1.25",
        label: "مستطیل 20×40×۱٫۲۵mm | ۶m: ۶٫۷۷kg، ۱۲m: ۱۳٫۵۴kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.128,
        kgPerPiece: 6.77,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 183؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:1.5",
        label: "مستطیل 20×40×۱٫۵mm | ۶m: ۸٫۰۵kg، ۱۲m: ۱۶٫۱۱kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.342,
        kgPerPiece: 8.05,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 184؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:2",
        label: "مستطیل 20×40×۲mm | ۶m: ۱۰٫۵۵kg، ۱۲m: ۲۱٫۱kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.758,
        kgPerPiece: 10.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 185؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:2.5",
        label: "مستطیل 20×40×۲٫۵mm | ۶m: ۱۲٫۹۵kg، ۱۲m: ۲۵٫۹۱kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.159,
        kgPerPiece: 12.95,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 186؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:3",
        label: "مستطیل 20×40×۳mm | ۶m: ۱۵٫۲۶kg، ۱۲m: ۳۰٫۵۲kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.543,
        kgPerPiece: 15.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 187؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:4",
        label: "مستطیل 20×40×۴mm | ۶m: ۱۹٫۵۹kg، ۱۲m: ۳۹٫۱۹kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.266,
        kgPerPiece: 19.59,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 188؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:5",
        label: "مستطیل 20×40×۵mm | ۶m: ۲۳٫۵۵kg، ۱۲m: ۴۷٫۱kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.925,
        kgPerPiece: 23.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 189؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:40:6",
        label: "مستطیل 20×40×۶mm | ۶m: ۲۷٫۱۳kg، ۱۲m: ۵۴٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 40.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.522,
        kgPerPiece: 27.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 190؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:1",
        label: "مستطیل 30×40×۱mm | ۶m: ۶٫۴۱kg، ۱۲m: ۱۲٫۸۱kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.068,
        kgPerPiece: 6.41,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 191؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:1.25",
        label: "مستطیل 30×40×۱٫۲۵mm | ۶m: ۷٫۹۵kg، ۱۲m: ۱۵٫۹kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.325,
        kgPerPiece: 7.95,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 192؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:1.5",
        label: "مستطیل 30×40×۱٫۵mm | ۶m: ۹٫۴۷kg، ۱۲m: ۱۸٫۹۳kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.578,
        kgPerPiece: 9.47,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 193؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:2",
        label: "مستطیل 30×40×۲mm | ۶m: ۱۲٫۴۳kg، ۱۲m: ۲۴٫۸۷kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.072,
        kgPerPiece: 12.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 194؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:2.5",
        label: "مستطیل 30×40×۲٫۵mm | ۶m: ۱۵٫۳۱kg، ۱۲m: ۳۰٫۶۱kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.551,
        kgPerPiece: 15.31,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 195؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:3",
        label: "مستطیل 30×40×۳mm | ۶m: ۱۸٫۰۹kg، ۱۲m: ۳۶٫۱۷kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.014,
        kgPerPiece: 18.09,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 196؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:4",
        label: "مستطیل 30×40×۴mm | ۶m: ۲۳٫۳۶kg، ۱۲m: ۴۶٫۷۲kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.894,
        kgPerPiece: 23.36,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 197؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:5",
        label: "مستطیل 30×40×۵mm | ۶m: ۲۸٫۲۶kg، ۱۲m: ۵۶٫۵۲kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.71,
        kgPerPiece: 28.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 198؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:40:6",
        label: "مستطیل 30×40×۶mm | ۶m: ۳۲٫۷۸kg، ۱۲m: ۶۵٫۵۶kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 40.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.464,
        kgPerPiece: 32.78,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 199؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:1",
        label: "مستطیل 25×50×۱mm | ۶m: ۶٫۸۸kg، ۱۲m: ۱۳٫۷۵kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.146,
        kgPerPiece: 6.88,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 200؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:1.25",
        label: "مستطیل 25×50×۱٫۲۵mm | ۶m: ۸٫۵۴kg، ۱۲m: ۱۷٫۰۷kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.423,
        kgPerPiece: 8.54,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 201؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:1.5",
        label: "مستطیل 25×50×۱٫۵mm | ۶m: ۱۰٫۱۷kg، ۱۲m: ۲۰٫۳۵kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.696,
        kgPerPiece: 10.17,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 202؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:2",
        label: "مستطیل 25×50×۲mm | ۶m: ۱۳٫۳۸kg، ۱۲m: ۲۶٫۷۵kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.229,
        kgPerPiece: 13.38,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 203؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:2.5",
        label: "مستطیل 25×50×۲٫۵mm | ۶m: ۱۶٫۴۸kg، ۱۲m: ۳۲٫۹۷kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.747,
        kgPerPiece: 16.48,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 204؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:3",
        label: "مستطیل 25×50×۳mm | ۶m: ۱۹٫۵kg، ۱۲m: ۳۹kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.25,
        kgPerPiece: 19.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 205؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:4",
        label: "مستطیل 25×50×۴mm | ۶m: ۲۵٫۲۵kg، ۱۲m: ۵۰٫۴۹kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.208,
        kgPerPiece: 25.25,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 206؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:5",
        label: "مستطیل 25×50×۵mm | ۶m: ۳۰٫۶۱kg، ۱۲m: ۶۱٫۲۳kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.102,
        kgPerPiece: 30.61,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 207؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:25:50:6",
        label: "مستطیل 25×50×۶mm | ۶m: ۳۵٫۶۱kg، ۱۲m: ۷۱٫۲۲kg",
        fieldValues: <String, double>{
          "widthMm": 25.0,
          "heightMm": 50.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.935,
        kgPerPiece: 35.61,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 208؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:1",
        label: "مستطیل 30×50×۱mm | ۶m: ۷٫۳۵kg، ۱۲m: ۱۴٫۷kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.225,
        kgPerPiece: 7.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 209؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:1.25",
        label: "مستطیل 30×50×۱٫۲۵mm | ۶m: ۹٫۱۳kg، ۱۲m: ۱۸٫۲۵kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.521,
        kgPerPiece: 9.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 210؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:1.5",
        label: "مستطیل 30×50×۱٫۵mm | ۶m: ۱۰٫۸۸kg، ۱۲m: ۲۱٫۷۶kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.813,
        kgPerPiece: 10.88,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 211؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:2",
        label: "مستطیل 30×50×۲mm | ۶m: ۱۴٫۳۲kg، ۱۲m: ۲۸٫۶۴kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.386,
        kgPerPiece: 14.32,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 212؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:2.5",
        label: "مستطیل 30×50×۲٫۵mm | ۶m: ۱۷٫۶۶kg، ۱۲m: ۳۵٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.944,
        kgPerPiece: 17.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 213؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:3",
        label: "مستطیل 30×50×۳mm | ۶m: ۲۰٫۹۱kg، ۱۲m: ۴۱٫۸۲kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.485,
        kgPerPiece: 20.91,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 214؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:4",
        label: "مستطیل 30×50×۴mm | ۶m: ۲۷٫۱۳kg، ۱۲m: ۵۴٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.522,
        kgPerPiece: 27.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 215؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:5",
        label: "مستطیل 30×50×۵mm | ۶m: ۳۲٫۹۷kg، ۱۲m: ۶۵٫۹۴kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.495,
        kgPerPiece: 32.97,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 216؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:50:6",
        label: "مستطیل 30×50×۶mm | ۶m: ۳۸٫۴۳kg، ۱۲m: ۷۶٫۸۷kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 50.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.406,
        kgPerPiece: 38.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 217؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:1",
        label: "مستطیل 20×60×۱mm | ۶m: ۷٫۳۵kg، ۱۲m: ۱۴٫۷kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.225,
        kgPerPiece: 7.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 218؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:1.25",
        label: "مستطیل 20×60×۱٫۲۵mm | ۶m: ۹٫۱۳kg، ۱۲m: ۱۸٫۲۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.521,
        kgPerPiece: 9.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 219؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:1.5",
        label: "مستطیل 20×60×۱٫۵mm | ۶m: ۱۰٫۸۸kg، ۱۲m: ۲۱٫۷۶kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.813,
        kgPerPiece: 10.88,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 220؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:2",
        label: "مستطیل 20×60×۲mm | ۶m: ۱۴٫۳۲kg، ۱۲m: ۲۸٫۶۴kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.386,
        kgPerPiece: 14.32,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 221؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:2.5",
        label: "مستطیل 20×60×۲٫۵mm | ۶m: ۱۷٫۶۶kg، ۱۲m: ۳۵٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.944,
        kgPerPiece: 17.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 222؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:3",
        label: "مستطیل 20×60×۳mm | ۶m: ۲۰٫۹۱kg، ۱۲m: ۴۱٫۸۲kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.485,
        kgPerPiece: 20.91,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 223؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:4",
        label: "مستطیل 20×60×۴mm | ۶m: ۲۷٫۱۳kg، ۱۲m: ۵۴٫۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.522,
        kgPerPiece: 27.13,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 224؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:5",
        label: "مستطیل 20×60×۵mm | ۶m: ۳۲٫۹۷kg، ۱۲m: ۶۵٫۹۴kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.495,
        kgPerPiece: 32.97,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 225؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:20:60:6",
        label: "مستطیل 20×60×۶mm | ۶m: ۳۸٫۴۳kg، ۱۲m: ۷۶٫۸۷kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 60.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.406,
        kgPerPiece: 38.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 226؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:1",
        label: "مستطیل 30×60×۱mm | ۶m: ۸٫۲۹kg، ۱۲m: ۱۶٫۵۸kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.382,
        kgPerPiece: 8.29,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 227؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:1.25",
        label: "مستطیل 30×60×۱٫۲۵mm | ۶m: ۱۰٫۳kg، ۱۲m: ۲۰٫۶۱kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.717,
        kgPerPiece: 10.3,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 228؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:1.5",
        label: "مستطیل 30×60×۱٫۵mm | ۶m: ۱۲٫۲۹kg، ۱۲m: ۲۴٫۵۹kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.049,
        kgPerPiece: 12.29,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 229؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:2",
        label: "مستطیل 30×60×۲mm | ۶m: ۱۶٫۲kg، ۱۲m: ۳۲٫۴kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.7,
        kgPerPiece: 16.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 230؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:2.5",
        label: "مستطیل 30×60×۲٫۵mm | ۶m: ۲۰٫۰۲kg، ۱۲m: ۴۰٫۰۳kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.336,
        kgPerPiece: 20.02,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 231؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:3",
        label: "مستطیل 30×60×۳mm | ۶m: ۲۳٫۷۴kg، ۱۲m: ۴۷٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.956,
        kgPerPiece: 23.74,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 232؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:4",
        label: "مستطیل 30×60×۴mm | ۶m: ۳۰٫۹kg، ۱۲m: ۶۱٫۸kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.15,
        kgPerPiece: 30.9,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 233؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:5",
        label: "مستطیل 30×60×۵mm | ۶m: ۳۷٫۶۸kg، ۱۲m: ۷۵٫۳۶kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.28,
        kgPerPiece: 37.68,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 234؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:30:60:6",
        label: "مستطیل 30×60×۶mm | ۶m: ۴۴٫۰۹kg، ۱۲m: ۸۸٫۱۷kg",
        fieldValues: <String, double>{
          "widthMm": 30.0,
          "heightMm": 60.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.348,
        kgPerPiece: 44.09,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 235؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:1",
        label: "مستطیل 40×60×۱mm | ۶m: ۹٫۲۳kg، ۱۲m: ۱۸٫۴۶kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.539,
        kgPerPiece: 9.23,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 236؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:1.25",
        label: "مستطیل 40×60×۱٫۲۵mm | ۶m: ۱۱٫۴۸kg، ۱۲m: ۲۲٫۹۶kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.913,
        kgPerPiece: 11.48,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 237؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:1.5",
        label: "مستطیل 40×60×۱٫۵mm | ۶m: ۱۳٫۷۱kg، ۱۲m: ۲۷٫۴۱kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.284,
        kgPerPiece: 13.71,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 238؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:2",
        label: "مستطیل 40×60×۲mm | ۶m: ۱۸٫۰۹kg، ۱۲m: ۳۶٫۱۷kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.014,
        kgPerPiece: 18.09,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 239؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:2.5",
        label: "مستطیل 40×60×۲٫۵mm | ۶m: ۲۲٫۳۷kg، ۱۲m: ۴۴٫۷۴kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.729,
        kgPerPiece: 22.37,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 240؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:3",
        label: "مستطیل 40×60×۳mm | ۶m: ۲۶٫۵۶kg، ۱۲m: ۵۳٫۱۳kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.427,
        kgPerPiece: 26.56,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 241؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:4",
        label: "مستطیل 40×60×۴mm | ۶m: ۳۴٫۶۷kg، ۱۲m: ۶۹٫۳۳kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.778,
        kgPerPiece: 34.67,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 242؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:5",
        label: "مستطیل 40×60×۵mm | ۶m: ۴۲٫۳۹kg، ۱۲m: ۸۴٫۷۸kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.065,
        kgPerPiece: 42.39,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 243؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:60:6",
        label: "مستطیل 40×60×۶mm | ۶m: ۴۹٫۷۴kg، ۱۲m: ۹۹٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 60.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.29,
        kgPerPiece: 49.74,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 244؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:1",
        label: "مستطیل 50×60×۱mm | ۶m: ۱۰٫۱۷kg، ۱۲m: ۲۰٫۳۵kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.696,
        kgPerPiece: 10.17,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 245؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:1.25",
        label: "مستطیل 50×60×۱٫۲۵mm | ۶m: ۱۲٫۶۶kg، ۱۲m: ۲۵٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.11,
        kgPerPiece: 12.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 246؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:1.5",
        label: "مستطیل 50×60×۱٫۵mm | ۶m: ۱۵٫۱۲kg، ۱۲m: ۳۰٫۲۴kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.52,
        kgPerPiece: 15.12,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 247؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:2",
        label: "مستطیل 50×60×۲mm | ۶m: ۱۹٫۹۷kg، ۱۲m: ۳۹٫۹۴kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.328,
        kgPerPiece: 19.97,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 248؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:2.5",
        label: "مستطیل 50×60×۲٫۵mm | ۶m: ۲۴٫۷۳kg، ۱۲m: ۴۹٫۴۵kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.121,
        kgPerPiece: 24.73,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 249؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:3",
        label: "مستطیل 50×60×۳mm | ۶m: ۲۹٫۳۹kg، ۱۲m: ۵۸٫۷۸kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.898,
        kgPerPiece: 29.39,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 250؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:4",
        label: "مستطیل 50×60×۴mm | ۶m: ۳۸٫۴۳kg، ۱۲m: ۷۶٫۸۷kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.406,
        kgPerPiece: 38.43,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 251؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:5",
        label: "مستطیل 50×60×۵mm | ۶m: ۴۷٫۱kg، ۱۲m: ۹۴٫۲kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.85,
        kgPerPiece: 47.1,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 252؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:60:6",
        label: "مستطیل 50×60×۶mm | ۶m: ۵۵٫۳۹kg، ۱۲m: ۱۱۰٫۷۸kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 60.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 9.232,
        kgPerPiece: 55.39,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 253؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:1",
        label: "مستطیل 40×80×۱mm | ۶m: ۱۱٫۱۲kg، ۱۲m: ۲۲٫۲۳kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.853,
        kgPerPiece: 11.12,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 254؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:1.25",
        label: "مستطیل 40×80×۱٫۲۵mm | ۶m: ۱۳٫۸۴kg، ۱۲m: ۲۷٫۶۷kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.306,
        kgPerPiece: 13.84,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 255؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:1.5",
        label: "مستطیل 40×80×۱٫۵mm | ۶m: ۱۶٫۵۳kg، ۱۲m: ۳۳٫۰۶kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.755,
        kgPerPiece: 16.53,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 256؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:2",
        label: "مستطیل 40×80×۲mm | ۶m: ۲۱٫۸۵kg، ۱۲m: ۴۳٫۷۱kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.642,
        kgPerPiece: 21.85,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 257؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:2.5",
        label: "مستطیل 40×80×۲٫۵mm | ۶m: ۲۷٫۰۸kg، ۱۲m: ۵۴٫۱۶kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.514,
        kgPerPiece: 27.08,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 258؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:3",
        label: "مستطیل 40×80×۳mm | ۶m: ۳۲٫۲۲kg، ۱۲m: ۶۴٫۴۳kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.369,
        kgPerPiece: 32.22,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 259؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:4",
        label: "مستطیل 40×80×۴mm | ۶m: ۴۲٫۲kg، ۱۲m: ۸۴٫۴kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.034,
        kgPerPiece: 42.2,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 260؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:5",
        label: "مستطیل 40×80×۵mm | ۶m: ۵۱٫۸۱kg، ۱۲m: ۱۰۳٫۶۲kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.635,
        kgPerPiece: 51.81,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 261؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:80:6",
        label: "مستطیل 40×80×۶mm | ۶m: ۶۱٫۰۴kg، ۱۲m: ۱۲۲٫۰۸kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 80.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.174,
        kgPerPiece: 61.04,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 262؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:1",
        label: "مستطیل 60×80×۱mm | ۶m: ۱۳kg، ۱۲m: ۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.167,
        kgPerPiece: 13.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 263؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:1.25",
        label: "مستطیل 60×80×۱٫۲۵mm | ۶m: ۱۶٫۱۹kg، ۱۲m: ۳۲٫۳۸kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.698,
        kgPerPiece: 16.19,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 264؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:1.5",
        label: "مستطیل 60×80×۱٫۵mm | ۶m: ۱۹٫۳۶kg، ۱۲m: ۳۸٫۷۲kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.226,
        kgPerPiece: 19.36,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 265؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:2",
        label: "مستطیل 60×80×۲mm | ۶m: ۲۵٫۶۲kg، ۱۲m: ۵۱٫۲۴kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.27,
        kgPerPiece: 25.62,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 266؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:2.5",
        label: "مستطیل 60×80×۲٫۵mm | ۶m: ۳۱٫۷۹kg، ۱۲m: ۶۳٫۵۸kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.299,
        kgPerPiece: 31.79,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 267؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:3",
        label: "مستطیل 60×80×۳mm | ۶m: ۳۷٫۸۷kg، ۱۲m: ۷۵٫۷۴kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.311,
        kgPerPiece: 37.87,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 268؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:4",
        label: "مستطیل 60×80×۴mm | ۶m: ۴۹٫۷۴kg، ۱۲m: ۹۹٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.29,
        kgPerPiece: 49.74,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 269؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:5",
        label: "مستطیل 60×80×۵mm | ۶m: ۶۱٫۲۳kg، ۱۲m: ۱۲۲٫۴۶kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.205,
        kgPerPiece: 61.23,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 270؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:80:6",
        label: "مستطیل 60×80×۶mm | ۶m: ۷۲٫۳۵kg، ۱۲m: ۱۴۴٫۶۹kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 80.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.058,
        kgPerPiece: 72.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 271؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:1",
        label: "مستطیل 40×100×۱mm | ۶m: ۱۳kg، ۱۲m: ۲۶kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.167,
        kgPerPiece: 13.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 272؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:1.25",
        label: "مستطیل 40×100×۱٫۲۵mm | ۶m: ۱۶٫۱۹kg، ۱۲m: ۳۲٫۳۸kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.698,
        kgPerPiece: 16.19,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 273؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:1.5",
        label: "مستطیل 40×100×۱٫۵mm | ۶m: ۱۹٫۳۶kg، ۱۲m: ۳۸٫۷۲kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.226,
        kgPerPiece: 19.36,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 274؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:2",
        label: "مستطیل 40×100×۲mm | ۶m: ۲۵٫۶۲kg، ۱۲m: ۵۱٫۲۴kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.27,
        kgPerPiece: 25.62,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 275؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:2.5",
        label: "مستطیل 40×100×۲٫۵mm | ۶m: ۳۱٫۷۹kg، ۱۲m: ۶۳٫۵۸kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.299,
        kgPerPiece: 31.79,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 276؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:3",
        label: "مستطیل 40×100×۳mm | ۶m: ۳۷٫۸۷kg، ۱۲m: ۷۵٫۷۴kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.311,
        kgPerPiece: 37.87,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 277؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:4",
        label: "مستطیل 40×100×۴mm | ۶m: ۴۹٫۷۴kg، ۱۲m: ۹۹٫۴۸kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.29,
        kgPerPiece: 49.74,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 278؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:5",
        label: "مستطیل 40×100×۵mm | ۶m: ۶۱٫۲۳kg، ۱۲m: ۱۲۲٫۴۶kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.205,
        kgPerPiece: 61.23,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 279؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:40:100:6",
        label: "مستطیل 40×100×۶mm | ۶m: ۷۲٫۳۵kg، ۱۲m: ۱۴۴٫۶۹kg",
        fieldValues: <String, double>{
          "widthMm": 40.0,
          "heightMm": 100.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 12.058,
        kgPerPiece: 72.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 280؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:1",
        label: "مستطیل 50×100×۱mm | ۶m: ۱۳٫۹۴kg، ۱۲m: ۲۷٫۸۸kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.324,
        kgPerPiece: 13.94,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 281؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:1.25",
        label: "مستطیل 50×100×۱٫۲۵mm | ۶m: ۱۷٫۳۷kg، ۱۲m: ۳۴٫۷۴kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.895,
        kgPerPiece: 17.37,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 282؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:1.5",
        label: "مستطیل 50×100×۱٫۵mm | ۶m: ۲۰٫۷۷kg، ۱۲m: ۴۱٫۵۴kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.462,
        kgPerPiece: 20.77,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 283؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:2",
        label: "مستطیل 50×100×۲mm | ۶m: ۲۷٫۵۱kg، ۱۲m: ۵۵٫۰۱kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.584,
        kgPerPiece: 27.51,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 284؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:2.5",
        label: "مستطیل 50×100×۲٫۵mm | ۶m: ۳۴٫۱۵kg، ۱۲m: ۶۸٫۲۹kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.691,
        kgPerPiece: 34.15,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 285؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:3",
        label: "مستطیل 50×100×۳mm | ۶m: ۴۰٫۶۹kg، ۱۲m: ۸۱٫۳۹kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.782,
        kgPerPiece: 40.69,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 286؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:4",
        label: "مستطیل 50×100×۴mm | ۶m: ۵۳٫۵۱kg، ۱۲m: ۱۰۷٫۰۱kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.918,
        kgPerPiece: 53.51,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 287؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:5",
        label: "مستطیل 50×100×۵mm | ۶m: ۶۵٫۹۴kg، ۱۲m: ۱۳۱٫۸۸kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.99,
        kgPerPiece: 65.94,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 288؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:50:100:6",
        label: "مستطیل 50×100×۶mm | ۶m: ۷۸kg، ۱۲m: ۱۵۶kg",
        fieldValues: <String, double>{
          "widthMm": 50.0,
          "heightMm": 100.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 13.0,
        kgPerPiece: 78.0,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 289؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:1",
        label: "مستطیل 60×120×۱mm | ۶m: ۱۶٫۷۷kg، ۱۲m: ۳۳٫۵۴kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.795,
        kgPerPiece: 16.77,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 290؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:1.25",
        label: "مستطیل 60×120×۱٫۲۵mm | ۶m: ۲۰٫۹kg، ۱۲m: ۴۱٫۸kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.483,
        kgPerPiece: 20.9,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 291؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:1.5",
        label: "مستطیل 60×120×۱٫۵mm | ۶m: ۲۵٫۰۱kg، ۱۲m: ۵۰٫۰۲kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.168,
        kgPerPiece: 25.01,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 292؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:2",
        label: "مستطیل 60×120×۲mm | ۶m: ۳۳٫۱۶kg، ۱۲m: ۶۶٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.526,
        kgPerPiece: 33.16,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 293؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:2.5",
        label: "مستطیل 60×120×۲٫۵mm | ۶m: ۴۱٫۲۱kg، ۱۲m: ۸۲٫۴۲kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.869,
        kgPerPiece: 41.21,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 294؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:3",
        label: "مستطیل 60×120×۳mm | ۶m: ۴۹٫۱۷kg، ۱۲m: ۹۸٫۳۴kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.195,
        kgPerPiece: 49.17,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 295؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:4",
        label: "مستطیل 60×120×۴mm | ۶m: ۶۴٫۸۱kg، ۱۲m: ۱۲۹٫۶۲kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.802,
        kgPerPiece: 64.81,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 296؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:5",
        label: "مستطیل 60×120×۵mm | ۶m: ۸۰٫۰۷kg، ۱۲m: ۱۶۰٫۱۴kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 13.345,
        kgPerPiece: 80.07,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 297؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:60:120:6",
        label: "مستطیل 60×120×۶mm | ۶m: ۹۴٫۹۵kg، ۱۲m: ۱۸۹٫۹۱kg",
        fieldValues: <String, double>{
          "widthMm": 60.0,
          "heightMm": 120.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 15.826,
        kgPerPiece: 94.95,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 298؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:1",
        label: "مستطیل 100×150×۱mm | ۶m: ۲۳٫۳۶kg، ۱۲m: ۴۶٫۷۲kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 1.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 3.894,
        kgPerPiece: 23.36,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 299؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:1.25",
        label: "مستطیل 100×150×۱٫۲۵mm | ۶m: ۲۹٫۱۴kg، ۱۲m: ۵۸٫۲۹kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 1.25,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.857,
        kgPerPiece: 29.14,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 300؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:1.5",
        label: "مستطیل 100×150×۱٫۵mm | ۶m: ۳۴٫۹kg، ۱۲m: ۶۹٫۸kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 1.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 5.817,
        kgPerPiece: 34.9,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 301؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:2",
        label: "مستطیل 100×150×۲mm | ۶m: ۴۶٫۳۵kg، ۱۲m: ۹۲٫۶۹kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 7.724,
        kgPerPiece: 46.35,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 302؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:2.5",
        label: "مستطیل 100×150×۲٫۵mm | ۶m: ۵۷٫۷kg، ۱۲m: ۱۱۵٫۳۹kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 2.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 9.616,
        kgPerPiece: 57.7,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 303؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:3",
        label: "مستطیل 100×150×۳mm | ۶m: ۶۸٫۹۵kg، ۱۲m: ۱۳۷٫۹۱kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 11.492,
        kgPerPiece: 68.95,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 304؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:4",
        label: "مستطیل 100×150×۴mm | ۶m: ۹۱٫۱۹kg، ۱۲m: ۱۸۲٫۳۷kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 15.198,
        kgPerPiece: 91.19,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 305؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:5",
        label: "مستطیل 100×150×۵mm | ۶m: ۱۱۳٫۰۴kg، ۱۲m: ۲۲۶٫۰۸kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 18.84,
        kgPerPiece: 113.04,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 306؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "rhs:rect:100:150:6",
        label: "مستطیل 100×150×۶mm | ۶m: ۱۳۴٫۵۲kg، ۱۲m: ۲۶۹٫۰۴kg",
        fieldValues: <String, double>{
          "widthMm": 100.0,
          "heightMm": 150.0,
          "thicknessMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 22.42,
        kgPerPiece: 134.52,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «قوطی»، ردیف 307؛ S06 | محاسبه مقطع مستطیلی ساده؛ گوشه خمیده و ضخامت واقعی/کارخانه لحاظ نشده"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:120",
        label: "نمونه بازار | جهان | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.25,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 120؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:121",
        label: "نمونه بازار | نیکان | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.22,
        kgPerPiece: 7.32,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 121؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:122",
        label: "نمونه بازار | تهران شرق | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.25,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 122؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:123",
        label: "نمونه بازار | کچو | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۳۲kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.22,
        kgPerPiece: 7.32,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 123؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:124",
        label:
            "نمونه بازار | فولاد مبارکه (ورق مصرفی) | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.25,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 124؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:125",
        label: "نمونه بازار | جباری | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.25,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 125؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:126",
        label: "نمونه بازار | کیان پرشیا | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.25,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 126؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:127",
        label: "نمونه بازار | علویجه | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵۳kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.255,
        kgPerPiece: 7.53,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 127؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:128",
        label: "نمونه بازار | پایا | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.25,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 128؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:129",
        label: "نمونه بازار | کیهان | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.25,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 129؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
    QuickCalculatorExcelPreset(
        id: "market:rhs:130",
        label: "نمونه بازار | یاران | قوطی ۲۰×۲۰×۲mm، شاخه ۶m: ۷٫۵kg",
        fieldValues: <String, double>{
          "widthMm": 20.0,
          "heightMm": 20.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.25,
        kgPerPiece: 7.5,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 130؛ S19 | مقایسه نمونه فروشگاهی؛ فرمول نظری با گوشه ساده محاسبه شده است"),
  ],
  "beam": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "beam:IPE:80",
        label: "IPE ۸ (سایز ۸۰mm) | شاخه ۱۲m: ۷۲kg، ۶kg/m",
        fieldValues: <String, double>{"kgPerMetre": 6.0, "pieceLengthM": 12.0},
        kgPerMetre: 6.0,
        kgPerPiece: 72.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 5؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:100",
        label: "IPE ۱۰ (سایز ۱۰۰mm) | شاخه ۱۲m: ۹۷٫۲kg، ۸٫۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 8.1, "pieceLengthM": 12.0},
        kgPerMetre: 8.1,
        kgPerPiece: 97.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 6؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:120",
        label: "IPE ۱۲ (سایز ۱۲۰mm) | شاخه ۱۲m: ۱۲۴٫۸kg، ۱۰٫۴kg/m",
        fieldValues: <String, double>{"kgPerMetre": 10.4, "pieceLengthM": 12.0},
        kgPerMetre: 10.4,
        kgPerPiece: 124.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 7؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:140",
        label: "IPE ۱۴ (سایز ۱۴۰mm) | شاخه ۱۲m: ۱۵۴٫۸kg، ۱۲٫۹kg/m",
        fieldValues: <String, double>{"kgPerMetre": 12.9, "pieceLengthM": 12.0},
        kgPerMetre: 12.9,
        kgPerPiece: 154.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 8؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:160",
        label: "IPE ۱۶ (سایز ۱۶۰mm) | شاخه ۱۲m: ۱۸۹٫۶kg، ۱۵٫۸kg/m",
        fieldValues: <String, double>{"kgPerMetre": 15.8, "pieceLengthM": 12.0},
        kgPerMetre: 15.8,
        kgPerPiece: 189.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 9؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:180",
        label: "IPE ۱۸ (سایز ۱۸۰mm) | شاخه ۱۲m: ۲۲۵٫۶kg، ۱۸٫۸kg/m",
        fieldValues: <String, double>{"kgPerMetre": 18.8, "pieceLengthM": 12.0},
        kgPerMetre: 18.8,
        kgPerPiece: 225.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 10؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:200",
        label: "IPE ۲۰ (سایز ۲۰۰mm) | شاخه ۱۲m: ۲۶۸٫۸kg، ۲۲٫۴kg/m",
        fieldValues: <String, double>{"kgPerMetre": 22.4, "pieceLengthM": 12.0},
        kgPerMetre: 22.4,
        kgPerPiece: 268.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 11؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:220",
        label: "IPE ۲۲ (سایز ۲۲۰mm) | شاخه ۱۲m: ۳۱۴٫۴kg، ۲۶٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 26.2, "pieceLengthM": 12.0},
        kgPerMetre: 26.2,
        kgPerPiece: 314.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 12؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:240",
        label: "IPE ۲۴ (سایز ۲۴۰mm) | شاخه ۱۲m: ۳۶۸٫۴kg، ۳۰٫۷kg/m",
        fieldValues: <String, double>{"kgPerMetre": 30.7, "pieceLengthM": 12.0},
        kgPerMetre: 30.7,
        kgPerPiece: 368.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 13؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:270",
        label: "IPE ۲۷ (سایز ۲۷۰mm) | شاخه ۱۲m: ۴۳۳٫۲kg، ۳۶٫۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 36.1, "pieceLengthM": 12.0},
        kgPerMetre: 36.1,
        kgPerPiece: 433.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 14؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:300",
        label: "IPE ۳۰ (سایز ۳۰۰mm) | شاخه ۱۲m: ۵۰۶٫۴kg، ۴۲٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 42.2, "pieceLengthM": 12.0},
        kgPerMetre: 42.2,
        kgPerPiece: 506.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 15؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:330",
        label: "IPE ۳۳ (سایز ۳۳۰mm) | شاخه ۱۲m: ۵۸۹٫۲kg، ۴۹٫۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 49.1, "pieceLengthM": 12.0},
        kgPerMetre: 49.1,
        kgPerPiece: 589.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 16؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:360",
        label: "IPE ۳۶ (سایز ۳۶۰mm) | شاخه ۱۲m: ۶۸۵٫۲kg، ۵۷٫۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 57.1, "pieceLengthM": 12.0},
        kgPerMetre: 57.1,
        kgPerPiece: 685.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 17؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:400",
        label: "IPE ۴۰ (سایز ۴۰۰mm) | شاخه ۱۲m: ۷۹۵٫۶kg، ۶۶٫۳kg/m",
        fieldValues: <String, double>{"kgPerMetre": 66.3, "pieceLengthM": 12.0},
        kgPerMetre: 66.3,
        kgPerPiece: 795.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 18؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:450",
        label: "IPE ۴۵ (سایز ۴۵۰mm) | شاخه ۱۲m: ۹۳۱٫۲kg، ۷۷٫۶kg/m",
        fieldValues: <String, double>{"kgPerMetre": 77.6, "pieceLengthM": 12.0},
        kgPerMetre: 77.6,
        kgPerPiece: 931.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 19؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:500",
        label: "IPE ۵۰ (سایز ۵۰۰mm) | شاخه ۱۲m: ۱۰۸۸٫۴kg، ۹۰٫۷kg/m",
        fieldValues: <String, double>{"kgPerMetre": 90.7, "pieceLengthM": 12.0},
        kgPerMetre: 90.7,
        kgPerPiece: 1088.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 20؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:550",
        label: "IPE ۵۵ (سایز ۵۵۰mm) | شاخه ۱۲m: ۱۲۷۲kg، ۱۰۶kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 106.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 106.0,
        kgPerPiece: 1272.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 21؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:IPE:600",
        label: "IPE ۶۰ (سایز ۶۰۰mm) | شاخه ۱۲m: ۱۴۶۴kg، ۱۲۲kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 122.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 122.0,
        kgPerPiece: 1464.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 22؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:80",
        label: "INP ۸ (سایز ۸۰mm) | شاخه ۱۲m: ۷۱٫۳kg، ۵٫۹۴kg/m",
        fieldValues: <String, double>{"kgPerMetre": 5.94, "pieceLengthM": 12.0},
        kgPerMetre: 5.94,
        kgPerPiece: 71.3,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 23؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:100",
        label: "INP ۱۰ (سایز ۱۰۰mm) | شاخه ۱۲m: ۱۰۰٫۱kg، ۸٫۳۴kg/m",
        fieldValues: <String, double>{"kgPerMetre": 8.34, "pieceLengthM": 12.0},
        kgPerMetre: 8.34,
        kgPerPiece: 100.1,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 24؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:120",
        label: "INP ۱۲ (سایز ۱۲۰mm) | شاخه ۱۲m: ۱۳۳٫۲kg، ۱۱٫۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 11.1, "pieceLengthM": 12.0},
        kgPerMetre: 11.1,
        kgPerPiece: 133.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 25؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:140",
        label: "INP ۱۴ (سایز ۱۴۰mm) | شاخه ۱۲m: ۱۷۱٫۶kg، ۱۴٫۳kg/m",
        fieldValues: <String, double>{"kgPerMetre": 14.3, "pieceLengthM": 12.0},
        kgPerMetre: 14.3,
        kgPerPiece: 171.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 26؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:160",
        label: "INP ۱۶ (سایز ۱۶۰mm) | شاخه ۱۲m: ۲۱۴٫۸kg، ۱۷٫۹kg/m",
        fieldValues: <String, double>{"kgPerMetre": 17.9, "pieceLengthM": 12.0},
        kgPerMetre: 17.9,
        kgPerPiece: 214.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 27؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:180",
        label: "INP ۱۸ (سایز ۱۸۰mm) | شاخه ۱۲m: ۲۶۲٫۸kg، ۲۱٫۹kg/m",
        fieldValues: <String, double>{"kgPerMetre": 21.9, "pieceLengthM": 12.0},
        kgPerMetre: 21.9,
        kgPerPiece: 262.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 28؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:200",
        label: "INP ۲۰ (سایز ۲۰۰mm) | شاخه ۱۲m: ۳۱۴٫۴kg، ۲۶٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 26.2, "pieceLengthM": 12.0},
        kgPerMetre: 26.2,
        kgPerPiece: 314.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 29؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:220",
        label: "INP ۲۲ (سایز ۲۲۰mm) | شاخه ۱۲m: ۳۷۳٫۲kg، ۳۱٫۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 31.1, "pieceLengthM": 12.0},
        kgPerMetre: 31.1,
        kgPerPiece: 373.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 30؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:240",
        label: "INP ۲۴ (سایز ۲۴۰mm) | شاخه ۱۲m: ۴۳۴٫۴kg، ۳۶٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 36.2, "pieceLengthM": 12.0},
        kgPerMetre: 36.2,
        kgPerPiece: 434.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 31؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:260",
        label: "INP ۲۶ (سایز ۲۶۰mm) | شاخه ۱۲m: ۵۰۲٫۸kg، ۴۱٫۹kg/m",
        fieldValues: <String, double>{"kgPerMetre": 41.9, "pieceLengthM": 12.0},
        kgPerMetre: 41.9,
        kgPerPiece: 502.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 32؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:280",
        label: "INP ۲۸ (سایز ۲۸۰mm) | شاخه ۱۲m: ۵۷۴٫۸kg، ۴۷٫۹kg/m",
        fieldValues: <String, double>{"kgPerMetre": 47.9, "pieceLengthM": 12.0},
        kgPerMetre: 47.9,
        kgPerPiece: 574.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 33؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:300",
        label: "INP ۳۰ (سایز ۳۰۰mm) | شاخه ۱۲m: ۶۵۰٫۴kg، ۵۴٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 54.2, "pieceLengthM": 12.0},
        kgPerMetre: 54.2,
        kgPerPiece: 650.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 34؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:320",
        label: "INP ۳۲ (سایز ۳۲۰mm) | شاخه ۱۲m: ۷۳۲kg، ۶۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 61.0, "pieceLengthM": 12.0},
        kgPerMetre: 61.0,
        kgPerPiece: 732.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 35؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:340",
        label: "INP ۳۴ (سایز ۳۴۰mm) | شاخه ۱۲m: ۸۱۶kg، ۶۸kg/m",
        fieldValues: <String, double>{"kgPerMetre": 68.0, "pieceLengthM": 12.0},
        kgPerMetre: 68.0,
        kgPerPiece: 816.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 36؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:360",
        label: "INP ۳۶ (سایز ۳۶۰mm) | شاخه ۱۲m: ۹۱۳٫۲kg، ۷۶٫۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 76.1, "pieceLengthM": 12.0},
        kgPerMetre: 76.1,
        kgPerPiece: 913.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 37؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "beam:INP:400",
        label: "INP ۴۰ (سایز ۴۰۰mm) | شاخه ۱۲m: ۱۱۰۸٫۸kg، ۹۲٫۴kg/m",
        fieldValues: <String, double>{"kgPerMetre": 92.4, "pieceLengthM": 12.0},
        kgPerMetre: 92.4,
        kgPerPiece: 1108.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 38؛ S08 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "market:beam:94",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۱۲، شاخه ۱۲m: ۱۲۵kg",
        fieldValues: <String, double>{
          "kgPerMetre": 10.4166666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 10.4166666667,
        kgPerPiece: 125.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 94؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:95",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۱۴، شاخه ۱۲m: ۱۵۵kg",
        fieldValues: <String, double>{
          "kgPerMetre": 12.9166666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 12.9166666667,
        kgPerPiece: 155.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 95؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:96",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۱۶، شاخه ۱۲m: ۱۹۰kg",
        fieldValues: <String, double>{
          "kgPerMetre": 15.8333333333,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 15.8333333333,
        kgPerPiece: 190.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 96؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:97",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۱۸، شاخه ۱۲m: ۲۲۶kg",
        fieldValues: <String, double>{
          "kgPerMetre": 18.8333333333,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 18.8333333333,
        kgPerPiece: 226.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 97؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:98",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۲۰، شاخه ۱۲m: ۲۶۹kg",
        fieldValues: <String, double>{
          "kgPerMetre": 22.4166666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 22.4166666667,
        kgPerPiece: 269.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 98؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:99",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۲۲، شاخه ۱۲m: ۳۱۵kg",
        fieldValues: <String, double>{
          "kgPerMetre": 26.25,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 26.25,
        kgPerPiece: 315.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 99؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:100",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۲۴، شاخه ۱۲m: ۳۶۹kg",
        fieldValues: <String, double>{
          "kgPerMetre": 30.75,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 30.75,
        kgPerPiece: 369.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 100؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:101",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۲۷، شاخه ۱۲m: ۴۳۴kg",
        fieldValues: <String, double>{
          "kgPerMetre": 36.1666666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 36.1666666667,
        kgPerPiece: 434.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 101؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:102",
        label: "نمونه بازار | ذوب‌آهن اصفهان | IPE ۳۰، شاخه ۱۲m: ۵۰۷kg",
        fieldValues: <String, double>{
          "kgPerMetre": 42.25,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 42.25,
        kgPerPiece: 507.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 102؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:103",
        label: "نمونه بازار | فایکو | IPE ۱۴، شاخه ۱۲m: ۱۳۰kg",
        fieldValues: <String, double>{
          "kgPerMetre": 10.8333333333,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 10.8333333333,
        kgPerPiece: 130.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 103؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:104",
        label: "نمونه بازار | فایکو | IPE ۱۶، شاخه ۱۲m: ۱۷۰kg",
        fieldValues: <String, double>{
          "kgPerMetre": 14.1666666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 14.1666666667,
        kgPerPiece: 170.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 104؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:105",
        label: "نمونه بازار | فایکو | IPE ۱۸، شاخه ۱۲m: ۲۱۰kg",
        fieldValues: <String, double>{"kgPerMetre": 17.5, "pieceLengthM": 12.0},
        kgPerMetre: 17.5,
        kgPerPiece: 210.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 105؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:106",
        label: "نمونه بازار | فایکو | IPE ۲۰، شاخه ۱۲m: ۲۲۵kg",
        fieldValues: <String, double>{
          "kgPerMetre": 18.75,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 18.75,
        kgPerPiece: 225.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 106؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:107",
        label: "نمونه بازار | فایکو | IPE ۲۲، شاخه ۱۲m: ۳۰۰kg",
        fieldValues: <String, double>{"kgPerMetre": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 25.0,
        kgPerPiece: 300.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 107؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:108",
        label: "نمونه بازار | فایکو | IPE ۲۴، شاخه ۱۲m: ۳۵۰kg",
        fieldValues: <String, double>{
          "kgPerMetre": 29.1666666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 29.1666666667,
        kgPerPiece: 350.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 108؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:109",
        label: "نمونه بازار | فولاد یزد | IPE ۱۴، شاخه ۱۲m: ۱۴۷kg",
        fieldValues: <String, double>{
          "kgPerMetre": 12.25,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 12.25,
        kgPerPiece: 147.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 109؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:110",
        label: "نمونه بازار | فولاد یزد | IPE ۱۶، شاخه ۱۲m: ۱۸۰kg",
        fieldValues: <String, double>{"kgPerMetre": 15.0, "pieceLengthM": 12.0},
        kgPerMetre: 15.0,
        kgPerPiece: 180.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 110؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:111",
        label: "نمونه بازار | فولاد یزد | IPE ۱۸، شاخه ۱۲m: ۲۱۴kg",
        fieldValues: <String, double>{
          "kgPerMetre": 17.8333333333,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 17.8333333333,
        kgPerPiece: 214.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 111؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:112",
        label: "نمونه بازار | فولاد یزد | IPE ۲۰، شاخه ۱۲m: ۲۵۷kg",
        fieldValues: <String, double>{
          "kgPerMetre": 21.4166666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 21.4166666667,
        kgPerPiece: 257.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 112؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:113",
        label: "نمونه بازار | فولاد یزد | IPE ۲۲، شاخه ۱۲m: ۳۰۰kg",
        fieldValues: <String, double>{"kgPerMetre": 25.0, "pieceLengthM": 12.0},
        kgPerMetre: 25.0,
        kgPerPiece: 300.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 113؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:114",
        label: "نمونه بازار | فولاد یزد | IPE ۲۴، شاخه ۱۲m: ۳۵۰kg",
        fieldValues: <String, double>{
          "kgPerMetre": 29.1666666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 29.1666666667,
        kgPerPiece: 350.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 114؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:115",
        label: "نمونه بازار | آریان فولاد | IPE ۱۴، شاخه ۱۲m: ۱۴۰kg",
        fieldValues: <String, double>{
          "kgPerMetre": 11.6666666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 11.6666666667,
        kgPerPiece: 140.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 115؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:116",
        label: "نمونه بازار | آریان فولاد | IPE ۱۶، شاخه ۱۲m: ۱۷۵kg",
        fieldValues: <String, double>{
          "kgPerMetre": 14.5833333333,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 14.5833333333,
        kgPerPiece: 175.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 116؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:117",
        label: "نمونه بازار | آریان فولاد | IPE ۱۸، شاخه ۱۲m: ۲۱۵kg",
        fieldValues: <String, double>{
          "kgPerMetre": 17.9166666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 17.9166666667,
        kgPerPiece: 215.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 117؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:118",
        label: "نمونه بازار | آریان فولاد | IPE ۲۰، شاخه ۱۲m: ۲۵۰kg",
        fieldValues: <String, double>{
          "kgPerMetre": 20.8333333333,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 20.8333333333,
        kgPerPiece: 250.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 118؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
    QuickCalculatorExcelPreset(
        id: "market:beam:119",
        label: "نمونه بازار | آریان فولاد | IPE ۲۲، شاخه ۱۲m: ۳۰۵kg",
        fieldValues: <String, double>{
          "kgPerMetre": 25.4166666667,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 25.4166666667,
        kgPerPiece: 305.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «نمونه وزن بازار»، ردیف 119؛ S18 | نمونه وزن منتشرشده؛ برخی داده‌های فروشگاهی با هم اختلاف دارند، ملاک نهایی برگه/باسکول است"),
  ],
  "hbeam": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:100",
        label: "HEA ۱۰ (سایز ۱۰۰mm) | شاخه ۱۲m: ۲۰۰٫۴kg، ۱۶٫۷kg/m",
        fieldValues: <String, double>{"kgPerMetre": 16.7, "pieceLengthM": 12.0},
        kgPerMetre: 16.7,
        kgPerPiece: 200.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 39؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:120",
        label: "HEA ۱۲ (سایز ۱۲۰mm) | شاخه ۱۲m: ۲۳۸٫۸kg، ۱۹٫۹kg/m",
        fieldValues: <String, double>{"kgPerMetre": 19.9, "pieceLengthM": 12.0},
        kgPerMetre: 19.9,
        kgPerPiece: 238.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 40؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:140",
        label: "HEA ۱۴ (سایز ۱۴۰mm) | شاخه ۱۲m: ۲۹۶٫۴kg، ۲۴٫۷kg/m",
        fieldValues: <String, double>{"kgPerMetre": 24.7, "pieceLengthM": 12.0},
        kgPerMetre: 24.7,
        kgPerPiece: 296.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 41؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:160",
        label: "HEA ۱۶ (سایز ۱۶۰mm) | شاخه ۱۲m: ۳۶۴٫۸kg، ۳۰٫۴kg/m",
        fieldValues: <String, double>{"kgPerMetre": 30.4, "pieceLengthM": 12.0},
        kgPerMetre: 30.4,
        kgPerPiece: 364.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 42؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:180",
        label: "HEA ۱۸ (سایز ۱۸۰mm) | شاخه ۱۲m: ۴۲۶kg، ۳۵٫۵kg/m",
        fieldValues: <String, double>{"kgPerMetre": 35.5, "pieceLengthM": 12.0},
        kgPerMetre: 35.5,
        kgPerPiece: 426.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 43؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:200",
        label: "HEA ۲۰ (سایز ۲۰۰mm) | شاخه ۱۲m: ۵۰۷٫۶kg، ۴۲٫۳kg/m",
        fieldValues: <String, double>{"kgPerMetre": 42.3, "pieceLengthM": 12.0},
        kgPerMetre: 42.3,
        kgPerPiece: 507.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 44؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:220",
        label: "HEA ۲۲ (سایز ۲۲۰mm) | شاخه ۱۲m: ۶۰۶kg، ۵۰٫۵kg/m",
        fieldValues: <String, double>{"kgPerMetre": 50.5, "pieceLengthM": 12.0},
        kgPerMetre: 50.5,
        kgPerPiece: 606.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 45؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:240",
        label: "HEA ۲۴ (سایز ۲۴۰mm) | شاخه ۱۲m: ۷۲۳٫۶kg، ۶۰٫۳kg/m",
        fieldValues: <String, double>{"kgPerMetre": 60.3, "pieceLengthM": 12.0},
        kgPerMetre: 60.3,
        kgPerPiece: 723.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 46؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:260",
        label: "HEA ۲۶ (سایز ۲۶۰mm) | شاخه ۱۲m: ۸۱۸٫۴kg، ۶۸٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 68.2, "pieceLengthM": 12.0},
        kgPerMetre: 68.2,
        kgPerPiece: 818.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 47؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:280",
        label: "HEA ۲۸ (سایز ۲۸۰mm) | شاخه ۱۲m: ۹۱۶٫۸kg، ۷۶٫۴kg/m",
        fieldValues: <String, double>{"kgPerMetre": 76.4, "pieceLengthM": 12.0},
        kgPerMetre: 76.4,
        kgPerPiece: 916.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 48؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:300",
        label: "HEA ۳۰ (سایز ۳۰۰mm) | شاخه ۱۲m: ۱۰۵۹٫۶kg، ۸۸٫۳kg/m",
        fieldValues: <String, double>{"kgPerMetre": 88.3, "pieceLengthM": 12.0},
        kgPerMetre: 88.3,
        kgPerPiece: 1059.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 49؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:320",
        label: "HEA ۳۲ (سایز ۳۲۰mm) | شاخه ۱۲m: ۱۱۷۱٫۲kg، ۹۷٫۶kg/m",
        fieldValues: <String, double>{"kgPerMetre": 97.6, "pieceLengthM": 12.0},
        kgPerMetre: 97.6,
        kgPerPiece: 1171.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 50؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:340",
        label: "HEA ۳۴ (سایز ۳۴۰mm) | شاخه ۱۲m: ۱۲۶۰kg، ۱۰۵kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 105.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 105.0,
        kgPerPiece: 1260.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 51؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:360",
        label: "HEA ۳۶ (سایز ۳۶۰mm) | شاخه ۱۲m: ۱۳۴۴kg، ۱۱۲kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 112.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 112.0,
        kgPerPiece: 1344.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 52؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:400",
        label: "HEA ۴۰ (سایز ۴۰۰mm) | شاخه ۱۲m: ۱۵۰۰kg، ۱۲۵kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 125.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 125.0,
        kgPerPiece: 1500.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 53؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:450",
        label: "HEA ۴۵ (سایز ۴۵۰mm) | شاخه ۱۲m: ۱۶۸۰kg، ۱۴۰kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 140.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 140.0,
        kgPerPiece: 1680.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 54؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:500",
        label: "HEA ۵۰ (سایز ۵۰۰mm) | شاخه ۱۲m: ۱۸۶۰kg، ۱۵۵kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 155.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 155.0,
        kgPerPiece: 1860.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 55؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:550",
        label: "HEA ۵۵ (سایز ۵۵۰mm) | شاخه ۱۲m: ۱۹۹۲kg، ۱۶۶kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 166.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 166.0,
        kgPerPiece: 1992.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 56؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:600",
        label: "HEA ۶۰ (سایز ۶۰۰mm) | شاخه ۱۲m: ۲۱۳۶kg، ۱۷۸kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 178.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 178.0,
        kgPerPiece: 2136.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 57؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:650",
        label: "HEA ۶۵ (سایز ۶۵۰mm) | شاخه ۱۲m: ۲۲۸۰kg، ۱۹۰kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 190.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 190.0,
        kgPerPiece: 2280.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 58؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:700",
        label: "HEA ۷۰ (سایز ۷۰۰mm) | شاخه ۱۲m: ۲۴۴۸kg، ۲۰۴kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 204.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 204.0,
        kgPerPiece: 2448.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 59؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:800",
        label: "HEA ۸۰ (سایز ۸۰۰mm) | شاخه ۱۲m: ۲۶۸۸kg، ۲۲۴kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 224.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 224.0,
        kgPerPiece: 2688.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 60؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:900",
        label: "HEA ۹۰ (سایز ۹۰۰mm) | شاخه ۱۲m: ۳۰۲۴kg، ۲۵۲kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 252.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 252.0,
        kgPerPiece: 3024.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 61؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEA/هاش سبک:1000",
        label: "HEA ۱۰۰ (سایز ۱۰۰۰mm) | شاخه ۱۲m: ۳۲۶۴kg، ۲۷۲kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 272.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 272.0,
        kgPerPiece: 3264.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 62؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:100",
        label: "HEB ۱۰ (سایز ۱۰۰mm) | شاخه ۱۲m: ۲۴۴٫۸kg، ۲۰٫۴kg/m",
        fieldValues: <String, double>{"kgPerMetre": 20.4, "pieceLengthM": 12.0},
        kgPerMetre: 20.4,
        kgPerPiece: 244.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 63؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:120",
        label: "HEB ۱۲ (سایز ۱۲۰mm) | شاخه ۱۲m: ۳۲۰٫۴kg، ۲۶٫۷kg/m",
        fieldValues: <String, double>{"kgPerMetre": 26.7, "pieceLengthM": 12.0},
        kgPerMetre: 26.7,
        kgPerPiece: 320.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 64؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:140",
        label: "HEB ۱۴ (سایز ۱۴۰mm) | شاخه ۱۲m: ۴۰۴٫۴kg، ۳۳٫۷kg/m",
        fieldValues: <String, double>{"kgPerMetre": 33.7, "pieceLengthM": 12.0},
        kgPerMetre: 33.7,
        kgPerPiece: 404.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 65؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:160",
        label: "HEB ۱۶ (سایز ۱۶۰mm) | شاخه ۱۲m: ۵۱۱٫۲kg، ۴۲٫۶kg/m",
        fieldValues: <String, double>{"kgPerMetre": 42.6, "pieceLengthM": 12.0},
        kgPerMetre: 42.6,
        kgPerPiece: 511.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 66؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:180",
        label: "HEB ۱۸ (سایز ۱۸۰mm) | شاخه ۱۲m: ۶۱۴٫۴kg، ۵۱٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 51.2, "pieceLengthM": 12.0},
        kgPerMetre: 51.2,
        kgPerPiece: 614.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 67؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:200",
        label: "HEB ۲۰ (سایز ۲۰۰mm) | شاخه ۱۲m: ۷۳۵٫۶kg، ۶۱٫۳kg/m",
        fieldValues: <String, double>{"kgPerMetre": 61.3, "pieceLengthM": 12.0},
        kgPerMetre: 61.3,
        kgPerPiece: 735.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 68؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:220",
        label: "HEB ۲۲ (سایز ۲۲۰mm) | شاخه ۱۲m: ۸۵۸kg، ۷۱٫۵kg/m",
        fieldValues: <String, double>{"kgPerMetre": 71.5, "pieceLengthM": 12.0},
        kgPerMetre: 71.5,
        kgPerPiece: 858.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 69؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:240",
        label: "HEB ۲۴ (سایز ۲۴۰mm) | شاخه ۱۲m: ۹۹۸٫۴kg، ۸۳٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 83.2, "pieceLengthM": 12.0},
        kgPerMetre: 83.2,
        kgPerPiece: 998.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 70؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:260",
        label: "HEB ۲۶ (سایز ۲۶۰mm) | شاخه ۱۲m: ۱۱۱۶kg، ۹۳kg/m",
        fieldValues: <String, double>{"kgPerMetre": 93.0, "pieceLengthM": 12.0},
        kgPerMetre: 93.0,
        kgPerPiece: 1116.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 71؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:280",
        label: "HEB ۲۸ (سایز ۲۸۰mm) | شاخه ۱۲m: ۱۲۳۶kg، ۱۰۳kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 103.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 103.0,
        kgPerPiece: 1236.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 72؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:300",
        label: "HEB ۳۰ (سایز ۳۰۰mm) | شاخه ۱۲m: ۱۴۰۴kg، ۱۱۷kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 117.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 117.0,
        kgPerPiece: 1404.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 73؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:320",
        label: "HEB ۳۲ (سایز ۳۲۰mm) | شاخه ۱۲m: ۱۵۲۴kg، ۱۲۷kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 127.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 127.0,
        kgPerPiece: 1524.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 74؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:340",
        label: "HEB ۳۴ (سایز ۳۴۰mm) | شاخه ۱۲m: ۱۶۰۸kg، ۱۳۴kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 134.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 134.0,
        kgPerPiece: 1608.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 75؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:360",
        label: "HEB ۳۶ (سایز ۳۶۰mm) | شاخه ۱۲m: ۱۷۰۴kg، ۱۴۲kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 142.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 142.0,
        kgPerPiece: 1704.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 76؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:400",
        label: "HEB ۴۰ (سایز ۴۰۰mm) | شاخه ۱۲m: ۱۸۶۰kg، ۱۵۵kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 155.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 155.0,
        kgPerPiece: 1860.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 77؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:450",
        label: "HEB ۴۵ (سایز ۴۵۰mm) | شاخه ۱۲m: ۲۰۵۲kg، ۱۷۱kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 171.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 171.0,
        kgPerPiece: 2052.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 78؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:500",
        label: "HEB ۵۰ (سایز ۵۰۰mm) | شاخه ۱۲m: ۲۲۴۴kg، ۱۸۷kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 187.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 187.0,
        kgPerPiece: 2244.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 79؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:550",
        label: "HEB ۵۵ (سایز ۵۵۰mm) | شاخه ۱۲m: ۲۳۸۸kg، ۱۹۹kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 199.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 199.0,
        kgPerPiece: 2388.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 80؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:600",
        label: "HEB ۶۰ (سایز ۶۰۰mm) | شاخه ۱۲m: ۲۵۴۴kg، ۲۱۲kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 212.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 212.0,
        kgPerPiece: 2544.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 81؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:650",
        label: "HEB ۶۵ (سایز ۶۵۰mm) | شاخه ۱۲m: ۲۷۰۰kg، ۲۲۵kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 225.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 225.0,
        kgPerPiece: 2700.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 82؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:700",
        label: "HEB ۷۰ (سایز ۷۰۰mm) | شاخه ۱۲m: ۲۸۹۲kg، ۲۴۱kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 241.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 241.0,
        kgPerPiece: 2892.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 83؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:800",
        label: "HEB ۸۰ (سایز ۸۰۰mm) | شاخه ۱۲m: ۳۱۴۴kg، ۲۶۲kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 262.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 262.0,
        kgPerPiece: 3144.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 84؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:900",
        label: "HEB ۹۰ (سایز ۹۰۰mm) | شاخه ۱۲m: ۳۴۹۲kg، ۲۹۱kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 291.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 291.0,
        kgPerPiece: 3492.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 85؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEB/هاش سنگین:1000",
        label: "HEB ۱۰۰ (سایز ۱۰۰۰mm) | شاخه ۱۲m: ۳۷۶۸kg، ۳۱۴kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 314.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 314.0,
        kgPerPiece: 3768.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 86؛ S07 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:100",
        label: "HEM ۱۰ (سایز ۱۰۰mm) | شاخه ۱۲m: ۵۰۱٫۶kg، ۴۱٫۸kg/m",
        fieldValues: <String, double>{"kgPerMetre": 41.8, "pieceLengthM": 12.0},
        kgPerMetre: 41.8,
        kgPerPiece: 501.6,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 87؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:120",
        label: "HEM ۱۲ (سایز ۱۲۰mm) | شاخه ۱۲m: ۶۲۵٫۲kg، ۵۲٫۱kg/m",
        fieldValues: <String, double>{"kgPerMetre": 52.1, "pieceLengthM": 12.0},
        kgPerMetre: 52.1,
        kgPerPiece: 625.2,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 88؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:140",
        label: "HEM ۱۴ (سایز ۱۴۰mm) | شاخه ۱۲m: ۷۵۸٫۴kg، ۶۳٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 63.2, "pieceLengthM": 12.0},
        kgPerMetre: 63.2,
        kgPerPiece: 758.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 89؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:160",
        label: "HEM ۱۶ (سایز ۱۶۰mm) | شاخه ۱۲m: ۹۱۴٫۴kg، ۷۶٫۲kg/m",
        fieldValues: <String, double>{"kgPerMetre": 76.2, "pieceLengthM": 12.0},
        kgPerMetre: 76.2,
        kgPerPiece: 914.4,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 90؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:180",
        label: "HEM ۱۸ (سایز ۱۸۰mm) | شاخه ۱۲m: ۱۰۶۶٫۸kg، ۸۸٫۹kg/m",
        fieldValues: <String, double>{"kgPerMetre": 88.9, "pieceLengthM": 12.0},
        kgPerMetre: 88.9,
        kgPerPiece: 1066.8,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 91؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:200",
        label: "HEM ۲۰ (سایز ۲۰۰mm) | شاخه ۱۲m: ۱۲۳۶kg، ۱۰۳kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 103.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 103.0,
        kgPerPiece: 1236.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 92؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:220",
        label: "HEM ۲۲ (سایز ۲۲۰mm) | شاخه ۱۲m: ۱۴۰۴kg، ۱۱۷kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 117.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 117.0,
        kgPerPiece: 1404.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 93؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:240",
        label: "HEM ۲۴ (سایز ۲۴۰mm) | شاخه ۱۲m: ۱۸۸۴kg، ۱۵۷kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 157.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 157.0,
        kgPerPiece: 1884.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 94؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:260",
        label: "HEM ۲۶ (سایز ۲۶۰mm) | شاخه ۱۲m: ۲۰۶۴kg، ۱۷۲kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 172.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 172.0,
        kgPerPiece: 2064.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 95؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:280",
        label: "HEM ۲۸ (سایز ۲۸۰mm) | شاخه ۱۲m: ۲۲۶۸kg، ۱۸۹kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 189.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 189.0,
        kgPerPiece: 2268.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 96؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:300",
        label: "HEM ۳۰ (سایز ۳۰۰mm) | شاخه ۱۲m: ۲۸۵۶kg، ۲۳۸kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 238.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 238.0,
        kgPerPiece: 2856.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 97؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:320",
        label: "HEM ۳۲ (سایز ۳۲۰mm) | شاخه ۱۲m: ۲۹۴۰kg، ۲۴۵kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 245.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 245.0,
        kgPerPiece: 2940.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 98؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:340",
        label: "HEM ۳۴ (سایز ۳۴۰mm) | شاخه ۱۲m: ۲۹۷۶kg، ۲۴۸kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 248.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 248.0,
        kgPerPiece: 2976.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 99؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:360",
        label: "HEM ۳۶ (سایز ۳۶۰mm) | شاخه ۱۲m: ۳۰۰۰kg، ۲۵۰kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 250.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 250.0,
        kgPerPiece: 3000.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 100؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:400",
        label: "HEM ۴۰ (سایز ۴۰۰mm) | شاخه ۱۲m: ۳۰۷۲kg، ۲۵۶kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 256.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 256.0,
        kgPerPiece: 3072.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 101؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:450",
        label: "HEM ۴۵ (سایز ۴۵۰mm) | شاخه ۱۲m: ۳۱۵۶kg، ۲۶۳kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 263.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 263.0,
        kgPerPiece: 3156.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 102؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:500",
        label: "HEM ۵۰ (سایز ۵۰۰mm) | شاخه ۱۲m: ۳۲۴۰kg، ۲۷۰kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 270.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 270.0,
        kgPerPiece: 3240.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 103؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:550",
        label: "HEM ۵۵ (سایز ۵۵۰mm) | شاخه ۱۲m: ۳۳۳۶kg، ۲۷۸kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 278.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 278.0,
        kgPerPiece: 3336.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 104؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:600",
        label: "HEM ۶۰ (سایز ۶۰۰mm) | شاخه ۱۲m: ۳۴۲۰kg، ۲۸۵kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 285.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 285.0,
        kgPerPiece: 3420.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 105؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:650",
        label: "HEM ۶۵ (سایز ۶۵۰mm) | شاخه ۱۲m: ۳۵۱۶kg، ۲۹۳kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 293.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 293.0,
        kgPerPiece: 3516.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 106؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:700",
        label: "HEM ۷۰ (سایز ۷۰۰mm) | شاخه ۱۲m: ۳۶۱۲kg، ۳۰۱kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 301.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 301.0,
        kgPerPiece: 3612.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 107؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:800",
        label: "HEM ۸۰ (سایز ۸۰۰mm) | شاخه ۱۲m: ۳۸۰۴kg، ۳۱۷kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 317.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 317.0,
        kgPerPiece: 3804.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 108؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:900",
        label: "HEM ۹۰ (سایز ۹۰۰mm) | شاخه ۱۲m: ۳۹۹۶kg، ۳۳۳kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 333.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 333.0,
        kgPerPiece: 3996.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 109؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "hbeam:HEM/هاش فوق‌سنگین:1000",
        label: "HEM ۱۰۰ (سایز ۱۰۰۰mm) | شاخه ۱۲m: ۴۱۸۸kg، ۳۴۹kg/m",
        fieldValues: <String, double>{
          "kgPerMetre": 349.0,
          "pieceLengthM": 12.0
        },
        kgPerMetre: 349.0,
        kgPerPiece: 4188.0,
        defaultPieceLengthM: 12.0,
        sourceNote:
            "منبع: شیت «تیرآهن»، ردیف 110؛ S15 | طول مرجع ۱۲m؛ اندازه سری/بال و وزن کارخانه را کنترل کنید"),
  ],
  "tee": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "tee:تیز:T20",
        label: "لبه تیز — T20 | ۶m: ۵٫۲۳kg، ۱۲m: ۱۰٫۴۶kg، ۰٫۸۷۱kg/m",
        fieldValues: <String, double>{
          "heightMm": 20.0,
          "widthMm": 20.0,
          "webMm": 3.0,
          "flangeMm": 3.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 0.871,
        kgPerPiece: 5.23,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 5؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:تیز:T25",
        label: "لبه تیز — T25 | ۶m: ۷٫۶۷kg، ۱۲m: ۱۵٫۳۳kg، ۱٫۲۷۸kg/m",
        fieldValues: <String, double>{
          "heightMm": 25.0,
          "widthMm": 25.0,
          "webMm": 3.5,
          "flangeMm": 3.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.278,
        kgPerPiece: 7.67,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 6؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:تیز:T30",
        label: "لبه تیز — T30 | ۶m: ۱۰٫۵۵kg، ۱۲m: ۲۱٫۱kg، ۱٫۷۵۸kg/m",
        fieldValues: <String, double>{
          "heightMm": 30.0,
          "widthMm": 30.0,
          "webMm": 4.0,
          "flangeMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.758,
        kgPerPiece: 10.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 7؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:تیز:T35",
        label: "لبه تیز — T35 | ۶m: ۱۳٫۸۸kg، ۱۲m: ۲۷٫۷۷kg، ۲٫۳۱۴kg/m",
        fieldValues: <String, double>{
          "heightMm": 35.0,
          "widthMm": 35.0,
          "webMm": 4.5,
          "flangeMm": 4.5,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.314,
        kgPerPiece: 13.88,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 8؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:تیز:T40",
        label: "لبه تیز — T40 | ۶m: ۱۷٫۶۶kg، ۱۲m: ۳۵٫۳۲kg، ۲٫۹۴۴kg/m",
        fieldValues: <String, double>{
          "heightMm": 40.0,
          "widthMm": 40.0,
          "webMm": 5.0,
          "flangeMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.944,
        kgPerPiece: 17.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 9؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T30",
        label: "لبه گرد — T30 | ۶m: ۱۰٫۵۵kg، ۱۲m: ۲۱٫۱kg، ۱٫۷۵۸kg/m",
        fieldValues: <String, double>{
          "heightMm": 30.0,
          "widthMm": 30.0,
          "webMm": 4.0,
          "flangeMm": 4.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 1.758,
        kgPerPiece: 10.55,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 10؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T35",
        label: "لبه گرد — T35 | ۶m: ۱۵٫۳۱kg، ۱۲m: ۳۰٫۶۱kg، ۲٫۵۵۱kg/m",
        fieldValues: <String, double>{
          "heightMm": 35.0,
          "widthMm": 35.0,
          "webMm": 5.0,
          "flangeMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.551,
        kgPerPiece: 15.31,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 11؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T40",
        label: "لبه گرد — T40 | ۶m: ۱۷٫۶۶kg، ۱۲m: ۳۵٫۳۲kg، ۲٫۹۴۴kg/m",
        fieldValues: <String, double>{
          "heightMm": 40.0,
          "widthMm": 40.0,
          "webMm": 5.0,
          "flangeMm": 5.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 2.944,
        kgPerPiece: 17.66,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 12؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T50",
        label: "لبه گرد — T50 | ۶m: ۲۶٫۵۶kg، ۱۲m: ۵۳٫۱۳kg، ۴٫۴۲۷kg/m",
        fieldValues: <String, double>{
          "heightMm": 50.0,
          "widthMm": 50.0,
          "webMm": 6.0,
          "flangeMm": 6.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 4.427,
        kgPerPiece: 26.56,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 13؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T60",
        label: "لبه گرد — T60 | ۶m: ۳۷٫۲۶kg، ۱۲m: ۷۴٫۵۱kg، ۶٫۲۰۹kg/m",
        fieldValues: <String, double>{
          "heightMm": 60.0,
          "widthMm": 60.0,
          "webMm": 7.0,
          "flangeMm": 7.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 6.209,
        kgPerPiece: 37.26,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 14؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T70",
        label: "لبه گرد — T70 | ۶m: ۴۹٫۷۴kg، ۱۲m: ۹۹٫۴۸kg، ۸٫۲۹kg/m",
        fieldValues: <String, double>{
          "heightMm": 70.0,
          "widthMm": 70.0,
          "webMm": 8.0,
          "flangeMm": 8.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 8.29,
        kgPerPiece: 49.74,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 15؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T80",
        label: "لبه گرد — T80 | ۶m: ۶۴٫۰۱kg، ۱۲m: ۱۲۸٫۰۲kg، ۱۰٫۶۶۸kg/m",
        fieldValues: <String, double>{
          "heightMm": 80.0,
          "widthMm": 80.0,
          "webMm": 9.0,
          "flangeMm": 9.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 10.668,
        kgPerPiece: 64.01,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 16؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T100",
        label: "لبه گرد — T100 | ۶m: ۹۷٫۹۲kg، ۱۲m: ۱۹۵٫۸۴kg، ۱۶٫۳۲kg/m",
        fieldValues: <String, double>{
          "heightMm": 100.0,
          "widthMm": 100.0,
          "webMm": 11.0,
          "flangeMm": 11.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 16.32,
        kgPerPiece: 97.92,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 17؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T120",
        label: "لبه گرد — T120 | ۶m: ۱۳۸٫۹۹kg، ۱۲m: ۲۷۷٫۹۸kg، ۲۳٫۱۶۵kg/m",
        fieldValues: <String, double>{
          "heightMm": 120.0,
          "widthMm": 120.0,
          "webMm": 13.0,
          "flangeMm": 13.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 23.165,
        kgPerPiece: 138.99,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 18؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
    QuickCalculatorExcelPreset(
        id: "tee:گرد:T140",
        label: "لبه گرد — T140 | ۶m: ۱۸۷٫۲۲kg، ۱۲m: ۳۷۴٫۴۴kg، ۳۱٫۲۰۴kg/m",
        fieldValues: <String, double>{
          "heightMm": 140.0,
          "widthMm": 140.0,
          "webMm": 15.0,
          "flangeMm": 15.0,
          "pieceLengthM": 6.0
        },
        kgPerMetre: 31.204,
        kgPerPiece: 187.22,
        defaultPieceLengthM: 6.0,
        sourceNote:
            "منبع: شیت «سپری»، ردیف 19؛ S09 | وزن نظري هندسی؛ مقدار جدول مرجع منتشرشده می‌تواند به‌علت لبه/نورد کمی فرق کند"),
  ],
  "stud": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "stud:16:65",
        label: "قطر ۱۶mm × طول ۶۵mm | ۰٫۱۳kg/عدد",
        fieldValues: <String, double>{"diameterMm": 16.0, "lengthMm": 65.0},
        kgPerPiece: 0.13,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 5؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:16:100",
        label: "قطر ۱۶mm × طول ۱۰۰mm | ۰٫۱۹۶kg/عدد",
        fieldValues: <String, double>{"diameterMm": 16.0, "lengthMm": 100.0},
        kgPerPiece: 0.196,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 6؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:16:115",
        label: "قطر ۱۶mm × طول ۱۱۵mm | ۰٫۲۲۹kg/عدد",
        fieldValues: <String, double>{"diameterMm": 16.0, "lengthMm": 115.0},
        kgPerPiece: 0.229,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 7؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:19:75",
        label: "قطر ۱۹mm × طول ۷۵mm | ۰٫۲۰۷kg/عدد",
        fieldValues: <String, double>{"diameterMm": 19.0, "lengthMm": 75.0},
        kgPerPiece: 0.207,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 8؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:19:100",
        label: "قطر ۱۹mm × طول ۱۰۰mm | ۰٫۲۶۲kg/عدد",
        fieldValues: <String, double>{"diameterMm": 19.0, "lengthMm": 100.0},
        kgPerPiece: 0.262,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 9؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:19:105",
        label: "قطر ۱۹mm × طول ۱۰۵mm | ۰٫۲۶۹kg/عدد",
        fieldValues: <String, double>{"diameterMm": 19.0, "lengthMm": 105.0},
        kgPerPiece: 0.269,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 10؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:19:110",
        label: "قطر ۱۹mm × طول ۱۱۰mm | ۰٫۲۸kg/عدد",
        fieldValues: <String, double>{"diameterMm": 19.0, "lengthMm": 110.0},
        kgPerPiece: 0.28,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 11؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:19:115",
        label: "قطر ۱۹mm × طول ۱۱۵mm | ۰٫۲۹۴kg/عدد",
        fieldValues: <String, double>{"diameterMm": 19.0, "lengthMm": 115.0},
        kgPerPiece: 0.294,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 12؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:19:120",
        label: "قطر ۱۹mm × طول ۱۲۰mm | ۰٫۳kg/عدد",
        fieldValues: <String, double>{"diameterMm": 19.0, "lengthMm": 120.0},
        kgPerPiece: 0.3,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 13؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:19:125",
        label: "قطر ۱۹mm × طول ۱۲۵mm | ۰٫۳۲kg/عدد",
        fieldValues: <String, double>{"diameterMm": 19.0, "lengthMm": 125.0},
        kgPerPiece: 0.32,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 14؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
    QuickCalculatorExcelPreset(
        id: "stud:19:150",
        label: "قطر ۱۹mm × طول ۱۵۰mm | ۰٫۳۷۵kg/عدد",
        fieldValues: <String, double>{"diameterMm": 19.0, "lengthMm": 150.0},
        kgPerPiece: 0.375,
        sourceNote:
            "منبع: شیت «گل‌میخ»، ردیف 15؛ S10 | وزن تقریبی یک عدد؛ برند، سر، طول و استاندارد قطعه را کنترل کنید"),
  ],
  "wallpost": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "wallpost:105:60:200:2",
        label: "U منقطع — جان ۱۰۵، بال ۶۰، طول ۲۰۰، ضخامت ۲mm | ۰٫۷۰۶kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 225.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.2
        },
        kgPerMetre: 3.53,
        kgPerPiece: 0.706,
        defaultPieceLengthM: 0.2,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 5؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:105:60:400:2",
        label: "U منقطع — جان ۱۰۵، بال ۶۰، طول ۴۰۰، ضخامت ۲mm | ۱٫۴۱۳kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 225.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.4
        },
        kgPerMetre: 3.5325,
        kgPerPiece: 1.413,
        defaultPieceLengthM: 0.4,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 6؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:105:60:500:2",
        label: "U منقطع — جان ۱۰۵، بال ۶۰، طول ۵۰۰، ضخامت ۲mm | ۱٫۷۶۶kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 225.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.5
        },
        kgPerMetre: 3.532,
        kgPerPiece: 1.766,
        defaultPieceLengthM: 0.5,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 7؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:105:70:200:2",
        label: "U منقطع — جان ۱۰۵، بال ۷۰، طول ۲۰۰، ضخامت ۲mm | ۰٫۷۶۹kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 245.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.2
        },
        kgPerMetre: 3.845,
        kgPerPiece: 0.769,
        defaultPieceLengthM: 0.2,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 8؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:105:70:400:2",
        label: "U منقطع — جان ۱۰۵، بال ۷۰، طول ۴۰۰، ضخامت ۲mm | ۱٫۵۳۹kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 245.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.4
        },
        kgPerMetre: 3.8475,
        kgPerPiece: 1.539,
        defaultPieceLengthM: 0.4,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 9؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:105:70:500:2",
        label: "U منقطع — جان ۱۰۵، بال ۷۰، طول ۵۰۰، ضخامت ۲mm | ۱٫۹۲۳kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 245.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.5
        },
        kgPerMetre: 3.846,
        kgPerPiece: 1.923,
        defaultPieceLengthM: 0.5,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 10؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:155:60:200:2",
        label: "U منقطع — جان ۱۵۵، بال ۶۰، طول ۲۰۰، ضخامت ۲mm | ۰٫۸۶۳kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 275.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.2
        },
        kgPerMetre: 4.315,
        kgPerPiece: 0.863,
        defaultPieceLengthM: 0.2,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 11؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:155:60:400:2",
        label: "U منقطع — جان ۱۵۵، بال ۶۰، طول ۴۰۰، ضخامت ۲mm | ۱٫۷۲۷kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 275.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.4
        },
        kgPerMetre: 4.3175,
        kgPerPiece: 1.727,
        defaultPieceLengthM: 0.4,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 12؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:155:60:500:2",
        label: "U منقطع — جان ۱۵۵، بال ۶۰، طول ۵۰۰، ضخامت ۲mm | ۲٫۱۵۹kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 275.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.5
        },
        kgPerMetre: 4.318,
        kgPerPiece: 2.159,
        defaultPieceLengthM: 0.5,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 13؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:155:70:200:2",
        label: "U منقطع — جان ۱۵۵، بال ۷۰، طول ۲۰۰، ضخامت ۲mm | ۰٫۹۲۶kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 295.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.2
        },
        kgPerMetre: 4.63,
        kgPerPiece: 0.926,
        defaultPieceLengthM: 0.2,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 14؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:155:70:400:2",
        label: "U منقطع — جان ۱۵۵، بال ۷۰، طول ۴۰۰، ضخامت ۲mm | ۱٫۸۵۳kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 295.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.4
        },
        kgPerMetre: 4.6325,
        kgPerPiece: 1.853,
        defaultPieceLengthM: 0.4,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 15؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:155:70:500:2",
        label: "U منقطع — جان ۱۵۵، بال ۷۰، طول ۵۰۰، ضخامت ۲mm | ۲٫۳۱۶kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 295.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.5
        },
        kgPerMetre: 4.632,
        kgPerPiece: 2.316,
        defaultPieceLengthM: 0.5,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 16؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:205:60:200:2",
        label: "U منقطع — جان ۲۰۵، بال ۶۰، طول ۲۰۰، ضخامت ۲mm | ۱٫۰۲kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 325.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.2
        },
        kgPerMetre: 5.1,
        kgPerPiece: 1.02,
        defaultPieceLengthM: 0.2,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 17؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:205:60:400:2",
        label: "U منقطع — جان ۲۰۵، بال ۶۰، طول ۴۰۰، ضخامت ۲mm | ۲٫۰۴۱kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 325.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.4
        },
        kgPerMetre: 5.1025,
        kgPerPiece: 2.041,
        defaultPieceLengthM: 0.4,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 18؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:205:60:500:2",
        label: "U منقطع — جان ۲۰۵، بال ۶۰، طول ۵۰۰، ضخامت ۲mm | ۲٫۵۵۱kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 325.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.5
        },
        kgPerMetre: 5.102,
        kgPerPiece: 2.551,
        defaultPieceLengthM: 0.5,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 19؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:205:70:200:2",
        label: "U منقطع — جان ۲۰۵، بال ۷۰، طول ۲۰۰، ضخامت ۲mm | ۱٫۰۸۳kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 345.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.2
        },
        kgPerMetre: 5.415,
        kgPerPiece: 1.083,
        defaultPieceLengthM: 0.2,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 20؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:205:70:400:2",
        label: "U منقطع — جان ۲۰۵، بال ۷۰، طول ۴۰۰، ضخامت ۲mm | ۲٫۱۶۷kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 345.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.4
        },
        kgPerMetre: 5.4175,
        kgPerPiece: 2.167,
        defaultPieceLengthM: 0.4,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 21؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
    QuickCalculatorExcelPreset(
        id: "wallpost:205:70:500:2",
        label: "U منقطع — جان ۲۰۵، بال ۷۰، طول ۵۰۰، ضخامت ۲mm | ۲٫۷۰۸kg/قطعه",
        fieldValues: <String, double>{
          "widthMm": 345.0,
          "thicknessMm": 2.0,
          "pieceLengthM": 0.5
        },
        kgPerMetre: 5.416,
        kgPerPiece: 2.708,
        defaultPieceLengthM: 0.5,
        sourceNote:
            "منبع: شیت «وال‌پست»، ردیف 22؛ S11 | ورق بازشده≈(جان+۲بال)×ضخامت×طول؛ بدون برگشت/سوراخ/لبه و برش"),
  ],
  "unit_item": <QuickCalculatorExcelPreset>[
    QuickCalculatorExcelPreset(
        id: "joist:2",
        label: "کرومیت ۲m — بازه ۹–۹kg/شاخه (مرجع میانگین ۹kg)",
        fieldValues: <String, double>{
          "kgPerPiece": 9.0,
          "piecesPerBundle": 1.0
        },
        kgPerPiece: 9.0,
        sourceNote:
            "منبع: شیت «تیرچه»، ردیف 5؛ S12 | دامنه تقریبی گزارش تولیدکننده؛ وابسته به محاسبات، بارگذاری و اجزا"),
    QuickCalculatorExcelPreset(
        id: "joist:3",
        label: "کرومیت ۳m — بازه ۱۶–۱۹kg/شاخه (مرجع میانگین ۱۷٫۵kg)",
        fieldValues: <String, double>{
          "kgPerPiece": 17.5,
          "piecesPerBundle": 1.0
        },
        kgPerPiece: 17.5,
        sourceNote:
            "منبع: شیت «تیرچه»، ردیف 6؛ S12 | دامنه تقریبی گزارش تولیدکننده؛ وابسته به محاسبات، بارگذاری و اجزا"),
    QuickCalculatorExcelPreset(
        id: "joist:4",
        label: "کرومیت ۴m — بازه ۳۲–۳۶kg/شاخه (مرجع میانگین ۳۴kg)",
        fieldValues: <String, double>{
          "kgPerPiece": 34.0,
          "piecesPerBundle": 1.0
        },
        kgPerPiece: 34.0,
        sourceNote:
            "منبع: شیت «تیرچه»، ردیف 7؛ S12 | دامنه تقریبی گزارش تولیدکننده؛ وابسته به محاسبات، بارگذاری و اجزا"),
    QuickCalculatorExcelPreset(
        id: "joist:5",
        label: "کرومیت ۵m — بازه ۴۵–۵۰kg/شاخه (مرجع میانگین ۴۷٫۵kg)",
        fieldValues: <String, double>{
          "kgPerPiece": 47.5,
          "piecesPerBundle": 1.0
        },
        kgPerPiece: 47.5,
        sourceNote:
            "منبع: شیت «تیرچه»، ردیف 8؛ S12 | دامنه تقریبی گزارش تولیدکننده؛ وابسته به محاسبات، بارگذاری و اجزا"),
    QuickCalculatorExcelPreset(
        id: "joist:6",
        label: "کرومیت ۶m — بازه ۶۵–۷۲kg/شاخه (مرجع میانگین ۶۸٫۵kg)",
        fieldValues: <String, double>{
          "kgPerPiece": 68.5,
          "piecesPerBundle": 1.0
        },
        kgPerPiece: 68.5,
        sourceNote:
            "منبع: شیت «تیرچه»، ردیف 9؛ S12 | دامنه تقریبی گزارش تولیدکننده؛ وابسته به محاسبات، بارگذاری و اجزا"),
    QuickCalculatorExcelPreset(
        id: "joist:7",
        label: "کرومیت ۷m — بازه ۸۴–۹۵kg/شاخه (مرجع میانگین ۸۹٫۵kg)",
        fieldValues: <String, double>{
          "kgPerPiece": 89.5,
          "piecesPerBundle": 1.0
        },
        kgPerPiece: 89.5,
        sourceNote:
            "منبع: شیت «تیرچه»، ردیف 10؛ S12 | دامنه تقریبی گزارش تولیدکننده؛ وابسته به محاسبات، بارگذاری و اجزا"),
    QuickCalculatorExcelPreset(
        id: "joist:8",
        label: "کرومیت ۸m — بازه ۱۱۰–۱۲۵kg/شاخه (مرجع میانگین ۱۱۷٫۵kg)",
        fieldValues: <String, double>{
          "kgPerPiece": 117.5,
          "piecesPerBundle": 1.0
        },
        kgPerPiece: 117.5,
        sourceNote:
            "منبع: شیت «تیرچه»، ردیف 11؛ S12 | دامنه تقریبی گزارش تولیدکننده؛ وابسته به محاسبات، بارگذاری و اجزا"),
  ],
};
