import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartnutri_ai/core/theme/app_theme.dart';
import 'package:smartnutri_ai/core/theme/page_transitions.dart';
import 'package:smartnutri_ai/core/theme/sn_colors.dart';
import 'package:smartnutri_ai/core/theme/sn_text_styles.dart';
import 'package:smartnutri_ai/core/theme/tokens.g.dart';
import 'package:smartnutri_ai/core/theme/verdict_colors.dart';

bool greenish(Color c) {
  final hsv = HSVColor.fromColor(c);
  return hsv.hue >= 70 && hsv.hue <= 185 && hsv.saturation >= 0.08;
}

/// CIE76 colour distance (Lab), as in packages/design-tokens' token test.
double deltaE(Color a, Color b) {
  List<double> lab(Color c) {
    double lin(double v) =>
        v <= 0.03928 ? v / 12.92 : math.pow((v + 0.055) / 1.055, 2.4) * 1.0;
    final r = lin(c.r), g = lin(c.g), b = lin(c.b);
    final xyz =
        [
          (0.4124 * r + 0.3576 * g + 0.1805 * b) / 0.95047,
          0.2126 * r + 0.7152 * g + 0.0722 * b,
          (0.0193 * r + 0.1192 * g + 0.9505 * b) / 1.08883,
        ].map(
          (t) => t > 0.008856 ? math.pow(t, 1 / 3) * 1.0 : 7.787 * t + 16 / 116,
        );
    final [x, y, z] = xyz.toList();
    return [116 * y - 16, 500 * (x - y), 200 * (y - z)];
  }

  final la = lab(a), lb = lab(b);
  return math.sqrt(
    math.pow(la[0] - lb[0], 2) +
        math.pow(la[1] - lb[1], 2) +
        math.pow(la[2] - lb[2], 2),
  );
}

void main() {
  // The Forest brand is green, so the scheme's brand roles must never read as
  // the ok verdict: they stay far from it in colour distance.
  test('theme brand roles never read as the ok verdict (light and dark)', () {
    for (final (theme, p, softOk) in [
      (buildAppTheme(), SnColors.light, SnTokens.verdictSoftOk),
      (buildDarkAppTheme(), SnColors.dark, SnTokens.darkVerdictSoftOk),
    ]) {
      final s = theme.colorScheme;
      // The soft brand containers (nav indicator, secondary fills) stay apart
      // from the ok tint behind a verdict, not only from the solid ok colour.
      for (final tint in [p.verdictOkSurface, softOk]) {
        for (final role in [s.primaryContainer, s.secondaryContainer]) {
          expect(
            deltaE(role, tint),
            greaterThanOrEqualTo(10),
            reason: '$role vs ok tint $tint',
          );
        }
      }
      for (final role in [
        s.primary,
        s.secondary,
        s.tertiary,
        s.surfaceTint,
        s.primaryContainer,
      ]) {
        expect(
          deltaE(role, p.verdictOk),
          greaterThanOrEqualTo(25),
          reason: '$role',
        );
      }
      expect(s.primary, p.brand);
      expect(s.error, p.verdictAvoid);
    }
  });

  test('both themes are Material 3, use the Devanagari-capable font and '
      'carry their palette', () {
    final light = buildAppTheme();
    final dark = buildDarkAppTheme();
    expect(light.useMaterial3 && dark.useMaterial3, isTrue);
    expect(light.brightness, Brightness.light);
    expect(dark.brightness, Brightness.dark);
    expect(light.textTheme.bodyMedium!.fontFamily, 'Mukta');
    expect(dark.textTheme.bodyMedium!.fontFamily, 'Mukta');
    expect(light.extension<SnColors>(), SnColors.light);
    expect(dark.extension<SnColors>(), SnColors.dark);
  });

  test('verdict tones: unknown is grey in both palettes; unrecognised '
      'statuses are shown as unknown', () {
    for (final p in [SnColors.light, SnColors.dark]) {
      final unknown = verdictTone(p, 'unknown');
      expect(greenish(unknown.color), isFalse);
      expect(greenish(unknown.surface), isFalse);
      expect(unknown.color, isNot(verdictTone(p, 'ok').color));
    }
    expect(verdictTone(SnColors.light, 'ok').color, verdictColor('ok'));
    expect(safeVerdictStatus('green'), 'unknown');
    expect(safeVerdictStatus('avoid'), 'avoid');
    expect(() => verdictTone(SnColors.light, 'green'), throwsArgumentError);
  });

  test('unknown is not green and differs from ok', () {
    expect(greenish(verdictColor('unknown')), isFalse);
    expect(verdictColor('unknown'), isNot(verdictColor('ok')));
  });

  test('every status maps; unknown string throws', () {
    for (final s in ['ok', 'caution', 'unknown', 'avoid']) {
      verdictColor(s);
    }
    expect(() => verdictColor('green'), throwsArgumentError);
  });

  test('one fade-through page transition, cards and sheets have depth, and '
      'the verdict headline is a named style', () {
    for (final theme in [buildAppTheme(), buildDarkAppTheme()]) {
      expect(
        theme.pageTransitionsTheme.builders[TargetPlatform.android],
        isA<SnPageTransitionsBuilder>(),
      );
      expect(theme.cardTheme.elevation, SnTokens.elevationLow);
      expect(theme.bottomSheetTheme.modalElevation, SnTokens.elevationHigh);
      final headline = theme.extension<SnTextStyles>()!.verdictHeadline;
      expect(headline.fontSize, SnTokens.fontSizeLg);
      expect(headline.fontWeight, FontWeight.w700);
    }
  });

  testWidgets('page transitions are skipped when animations are disabled', (
    t,
  ) async {
    Future<void> pumpWith({required bool disable}) async {
      final nav = GlobalKey<NavigatorState>();
      await t.pumpWidget(
        MediaQuery(
          data: MediaQueryData(disableAnimations: disable),
          child: MaterialApp(
            theme: buildAppTheme(),
            navigatorKey: nav,
            home: const Text('first'),
          ),
        ),
      );
      nav.currentState!.push(
        MaterialPageRoute<void>(builder: (_) => const Text('second')),
      );
      await t.pump();
      await t.pump(const Duration(milliseconds: 16));
    }

    await pumpWith(disable: true);
    expect(
      find.ancestor(
        of: find.text('second'),
        matching: find.byType(FadeThroughTransition),
      ),
      findsNothing,
    );
    await t.pumpAndSettle();

    await pumpWith(disable: false);
    expect(
      find.ancestor(
        of: find.text('second'),
        matching: find.byType(FadeThroughTransition),
      ),
      findsOneWidget,
    );
    await t.pumpAndSettle();
  });
}
