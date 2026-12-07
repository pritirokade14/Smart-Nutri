import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartnutri_ai/features/analysis/data/analysis_repository.dart';
import 'package:smartnutri_ai/features/methodology/data/methodology_repository.dart';
import 'package:smartnutri_ai/features/modes/mode_layouts.dart';
import 'package:smartnutri_ai/features/product/data/product_discovery_repository.dart';
import 'package:smartnutri_api/src/export.dart';

import '../support/fake_members.dart';
import '../support/fake_products.dart';
import '../support/fake_user_types.dart';
import '../support/fixtures.dart';
import 'diary/diary_harness.dart';
import 'package:smartnutri_ai/features/diary/presentation/diary_screen.dart';

class _Analysis implements AnalysisRepository {
  @override
  Future<AnalyzeOut> analyzeBarcode(String b, {String language = 'en'}) async =>
      analyzeFixture('sf_biscuit');
  @override
  Future<AnalyzeOut> analyzeProduct(
    String id, {
    String language = 'en',
  }) async => analyzeFixture('sf_biscuit');
}

class _Methodology implements MethodologyClient {
  @override
  Future<Methodology> methodologyGet({
    MethodologyLanguage? language = MethodologyLanguage.en,
  }) async => methodologyFixture();
}

/// The first project file named in an error's widget summary.
String _where(FlutterErrorDetails d) =>
    RegExp(
      r'(lib/\S+\.dart:\d+)',
    ).firstMatch(d.toDiagnosticsNode().toStringDeep())?.group(1) ??
    'unknown';

/// Every main screen at 360x640 in every locale: no RenderFlex overflow.
void main() {
  const size = Size(360, 640);

  // Real glyph widths: flutter test would otherwise use the Ahem font.
  setUpAll(() async {
    final loader = FontLoader('Mukta');
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      final bytes = File('assets/fonts/mukta/Mukta-$w.ttf').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  });

  for (final locale in ['en', 'hi', 'mr']) {
    final routes = <String, (String, String)>{
      for (final mode in kModeLayouts.keys) 'home-$mode': (mode, '/home'),
      'result': ('family', '/result?barcode=8901063201089'),
      'family': ('family', '/family'),
      'search': ('family', '/search'),
      'how-we-score': ('family', '/methodology'),
      'protein': ('gym', '/protein'),
    };
    for (final e in routes.entries) {
      testWidgets('no overflow: ${e.key} $locale', (t) async {
        await pumpApp(
          t,
          FakeUserTypesApi(
            me: FakeUserTypesMe(userTypesOut(types: [e.value.$1])),
            members: FakeMembersClient([primaryMember()]),
            consents: FakeConsentsClient(granted: {'terms', 'health_data'}),
          ),
          locale: locale,
          size: size,
          overrides: [
            analysisRepositoryProvider.overrideWithValue(_Analysis()),
            methodologyRepositoryProvider.overrideWithValue(
              MethodologyRepository(_Methodology()),
            ),
            productDiscoveryRepositoryProvider.overrideWithValue(
              ProductDiscoveryRepository(FakeProductsClient()),
            ),
          ],
          initial: e.value.$2,
        );
        await t.pump(const Duration(seconds: 1));
        expect(t.takeException(), isNull);
      });
    }
  }

  // Diary, the add-food sheet, the confirm / manual form, the member form,
  // profile and compare, at larger text sizes, with a family of five.
  final family = [
    primaryMember(),
    for (final (i, n) in ['Asha', 'Meera', 'Dev', 'Nani'].indexed)
      memberOut(id: 'k$i', name: n, birthYear: 1950 + i * 30),
  ];
  CompareOut compareData() => CompareOut(
    a: compareSide(
      name: 'Sugar Free Biscuit',
      productId: 'pa',
      grade: NutriScoreGrade.d,
      memberStatus: MemberStatus.avoid,
    ),
    b: compareSide(
      name: 'Oat Biscuit',
      barcode: '111',
      grade: NutriScoreGrade.a,
      memberStatus: MemberStatus.unknown,
    ),
    better: const CompareBetter(
      energyKcal: BetterSide.same,
      fiberG: BetterSide.unknown,
      grade: BetterSide.b,
      proteinG: BetterSide.a,
      saltG: BetterSide.same,
      satFatG: BetterSide.$unknown,
      sugarsG: BetterSide.b,
      proteinPer100kcal: BetterSide.$unknown,
      proteinPerServingG: BetterSide.$unknown,
      sugarsPerServingG: BetterSide.$unknown,
    ),
  );

  for (final locale in ['en', 'hi']) {
    for (final scale in [1.3, 2.0]) {
      final screens = <String, ({String route, bool addSheet})>{
        'diary': (route: '/diary', addSheet: false),
        'add-food sheet': (route: '/diary', addSheet: true),
        'manual label form': (route: '/scan/confirm', addSheet: false),
        'member form (new)': (route: '/family/new', addSheet: false),
        'member form (edit)': (route: '/family/k0', addSheet: false),
        'profile': (route: '/profile', addSheet: false),
        'compare with data': (route: '/compare?a=pa&b=pb', addSheet: false),
      };
      for (final e in screens.entries) {
        testWidgets('no overflow: ${e.key} $locale x$scale', (t) async {
          addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
          final env = DiaryEnv();
          final api = FakeUserTypesApi(
            me: FakeUserTypesMe(userTypesOut(types: ['gym'])),
            members: FakeMembersClient(family),
            consents: FakeConsentsClient(granted: {'terms', 'health_data'}),
            targets: env.targets,
            diary: env.diary,
            mealSlots: env.slots,
            foods: env.foods,
            customFoods: env.customFoods,
            recipes: env.recipes,
            favourites: env.favourites,
            weights: env.weights,
          );
          await pumpApp(
            t,
            api,
            meals: env.meals,
            queue: env.queue,
            locale: locale,
            size: size,
            overrides: [
              productDiscoveryRepositoryProvider.overrideWithValue(
                ProductDiscoveryRepository(
                  FakeProductsClient()..compareOut = compareData(),
                ),
              ),
            ],
            initial: e.value.route,
          );
          // The app opens on Home before it goes to the screen under test,
          // so the text size is raised only now, and the errors collected
          // from here on (minus anything Home reports while it sits under
          // the shell) belong to the screen under test.
          final errors = <FlutterErrorDetails>[];
          final previous = FlutterError.onError;
          FlutterError.onError = errors.add;
          t.platformDispatcher.textScaleFactorTestValue = scale;
          await t.pump();
          if (e.value.addSheet) {
            await t.tap(find.byKey(DiaryScreen.addFabKey));
            await t.pumpAndSettle();
          }
          await t.pump(const Duration(seconds: 1));
          FlutterError.onError = previous;
          final mine = [
            for (final d in errors)
              if (!RegExp(
                r'features/(home|targets)/',
              ).hasMatch(d.toDiagnosticsNode().toStringDeep()))
                '${d.exceptionAsString()} @ ${_where(d)}',
          ];
          expect(mine, isEmpty);
          expect(t.takeException(), isNull);
        });
      }
    }
  }
}
