import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartnutri_ai/core/theme/tokens.g.dart';
import 'package:smartnutri_ai/features/members/presentation/members_list_screen.dart';
import 'package:smartnutri_ai/shared/widgets/states.dart';
import 'package:smartnutri_api/src/export.dart';

import '../../support/fake_members.dart';
import 'members_harness.dart';

class _SlowMembers extends FakeMembersClient {
  final completer = Completer<List<MemberOut>>();
  @override
  Future<List<MemberOut>> membersList() => completer.future;
}

class _FailingMembers extends FakeMembersClient {
  int listCalls = 0;
  @override
  Future<List<MemberOut>> membersList() async {
    listCalls++;
    if (listCalls == 1) throw apiError(500, 'internal_error');
    return super.membersList();
  }
}

void main() {
  testWidgets('loading state', (t) async {
    final members = _SlowMembers();
    await pumpMembers(
      t,
      const MembersListScreen(),
      members: members,
      consents: FakeConsentsClient(),
      settle: false,
    );
    await t.pump();
    expect(find.byType(LoadingSkeleton), findsOneWidget);
    members.completer.complete([primaryMember()]);
    await t.pumpAndSettle();
    expect(find.text('Ravi'), findsOneWidget);
  });

  testWidgets('error state with retry', (t) async {
    final l = l10nFor('en');
    final members = _FailingMembers();
    await pumpMembers(
      t,
      const MembersListScreen(),
      members: members,
      consents: FakeConsentsClient(),
    );
    expect(find.text(l.errorInternalError), findsOneWidget);
    await t.tap(find.text(l.commonRetry));
    await t.pumpAndSettle();
    expect(find.text('Ravi'), findsOneWidget);
  });

  testWidgets('lists members in API order, primary marked "You"', (t) async {
    final l = l10nFor('hi');
    await pumpMembers(
      t,
      const MembersListScreen(),
      members: FakeMembersClient([
        primaryMember(),
        memberOut(
          name: 'Asha',
          allergens: ['peanut', 'Kiwi'],
          conditions: [MemberOutConditions.diabetes],
        ),
      ]),
      consents: FakeConsentsClient(),
      locale: 'hi',
    );
    expect(
      t.getTopLeft(find.text('Ravi')).dy,
      lessThan(t.getTopLeft(find.text('Asha')).dy),
    );
    expect(find.text(l.membersYouBadge), findsOneWidget);
    // Allergies, conditions and the diet as separate chips. An allergy
    // chip reads "<allergen> allergy", never a bare food name.
    for (final label in [
      l.membersAllergyChip(l.allergenPeanut),
      l.membersAllergyChip('Kiwi'),
      l.conditionDiabetes,
      l.dietVeg,
      l.dietNonVeg,
    ]) {
      expect(find.text(label), findsOneWidget, reason: label);
    }
    expect(find.text(l.allergenPeanut), findsNothing);
    expect(find.byKey(MembersListScreen.addKey), findsOneWidget);
  });

  testWidgets('named primary shows the name plus the You badge', (t) async {
    final l = l10nFor('en');
    await pumpMembers(
      t,
      const MembersListScreen(),
      members: FakeMembersClient([primaryMember()]),
      consents: FakeConsentsClient(),
    );
    expect(find.text('Ravi'), findsOneWidget);
    expect(find.text(l.membersYouBadge), findsOneWidget);
  });

  testWidgets('unnamed primary shows a single You', (t) async {
    final l = l10nFor('en');
    await pumpMembers(
      t,
      const MembersListScreen(),
      members: FakeMembersClient([primaryMember(name: '')]),
      consents: FakeConsentsClient(),
    );
    expect(find.text(l.membersYouBadge), findsOneWidget);
  });

  testWidgets('at the member limit the add button becomes a note', (t) async {
    final l = l10nFor('en');
    await pumpMembers(
      t,
      const MembersListScreen(),
      members: FakeMembersClient([
        primaryMember(),
        for (var i = 0; i < maxMembers - 1; i++)
          memberOut(id: 'm$i', name: 'M$i'),
      ]),
      consents: FakeConsentsClient(),
    );
    expect(find.byKey(MembersListScreen.addKey), findsNothing);
    expect(find.text(l.errorMemberLimit), findsOneWidget);
  });

  testWidgets('withdrawn health consent shows the notice', (t) async {
    final l = l10nFor('en');
    await pumpMembers(
      t,
      const MembersListScreen(),
      members: FakeMembersClient(),
      consents: FakeConsentsClient(withdrawn: {'health_data'}),
    );
    expect(find.text(l.membersConsentWithdrawnNotice), findsOneWidget);
  });

  testWidgets('initial avatars in a brand tint; the year-of-birth hint only '
      'without a year of birth', (t) async {
    final l = l10nFor('en');
    await pumpMembers(
      t,
      const MembersListScreen(),
      members: FakeMembersClient([
        primaryMember(),
        memberOut(id: 'k1', name: 'asha', birthYear: null),
      ]),
      consents: FakeConsentsClient(),
    );
    expect(find.text('R'), findsOneWidget);
    expect(find.text('A'), findsOneWidget);
    final verdictColours = {
      SnTokens.verdictOk,
      SnTokens.verdictCaution,
      SnTokens.verdictAvoid,
      SnTokens.verdictUnknown,
      SnTokens.surfaceVerdictOk,
      SnTokens.surfaceVerdictCaution,
      SnTokens.surfaceVerdictAvoid,
      SnTokens.surfaceVerdictUnknown,
    };
    for (final a in t.widgetList<CircleAvatar>(find.byType(CircleAvatar))) {
      expect(verdictColours, isNot(contains(a.backgroundColor)));
    }
    expect(find.text(l.membersIncompleteBirthYear), findsOneWidget);
    expect(
      t.getTopLeft(find.text(l.membersIncompleteBirthYear)).dy,
      greaterThan(t.getTopLeft(find.text('asha')).dy),
    );
  });
}
