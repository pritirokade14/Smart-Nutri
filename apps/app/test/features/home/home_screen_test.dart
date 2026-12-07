import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartnutri_ai/features/home/presentation/cards/home_cards.dart';
import 'package:smartnutri_ai/features/home/presentation/home_screen.dart';
import 'package:smartnutri_ai/features/members/presentation/member_form_screen.dart';
import 'package:smartnutri_ai/features/modes/mode_layouts.dart';
import 'package:smartnutri_api/src/export.dart';

import '../../support/fake_members.dart';
import '../../support/fake_user_types.dart';
import '../user_types/user_types_harness.dart';

MemberOut _primary() => memberOut(
  id: 'p1',
  name: 'Ravi',
  relation: MemberOutRelation.self,
  birthYear: 1985,
  isPrimary: true,
);

Future<(AppHarness, FakeMembersClient)> _pumpHome(
  WidgetTester t,
  String mode, {
  Size size = const Size(900, 3600),
}) async {
  final members = FakeMembersClient([
    _primary(),
    memberOut(id: 'k1', name: 'Asha', allergens: ['peanut']),
  ]);
  final h = await pumpApp(
    t,
    FakeUserTypesApi(
      me: FakeUserTypesMe(userTypesOut(types: [mode])),
      members: members,
    ),
    size: size,
  );
  return (h, members);
}

double _dx(WidgetTester t, String action) =>
    t.getTopLeft(find.byKey(HomeScreen.quickActionKey(action))).dx;

void main() {
  // Real glyph widths for the fold and large-text checks (flutter test would
  // otherwise use the wide Ahem font).
  setUpAll(() async {
    final loader = FontLoader('Mukta');
    for (final w in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
      final bytes = File('assets/fonts/mukta/Mukta-$w.ttf').readAsBytesSync();
      loader.addFont(Future.value(ByteData.sublistView(bytes)));
    }
    await loader.load();
  });

  testWidgets('one hero with Scan barcode and Label photo at 48dp', (t) async {
    await _pumpHome(t, 'eat_better');
    expect(find.text(en.homeHeroTitle), findsOneWidget);
    for (final k in [HomeScreen.scanKey, HomeScreen.labelKey]) {
      expect(t.getSize(find.byKey(k)).height, greaterThanOrEqualTo(48));
    }
    expect(find.text(en.homeWelcome('Asha')), findsOneWidget);
  });

  for (final mode in kModeLayouts.keys) {
    testWidgets('quick actions in the mode order: $mode', (t) async {
      await _pumpHome(t, mode);
      final order = kQuickActions[mode]!;
      expect(order.toSet(), {
        'log_food',
        'add_member',
        'compare',
        'log_weight',
      });
      for (var i = 1; i < order.length; i++) {
        expect(_dx(t, order[i]), greaterThan(_dx(t, order[i - 1])));
      }
    });

    testWidgets('family chips with + Add in every mode: $mode', (t) async {
      await _pumpHome(t, mode);
      expect(find.text(en.homeCheckingFor), findsOneWidget);
      expect(find.byKey(HomeScreen.memberChipKey('p1')), findsOneWidget);
      expect(find.byKey(HomeScreen.memberChipKey('k1')), findsOneWidget);
      expect(find.byKey(HomeScreen.addMemberKey), findsOneWidget);
    });
  }

  testWidgets('+ Add opens the member form', (t) async {
    await _pumpHome(t, 'family');
    await t.tap(find.byKey(HomeScreen.addMemberKey));
    await t.pumpAndSettle();
    expect(find.byType(MemberFormScreen), findsOneWidget);
  });

  testWidgets('the first mode card starts above the fold on 360x640', (
    t,
  ) async {
    await _pumpHome(t, 'eat_better', size: const Size(360, 640));
    final first = kModeLayouts['eat_better']!.homeCards.first;
    final top = t.getTopLeft(find.byKey(HomeCards.cardKey(first))).dy;
    // Above the 80dp navigation bar.
    expect(top, lessThan(640 - 80));
    expect(t.takeException(), isNull);
  });

  testWidgets('home has no overflow at 2x text on 360x640', (t) async {
    t.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(t.platformDispatcher.clearTextScaleFactorTestValue);
    await _pumpHome(t, 'family', size: const Size(360, 640));
    expect(t.takeException(), isNull);
  });

  testWidgets('pull to refresh reloads the members', (t) async {
    final (_, members) = await _pumpHome(
      t,
      'family',
      size: const Size(360, 640),
    );
    final before = members.calls.where((c) => c == 'list').length;
    await t.fling(find.text(en.homeHeroTitle), const Offset(0, 400), 1000);
    await t.pump();
    await t.pump(const Duration(seconds: 1));
    await t.pumpAndSettle();
    expect(members.calls.where((c) => c == 'list').length, greaterThan(before));
  });
}
