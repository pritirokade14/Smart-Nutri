import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
// The generated package has no top-level library file, only src/export.dart.
// ignore: implementation_imports
import 'package:smartnutri_api/src/export.dart';

import '../../../core/config/app_config.dart';
import '../../../core/l10n/app_localizations.dart';
import '../../../core/network/api_client.dart';
import '../../../core/theme/sn_colors.dart';
import '../../../core/theme/tokens.g.dart';
import '../../../core/theme/verdict_colors.dart';
import '../../../shared/widgets/buttons.dart';
import '../../../shared/widgets/disclaimer_footer.dart';
import '../../../shared/widgets/nutri_score_chip.dart';
import '../../../shared/widgets/nutrient_row.dart';
import '../../../shared/widgets/off_attribution.dart';
import '../../../shared/widgets/section_header.dart';
import '../../../shared/widgets/states.dart';
import '../../../shared/widgets/verdict_badge.dart';
import '../../../shared/share/share_sheet.dart';
import '../../meals/presentation/i_ate_this_button.dart';
import '../../meals/presentation/log_meal_sheet.dart';
import '../../product/data/product_discovery_repository.dart';
import '../../product/presentation/alternatives_section.dart';
import '../../product/presentation/discovery_routes.dart';
import '../../reports/presentation/report_dialog.dart';
import '../../scan/domain/barcode.dart';
import '../../scan/domain/number_text.dart';
import '../../voice/domain/voice_state.dart';
import '../../voice/presentation/push_to_talk_button.dart';
import '../data/analysis_repository.dart';
import '../domain/report.dart';
import 'analysis_providers.dart';
import 'claims_section.dart';
import 'explanation_card.dart';
import 'protein_facts.dart';
import 'verdict_card.dart';

/// Result of a barcode scan or of a product saved from a label: the product,
/// its Nutri-Score (calculated by SmartNutri), "high in" flags, the family at
/// a glance and one verdict card per member, all exactly as the API returned
/// them. Share sits in the app bar, How we score and Report in its overflow
/// menu, and "I ate this" and "Scan another" in a bar at the bottom.
class ResultScreen extends ConsumerWidget {
  const ResultScreen({super.key, this.barcode, this.productId});

  final String? barcode;

  /// Set for a product saved from the confirm screen (`/result?product_id=`).
  final String? productId;

  static const reportKey = Key('result-report-problem');
  static const methodologyKey = Key('result-how-we-score');
  static const shareKey = Key('result-share');
  static const menuKey = Key('result-more');
  static const scanAnotherKey = Key('result-scan-another');
  static const imageKey = Key('result-product-image');

  /// The fade around each verdict card while it is revealed.
  static const revealKey = Key('result-verdict-reveal');
  static Key glanceKey(String memberId) => Key('result-glance-$memberId');
  static Key sectionKey(String section) => Key('result-section-$section');

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final productId = this.productId;
    final AnalyzeQuery query;
    String? code;
    if (productId != null && productId.isNotEmpty) {
      query = (barcode: null, productId: productId, language: l10n.localeName);
    } else {
      // S8: same normalisation as the API; an invalid deep-link barcode never
      // reaches it.
      code = normalizeBarcode(barcode ?? '');
      if (code == null) {
        return Scaffold(
          appBar: AppBar(title: Text(l10n.resultTitle)),
          body: _ErrorView(message: l10n.errorInvalidBarcode),
        );
      }
      query = (barcode: code, productId: null, language: l10n.localeName);
    }
    final result = ref.watch(analyzeResultProvider(query));
    // While pulled to refresh the answer on screen stays until the new one
    // arrives; a retry after an error shows the skeleton.
    final out = result.hasError ? null : result.value;
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.resultTitle),
        actions: [
          if (out != null) ...[
            _ShareAction(out: out, barcode: code),
            _MoreMenu(productId: out.product.productId),
          ],
        ],
      ),
      body: out != null
          ? RefreshIndicator(
              onRefresh: () => ref.refresh(analyzeResultProvider(query).future),
              child: _ResultView(
                out: out,
                barcode: code,
                voiceEnabled: ref.watch(appConfigProvider).featureVoice,
              ),
            )
          : result.when(
              skipLoadingOnRefresh: false,
              loading: () => const SingleChildScrollView(
                padding: EdgeInsets.all(SnTokens.space4),
                child: LoadingSkeleton(card: true, lines: 4),
              ),
              error: (error, _) => _ErrorView(
                message: _errorMessage(l10n, error),
                // An invalid barcode cannot succeed on retry.
                onRetry: error is AnalysisInvalidBarcode
                    ? null
                    : () => ref.invalidate(analyzeResultProvider(query)),
                // F15: an unknown barcode leads to the label photo flow,
                // carrying the barcode through to the scan and the saved
                // product.
                labelBarcode: error is AnalysisNotFound ? code : null,
              ),
              // Shown above once there is a value.
              data: (_) => const SizedBox.shrink(),
            ),
      bottomNavigationBar: out == null
          ? null
          : _ResultBottomBar(out: out, barcode: code),
    );
  }

  static String _errorMessage(AppLocalizations l10n, Object error) =>
      switch (error) {
        AnalysisNotFound() => l10n.scanNotFound,
        AnalysisUnavailable() => l10n.scanOffUnavailable,
        AnalysisInvalidBarcode() => l10n.errorInvalidBarcode,
        AnalysisNetworkFailure() => l10n.errorNetwork,
        AnalysisApiFailure(:final cause) => localizedApiError(l10n, cause),
        _ => l10n.errorInternalError,
      };
}

class _ErrorView extends StatefulWidget {
  const _ErrorView({required this.message, this.onRetry, this.labelBarcode});

  final String message;
  final VoidCallback? onRetry;

  /// When set, this unknown barcode goes straight to label capture (F15, as
  /// on the web); the button stays as a fallback.
  final String? labelBarcode;

  @override
  State<_ErrorView> createState() => _ErrorViewState();
}

class _ErrorViewState extends State<_ErrorView> {
  @override
  void initState() {
    super.initState();
    final code = widget.labelBarcode;
    if (code == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      GoRouter.maybeOf(context)?.pushReplacement('/scan/label?barcode=$code');
    });
  }

  @override
  Widget build(BuildContext context) {
    final onRetry = widget.onRetry;
    final labelBarcode = widget.labelBarcode;
    final l10n = AppLocalizations.of(context);
    return Center(
      child: SingleChildScrollView(
        child: ErrorState(
          message: widget.message,
          icon: labelBarcode == null
              ? Icons.cloud_off_rounded
              : Icons.search_off_rounded,
          actions: [
            if (labelBarcode case final code?)
              PrimaryButton(
                label: l10n.notfoundGoToLabel,
                icon: Icons.photo_camera_outlined,
                onPressed: () =>
                    context.pushReplacement('/scan/label?barcode=$code'),
              ),
            if (onRetry != null)
              labelBarcode == null
                  ? PrimaryButton(
                      label: l10n.scanRetry,
                      icon: Icons.refresh_rounded,
                      onPressed: onRetry,
                    )
                  : SecondaryButton(
                      label: l10n.scanRetry,
                      icon: Icons.refresh_rounded,
                      onPressed: onRetry,
                    ),
            TextButton(
              onPressed: () => context.pushReplacement('/scan'),
              child: Text(l10n.resultScanAnother),
            ),
          ],
        ),
      ),
    );
  }
}

/// The product as an "I ate this" entry, or null without an id or barcode.
LogMealProduct? _logProduct(AnalyzeOut out, String? barcode) {
  final product = out.product;
  final productId = product.productId;
  final productBarcode = product.barcode ?? barcode;
  if (productId == null && productBarcode == null) return null;
  return LogMealProduct(
    productId: productId,
    barcode: productId == null ? productBarcode : null,
    name: product.name ?? productBarcode ?? '',
    servingSizeG: product.servingSizeG,
  );
}

class _ResultView extends StatefulWidget {
  const _ResultView({
    required this.out,
    required this.barcode,
    this.voiceEnabled = false,
  });

  final AnalyzeOut out;
  final String? barcode;

  /// FEATURE_VOICE: a push-to-talk button under each member's verdict.
  final bool voiceEnabled;

  @override
  State<_ResultView> createState() => _ResultViewState();
}

class _ResultViewState extends State<_ResultView> {
  /// One key per verdict card, so a glance chip can scroll to it.
  final _cardKeys = <String, GlobalKey>{};

  GlobalKey _cardKey(String memberId) =>
      _cardKeys.putIfAbsent(memberId, GlobalKey.new);

  void _scrollTo(String memberId) {
    final target = _cardKeys[memberId]?.currentContext;
    if (target == null) return;
    final animate = !(MediaQuery.maybeDisableAnimationsOf(context) ?? false);
    Scrollable.ensureVisible(
      target,
      duration: animate ? const Duration(milliseconds: 300) : Duration.zero,
      curve: Curves.easeOutCubic,
      alignment: 0.05,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final out = widget.out;
    final barcode = widget.barcode;
    final product = out.product;
    final highIn = [
      for (final code in highInCodes(out.report)) ?_highInLabel(l10n, code),
    ];
    final claims = claimChecks(out.report);
    final productId = product.productId;
    final productBarcode = product.barcode ?? barcode;
    final ProductRef? ref = productId != null
        ? (productId: productId, barcode: null)
        : productBarcode != null
        ? (productId: null, barcode: productBarcode)
        : null;
    final protein = proteinFacts(out.report);
    // Built whole (not lazily), so a glance chip can always reach its card.
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(
        SnTokens.space4,
        SnTokens.space2,
        SnTokens.space4,
        SnTokens.space6,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _ProductCard(
            name: product.name ?? product.barcode ?? barcode ?? '',
            brand: product.brand,
            imageUrl: product.imageUrl,
            grade: nutriscoreGrade(out.report),
            notScoredSupplement:
                nutriscoreReason(out.report) == 'not_scored_supplement',
            highIn: highIn,
          ),
          if (out.verdicts.isNotEmpty) ...[
            const SizedBox(height: SnTokens.space4),
            // Every member's status at once, shown without delay.
            _FamilyGlance(verdicts: out.verdicts, onTap: _scrollTo),
          ],
          const SizedBox(height: SnTokens.space5),
          SectionHeader(
            title: l10n.resultFamilyTitle,
            icon: Icons.groups_rounded,
          ),
          // One card per member, in the order the API returned them.
          for (final (i, v) in out.verdicts.indexed) ...[
            _StaggeredReveal(
              key: _cardKey(v.memberId),
              index: i,
              child: VerdictCard(verdict: v),
            ),
            if (widget.voiceEnabled)
              if (VoiceTarget.forProduct(
                    memberId: v.memberId,
                    productId: product.productId,
                    barcode: product.barcode ?? barcode,
                    language: l10n.localeName,
                  )
                  case final target?)
                Padding(
                  padding: const EdgeInsets.only(bottom: SnTokens.space2),
                  child: PushToTalkButton(
                    key: ValueKey('voice-${v.memberId}'),
                    target: target,
                    memberName: memberLabel(l10n, v),
                  ),
                ),
          ],
          // The AI explanation sits under the verdicts and above the
          // disclaimer, which covers both. Hidden when unavailable.
          ExplanationCard(explanation: out.explanation, verdicts: out.verdicts),
          const DisclaimerFooter(),
          const SizedBox(height: SnTokens.space3),
          _CollapsibleSection(
            key: ResultScreen.sectionKey('nutrition'),
            title: l10n.resultNutritionTitle,
            icon: Icons.table_rows_rounded,
            initiallyExpanded: false,
            child: _NutritionTable(per100g: product.per100g),
          ),
          if (protein case final facts?)
            _CollapsibleSection(
              key: ResultScreen.sectionKey('protein'),
              title: l10n.proteinTitle,
              icon: Icons.fitness_center_rounded,
              child: ProteinFactsRow(
                facts: facts,
                sweeteners: sweetenersIn(out.report),
                caffeine: caffeineIn(out.report),
              ),
            ),
          if (claims.isNotEmpty)
            _CollapsibleSection(
              key: ResultScreen.sectionKey('claims'),
              title: l10n.productClaimsHeading,
              icon: Icons.fact_check_outlined,
              child: ClaimsSection(checks: claims, showHeader: false),
            ),
          // The Open Food Facts credit stays visible with every section shut.
          if (product.attribution != null)
            if (product.barcode ?? barcode case final code?) ...[
              const SizedBox(height: SnTokens.space2),
              OffAttribution(barcode: code),
            ],
          if (ref case final ref?) ...[
            const SizedBox(height: SnTokens.space5),
            AlternativesSection(product: ref, verdicts: out.verdicts),
            const SizedBox(height: SnTokens.space3),
            SecondaryButton(
              label: l10n.compareTitle,
              icon: Icons.compare_arrows_rounded,
              onPressed: () => context.push(compareLocation(ref, null)),
            ),
          ],
        ],
      ),
    );
  }

  static String? _highInLabel(AppLocalizations l10n, String code) =>
      switch (code) {
        'sugar' => l10n.highInSugar,
        'fat' => l10n.highInFat,
        'sat_fat' => l10n.highInSatFat,
        'salt' => l10n.highInSalt,
        _ => null,
      };
}

/// "Family at a glance": one chip per member with the engine's status
/// (verdict colour, icon and text, so it never relies on colour alone), in
/// API order. Tapping one scrolls to that member's card.
class _FamilyGlance extends StatelessWidget {
  const _FamilyGlance({required this.verdicts, required this.onTap});

  final List<VerdictOut> verdicts;
  final void Function(String memberId) onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(l10n.resultWhoItSuits, style: theme.textTheme.titleSmall),
        ),
        const SizedBox(height: SnTokens.space2),
        Wrap(
          spacing: SnTokens.space2,
          runSpacing: SnTokens.space2,
          children: [
            for (final v in verdicts)
              if (displayStatus(v.status) case final status)
                if (verdictTone(c, safeVerdictStatus(status)) case final tone)
                  Semantics(
                    button: true,
                    // "<name>: <status>. Go to the result", as the web.
                    label: l10n.resultSuitsJump(
                      verdictMemberName(l10n, v),
                      verdictStatusLabel(l10n, safeVerdictStatus(status)),
                    ),
                    excludeSemantics: true,
                    child: Material(
                      key: ResultScreen.glanceKey(v.memberId),
                      color: tone.surface,
                      shape: StadiumBorder(
                        side: BorderSide(color: tone.color, width: 1.5),
                      ),
                      clipBehavior: Clip.antiAlias,
                      child: InkWell(
                        onTap: () => onTap(v.memberId),
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(
                            minHeight: SnTokens.space7,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: SnTokens.space3,
                              vertical: SnTokens.space1,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  VerdictBadge.iconFor(
                                    safeVerdictStatus(status),
                                  ),
                                  color: tone.color,
                                  size: SnTokens.fontSizeLg,
                                ),
                                const SizedBox(width: SnTokens.space1),
                                // The name, then the engine's status label
                                // (as the web chip).
                                Flexible(
                                  child: Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text: verdictMemberName(l10n, v),
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                        const TextSpan(text: ' '),
                                        TextSpan(
                                          text: verdictStatusLabel(
                                            l10n,
                                            safeVerdictStatus(status),
                                          ),
                                        ),
                                      ],
                                    ),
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
                  ),
          ],
        ),
      ],
    );
  }
}

/// Fades and slides a verdict card in, 60 ms after the one before it (at
/// most 120 ms late, so every status is fully shown within 300 ms). Shown at
/// once when animations are off.
class _StaggeredReveal extends StatefulWidget {
  const _StaggeredReveal({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  static const _step = 60;
  static const _maxDelay = 120;
  static const _duration = 180;

  @override
  State<_StaggeredReveal> createState() => _StaggeredRevealState();
}

class _StaggeredRevealState extends State<_StaggeredReveal>
    with SingleTickerProviderStateMixin {
  late final int _delay = (widget.index * _StaggeredReveal._step).clamp(
    0,
    _StaggeredReveal._maxDelay,
  );
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: Duration(milliseconds: _delay + _StaggeredReveal._duration),
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: Interval(
      _delay / (_delay + _StaggeredReveal._duration),
      1,
      curve: Curves.easeOutCubic,
    ),
  );
  bool _started = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.maybeDisableAnimationsOf(context) ?? false) {
      return widget.child;
    }
    return FadeTransition(
      key: ResultScreen.revealKey,
      opacity: _curve,
      child: SlideTransition(
        position: Tween<Offset>(
          begin: const Offset(0, 0.06),
          end: Offset.zero,
        ).animate(_curve),
        child: widget.child,
      ),
    );
  }
}

/// A section that opens and closes from its header (48 dp, with its state
/// read out).
class _CollapsibleSection extends StatefulWidget {
  const _CollapsibleSection({
    super.key,
    required this.title,
    required this.icon,
    required this.child,
    this.initiallyExpanded = true,
  });

  final String title;
  final IconData icon;
  final Widget child;
  final bool initiallyExpanded;

  @override
  State<_CollapsibleSection> createState() => _CollapsibleSectionState();
}

class _CollapsibleSectionState extends State<_CollapsibleSection> {
  late bool _open = widget.initiallyExpanded;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    final animate = !(MediaQuery.maybeDisableAnimationsOf(context) ?? false);
    return Padding(
      padding: const EdgeInsets.only(bottom: SnTokens.space2),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: _open,
            child: InkWell(
              borderRadius: BorderRadius.circular(SnTokens.radiusMd),
              onTap: () => setState(() => _open = !_open),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: SnTokens.space7),
                child: Row(
                  children: [
                    // Neutral on the result screen: a green (brand) tile
                    // beside a section such as Claims could read as "ok".
                    Container(
                      padding: const EdgeInsets.all(SnTokens.space2),
                      decoration: BoxDecoration(
                        color: c.muted,
                        borderRadius: BorderRadius.circular(SnTokens.radiusMd),
                      ),
                      child: Icon(
                        widget.icon,
                        size: SnTokens.fontSizeLg,
                        color: c.textPrimary,
                      ),
                    ),
                    const SizedBox(width: SnTokens.space3),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(
                          widget.title,
                          style: theme.textTheme.titleMedium,
                        ),
                      ),
                    ),
                    AnimatedRotation(
                      turns: _open ? 0.5 : 0,
                      duration: animate
                          ? const Duration(milliseconds: 200)
                          : Duration.zero,
                      child: Icon(
                        Icons.expand_more_rounded,
                        color: c.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          AnimatedSize(
            duration: animate
                ? const Duration(milliseconds: 200)
                : Duration.zero,
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _open
                ? Padding(
                    padding: const EdgeInsets.only(top: SnTokens.space2),
                    child: widget.child,
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

/// Share in the app bar: the privacy-safe share sheet for this result.
class _ShareAction extends ConsumerWidget {
  const _ShareAction({required this.out, required this.barcode});

  final AnalyzeOut out;
  final String? barcode;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final product = out.product;
    return IconButton(
      key: ResultScreen.shareKey,
      tooltip: l10n.shareButton,
      icon: const Icon(Icons.share_rounded),
      onPressed: () => showResultShareSheet(
        context,
        out: out,
        productName: product.name ?? product.barcode ?? barcode ?? '',
        url: shareUrlFor(ref, l10n.localeName, barcode: product.barcode),
      ),
    );
  }
}

enum _MenuAction { methodology, report }

/// How we score and, for our own catalogue products (F14: Open Food Facts
/// products have no product_id), Report a problem.
class _MoreMenu extends StatelessWidget {
  const _MoreMenu({required this.productId});

  final String? productId;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final productId = this.productId;
    return PopupMenuButton<_MenuAction>(
      key: ResultScreen.menuKey,
      tooltip: l10n.resultMoreActions,
      icon: const Icon(Icons.more_vert_rounded),
      onSelected: (action) => switch (action) {
        _MenuAction.methodology => GoRouter.maybeOf(
          context,
        )?.push('/methodology'),
        _MenuAction.report when productId != null => showReportDialog(
          context,
          productId: productId,
        ),
        _ => null,
      },
      itemBuilder: (_) => [
        PopupMenuItem(
          key: ResultScreen.methodologyKey,
          value: _MenuAction.methodology,
          child: ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.rule_rounded),
            title: Text(l10n.methodologyTitle),
          ),
        ),
        if (productId != null)
          PopupMenuItem(
            key: ResultScreen.reportKey,
            value: _MenuAction.report,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.flag_outlined),
              title: Text(l10n.reportButton),
            ),
          ),
      ],
    );
  }
}

/// The bar under the result: "I ate this" (the account holder preselected;
/// who ate it is chosen in the sheet) and "Scan another".
class _ResultBottomBar extends StatelessWidget {
  const _ResultBottomBar({required this.out, required this.barcode});

  final AnalyzeOut out;
  final String? barcode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final c = SnColors.of(context);
    final product = _logProduct(out, barcode);
    final who =
        out.verdicts.where((v) => v.isPrimary).firstOrNull ??
        out.verdicts.firstOrNull;
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    // The bar sits under every verdict: neutral ink only, no brand green.
    final scan = OutlinedButton.icon(
      key: ResultScreen.scanAnotherKey,
      style: OutlinedButton.styleFrom(foregroundColor: c.textPrimary),
      icon: const Icon(Icons.qr_code_scanner_rounded),
      label: Text(l10n.resultScanAnother),
      onPressed: () => context.pushReplacement('/scan'),
    );
    final ate = product == null || who == null
        ? null
        : IAteThisButton(
            product: product,
            verdicts: out.verdicts,
            memberId: who.memberId,
            memberName: memberLabel(l10n, who),
            filled: true,
          );
    return Material(
      color: c.surface,
      elevation: SnTokens.elevationHigh,
      shadowColor: c.textPrimary.withValues(alpha: 0.2),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: SnTokens.space4,
            vertical: SnTokens.space2,
          ),
          child: largeText
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ?ate,
                    if (ate != null) const SizedBox(height: SnTokens.space2),
                    scan,
                  ],
                )
              : Row(
                  children: [
                    if (ate != null) ...[
                      Expanded(child: ate),
                      const SizedBox(width: SnTokens.space2),
                    ],
                    Expanded(child: scan),
                  ],
                ),
        ),
      ),
    );
  }
}

/// The product, its photo, its Nutri-Score and its "high in" flags, as the
/// API sent them.
class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.name,
    required this.brand,
    required this.imageUrl,
    required this.grade,
    required this.highIn,
    this.notScoredSupplement = false,
  });

  final String name;
  final String? brand;
  final String? imageUrl;
  final String? grade;
  final bool notScoredSupplement;
  final List<String> highIn;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final c = SnColors.of(context);
    final brand = this.brand;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(SnTokens.space4),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ProductImage(name: name, url: imageUrl),
                const SizedBox(width: SnTokens.space3),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(name, style: theme.textTheme.headlineSmall),
                      if (brand != null)
                        Text(
                          brand,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: c.textSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: SnTokens.space4),
            NutriScoreChip(
              grade: grade,
              notScoredSupplement: notScoredSupplement,
            ),
            if (highIn.isNotEmpty) ...[
              const SizedBox(height: SnTokens.space4),
              Text(l10n.resultHighInTitle, style: theme.textTheme.titleSmall),
              const SizedBox(height: SnTokens.space2),
              Wrap(
                spacing: SnTokens.space2,
                runSpacing: SnTokens.space2,
                children: [for (final label in highIn) _HighInChip(label)],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// The product photo, or its first letter on a neutral tint while it loads,
/// when there is none, or when it fails to load. Never the green brand tint:
/// it sits right above the verdicts and could read as "ok".
class _ProductImage extends StatelessWidget {
  const _ProductImage({required this.name, required this.url});

  final String name;
  final String? url;

  static const _size = SnTokens.space8 + SnTokens.space5;

  @override
  Widget build(BuildContext context) {
    final c = SnColors.of(context);
    final initial = name.trim().isEmpty
        ? null
        : name.trim().characters.first.toUpperCase();
    final fallback = Container(
      color: c.muted,
      alignment: Alignment.center,
      child: initial == null
          ? Icon(Icons.inventory_2_outlined, color: c.textSecondary)
          : Text(
              initial,
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(color: c.textPrimary),
            ),
    );
    final url = this.url?.trim();
    return Semantics(
      image: true,
      label: AppLocalizations.of(context).resultProductPhoto(name),
      excludeSemantics: true,
      child: ClipRRect(
        key: ResultScreen.imageKey,
        borderRadius: BorderRadius.circular(SnTokens.radiusLg),
        child: SizedBox.square(
          dimension: _size,
          child: url == null || url.isEmpty
              ? fallback
              : ColoredBox(
                  color: c.surface,
                  child: Image.network(
                    url,
                    fit: BoxFit.contain,
                    frameBuilder: (_, child, frame, sync) =>
                        frame == null && !sync ? fallback : child,
                    errorBuilder: (_, _, _) => fallback,
                  ),
                ),
        ),
      ),
    );
  }
}

/// A product-level "high in" flag (not a member verdict): amber tint and an
/// arrow, so it never relies on colour alone.
class _HighInChip extends StatelessWidget {
  const _HighInChip(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    final c = SnColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: SnTokens.space3,
        vertical: SnTokens.space1,
      ),
      decoration: BoxDecoration(
        color: c.verdictCautionSurface,
        borderRadius: BorderRadius.circular(SnTokens.radiusFull),
        border: Border.all(color: c.verdictCaution),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.arrow_upward_rounded,
            size: SnTokens.fontSizeMd,
            color: c.verdictCaution,
          ),
          const SizedBox(width: SnTokens.space1),
          Flexible(
            child: Text(
              label,
              style: Theme.of(
                context,
              ).textTheme.labelMedium?.copyWith(color: c.textPrimary),
            ),
          ),
        ],
      ),
    );
  }
}

/// `product.per_100g` as the API sent it; a missing value says so and is
/// never shown as 0.
class _NutritionTable extends StatelessWidget {
  const _NutritionTable({required this.per100g});

  final NutrientsOut per100g;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final n = per100g;
    final rows = <(String, num?)>[
      (l10n.confirmFieldEnergyKcal, n.energyKcal),
      (l10n.confirmFieldProteinG, n.proteinG),
      (l10n.confirmFieldCarbsG, n.carbsG),
      (l10n.confirmFieldSugarsG, n.sugarsG),
      (l10n.confirmFieldFatG, n.fatG),
      (l10n.confirmFieldSatFatG, n.satFatG),
      (l10n.confirmFieldFiberG, n.fiberG),
      (l10n.confirmFieldSaltG, n.saltG),
      (l10n.confirmFieldSodiumMg, n.sodiumMg),
    ];
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: SnTokens.space4,
          vertical: SnTokens.space2,
        ),
        child: Column(
          children: [
            for (final (i, (label, value)) in rows.indexed)
              NutrientRow(
                label: label,
                value: value == null ? null : formatForDisplay(value),
                divider: i < rows.length - 1,
              ),
          ],
        ),
      ),
    );
  }
}
