import 'dart:async';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:smartnutri_ai/features/meals/presentation/log_meal_sheet.dart'
    show memberLabel;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartnutri_ai/core/l10n/app_localizations.dart';
import 'package:smartnutri_ai/core/theme/app_theme.dart';
import 'package:smartnutri_ai/core/theme/sn_colors.dart';
import 'package:smartnutri_ai/core/theme/tokens.g.dart';
import 'package:smartnutri_ai/core/theme/verdict_colors.dart';
import 'package:smartnutri_ai/features/analysis/domain/report.dart';
import 'package:smartnutri_ai/features/analysis/data/analysis_repository.dart';
import 'package:smartnutri_ai/features/analysis/presentation/result_screen.dart';
import 'package:smartnutri_ai/features/analysis/presentation/verdict_card.dart';
import 'package:smartnutri_ai/features/product/data/product_discovery_repository.dart';
import 'package:smartnutri_ai/features/reports/presentation/report_dialog.dart';
import 'package:smartnutri_ai/shared/share/share_sheet.dart';
import 'package:smartnutri_ai/shared/widgets/off_attribution.dart';
import 'package:smartnutri_ai/shared/widgets/states.dart';
import 'package:smartnutri_ai/shared/widgets/verdict_badge.dart';
import 'package:smartnutri_api/src/export.dart';

import '../../support/fake_meals.dart';
import '../../support/fake_products.dart';
import '../../support/test_config.dart';
import '../../support/fixtures.dart';

class FakeAnalysisRepository implements AnalysisRepository {
  FakeAnalysisRepository(this.responses);

  /// One response per call; the last one repeats.
  final List<FutureOr<AnalyzeOut> Function()> responses;
  final calls = <(String, String)>[];

  @override
  Future<AnalyzeOut> analyzeBarcode(
    String barcode, {
    String language = 'en',
  }) async {
    calls.add((barcode, language));
    final i = calls.length - 1;
    return responses[i < responses.length ? i : responses.length - 1]();
  }

  @override
  Future<AnalyzeOut> analyzeProduct(
    String productId, {
    String language = 'en',
  }) async {
    calls.add(('product:$productId', language));
    final i = calls.length - 1;
    return responses[i < responses.length ? i : responses.length - 1]();
  }
}

Widget _app(
  AnalysisRepository repo, {
  String locale = 'en',
  String barcode = '8901063201089',
  List<Uri>? opened,
  FakeMealsClient? meals,
  FakeProductsClient? products,
  List<String>? shared,
  String siteUrl = testSiteUrl,
  ThemeData? theme,
}) => ProviderScope(
  overrides: [
    testConfigOverride(siteUrl: siteUrl),
    shareLauncherProvider.overrideWithValue((text) async => shared?.add(text)),
    ...mealTestOverrides(client: meals ?? FakeMealsClient()),
    productDiscoveryRepositoryProvider.overrideWithValue(
      ProductDiscoveryRepository(products ?? FakeProductsClient()),
    ),
    analysisRepositoryProvider.overrideWithValue(repo),
    openExternalUrlProvider.overrideWithValue((uri) async {
      opened?.add(uri);
      return true;
    }),
  ],
  child: MaterialApp(
    theme: theme,
    locale: Locale(locale),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: ResultScreen(barcode: barcode),
  ),
);

AnalyzeOut _offProduct() {
  final json = analyzeJson('namkeen');
  final product = Map<String, Object?>.from(json['product']! as Map)
    ..['source'] = 'openfoodfacts'
    ..['attribution'] = 'Open Food Facts contributors, ODbL'
    ..['barcode'] = '8901063201089'
    ..['product_id'] = null;
  json['product'] = product;
  return AnalyzeOut.fromJson(json);
}

final en = lookupAppLocalizations(const Locale('en'));

void main() {
  // The bar shows on every result, unknown and avoid included: its buttons
  // are neutral ink, never the green brand (which would read as "ok to eat").
  for (final dark in [false, true]) {
    for (final product in ['no_ingredients', 'sf_biscuit']) {
      testWidgets('result bar buttons are not brand-coloured: $product '
          '(${dark ? 'dark' : 'light'})', (t) async {
        final palette = dark ? SnColors.dark : SnColors.light;
        final body = analyzeFixture(product);
        await t.pumpWidget(
          _app(
            FakeAnalysisRepository([() => body]),
            theme: dark ? buildDarkAppTheme() : buildAppTheme(),
          ),
        );
        await t.pumpAndSettle();
        final target =
            body.verdicts.where((v) => v.isPrimary).firstOrNull ??
            body.verdicts.first;
        Material fill(Finder f) => t.widget<Material>(
          find.descendant(of: f, matching: find.byType(Material)).first,
        );
        final ate = fill(find.byKey(Key('i-ate-this-${target.memberId}')));
        expect(ate.color, isNot(palette.brand));
        expect(ate.color, palette.textPrimary);
        expect(ate.textStyle?.color, palette.textInverse);
        final scan = fill(find.byKey(ResultScreen.scanAnotherKey));
        expect(scan.textStyle?.color, isNot(palette.brand));
        expect(scan.textStyle?.color, palette.textPrimary);
      });
    }
  }

  testWidgets('loading state while the API answers', (t) async {
    final pending = Completer<AnalyzeOut>();
    await t.pumpWidget(_app(FakeAnalysisRepository([() => pending.future])));
    expect(find.byType(LoadingSkeleton), findsOneWidget);
    pending.complete(analyzeFixture('water'));
    await t.pumpAndSettle();
    expect(find.byType(LoadingSkeleton), findsNothing);
  });

  testWidgets('renders product, grade, high-in and one card per verdict in API '
      'order', (t) async {
    final body = analyzeFixture('sf_biscuit');
    final repo = FakeAnalysisRepository([() => body]);
    await t.pumpWidget(_app(repo));
    await t.pumpAndSettle();

    expect(repo.calls.single, ('8901063201089', 'en'));
    expect(find.text('Sugar Free Biscuit'), findsOneWidget);
    expect(find.byKey(const Key('nutriscore-grade-tile')), findsOneWidget);
    expect(
      find.descendant(
        of: find.byKey(const Key('nutriscore-grade-tile')),
        matching: find.text('D'),
      ),
      findsOneWidget,
    );
    expect(find.text(en.nutriscoreCalculatedBy), findsOneWidget);
    expect(find.text(en.resultHighInTitle), findsOneWidget);
    expect(find.text(en.highInSatFat), findsOneWidget);

    expect(find.byType(VerdictCard), findsNWidgets(body.verdicts.length));
    final ys = [
      for (final e in find.byType(VerdictCard).evaluate())
        t.getTopLeft(find.byWidget(e.widget)).dy,
    ];
    expect(ys, [...ys]..sort(), reason: 'cards keep the API order');
    final cards = t.widgetList<VerdictCard>(find.byType(VerdictCard)).toList();
    expect(
      cards.map((c) => c.verdict.memberId).toList(),
      body.verdicts.map((v) => v.memberId).toList(),
    );
  });

  testWidgets('explanation card hidden when unavailable', (t) async {
    final body = analyzeFixture('sf_biscuit');
    expect(body.explanation.source, ExplanationOutSource.unavailable);
    await t.pumpWidget(_app(FakeAnalysisRepository([() => body])));
    await t.pumpAndSettle();
    expect(find.text(en.explanationTitle), findsNothing);
    expect(find.text(en.commonDisclaimer), findsOneWidget);
  });

  testWidgets('explanation card under the verdicts, names substituted, '
      'disclaimer below it', (t) async {
    final json = analyzeJson('sf_biscuit');
    final first = (json['verdicts']! as List).first as Map;
    json['explanation'] = {
      'language': 'en',
      'member_refs': {'member_1': first['member_id']},
      'prompt_version': 'explanation_v1',
      'source': 'llm',
      'text': 'Sugar matters for member_1.',
      'tips': ['Check the serving size.'],
    };
    final body = AnalyzeOut.fromJson(json);
    await t.pumpWidget(_app(FakeAnalysisRepository([() => body])));
    await t.pumpAndSettle();
    final text = 'Sugar matters for ${first['member_name']}.';
    await t.scrollUntilVisible(find.text(text), 300);
    expect(find.text(en.explanationTitle), findsOneWidget);
    expect(find.text(en.explanationAiNote), findsOneWidget);
    expect(find.text('Check the serving size.'), findsOneWidget);
    final lastCard = find.byType(VerdictCard).last;
    expect(
      t.getTopLeft(find.text(text)).dy,
      greaterThan(t.getTopLeft(lastCard).dy),
    );
    await t.scrollUntilVisible(find.text(en.commonDisclaimer), 300);
    expect(
      t.getTopLeft(find.text(en.commonDisclaimer)).dy,
      greaterThan(t.getTopLeft(find.text(text)).dy),
    );
  });

  testWidgets('disclaimer always shown on result', (t) async {
    for (final product in fixtureProducts()) {
      await t.pumpWidget(
        _app(FakeAnalysisRepository([() => analyzeFixture(product)])),
      );
      await t.pumpAndSettle();
      expect(find.text(en.commonDisclaimer), findsOneWidget, reason: product);
      await t.pumpWidget(const SizedBox());
    }
  });

  testWidgets('OFF attribution hidden for our own catalogue products', (
    t,
  ) async {
    var own = 0;
    for (final product in fixtureProducts()) {
      final body = analyzeFixture(product);
      // Goldens served as an Open Food Facts lookup are covered below.
      if (body.product.source != ProductOutSource.smartnutri) continue;
      own++;
      await t.pumpWidget(_app(FakeAnalysisRepository([() => body])));
      await t.pumpAndSettle();
      expect(find.byType(OffAttribution), findsNothing, reason: product);
      expect(find.text(en.attributionOff), findsNothing);
      await t.pumpWidget(const SizedBox());
    }
    expect(own, greaterThan(0));
  });

  testWidgets('OFF attribution shown for every golden served from Open Food '
      'Facts', (t) async {
    var off = 0;
    for (final product in fixtureProducts()) {
      final body = analyzeFixture(product);
      if (body.product.source != ProductOutSource.openfoodfacts) continue;
      off++;
      await t.pumpWidget(_app(FakeAnalysisRepository([() => body])));
      await t.pumpAndSettle();
      expect(find.byType(OffAttribution), findsOneWidget, reason: product);
      await t.pumpWidget(const SizedBox());
    }
    expect(off, greaterThan(0));
  });

  testWidgets('OFF attribution shown for openfoodfacts source and links to '
      'the OFF product page', (t) async {
    final opened = <Uri>[];
    await t.pumpWidget(
      _app(FakeAnalysisRepository([_offProduct]), opened: opened),
    );
    await t.pumpAndSettle();
    expect(find.byType(OffAttribution), findsOneWidget);
    expect(find.text(en.attributionOff), findsOneWidget);
    await t.ensureVisible(find.text(en.attributionOff));
    await t.tap(find.text(en.attributionOff));
    await t.pump();
    expect(opened, [
      Uri.parse('https://world.openfoodfacts.org/product/8901063201089'),
    ]);
  });

  testWidgets('report a problem opens the dialog for our own products', (
    t,
  ) async {
    await t.pumpWidget(
      _app(FakeAnalysisRepository([() => analyzeFixture('namkeen')])),
    );
    await t.pumpAndSettle();
    // Report sits in the app bar's overflow menu.
    expect(find.byKey(ResultScreen.reportKey), findsNothing);
    await t.tap(find.byKey(ResultScreen.menuKey));
    await t.pumpAndSettle();
    await t.tap(find.byKey(ResultScreen.reportKey));
    await t.pumpAndSettle();
    final dialog = t.widget<ReportDialog>(find.byType(ReportDialog));
    expect(dialog.productId, analyzeFixture('namkeen').product.productId);
  });

  testWidgets('no report button for Open Food Facts products (no product_id)', (
    t,
  ) async {
    await t.pumpWidget(_app(FakeAnalysisRepository([_offProduct])));
    await t.pumpAndSettle();
    await t.tap(find.byKey(ResultScreen.menuKey));
    await t.pumpAndSettle();
    expect(find.byKey(ResultScreen.methodologyKey), findsOneWidget);
    expect(find.byKey(ResultScreen.reportKey), findsNothing);
  });

  testWidgets('how we score link is on the result', (t) async {
    await t.pumpWidget(
      _app(FakeAnalysisRepository([() => analyzeFixture('water')])),
    );
    await t.pumpAndSettle();
    await t.tap(find.byKey(ResultScreen.menuKey));
    await t.pumpAndSettle();
    expect(find.byKey(ResultScreen.methodologyKey), findsOneWidget);
    expect(find.text(en.methodologyTitle), findsOneWidget);
  });

  testWidgets('no grade shows insufficient-data text', (t) async {
    final json = analyzeJson('water');
    final report = Map<String, Object?>.from(json['report']! as Map);
    report['nutriscore'] = {
      'approximated': false,
      'grade': null,
      'partial': true,
      'points': null,
      'reason': 'insufficient_data',
    };
    json['report'] = report;
    await t.pumpWidget(
      _app(FakeAnalysisRepository([() => AnalyzeOut.fromJson(json)])),
    );
    await t.pumpAndSettle();
    expect(find.text(en.nutriscoreInsufficientData), findsOneWidget);
    expect(find.textContaining('Nutri-Score A'), findsNothing);
  });

  testWidgets('404 shows not-found with retry; retry calls the API again', (
    t,
  ) async {
    final repo = FakeAnalysisRepository([
      () => throw const AnalysisNotFound(),
      () => analyzeFixture('curd'),
    ]);
    await t.pumpWidget(_app(repo));
    await t.pumpAndSettle();
    expect(find.text(en.scanNotFound), findsOneWidget);
    expect(find.byType(VerdictCard), findsNothing);
    await t.tap(find.text(en.scanRetry));
    await t.pumpAndSettle();
    expect(repo.calls.length, 2);
    expect(find.text('Curd'), findsOneWidget);
    expect(find.text(en.commonDisclaimer), findsOneWidget);
  });

  testWidgets('503 shows off-unavailable with retry', (t) async {
    final repo = FakeAnalysisRepository([
      () => throw const AnalysisUnavailable(),
    ]);
    await t.pumpWidget(_app(repo));
    await t.pumpAndSettle();
    expect(find.text(en.scanOffUnavailable), findsOneWidget);
    await t.tap(find.text(en.scanRetry));
    await t.pumpAndSettle();
    expect(repo.calls.length, 2);
    expect(find.text(en.scanOffUnavailable), findsOneWidget);
  });

  testWidgets('invalid barcode, network and other errors are localized', (
    t,
  ) async {
    Future<void> check(Object failure, String text) async {
      await t.pumpWidget(_app(FakeAnalysisRepository([() => throw failure])));
      await t.pumpAndSettle();
      expect(find.text(text), findsOneWidget);
      expect(find.text(en.scanRetry), findsOneWidget);
      await t.pumpWidget(const SizedBox());
    }

    await check(const AnalysisNetworkFailure(), en.errorNetwork);
    final ro = RequestOptions(path: '/v1/analyze');
    await check(
      AnalysisApiFailure(
        DioException(
          requestOptions: ro,
          response: Response<Object?>(
            requestOptions: ro,
            statusCode: 429,
            data: {
              'error': {
                'code': 'rate_limited',
                'message_key': 'error.rate_limited',
                'details': <String, Object?>{},
              },
            },
          ),
        ),
      ),
      en.errorRateLimited,
    );
  });

  testWidgets('API invalid-barcode error has no retry button', (t) async {
    await t.pumpWidget(
      _app(
        FakeAnalysisRepository([() => throw const AnalysisInvalidBarcode()]),
      ),
    );
    await t.pumpAndSettle();
    expect(find.text(en.errorInvalidBarcode), findsOneWidget);
    expect(find.text(en.scanRetry), findsNothing);
  });

  testWidgets('invalid deep-link barcode: error, no API call, no retry', (
    t,
  ) async {
    final repo = FakeAnalysisRepository([() => analyzeFixture('water')]);
    await t.pumpWidget(_app(repo, barcode: '123'));
    await t.pumpAndSettle();
    expect(find.text(en.errorInvalidBarcode), findsOneWidget);
    expect(find.text(en.scanRetry), findsNothing);
    expect(repo.calls, isEmpty);
  });

  testWidgets('deep-link barcode is normalised before the API call', (t) async {
    final repo = FakeAnalysisRepository([() => analyzeFixture('water')]);
    await t.pumpWidget(_app(repo, barcode: '8901-0632 01089'));
    await t.pumpAndSettle();
    expect(repo.calls.single.$1, '8901063201089');
  });

  testWidgets('requests the analysis in the UI language', (t) async {
    final repo = FakeAnalysisRepository([() => analyzeFixture('oats')]);
    await t.pumpWidget(_app(repo, locale: 'mr'));
    await t.pumpAndSettle();
    expect(repo.calls.single.$2, 'mr');
    final mr = lookupAppLocalizations(const Locale('mr'));
    expect(find.text(mr.commonDisclaimer), findsOneWidget);
  });

  testWidgets('one "I ate this" in the bottom bar; it logs for the account '
      'holder, who can be changed in the sheet', (t) async {
    final body = analyzeFixture('sf_biscuit');
    final meals = FakeMealsClient();
    await t.pumpWidget(
      _app(FakeAnalysisRepository([() => body]), meals: meals),
    );
    await t.pumpAndSettle();
    expect(find.text(en.mealsLogCta), findsOneWidget);
    expect(find.byKey(ResultScreen.scanAnotherKey), findsOneWidget);
    // In the bottom bar, not inside a verdict card.
    expect(
      find.descendant(
        of: find.byType(VerdictCard),
        matching: find.text(en.mealsLogCta),
      ),
      findsNothing,
    );

    final target =
        body.verdicts.where((v) => v.isPrimary).firstOrNull ??
        body.verdicts.first;
    await t.tap(find.byKey(Key('i-ate-this-${target.memberId}')));
    await t.pumpAndSettle();
    final save = find.byKey(const Key('log-meal-save'));
    await t.ensureVisible(save);
    await t.pumpAndSettle();
    await t.tap(save);
    await t.pumpAndSettle();

    final sent = meals.logged.single;
    expect(sent.memberId, target.memberId);
    expect(sent.productId, body.product.productId);
    expect(sent.barcode, isNull);
    expect(sent.servings, 1, reason: 'the product has a serving size');
    expect(
      find.text(en.mealsLogSaved(memberLabel(en, target))),
      findsOneWidget,
    );

    await t.tap(find.text(en.mealsLogUndo));
    await t.pumpAndSettle();
    expect(meals.deleted, ['meal-1']);
  });

  testWidgets('"I ate this" says who it is for', (t) async {
    final h = t.ensureSemantics();
    final body = analyzeFixture('sf_biscuit');
    await t.pumpWidget(_app(FakeAnalysisRepository([() => body])));
    await t.pumpAndSettle();
    final who =
        body.verdicts.where((v) => v.isPrimary).firstOrNull ??
        body.verdicts.first;
    expect(
      find.bySemanticsLabel(
        RegExp(RegExp.escape(en.mealsLogCtaFor(memberLabel(en, who)))),
      ),
      findsOneWidget,
    );
    h.dispose();
  });

  testWidgets('an OFF product is logged by barcode', (t) async {
    final meals = FakeMealsClient();
    await t.pumpWidget(
      _app(FakeAnalysisRepository([_offProduct]), meals: meals),
    );
    await t.pumpAndSettle();
    final button = find.text(en.mealsLogCta).first;
    await t.ensureVisible(button);
    await t.pumpAndSettle();
    await t.tap(button);
    await t.pumpAndSettle();
    final save = find.byKey(const Key('log-meal-save'));
    await t.ensureVisible(save);
    await t.pumpAndSettle();
    await t.tap(save);
    await t.pumpAndSettle();
    expect(meals.logged.single.barcode, '8901063201089');
    expect(meals.logged.single.productId, isNull);
  });

  testWidgets('share: product and grade by default, every member unticked '
      '(ruling SH1)', (t) async {
    final body = analyzeFixture('sf_biscuit');
    final shared = <String>[];
    await t.pumpWidget(
      _app(FakeAnalysisRepository([() => body]), shared: shared),
    );
    await t.pumpAndSettle();
    await t.tap(find.byKey(ResultScreen.shareKey));
    await t.pumpAndSettle();
    final tiles = t
        .widgetList<CheckboxListTile>(find.byType(CheckboxListTile))
        .toList();
    expect(tiles, hasLength(body.verdicts.length));
    expect(tiles.every((c) => c.value == false), isTrue);
    final send = find.byKey(ShareSheet.shareKey);
    await t.ensureVisible(send);
    await t.tap(send);
    await t.pumpAndSettle();
    expect(shared, [
      'Sugar Free Biscuit — Nutri-Score D (calculated by SmartNutri). '
          'Checked with SmartNutri: https://site.example/en',
    ]);
  });

  testWidgets('share without SITE_URL: no link and no Copy link (ruling SH1)', (
    t,
  ) async {
    final body = analyzeFixture('sf_biscuit');
    final shared = <String>[];
    await t.pumpWidget(
      _app(FakeAnalysisRepository([() => body]), shared: shared, siteUrl: ''),
    );
    await t.pumpAndSettle();
    await t.tap(find.byKey(ResultScreen.shareKey));
    await t.pumpAndSettle();
    expect(find.text(en.shareCopyLink), findsNothing);
    final send = find.byKey(ShareSheet.shareKey);
    await t.ensureVisible(send);
    await t.tap(send);
    await t.pumpAndSettle();
    expect(shared, [
      'Sugar Free Biscuit — Nutri-Score D (calculated by SmartNutri).',
    ]);
  });

  testWidgets('share: privacy note, the members the user ticks, no health '
      'data', (t) async {
    final body = analyzeFixture('sf_biscuit');
    final shared = <String>[];
    await t.pumpWidget(
      _app(FakeAnalysisRepository([() => body]), shared: shared),
    );
    await t.pumpAndSettle();
    await t.tap(find.byKey(ResultScreen.shareKey));
    await t.pumpAndSettle();
    expect(find.text(en.sharePrivacyNote), findsOneWidget);
    expect(find.byType(CheckboxListTile), findsNWidgets(body.verdicts.length));

    // Tick only the first member.
    final firstTile = find.byType(CheckboxListTile).first;
    await t.ensureVisible(firstTile);
    await t.tap(firstTile);
    await t.pumpAndSettle();
    final send = find.byKey(ShareSheet.shareKey);
    await t.ensureVisible(send);
    await t.tap(send);
    await t.pumpAndSettle();
    final first = body.verdicts.first;
    expect(shared, [
      'Sugar Free Biscuit — Nutri-Score D (calculated by SmartNutri). '
          '${first.memberName.split(' ').first}: ${en.verdictStatusCaution}. '
          'Checked with SmartNutri: https://site.example/en',
    ]);
    expect(first.status, VerdictOutStatus.caution);
  });

  group('look', () {
    testWidgets('family at a glance: one chip per member with the engine '
        'status, unknown never green; a tap scrolls to the card', (t) async {
      t.view.physicalSize = const Size(800, 1400);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final h = t.ensureSemantics();
      final body = analyzeFixture('no_ingredients');
      await t.pumpWidget(_app(FakeAnalysisRepository([() => body])));
      await t.pumpAndSettle();
      expect(find.text(en.resultWhoItSuits), findsOneWidget);
      for (final v in body.verdicts) {
        final chip = find.byKey(ResultScreen.glanceKey(v.memberId));
        expect(chip, findsOneWidget);
        final status = displayStatus(v.status);
        final shape = t.widget<Material>(chip).shape! as StadiumBorder;
        expect(shape.side.color, verdictColor(status));
        if (status == 'unknown') {
          expect(shape.side.color, isNot(SnTokens.verdictOk));
        }
        expect(
          find.bySemanticsLabel(
            en.resultSuitsJump(
              verdictMemberName(en, v),
              verdictStatusLabel(en, safeVerdictStatus(status)),
            ),
          ),
          findsOneWidget,
          reason: 'the chip reads "<name>: <status>. Go to the result"',
        );
      }
      expect(
        body.verdicts.map((v) => displayStatus(v.status)),
        contains('unknown'),
      );
      h.dispose();

      // The last card starts off screen; its chip brings it into view.
      final last = body.verdicts.last;
      final card = find.byWidgetPredicate(
        (w) => w is VerdictCard && w.verdict.memberId == last.memberId,
      );
      await t.tap(find.byKey(ResultScreen.glanceKey(last.memberId)));
      await t.pumpAndSettle();
      final top = t.getTopLeft(card).dy;
      expect(top, greaterThanOrEqualTo(0));
      expect(top, lessThan(700));
    });

    testWidgets('verdict cards fade in staggered, all within 300ms', (t) async {
      final body = analyzeFixture('sf_biscuit');
      await t.pumpWidget(_app(FakeAnalysisRepository([() => body])));
      await t.pump();
      await t.pump();
      double opacity(int i) => t
          .widget<FadeTransition>(
            find
                .ancestor(
                  of: find.byType(VerdictCard).at(i),
                  matching: find.byKey(ResultScreen.revealKey),
                )
                .first,
          )
          .opacity
          .value;
      await t.pump(const Duration(milliseconds: 100));
      expect(opacity(0), greaterThan(opacity(3)));
      await t.pump(const Duration(milliseconds: 200));
      for (var i = 0; i < 4; i++) {
        expect(opacity(i), 1);
      }
      await t.pumpAndSettle();
    });

    testWidgets('no reveal animation when animations are off', (t) async {
      final body = analyzeFixture('sf_biscuit');
      t.platformDispatcher.accessibilityFeaturesTestValue =
          const FakeAccessibilityFeatures(disableAnimations: true);
      addTearDown(t.platformDispatcher.clearAccessibilityFeaturesTestValue);
      await t.pumpWidget(_app(FakeAnalysisRepository([() => body])));
      await t.pump();
      await t.pump();
      expect(find.byType(VerdictCard), findsWidgets);
      expect(find.byKey(ResultScreen.revealKey), findsNothing);
    });

    testWidgets('product photo falls back to the first letter', (t) async {
      await t.pumpWidget(
        _app(FakeAnalysisRepository([() => analyzeFixture('sf_biscuit')])),
      );
      await t.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byKey(ResultScreen.imageKey),
          matching: find.text('S'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('nutrition opens on tap; claims start open; the OFF credit '
        'stays visible', (t) async {
      await t.pumpWidget(_app(FakeAnalysisRepository([_offProduct])));
      await t.pumpAndSettle();
      expect(find.text(en.confirmFieldSaltG), findsNothing);
      expect(find.byType(OffAttribution), findsOneWidget);
      await t.ensureVisible(find.text(en.resultNutritionTitle));
      await t.tap(find.text(en.resultNutritionTitle));
      await t.pumpAndSettle();
      expect(find.text(en.confirmFieldSaltG), findsOneWidget);
      final sf = analyzeFixture('sf_biscuit');
      await t.pumpWidget(_app(FakeAnalysisRepository([() => sf])));
      await t.pumpAndSettle();
      if (claimChecks(sf.report).isNotEmpty) {
        expect(find.text(en.productClaimsHeading), findsOneWidget);
      }
    });

    testWidgets('pull to refresh asks the API again and keeps the result', (
      t,
    ) async {
      t.view.physicalSize = const Size(400, 800);
      t.view.devicePixelRatio = 1;
      addTearDown(t.view.reset);
      final repo = FakeAnalysisRepository([() => analyzeFixture('water')]);
      await t.pumpWidget(_app(repo));
      await t.pumpAndSettle();
      await t.fling(
        find.byKey(ResultScreen.imageKey),
        const Offset(0, 500),
        1000,
      );
      await t.pump();
      await t.pump(const Duration(seconds: 1));
      await t.pumpAndSettle();
      expect(repo.calls, hasLength(2));
      expect(find.byType(VerdictCard), findsWidgets);
    });

    testWidgets('no overflow at 2x text on a small phone', (t) async {
      t.view.physicalSize = const Size(360, 640);
      t.view.devicePixelRatio = 1;
      t.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(t.view.reset);
      addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
      await t.pumpWidget(
        _app(FakeAnalysisRepository([() => analyzeFixture('sf_biscuit')])),
      );
      await t.pumpAndSettle();
      expect(t.takeException(), isNull);
    });
  });
}
