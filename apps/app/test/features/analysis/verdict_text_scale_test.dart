import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartnutri_ai/core/l10n/app_localizations.dart';
import 'package:smartnutri_ai/core/theme/app_theme.dart';
import 'package:smartnutri_ai/features/analysis/data/analysis_repository.dart';
import 'package:smartnutri_ai/features/analysis/presentation/verdict_card.dart';
import 'package:smartnutri_ai/features/product/data/product_discovery_repository.dart';
import 'package:smartnutri_api/src/export.dart';

import '../../support/fake_members.dart';
import '../../support/fake_products.dart';
import '../../support/fake_user_types.dart';
import '../../support/fixtures.dart';
import '../user_types/user_types_harness.dart';

class _Analysis implements AnalysisRepository {
  @override
  Future<AnalyzeOut> analyzeBarcode(String b, {String language = 'en'}) async =>
      analyzeFixture('no_ingredients');
  @override
  Future<AnalyzeOut> analyzeProduct(
    String id, {
    String language = 'en',
  }) async => analyzeFixture('no_ingredients');
}

/// The longest status label ("Label unclear": "लेबल स्पष्ट नहीं" /
/// "लेबल स्पष्ट नाही") at text scale exactly 1.3, the largest scale that still
/// keeps the pill beside the name, on a 360 dp phone: no overflow, and every
/// copy of the label is laid out in full on screen.
void main() {
  const width = 360.0;
  const scale = 1.3;

  // Real glyph widths: flutter test would otherwise use the Ahem font.
  setUpAll(() async {
    final loader = FontLoader('Mukta');
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      final bytes = File('assets/fonts/mukta/Mukta-$w.ttf').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  });

  /// Every widget showing [label] lays it out in full, inside the screen.
  void expectLabelFullyVisible(WidgetTester t, String label) {
    final paragraphs = find.descendant(
      of: find.textContaining(label),
      matching: find.byType(RichText),
      matchRoot: true,
    );
    expect(paragraphs, findsWidgets);
    for (final e in paragraphs.evaluate()) {
      final p = e.renderObject! as RenderParagraph;
      expect(p.text.toPlainText(), contains(label));
      expect(p.didExceedMaxLines, isFalse);
      final rect = p.localToGlobal(Offset.zero) & p.size;
      expect(rect.left, greaterThanOrEqualTo(0));
      expect(rect.right, lessThanOrEqualTo(width));
      // Laid out at least as wide as its widest word: nothing cut mid-word.
      expect(
        p.size.width,
        greaterThanOrEqualTo(p.getMinIntrinsicWidth(double.infinity) - 0.5),
      );
    }
  }

  for (final locale in ['hi', 'mr']) {
    final l10n = lookupAppLocalizations(Locale(locale));

    testWidgets('verdict card: unknown with a long name at x1.3 [$locale]', (
      t,
    ) async {
      t.view.physicalSize = const Size(width, 800);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      t.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      expect(
        l10n.statusUnknown,
        locale == 'hi' ? 'लेबल स्पष्ट नहीं' : 'लेबल स्पष्ट नाही',
      );
      final verdict = VerdictOut.fromJson({
        'is_primary': false,
        'member_id': 'm1',
        'member_name': 'Annapurna Venkataraman',
        'profile_set_up': true,
        'relation': 'parent',
        'status': 'unknown',
        'reasons': [
          {
            'code': 'allergen_ingredients_unverified',
            'params': {'allergen': 'tree_nut'},
            'severity': 'unknown',
          },
        ],
      });
      await t.pumpWidget(
        MaterialApp(
          theme: buildAppTheme(),
          locale: Locale(locale),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: SingleChildScrollView(child: VerdictCard(verdict: verdict)),
          ),
        ),
      );
      expect(
        MediaQuery.textScalerOf(t.element(find.byType(VerdictCard))).scale(1),
        scale,
      );
      expect(t.takeException(), isNull);
      expect(find.text(l10n.statusUnknown), findsOneWidget);
      expectLabelFullyVisible(t, l10n.statusUnknown);
      expect(find.text('Annapurna Venkataraman'), findsOneWidget);
    });

    testWidgets('result screen: unknown verdicts at x1.3 [$locale]', (t) async {
      await pumpApp(
        t,
        FakeUserTypesApi(
          me: FakeUserTypesMe(userTypesOut(types: ['family'])),
          members: FakeMembersClient([primaryMember()]),
          consents: FakeConsentsClient(granted: {'terms', 'health_data'}),
        ),
        locale: locale,
        size: const Size(width, 2400),
        overrides: [
          analysisRepositoryProvider.overrideWithValue(_Analysis()),
          productDiscoveryRepositoryProvider.overrideWithValue(
            ProductDiscoveryRepository(FakeProductsClient()),
          ),
        ],
        initial: '/result?barcode=8901063201089',
      );
      // The app opens on Home before the result, so the text size is raised
      // only now and only errors from the result screen count.
      final errors = <FlutterErrorDetails>[];
      final previous = FlutterError.onError;
      FlutterError.onError = errors.add;
      t.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      FlutterError.onError = previous;
      final mine = [
        for (final d in errors)
          if (!RegExp(
            r'features/(home|targets)/',
          ).hasMatch(d.toDiagnosticsNode().toStringDeep()))
            d.exceptionAsString(),
      ];
      expect(mine, isEmpty);
      expect(t.takeException(), isNull);

      final unknowns = analyzeFixture(
        'no_ingredients',
      ).verdicts.where((v) => v.status == VerdictOutStatus.unknown);
      expect(unknowns, isNotEmpty);
      // In the per-person chips and on each card.
      expect(
        find.textContaining(l10n.statusUnknown),
        findsAtLeastNWidgets(unknowns.length * 2),
      );
      expectLabelFullyVisible(t, l10n.statusUnknown);
    });
  }
}
