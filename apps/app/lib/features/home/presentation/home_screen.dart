import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// ignore: implementation_imports
import 'package:smartnutri_api/src/export.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/network/api_client.dart';
import '../../../core/theme/sn_colors.dart';
import '../../../core/theme/tokens.g.dart';
import '../../../shared/widgets/disclaimer_footer.dart';
import '../../../shared/widgets/states.dart';
import '../../consent/presentation/consent_providers.dart';
import '../../meals/presentation/meals_providers.dart';
import '../../members/presentation/member_labels.dart';
import '../../members/presentation/members_list_screen.dart' show maxMembers;
import '../../members/presentation/members_providers.dart';
import '../../modes/mode_layouts.dart';
import '../../modes/mode_providers.dart';
import '../../modes/presentation/mode_switcher.dart';
import '../../modes/presentation/more_menu.dart';
import '../../targets/presentation/targets_providers.dart';
import '../../weights/presentation/weigh_in_sheet.dart';
import 'cards/home_cards.dart';

final meProvider = FutureProvider.autoDispose<MeOut>(
  (ref) => ref.watch(apiClientProvider).me.meGet(),
  // Show API errors immediately; the user retries with the button.
  retry: (_, _) => null,
);

/// The order of Home's quick actions in each mode (layout only; every mode
/// has all four).
const kQuickActions = <String, List<String>>{
  'health_condition': ['log_food', 'add_member', 'compare', 'log_weight'],
  'family': ['add_member', 'log_food', 'compare', 'log_weight'],
  'weight_loss': ['log_weight', 'log_food', 'compare', 'add_member'],
  'gym': ['log_food', 'log_weight', 'compare', 'add_member'],
  'allergy_diet': ['add_member', 'compare', 'log_food', 'log_weight'],
  'eat_better': ['compare', 'log_food', 'add_member', 'log_weight'],
};

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  static const moreKey = Key('home-more');
  static const scanKey = Key('home-scan-barcode');
  static const labelKey = Key('home-label-photo');
  static const addMemberKey = Key('home-family-add');
  static Key quickActionKey(String action) => Key('home-quick-$action');
  static Key memberChipKey(String id) => Key('home-member-$id');

  /// Reloads what Home shows (pull to refresh).
  static Future<void> refresh(WidgetRef ref) async {
    ref.invalidate(meProvider);
    ref.invalidate(membersProvider);
    ref.invalidate(consentStateProvider);
    ref.invalidate(todayTargetsProvider);
    ref.read(mealsRevisionProvider.notifier).bump();
    try {
      await ref.read(meProvider.future);
    } on Object {
      // The header shows the error and its retry.
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final me = ref.watch(meProvider);
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () => refresh(ref),
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(
              SnTokens.space4,
              SnTokens.space2,
              SnTokens.space4,
              SnTokens.space5,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // The header: the brand mark, the greeting, More (every
                // destination not in the tab bar, P9-R6) and the mode
                // switcher (2–3 types).
                Row(
                  children: [
                    const _BrandMark(),
                    const SizedBox(width: SnTokens.space3),
                    Expanded(
                      child: switch (me) {
                        AsyncData(value: final m) => Text(
                          _greeting(l10n, m),
                          style: theme.textTheme.titleLarge,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                        _ => Text(
                          l10n.appName,
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: SnColors.of(context).brandStrong,
                          ),
                        ),
                      },
                    ),
                    IconButton(
                      key: moreKey,
                      tooltip: l10n.modesMore,
                      icon: const Icon(Icons.apps_rounded),
                      onPressed: () => showMoreMenu(context),
                    ),
                  ],
                ),
                if (me case AsyncError(:final error) when !me.isLoading)
                  Card(
                    child: ErrorState(
                      message: localizedApiError(l10n, error),
                      icon: Icons.cloud_off_rounded,
                      onRetry: () => ref.invalidate(meProvider),
                    ),
                  ),
                const Padding(
                  padding: EdgeInsets.only(top: SnTokens.space2),
                  child: ModeSwitcher(),
                ),
                const _ConsentUpdatesBanner(),
                const SizedBox(height: SnTokens.space3),
                const _CheckHero(),
                const SizedBox(height: SnTokens.space3),
                const _QuickActions(),
                const _FamilyChips(),
                const SizedBox(height: SnTokens.space4),
                const HomeCards(),
                const SizedBox(height: SnTokens.space3),
                const DisclaimerFooter(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _greeting(AppLocalizations l10n, MeOut m) {
    final name = (m.displayName ?? m.email ?? '').trim();
    return name.isEmpty ? l10n.homeWelcomeNoName : l10n.homeWelcome(name);
  }
}

/// Asks the user to agree again to consents whose text changed
/// (`needs_update`). Terms has its own screen.
class _ConsentUpdatesBanner extends ConsumerWidget {
  const _ConsentUpdatesBanner();

  static const reviewKey = Key('home-consent-review');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final updates = consentsNeedingUpdate(
      ref.watch(consentStateProvider).value,
    );
    if (updates.isEmpty) return const SizedBox.shrink();
    final c = SnColors.of(context);
    return Container(
      margin: const EdgeInsets.only(top: SnTokens.space3),
      padding: const EdgeInsets.all(SnTokens.space3),
      decoration: BoxDecoration(
        color: c.muted,
        borderRadius: BorderRadius.circular(SnTokens.radiusMd),
        border: Border.all(color: c.border),
      ),
      child: Row(
        children: [
          Icon(Icons.shield_outlined, color: c.brand),
          const SizedBox(width: SnTokens.space2),
          Expanded(child: Text(l10n.consentUpdatesBanner)),
          TextButton(
            key: reviewKey,
            onPressed: () => context.push(
              Uri(
                path: '/consent',
                queryParameters: {'purposes': updates.join(',')},
              ).toString(),
            ),
            child: Text(l10n.consentReviewAgree),
          ),
        ],
      ),
    );
  }
}

/// The small brand mark (the app name is read from it).
class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    final c = SnColors.of(context);
    return Semantics(
      label: AppLocalizations.of(context).appName,
      excludeSemantics: true,
      child: Container(
        width: SnTokens.space6,
        height: SnTokens.space6,
        decoration: BoxDecoration(color: c.brand, shape: BoxShape.circle),
        child: Icon(
          Icons.eco_rounded,
          size: SnTokens.fontSizeLg,
          color: c.textInverse,
        ),
      ),
    );
  }
}

/// The one hero: "Is this food right for us?" with the two ways to check a
/// product.
class _CheckHero extends StatelessWidget {
  const _CheckHero();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    const buttonSize = Size(SnTokens.space7, SnTokens.space7);
    const buttonPadding = EdgeInsets.symmetric(horizontal: SnTokens.space3);
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    return Material(
      color: c.brand,
      elevation: SnTokens.elevationMedium,
      shadowColor: c.brandStrong.withValues(alpha: 0.35),
      borderRadius: BorderRadius.circular(SnTokens.radiusXl),
      child: Padding(
        padding: const EdgeInsets.all(SnTokens.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(
                l10n.homeHeroTitle,
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: c.textInverse,
                ),
              ),
            ),
            const SizedBox(height: SnTokens.space1),
            Text(
              l10n.homeHeroBody,
              style: theme.textTheme.bodyMedium?.copyWith(color: c.textInverse),
            ),
            const SizedBox(height: SnTokens.space3),
            // Side by side; stacked when the text is large.
            Flex(
              direction: largeText ? Axis.vertical : Axis.horizontal,
              crossAxisAlignment: largeText
                  ? CrossAxisAlignment.stretch
                  : CrossAxisAlignment.center,
              children: [
                _flex(
                  largeText,
                  FilledButton.icon(
                    key: HomeScreen.scanKey,
                    style: FilledButton.styleFrom(
                      backgroundColor: c.surface,
                      foregroundColor: c.brandStrong,
                      minimumSize: buttonSize,
                      padding: buttonPadding,
                    ),
                    icon: const Icon(Icons.qr_code_scanner_rounded),
                    label: Text(l10n.homeScanBarcode),
                    onPressed: () => context.push('/scan'),
                  ),
                ),
                const SizedBox(width: SnTokens.space2, height: SnTokens.space2),
                _flex(
                  largeText,
                  OutlinedButton.icon(
                    key: HomeScreen.labelKey,
                    style: OutlinedButton.styleFrom(
                      backgroundColor: c.brand,
                      foregroundColor: c.textInverse,
                      side: BorderSide(color: c.textInverse),
                      minimumSize: buttonSize,
                      padding: buttonPadding,
                    ),
                    icon: const Icon(Icons.photo_camera_outlined),
                    label: Text(l10n.homeLabelPhoto),
                    onPressed: () => context.push('/scan/label'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

Widget _flex(bool largeText, Widget child) =>
    largeText ? child : Expanded(child: child);

/// Log food, Add member, Compare and Log weight in one scrolling row, in
/// the focused mode's order.
class _QuickActions extends ConsumerWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = SnColors.of(context);
    final mode = ref.watch(activeModeProvider);
    final actions = kQuickActions[mode] ?? kQuickActions[kDefaultType]!;
    (IconData, String, VoidCallback) spec(String a) => switch (a) {
      'log_food' => (
        Icons.restaurant_rounded,
        l10n.homeQuickLogFood,
        () => context.go('/diary'),
      ),
      'add_member' => (
        Icons.person_add_alt_1_rounded,
        l10n.homeQuickAddMember,
        () => context.push('/family/new'),
      ),
      'compare' => (
        Icons.compare_arrows_rounded,
        l10n.homeQuickCompare,
        () => context.push('/compare'),
      ),
      _ => (
        Icons.monitor_weight_outlined,
        l10n.homeQuickLogWeight,
        () => showWeighInSheet(context),
      ),
    };
    return Semantics(
      label: l10n.homeQuickTitle,
      container: true,
      explicitChildNodes: true,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            for (final (i, a) in actions.indexed) ...[
              if (i > 0) const SizedBox(width: SnTokens.space2),
              if (spec(a) case (final icon, final label, final onTap))
                ActionChip(
                  key: HomeScreen.quickActionKey(a),
                  avatar: Icon(icon, color: c.brandStrong),
                  label: Text(label),
                  onPressed: onTap,
                ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "Checking for: …  + Add": who every result is for, in every mode.
class _FamilyChips extends ConsumerWidget {
  const _FamilyChips();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(membersProvider).value;
    if (list == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    return Padding(
      padding: const EdgeInsets.only(top: SnTokens.space2),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: [
            Text(
              l10n.homeCheckingFor,
              style: theme.textTheme.labelMedium?.copyWith(
                color: c.textSecondary,
              ),
            ),
            const SizedBox(width: SnTokens.space2),
            for (final m in list)
              if (memberOutLabel(l10n, m) case final name) ...[
                // Neutral, as the web: a green (brand) chip by a member's
                // name could read as an "ok" status.
                ActionChip(
                  key: HomeScreen.memberChipKey(m.id),
                  avatar: CircleAvatar(
                    backgroundColor: c.muted,
                    foregroundColor: c.textPrimary,
                    child: name.isEmpty
                        ? const Icon(Icons.person_rounded)
                        : Text(name.characters.first.toUpperCase()),
                  ),
                  label: Text(name),
                  onPressed: () => context.push('/family/${m.id}'),
                ),
                const SizedBox(width: SnTokens.space2),
              ],
            if (list.length < maxMembers)
              ActionChip(
                key: HomeScreen.addMemberKey,
                avatar: Icon(Icons.add_rounded, color: c.brandStrong),
                label: Text(l10n.homeAddMemberShort),
                onPressed: () => context.push('/family/new'),
              ),
          ],
        ),
      ),
    );
  }
}
