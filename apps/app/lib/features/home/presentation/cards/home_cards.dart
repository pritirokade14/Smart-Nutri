import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/l10n/app_localizations.dart';
import '../../../members/presentation/members_providers.dart';
import '../../../modes/mode_layouts.dart';
import '../../../modes/mode_providers.dart';
import '../../../targets/presentation/today_targets_card.dart';
import 'card_frame.dart';
import 'member_cards.dart';
import 'today_cards.dart';

/// Home's cards for the focused mode, in the layout's order, with
/// `allergy_check` first whenever a member has an allergen (P9-R7). Cards
/// render API values only.
class HomeCards extends ConsumerWidget {
  const HomeCards({super.key});

  static Key cardKey(String card) => Key('home-card-$card');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(activeModeProvider);
    final members = ref.watch(membersProvider).value ?? const [];
    final cards = homeCardsFor(
      mode,
      anyMemberHasAllergens: members.any((m) => m.allergens.isNotEmpty),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final card in cards)
          KeyedSubtree(key: cardKey(card), child: _card(context, card)),
      ],
    );
  }

  static Widget _card(BuildContext context, String card) {
    final l10n = AppLocalizations.of(context);
    return switch (card) {
      'allergy_check' => const AllergyCheckCard(),
      'today_sugar_salt' => const TodaySugarSaltCard(),
      'today_targets' => const TodayTargetsCard(),
      'today_protein' => const TodayProteinCard(),
      'protein_swaps' => HomeCardFrame(
        title: l10n.homeCardsProteinSwapsTitle,
        icon: Icons.swap_horiz_rounded,
        action: TextButton.icon(
          icon: const Icon(Icons.fitness_center_rounded),
          label: Text(l10n.homeCardsProteinSwapsCta),
          onPressed: () => context.go('/protein'),
        ),
        child: const SizedBox.shrink(),
      ),
      'protein_claims_tip' => HomeCardFrame(
        title: l10n.homeCardsProteinClaimsTipTitle,
        icon: Icons.fact_check_outlined,
        child: CardBody(l10n.homeCardsProteinClaimsTipBody),
      ),
      'claims_tip' => HomeCardFrame(
        title: l10n.homeCardsClaimsTipTitle,
        icon: Icons.fact_check_outlined,
        child: CardBody(l10n.homeCardsClaimsTipBody),
      ),
      'not_covered' => HomeCardFrame(
        title: l10n.homeCardsNotCoveredTitle,
        icon: Icons.info_outline_rounded,
        child: CardBody(l10n.homeCardsNotCoveredBody),
      ),
      'unknown_explainer' => HomeCardFrame(
        title: l10n.homeCardsUnknownExplainerTitle,
        icon: Icons.help_outline_rounded,
        child: CardBody(l10n.homeCardsUnknownExplainerBody),
      ),
      'family_strip' => const FamilyStripCard(),
      'weekly_family' => const WeeklyFamilyCard(),
      'custom_alerts_setup' => const CustomAlertsSetupCard(),
      // The API keeps no list of past scans (and a stored verdict could be
      // stale once a member changes), so the card stays hidden until it
      // does.
      'recent_scans' => const SizedBox.shrink(),
      _ => const SizedBox.shrink(),
    };
  }
}
