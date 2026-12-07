import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smartnutri_ai/core/l10n/app_localizations.dart';
import 'package:smartnutri_ai/features/analysis/presentation/reason_line.dart';
import 'package:smartnutri_ai/features/analysis/presentation/verdict_card.dart';
import 'package:smartnutri_api/src/export.dart';

/// `allergen_ingredients_unverified` and `diet_ingredients_unverified`: Open
/// Food Facts ingredients nobody checked against the pack. The line names the
/// allergen or diet in every locale and never falls back to the generic text.
void main() {
  const locales = ['en', 'hi', 'mr'];

  ReasonOut allergenReason(String allergen) => ReasonOut(
    code: 'allergen_ingredients_unverified',
    params: {'allergen': allergen},
    severity: ReasonOutSeverity.unknown,
  );

  ReasonOut dietReason(String diet) => ReasonOut(
    code: 'diet_ingredients_unverified',
    params: {'diet': diet},
    severity: ReasonOutSeverity.unknown,
  );

  VerdictOut unknownVerdict(ReasonOut reason) => VerdictOut.fromJson({
    'is_primary': false,
    'member_id': 'd255f4a6-384b-56ed-b08b-b75d9d8e00db',
    'member_name': 'Asha',
    'profile_set_up': true,
    'reasons': [reason.toJson()],
    'relation': 'child',
    'status': 'unknown',
  });

  group('reasonText', () {
    for (final locale in locales) {
      final l10n = lookupAppLocalizations(Locale(locale));

      test('allergen_ingredients_unverified names the allergen [$locale]', () {
        final text = reasonText(l10n, allergenReason('peanut'));
        expect(
          text,
          l10n.reasonAllergenIngredientsUnverified(l10n.allergenPeanut),
        );
        expect(text, contains(l10n.allergenPeanut));
        expect(text, isNot(reasonFallbackText(l10n)));
        expect(text, isNot(contains('{')));
      });

      test('an allergen this build does not know is shown as typed '
          '[$locale]', () {
        final text = reasonText(l10n, allergenReason('Kiwi'));
        expect(text, l10n.reasonAllergenIngredientsUnverified('Kiwi'));
        expect(text, isNot(reasonFallbackText(l10n)));
      });

      test('diet_ingredients_unverified names the diet [$locale]', () {
        for (final (code, label) in [
          ('jain', l10n.dietJain),
          ('vegan', l10n.dietVegan),
        ]) {
          final text = reasonText(l10n, dietReason(code));
          expect(text, l10n.reasonDietIngredientsUnverified(label));
          expect(text, contains(label));
          expect(text, isNot(reasonFallbackText(l10n)));
          expect(text, isNot(contains('{')));
        }
      });

      test('a missing param still falls back, never throws [$locale]', () {
        for (final code in [
          'allergen_ingredients_unverified',
          'diet_ingredients_unverified',
        ]) {
          expect(
            reasonText(
              l10n,
              ReasonOut(
                code: code,
                params: const {},
                severity: ReasonOutSeverity.unknown,
              ),
            ),
            reasonFallbackText(l10n),
          );
        }
      });
    }
  });

  group('VerdictCard', () {
    for (final locale in locales) {
      final l10n = lookupAppLocalizations(Locale(locale));
      Widget wrap(Widget child) => MaterialApp(
        locale: Locale(locale),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(body: SingleChildScrollView(child: child)),
      );

      testWidgets('shows the unverified allergen line [$locale]', (t) async {
        await t.pumpWidget(
          wrap(VerdictCard(verdict: unknownVerdict(allergenReason('milk')))),
        );
        final line = l10n.reasonAllergenIngredientsUnverified(
          l10n.allergenMilk,
        );
        expect(find.text(line), findsOneWidget);
        expect(find.textContaining(l10n.allergenMilk), findsWidgets);
        expect(find.text(reasonFallbackText(l10n)), findsNothing);
        expect(find.text(l10n.statusUnknown), findsOneWidget);
      });

      testWidgets('shows the unverified diet line [$locale]', (t) async {
        await t.pumpWidget(
          wrap(VerdictCard(verdict: unknownVerdict(dietReason('jain')))),
        );
        final line = l10n.reasonDietIngredientsUnverified(l10n.dietJain);
        expect(find.text(line), findsOneWidget);
        expect(find.textContaining(l10n.dietJain), findsWidgets);
        expect(find.text(reasonFallbackText(l10n)), findsNothing);
        expect(find.text(l10n.statusUnknown), findsOneWidget);
      });
    }
  });
}
