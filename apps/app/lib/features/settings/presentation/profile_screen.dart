import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/config/app_config.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/theme/sn_colors.dart';
import '../../../core/theme/tokens.g.dart';
import '../../../shared/widgets/buttons.dart';
import '../../../shared/widgets/section_header.dart';
import '../../auth/data/auth_repository.dart';
import '../../consent/presentation/policy_links.dart';
import '../../home/presentation/home_screen.dart' show meProvider;
import '../../meals/presentation/meals_providers.dart';
import '../../members/presentation/members_list_screen.dart' show maxMembers;
import '../../members/presentation/members_providers.dart';
import '../../modes/mode_providers.dart';
import '../../modes/presentation/destinations.dart';
import '../../modes/presentation/mode_switcher.dart';
import '../../modes/presentation/more_menu.dart';
import '../../user_types/domain/user_types.dart';
import '../../user_types/presentation/user_type_labels.dart';
import '../../user_types/presentation/user_types_providers.dart';
import '../../weights/presentation/weigh_in_sheet.dart';
import 'consents_section.dart';
import 'delete_account_dialog.dart';
import 'settings_providers.dart';

/// One tile of the feature grid: a shell destination (opened like the tab
/// bar) or a pushed page.
typedef _Feature = ({Key key, IconData icon, String label, VoidCallback onTap});

/// "You & more" (the last tab): who you are and your modes, every feature
/// in one grid (P9-R6: nothing is out of reach), quick adds, then the
/// settings: focus, diary guide, language, consents, privacy and terms,
/// sign out, and deleting the account last (F11).
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  /// [code] null is "device language" (inside the language dialog).
  static Key languageKey(String? code) => Key('language-${code ?? 'system'}');
  static const languageTileKey = Key('profile-language');
  static const consentsKey = Key('profile-consents');
  static const privacyKey = Key('profile-privacy');
  static const termsKey = Key('profile-terms');
  static const deleteKey = Key('profile-delete-account');

  /// The How we score grid tile (the same key as its "More" entry).
  static const methodologyKey = Key('more-how_we_score');
  static const userTypesKey = Key('profile-user-types');
  static const guideKey = Key('profile-diary-guide');
  static const myFoodsKey = Key('profile-my-foods');
  static const weightKey = Key('profile-weight');
  static const addMemberKey = Key('profile-add-member');
  static const logFoodKey = Key('profile-log-food');
  static const logWeightKey = Key('profile-log-weight');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final hasSite = ref.watch(appConfigProvider).siteUrl.trim().isNotEmpty;
    final memberCount = ref.watch(membersProvider).value?.length ?? 0;
    // Shell destinations keep their "More" keys, so every one is findable.
    _Feature destination(String d) => (
      key: MoreList.itemKey(d),
      icon: destinationIcon(d),
      label: destinationLabel(l10n, d),
      onTap: () => openDestination(context, d),
    );
    final features = <_Feature>[
      destination('family'),
      destination('diary'),
      (
        key: weightKey,
        icon: Icons.monitor_weight_outlined,
        label: l10n.weightTitle,
        onTap: () => context.push('/diary/weight'),
      ),
      destination('protein'),
      destination('compare'),
      destination('search'),
      (
        key: myFoodsKey,
        icon: Icons.restaurant_menu_rounded,
        label: l10n.foodsMyFoods,
        onTap: () => context.push('/diary/my-foods'),
      ),
      destination('how_we_score'),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(l10n.navYouAndMore)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          SnTokens.space4,
          SnTokens.space2,
          SnTokens.space4,
          SnTokens.space6,
        ),
        children: [
          const _HubHeader(),
          const SizedBox(height: SnTokens.space5),
          SectionHeader(
            title: l10n.profileHubFeatures,
            icon: Icons.apps_rounded,
          ),
          _FeatureGrid(features: features),
          const SizedBox(height: SnTokens.space5),
          SectionHeader(
            title: l10n.profileHubQuickAdd,
            icon: Icons.add_circle_outline_rounded,
          ),
          Card(
            child: Column(
              children: [
                if (memberCount < maxMembers)
                  _ActionRow(
                    key: addMemberKey,
                    icon: Icons.person_add_alt_1_rounded,
                    label: l10n.membersAdd,
                    onTap: () => context.push('/family/new'),
                  ),
                _ActionRow(
                  key: logFoodKey,
                  icon: Icons.restaurant_rounded,
                  label: l10n.homeActionsLogFood,
                  onTap: () => context.go('/diary'),
                ),
                _ActionRow(
                  key: logWeightKey,
                  icon: Icons.monitor_weight_outlined,
                  label: l10n.homeActionsLogWeight,
                  onTap: () => showWeighInSheet(context),
                ),
              ],
            ),
          ),
          const SizedBox(height: SnTokens.space5),
          SectionHeader(
            title: l10n.profileHubSettings,
            icon: Icons.settings_outlined,
          ),
          const _UserTypesSection(),
          const SizedBox(height: SnTokens.space3),
          Card(
            child: Column(
              children: [
                ListTile(
                  key: guideKey,
                  leading: const Icon(Icons.monitor_heart_outlined),
                  title: Text(l10n.settingsDiaryTitle),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/profile/guide'),
                ),
                const _LanguageTile(),
                ListTile(
                  key: consentsKey,
                  leading: const Icon(Icons.shield_outlined),
                  title: Text(l10n.profileHubConsents),
                  subtitle: Text(l10n.profileHubConsentsBody),
                  trailing: const Icon(Icons.chevron_right_rounded),
                  onTap: () => context.push('/profile/consents'),
                ),
                if (hasSite) ...[
                  ListTile(
                    key: privacyKey,
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: Text(l10n.legalPrivacyTitle),
                    trailing: const Icon(Icons.open_in_new_rounded),
                    onTap: () => openPolicy(context, ref, 'privacy'),
                  ),
                  ListTile(
                    key: termsKey,
                    leading: const Icon(Icons.description_outlined),
                    title: Text(l10n.legalTermsTitle),
                    trailing: const Icon(Icons.open_in_new_rounded),
                    onTap: () => openPolicy(context, ref, 'terms'),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: SnTokens.space5),
          SecondaryButton(
            label: l10n.authSignOut,
            icon: Icons.logout_rounded,
            onPressed: () => signOutClearingQueue(
              ref.read(authRepositoryProvider),
              ref.read(mealQueueProvider),
            ),
          ),
          const SizedBox(height: SnTokens.space2),
          TextButton.icon(
            key: deleteKey,
            style: TextButton.styleFrom(
              foregroundColor: theme.colorScheme.error,
            ),
            icon: const Icon(Icons.delete_forever_outlined),
            label: Text(l10n.settingsDeleteButton),
            onPressed: () => showDeleteAccountDialog(context),
          ),
        ],
      ),
    );
  }
}

/// The account holder's name and the modes they chose (the focused one
/// marked). Display only; the switcher is under Settings.
class _HubHeader extends ConsumerWidget {
  const _HubHeader();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    final me = ref.watch(meProvider).value;
    final name = (me?.displayName ?? me?.email ?? '').trim();
    final active = ref.watch(activeModeProvider);
    final chosen = ref.watch(chosenTypesProvider);
    final modes = chosen.isEmpty ? [active] : chosen;
    return Container(
      padding: const EdgeInsets.all(SnTokens.space4),
      decoration: BoxDecoration(
        color: c.brandSoft,
        borderRadius: BorderRadius.circular(SnTokens.radiusXl),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: SnTokens.space6 * 0.75,
            backgroundColor: c.brand,
            foregroundColor: c.textInverse,
            child: name.isEmpty
                ? const Icon(Icons.person_rounded)
                : Text(
                    name.characters.first.toUpperCase(),
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: c.textInverse,
                    ),
                  ),
          ),
          const SizedBox(width: SnTokens.space3),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name.isEmpty ? l10n.membersYouBadge : name,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: c.brandStrong,
                  ),
                ),
                const SizedBox(height: SnTokens.space2),
                Wrap(
                  spacing: SnTokens.space2,
                  runSpacing: SnTokens.space2,
                  children: [
                    for (final m in modes)
                      _ModeChip(label: modeName(l10n, m), active: m == active),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ModeChip extends StatelessWidget {
  const _ModeChip({required this.label, required this.active});

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final c = SnColors.of(context);
    final style = Theme.of(context).textTheme.labelMedium;
    return Semantics(
      selected: active,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: SnTokens.space3,
          vertical: SnTokens.space1,
        ),
        decoration: BoxDecoration(
          color: active ? c.brand : c.surface,
          borderRadius: BorderRadius.circular(SnTokens.radiusFull),
          border: Border.all(color: active ? c.brand : c.borderStrong),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (active) ...[
              Icon(
                Icons.check_rounded,
                size: SnTokens.fontSizeMd,
                color: c.textInverse,
              ),
              const SizedBox(width: SnTokens.space1),
            ],
            Flexible(
              child: Text(
                label,
                style: style?.copyWith(
                  color: active ? c.textInverse : c.textPrimary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Every feature, three to a row. Rows grow with the text, so labels never
/// clip at large text sizes.
class _FeatureGrid extends StatelessWidget {
  const _FeatureGrid({required this.features});

  final List<_Feature> features;

  static const _columns = 3;

  @override
  Widget build(BuildContext context) {
    final rows = <List<_Feature>>[
      for (var i = 0; i < features.length; i += _columns)
        features.sublist(i, (i + _columns).clamp(0, features.length)),
    ];
    return Column(
      children: [
        for (final row in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: SnTokens.space2),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < _columns; i++) ...[
                    if (i > 0) const SizedBox(width: SnTokens.space2),
                    Expanded(
                      child: i < row.length
                          ? _FeatureTile(feature: row[i])
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _FeatureTile extends StatelessWidget {
  const _FeatureTile({required this.feature});

  final _Feature feature;

  @override
  Widget build(BuildContext context) {
    final c = SnColors.of(context);
    return Semantics(
      button: true,
      child: Material(
        color: c.surface,
        elevation: SnTokens.elevationLow,
        shadowColor: c.brandStrong.withValues(alpha: 0.12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(SnTokens.radiusLg),
          side: BorderSide(color: c.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          key: feature.key,
          onTap: feature.onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: SnTokens.space8),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: SnTokens.space2,
                vertical: SnTokens.space3,
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(SnTokens.space2),
                    decoration: BoxDecoration(
                      color: c.brandSoft,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(feature.icon, color: c.brandStrong),
                  ),
                  const SizedBox(height: SnTokens.space2),
                  Text(
                    feature.label,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A "+ something" row of Quick add.
class _ActionRow extends StatelessWidget {
  const _ActionRow({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final c = SnColors.of(context);
    return ListTile(
      leading: Icon(icon, color: c.brandStrong),
      title: Text(label),
      trailing: Icon(Icons.add_rounded, color: c.brand),
      onTap: onTap,
    );
  }
}

/// "Change your focus": the user types (the same screens as onboarding,
/// prefilled). Editing them never changes a member by itself.
class _UserTypesSection extends ConsumerWidget {
  const _UserTypesSection();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final out = ref.watch(userTypesProvider).value;
    final names = out == null
        ? ''
        : [for (final t in chosenTypes(out)) modeName(l10n, t)].join(', ');
    final switcher = ref.watch(chosenTypesProvider).length >= 2;
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            key: ProfileScreen.userTypesKey,
            leading: const Icon(Icons.tune_rounded),
            title: Text(l10n.userTypesEdit),
            subtitle: names.isEmpty ? null : Text(names),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => context.push('/welcome?edit=1'),
          ),
          if (switcher)
            const Padding(
              padding: EdgeInsets.fromLTRB(
                SnTokens.space4,
                0,
                SnTokens.space4,
                SnTokens.space4,
              ),
              child: ModeSwitcher(showNote: true),
            ),
        ],
      ),
    );
  }
}

/// The app language as one tile; tapping it opens the choice: the device's,
/// or one of en, hi, mr.
class _LanguageTile extends ConsumerWidget {
  const _LanguageTile();

  static List<(String?, String)> _options(AppLocalizations l10n) => [
    (null, l10n.settingsLanguageSystem),
    ('en', l10n.languageEn),
    ('hi', l10n.languageHi),
    ('mr', l10n.languageMr),
  ];

  Future<void> _choose(BuildContext context, WidgetRef ref) => showDialog<void>(
    context: context,
    builder: (dialog) {
      final l10n = AppLocalizations.of(dialog);
      final selected = ref.read(appLocaleProvider)?.languageCode;
      return AlertDialog(
        title: Text(l10n.languageLabel),
        contentPadding: const EdgeInsets.symmetric(vertical: SnTokens.space3),
        content: SingleChildScrollView(
          child: RadioGroup<String>(
            groupValue: selected ?? '',
            onChanged: (code) {
              ref
                  .read(appLocaleProvider.notifier)
                  .select(code == null || code.isEmpty ? null : code);
              Navigator.of(dialog).pop();
            },
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                for (final (code, label) in _options(l10n))
                  RadioListTile<String>(
                    key: ProfileScreen.languageKey(code),
                    value: code ?? '',
                    title: Text(label),
                  ),
              ],
            ),
          ),
        ),
      );
    },
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final code = ref.watch(appLocaleProvider)?.languageCode;
    final current = _options(
      l10n,
    ).firstWhere((o) => o.$1 == code, orElse: () => _options(l10n).first).$2;
    return ListTile(
      key: ProfileScreen.languageTileKey,
      leading: const Icon(Icons.translate_rounded),
      title: Text(l10n.languageLabel),
      subtitle: Text(current),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: () => _choose(context, ref),
    );
  }
}

/// The consents (agree, agree again, withdraw), on their own page.
class ConsentsPage extends StatelessWidget {
  const ConsentsPage({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(AppLocalizations.of(context).profileHubConsents),
    ),
    body: ListView(
      padding: const EdgeInsets.all(SnTokens.space4),
      children: const [ConsentsSection()],
    ),
  );
}
