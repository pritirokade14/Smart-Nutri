import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// The generated package has no top-level library file, only src/export.dart.
// ignore: implementation_imports
import 'package:smartnutri_api/src/export.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/network/api_client.dart';
import '../../../core/observability/analytics.dart';
import '../../../core/theme/sn_colors.dart';
import '../../../core/theme/tokens.g.dart';
import '../../../shared/widgets/disclaimer_footer.dart';
import '../../../shared/widgets/nutri_score_chip.dart';
import '../../../shared/widgets/off_attribution.dart';
import '../../../shared/widgets/states.dart';
import '../../../shared/widgets/verdict_badge.dart';
import '../../protein/presentation/price_per_scoop_section.dart';
import '../../scan/domain/number_text.dart';
import '../data/product_discovery_repository.dart';
import 'alternatives_section.dart';
import 'discovery_routes.dart';
import 'product_discovery_providers.dart';

/// Two products side by side, per 100 g/ml, with the "better" side of each
/// row exactly as the API decided it (`CompareOut.better`). Nothing is
/// compared on the device.
///
/// Opened bare (a tab or More) or with only one product, it shows two slots
/// (A and B). Each opens search in pick mode and takes the product back;
/// once both are set the comparison appears below.
class CompareScreen extends ConsumerStatefulWidget {
  const CompareScreen({super.key, required this.a, this.b, this.memberId});

  final ProductRef? a;

  /// Null: the user still has to pick the second product.
  final ProductRef? b;
  final String? memberId;

  static const pickKey = Key('compare-pick-products');
  static const slotAKey = Key('compare-slot-a');
  static const slotBKey = Key('compare-slot-b');

  @override
  ConsumerState<CompareScreen> createState() => _CompareScreenState();
}

typedef _CompareQuery = ({ProductRef a, ProductRef b, String? memberId});

class _CompareScreenState extends ConsumerState<CompareScreen> {
  ProductRef? _a;
  ProductRef? _b;
  String? _nameA;
  String? _nameB;

  @override
  void initState() {
    super.initState();
    _a = widget.a;
    _b = widget.b;
    if (_a != null && _b != null) {
      // Event name only.
      ref.read(analyticsProvider).track('compare_opened');
    }
  }

  Future<void> _pick(bool isA) async {
    final picked = await context.push<PickedProduct>(
      searchLocation(pick: true),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (isA) {
        _a = picked.ref;
        _nameA = picked.name;
      } else {
        _b = picked.ref;
        _nameB = picked.name;
      }
    });
    if (_a != null && _b != null) {
      ref.read(analyticsProvider).track('compare_opened');
    }
  }

  Future<void> _refresh(_CompareQuery q) async {
    ref.invalidate(compareProvider(q));
    try {
      await ref.read(compareProvider(q).future);
    } catch (_) {
      // The error state shows it.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final a = _a;
    final b = _b;
    final _CompareQuery? query = a != null && b != null
        ? (a: a, b: b, memberId: widget.memberId)
        : null;
    final Widget results;
    if (query == null) {
      results = Padding(
        padding: const EdgeInsets.only(top: SnTokens.space4),
        child: EmptyState(
          icon: Icons.compare_arrows_rounded,
          title: l10n.compareTitle,
          body: l10n.comparePickBoth,
        ),
      );
    } else {
      results = ref
          .watch(compareProvider(query))
          .when(
            skipLoadingOnRefresh: false,
            loading: () => const Padding(
              padding: EdgeInsets.only(top: SnTokens.space4),
              child: LoadingSkeleton(card: true, lines: 6),
            ),
            error: (e, _) => ErrorState(
              message: localizedErrorCode(
                l10n,
                e is DiscoveryFailure ? e.code : null,
              ),
              icon: Icons.cloud_off_rounded,
              onRetry: () => ref.invalidate(compareProvider(query)),
            ),
            data: (out) => _CompareView(out: out),
          );
    }
    return Scaffold(
      appBar: AppBar(title: Text(l10n.compareTitle)),
      body: RefreshIndicator(
        onRefresh: () async {
          if (query != null) await _refresh(query);
        },
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(SnTokens.space4),
          children: [
            Column(
              key: CompareScreen.pickKey,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Slot(
                  key: CompareScreen.slotAKey,
                  label: l10n.compareSlotA,
                  product: a,
                  name: _nameA,
                  onTap: () => _pick(true),
                ),
                const SizedBox(height: SnTokens.space2),
                _Slot(
                  key: CompareScreen.slotBKey,
                  label: l10n.compareSlotB,
                  product: b,
                  name: _nameB,
                  onTap: () => _pick(false),
                ),
              ],
            ),
            results,
          ],
        ),
      ),
    );
  }
}

/// One product slot: its label, the chosen product (if any) and a button to
/// choose or change it.
class _Slot extends StatelessWidget {
  const _Slot({
    super.key,
    required this.label,
    required this.product,
    required this.name,
    required this.onTap,
  });

  final String label;
  final ProductRef? product;
  final String? name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    final chosen = product != null;
    final title = chosen ? (name ?? label) : l10n.compareSlotChoose;
    final action = chosen ? l10n.compareSlotChange : l10n.compareSlotChoose;
    return Card(
      margin: EdgeInsets.zero,
      child: Semantics(
        button: true,
        label: '$label: $title. $action',
        excludeSemantics: true,
        child: InkWell(
          borderRadius: BorderRadius.circular(SnTokens.radiusLg),
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 64),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: SnTokens.space3,
                vertical: SnTokens.space2,
              ),
              child: Row(
                children: [
                  Icon(
                    chosen ? Icons.check_circle_rounded : Icons.add_rounded,
                    // Neutral ink: a green check by a product reads as "ok".
                    color: chosen ? c.textPrimary : c.textSecondary,
                  ),
                  const SizedBox(width: SnTokens.space3),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          label,
                          style: theme.textTheme.labelMedium?.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                        Text(title, style: theme.textTheme.titleMedium),
                      ],
                    ),
                  ),
                  if (chosen)
                    Padding(
                      padding: const EdgeInsetsDirectional.only(
                        start: SnTokens.space2,
                      ),
                      child: Text(
                        l10n.compareSlotChange,
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: c.textPrimary,
                        ),
                      ),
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

typedef _Row = ({String key, String label, num? a, num? b, BetterSide better});

class _CompareView extends StatelessWidget {
  const _CompareView({required this.out});

  final CompareOut out;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final a = out.a.per100g;
    final b = out.b.per100g;
    final better = out.better;
    final rows = <_Row>[
      (
        key: 'energy_kcal',
        label: l10n.compareRowEnergyKcal,
        a: a.energyKcal,
        b: b.energyKcal,
        better: better.energyKcal,
      ),
      (
        key: 'sugars_g',
        label: l10n.compareRowSugarsG,
        a: a.sugarsG,
        b: b.sugarsG,
        better: better.sugarsG,
      ),
      (
        key: 'salt_g',
        label: l10n.compareRowSaltG,
        a: a.saltG,
        b: b.saltG,
        better: better.saltG,
      ),
      (
        key: 'sat_fat_g',
        label: l10n.compareRowSatFatG,
        a: a.satFatG,
        b: b.satFatG,
        better: better.satFatG,
      ),
      (
        key: 'protein_g',
        label: l10n.compareRowProteinG,
        a: a.proteinG,
        b: b.proteinG,
        better: better.proteinG,
      ),
      (
        key: 'fiber_g',
        label: l10n.compareRowFiberG,
        a: a.fiberG,
        b: b.fiberG,
        better: better.fiberG,
      ),
      // The protein guide's rows, per serving and per 100 kcal, as the API
      // calculated them (null without a serving size or energy).
      (
        key: 'protein_per_serving_g',
        label: l10n.proteinCompareProteinServing,
        a: out.a.proteinPerServingG,
        b: out.b.proteinPerServingG,
        better: better.proteinPerServingG,
      ),
      (
        key: 'protein_per_100kcal', // gitleaks:allow (a row id)
        label: l10n.proteinCompareProtein100kcal,
        a: out.a.proteinPer100kcal,
        b: out.b.proteinPer100kcal,
        better: better.proteinPer100kcal,
      ),
      (
        key: 'sugars_per_serving_g',
        label: l10n.proteinCompareSugar,
        a: out.a.sugarsPerServingG,
        b: out.b.sugarsPerServingG,
        better: better.sugarsPerServingG,
      ),
    ];
    return Padding(
      padding: const EdgeInsets.only(top: SnTokens.space4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _SideHeader(side: out.a)),
                const SizedBox(width: SnTokens.space2),
                Expanded(child: _SideHeader(side: out.b)),
              ],
            ),
          ),
          const SizedBox(height: SnTokens.space3),
          _CompareRow(
            rowKey: 'grade',
            label: l10n.compareRowGrade,
            better: better.grade,
            a: NutriScoreBadge(grade: out.a.grade?.json),
            b: NutriScoreBadge(grade: out.b.grade?.json),
          ),
          for (final r in rows)
            _CompareRow(
              rowKey: r.key,
              label: r.label,
              better: r.better,
              a: _Value(r.a),
              b: _Value(r.b),
            ),
          PricePerScoopSection(
            servingA: out.a.servingSizeG,
            servingB: out.b.servingSizeG,
          ),
          const DisclaimerFooter(),
          for (final side in [out.a, out.b])
            if (side.attribution != null && side.barcode != null)
              OffAttribution(barcode: side.barcode!),
        ],
      ),
    );
  }
}

class _SideHeader extends StatelessWidget {
  const _SideHeader({required this.side});

  final CompareSide side;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    final brand = side.brand;
    final status = memberStatusString(side.memberStatus);
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(SnTokens.space3),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(side.name, style: theme.textTheme.titleMedium),
            if (brand != null)
              Text(
                brand,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: c.textSecondary,
                ),
              ),
            if (status != null) ...[
              const SizedBox(height: SnTokens.space2),
              VerdictBadge(status: status),
            ],
          ],
        ),
      ),
    );
  }
}

class _Value extends StatelessWidget {
  const _Value(this.value);

  final num? value;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    final v = value;
    if (v == null) {
      return Text(
        l10n.resultNotOnLabel,
        style: theme.textTheme.bodySmall?.copyWith(
          color: c.textSecondary,
          fontStyle: FontStyle.italic,
        ),
      );
    }
    return Text(
      formatForDisplay(v),
      style: theme.textTheme.titleMedium?.copyWith(
        fontFeatures: const [FontFeature.tabularFigures()],
      ),
    );
  }
}

class _CompareRow extends StatelessWidget {
  const _CompareRow({
    required this.rowKey,
    required this.label,
    required this.better,
    required this.a,
    required this.b,
  });

  final String rowKey;
  final String label;
  final BetterSide better;
  final Widget a;
  final Widget b;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    final note = switch (better) {
      BetterSide.a || BetterSide.b => null,
      BetterSide.same => l10n.compareBetterSame,
      _ => l10n.compareBetterUnknown,
    };
    // A Wrap, so the chip drops under the value when the column is narrow.
    Widget cell(String side, Widget value) => Wrap(
      spacing: SnTokens.space2,
      runSpacing: SnTokens.space1,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        value,
        if (better.json == side)
          _BetterChip(
            key: Key('compare-better-$side-$rowKey'),
            semantics: side == 'a' ? l10n.compareBetterA : l10n.compareBetterB,
          ),
      ],
    );
    return Container(
      padding: const EdgeInsets.symmetric(vertical: SnTokens.space3),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: c.border)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: theme.textTheme.titleSmall),
          const SizedBox(height: SnTokens.space2),
          Row(
            children: [
              Expanded(child: cell('a', a)),
              const SizedBox(width: SnTokens.space2),
              Expanded(child: cell('b', b)),
            ],
          ),
          if (note != null)
            Padding(
              padding: const EdgeInsets.only(top: SnTokens.space1),
              child: Text(
                note,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: c.textSecondary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// "Better" on the side the API picked. A product comparison, not a member
/// verdict, so it is neutral ink: never a verdict colour, and never the green
/// brand, which could read as "ok".
class _BetterChip extends StatelessWidget {
  const _BetterChip({super.key, required this.semantics});

  final String semantics;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = SnColors.of(context);
    return Semantics(
      label: semantics,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: SnTokens.space2,
          vertical: SnTokens.space1 / 2,
        ),
        decoration: BoxDecoration(
          color: c.muted,
          borderRadius: BorderRadius.circular(SnTokens.radiusFull),
          border: Border.all(color: c.textPrimary),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.thumb_up_rounded,
              size: SnTokens.fontSizeMd,
              color: c.textPrimary,
            ),
            const SizedBox(width: SnTokens.space1),
            Text(
              l10n.compareBetterChip,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: c.textPrimary,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
