import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

// The Forest brand is green, so on or beside a verdict it could read as "ok".
// The verdict UI uses neutral tokens only; this keeps it that way.

/// Source without comments (they may explain the rule and name the brand).
String _code(String path) => File(path)
    .readAsStringSync()
    .replaceAll(RegExp(r'/\*[\s\S]*?\*/'), '')
    .replaceAll(RegExp(r'//.*'), '');

/// Brand colours from the palette, the generated tokens or the scheme.
final _brand = RegExp(
  r'\b(c|p|colors|palette|SnColors\.of\(\w+\))\.brand(Soft|Strong)?\b|'
  r'SnTokens\.(dark)?[Bb]rand|'
  r'colorScheme\.(primary|secondary|primaryContainer|secondaryContainer)\b',
);

/// A themed filled button without its own style is brand-filled.
final _bareFilled = RegExp(r'FilledButton(\.icon)?\((?![^;]*style:)');

const _lib = 'lib/features';

void main() {
  test('the patterns catch palette, token and scheme brand colours', () {
    for (final s in [
      'color: c.brand,',
      'c.brandSoft',
      'SnColors.of(context).brandStrong',
      'SnTokens.darkBrandPrimary',
      'Theme.of(context).colorScheme.primary',
    ]) {
      expect(_brand.hasMatch(s), isTrue, reason: s);
    }
    // A product's brand name is not a colour.
    for (final s in ['final brand = side.brand;', 'brand: product.brand,']) {
      expect(_brand.hasMatch(s), isFalse, reason: s);
    }
  });

  final files = {
    'verdict card': '$_lib/analysis/presentation/verdict_card.dart',
    'explanation card': '$_lib/analysis/presentation/explanation_card.dart',
    'compare screen': '$_lib/product/presentation/compare_screen.dart',
    'I ate this': '$_lib/meals/presentation/i_ate_this_button.dart',
  };
  for (final MapEntry(key: name, value: path) in files.entries) {
    test('$name never uses the brand colour', () {
      final s = _code(path);
      expect(_brand.firstMatch(s)?.group(0), isNull);
      expect(_bareFilled.firstMatch(s)?.group(0), isNull);
    });
  }

  test('the result bottom bar never uses the brand colour', () {
    final s = _code('$_lib/analysis/presentation/result_screen.dart');
    final start = s.indexOf('class _ResultBottomBar');
    expect(start, isNonNegative);
    final end = s.indexOf(RegExp(r'\nclass '), start + 1);
    final bar = s.substring(start, end < 0 ? s.length : end);
    expect(_brand.firstMatch(bar)?.group(0), isNull);
  });

  test('accent tokens are decorative only: not in analysis, product or '
      'members', () {
    for (final feature in ['analysis', 'product', 'members']) {
      for (final f in Directory('$_lib/$feature').listSync(recursive: true)) {
        if (f is! File || !f.path.endsWith('.dart')) continue;
        expect(
          RegExp(
            r'accent(Warm|Peach)|SnTokens\.accent',
          ).hasMatch(_code(f.path)),
          isFalse,
          reason: f.path,
        );
      }
    }
  });
}
