import 'market.dart';
import 'product_text.dart';

/// Product-first filtering over actual stored market rows. No values are
/// produced from the calculator's theoretical tables or from a web search.
class SourceCatalog {
  static String _text(Quote q) => ProductText.normalize([
        q.title,
        q.category,
        q.material,
        q.brand,
        q.seller,
        q.loading,
        q.loadingCity,
        q.sellerCity,
        ...q.details.entries.map((e) => '${e.key} ${e.value}'),
      ].join(' '))
          .toLowerCase();

  static bool matchesProduct(Quote q, String productId) {
    final text = _text(q);
    final isGusset = RegExp(r'لچکی|گوشواره(?:ای)? ورق').hasMatch(text);
    final isWallPost = RegExp(r'وال\s*پست|وادار').hasMatch(text);
    final isStud = RegExp(r'گل\s*میخ|گلمیخ|shear\s*stud').hasMatch(text);
    final isHBeam = RegExp(r'هاش|\bHE[ABM]\b|h\s*beam').hasMatch(text);
    final isRebar = RegExp(r'میل\s*گرد|میلگرد|rebar').hasMatch(text);
    final isChannel = RegExp(r'ناودانی|channel|\bUP[NE]\b').hasMatch(text);
    final isAngle = RegExp(r'نبشی|angle|\bL\s*section\b').hasMatch(text);
    final isTee = RegExp(r'سپری|پروفیل\s*T|t\s*bar|t-section').hasMatch(text);
    final isProfile =
        RegExp(r'پروفیل|قوطی|square\s*tube|rectangular\s*tube').hasMatch(text);
    final isBeam =
        RegExp(r'تیر\s*آهن|تیرآهن|\bIPE\b|\bIPN\b|\bINP\b|\bHE[ABM]\b|beam')
            .hasMatch(text);
    final isPlate = RegExp(r'ورق|پلیت|sheet|plate').hasMatch(text);

    switch (productId) {
      case 'cut_plate':
        return isGusset;
      case 'plate':
        return isPlate && !isGusset && !isWallPost;
      case 'wallpost':
        return isWallPost;
      case 'stud':
        return isStud;
      case 'hbeam':
        return isHBeam && isBeam;
      case 'beam':
        return isBeam && !isHBeam;
      case 'rebar':
        return isRebar;
      case 'channel':
        return isChannel;
      case 'angle':
        return isAngle;
      case 'tee':
        return isTee;
      case 'rhs':
        return isProfile && !isTee;
      default:
        return false;
    }
  }

  static List<Quote> forProduct(Iterable<Quote> rows, String productId) =>
      rows.where((q) => matchesProduct(q, productId)).toList(growable: false);

  /// Match direct source evidence only. Empty/missing values are not searchable
  /// as if they were present.
  static String evidence(Quote q, List<String> labels,
      {String? fallback, bool titleSearch = false}) {
    for (final entry in q.details.entries) {
      final key = ProductText.normalize(entry.key).toLowerCase();
      if (labels.any((label) => key.contains(label.toLowerCase())) &&
          entry.value.trim().isNotEmpty) {
        return ProductText.normalize(entry.value);
      }
    }
    if (fallback != null && fallback.trim().isNotEmpty) {
      return ProductText.normalize(fallback);
    }
    if (titleSearch) {
      final title = ProductText.normalize(q.title);
      for (final label in labels) {
        final match =
            RegExp('$label\\s*[:：]?\\s*([^،,|؛;]+)', caseSensitive: false)
                .firstMatch(title);
        if (match != null && match[1]!.trim().isNotEmpty) {
          return match[1]!.trim();
        }
      }
    }
    return '';
  }

  static String productType(Quote q, String productId) {
    switch (productId) {
      case 'plate':
      case 'cut_plate':
        return evidence(q, ['نوع ورق', 'نوع', 'جنس']).ifEmpty(() => _firstMatch(
            _text(q),
            r'سیاه|روغنی|گالوانیزه|آجدار|رنگی|اسیدشویی|استیل|ST\s*37|ST\s*52'));
      case 'rebar':
        return evidence(q, ['نوع میلگرد', 'نوع'], fallback: '')
            .ifEmpty(() => _firstMatch(_text(q), r'آجدار|ساده|کلاف'));
      case 'beam':
        return evidence(q, ['نوع تیرآهن', 'استاندارد مقطع', 'استاندارد'],
                fallback: '')
            .ifEmpty(() => _firstMatch(_text(q), r'IPE|IPN|INP'));
      case 'hbeam':
        return evidence(q, ['نوع تیرآهن', 'استاندارد مقطع', 'استاندارد'],
                fallback: '')
            .ifEmpty(() => _firstMatch(_text(q), r'HEA|HEB|HEM|هاش'));
      case 'tee':
        return evidence(q, ['نوع لبه', 'لبه'], fallback: '')
            .ifEmpty(() => _firstMatch(_text(q), r'لبه\s*(?:گرد|تیز)'));
      default:
        return '';
    }
  }

  static String size(Quote q) => q.sizeLabel.isNotEmpty
      ? q.sizeLabel
      : evidence(q, ['سایز', 'قطر', 'ارتفاع اسمی']);

  static String thickness(Quote q) =>
      q.thicknessLabel.isNotEmpty ? q.thicknessLabel : evidence(q, ['ضخامت']);

  static String dimensions(Quote q) => q.dimensionsLabel.isNotEmpty
      ? q.dimensionsLabel
      : evidence(q, ['ابعاد', 'دو بال']);

  static String length(Quote q) {
    if (q.lengthM != null) return '${q.lengthM} متر';
    return evidence(q, ['طول', 'شاخه']);
  }

  static String weight(Quote q) {
    if (q.pieceKg != null) return '${q.pieceKg} کیلوگرم';
    if (q.kgm != null) return '${q.kgm} کیلوگرم/متر';
    return evidence(q, ['وزن', 'جرم']);
  }

  static String web(Quote q) => evidence(q, ['جان', 'عرض جان']);
  static String flange(Quote q) => evidence(q, ['بال', 'عرض بال']);

  static String _firstMatch(String text, String pattern) =>
      RegExp(pattern, caseSensitive: false).firstMatch(text)?[0] ?? '';
}

extension _IfEmpty on String {
  String ifEmpty(String Function() fallback) => isEmpty ? fallback() : this;
}
