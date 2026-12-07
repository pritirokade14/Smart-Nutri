import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// The generated package has no top-level library file, only src/export.dart.
// ignore: implementation_imports
import 'package:smartnutri_api/src/export.dart';

import '../../../core/l10n/app_localizations.dart';
import '../../../core/network/api_client.dart';
import '../../../core/theme/sn_colors.dart';
import '../data/meals_repository.dart';
import 'log_meal_sheet.dart';
import 'meals_providers.dart';

/// "I ate this": opens the log sheet with [memberId] preselected (who ate it
/// can be changed there), then confirms with an Undo (or says it was saved
/// offline).
class IAteThisButton extends ConsumerWidget {
  const IAteThisButton({
    super.key,
    required this.product,
    required this.verdicts,
    required this.memberId,
    this.memberName,
    this.filled = false,
  });

  /// The main action of a bar: filled, filling its width.
  final bool filled;

  final LogMealProduct product;
  final List<VerdictOut> verdicts;
  final String memberId;

  /// Used only for the accessible label; never logged or sent anywhere.
  final String? memberName;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final name = memberName?.trim() ?? '';
    final c = SnColors.of(context);
    // Neutral ink, never the green brand: it shows on every result, including
    // unknown and avoid, where a brand-coloured button would read as "ok to
    // eat" (as the web's LogMealButton).
    final button = filled
        ? FilledButton.icon(
            key: Key('i-ate-this-$memberId'),
            style: FilledButton.styleFrom(
              backgroundColor: c.textPrimary,
              foregroundColor: c.textInverse,
            ),
            icon: const Icon(Icons.restaurant_rounded),
            label: Text(l10n.mealsLogCta),
            onPressed: () => _open(context, ref),
          )
        : OutlinedButton.icon(
            key: Key('i-ate-this-$memberId'),
            style: OutlinedButton.styleFrom(foregroundColor: c.textPrimary),
            icon: const Icon(Icons.restaurant_rounded),
            label: Text(l10n.mealsLogCta),
            onPressed: () => _open(context, ref),
          );
    final child = name.isEmpty
        ? button
        : Semantics(
            label: l10n.mealsLogCtaFor(name),
            excludeSemantics: true,
            container: true,
            button: true,
            onTap: () => _open(context, ref),
            child: button,
          );
    return filled
        ? SizedBox(width: double.infinity, child: child)
        : Align(alignment: AlignmentDirectional.centerStart, child: child);
  }

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await showLogMealSheet(
      context,
      product: product,
      verdicts: verdicts,
      memberId: memberId,
    );
    switch (result) {
      case null:
        return;
      case MealQueued():
        messenger.showSnackBar(
          SnackBar(content: Text(l10n.mealsQueuedOffline)),
        );
      case MealLogged(:final meal):
        final who = [
          for (final v in verdicts)
            if (v.memberId == meal.memberId) memberLabel(l10n, v),
        ].firstOrNull;
        final repo = ref.read(mealsRepositoryProvider);
        final revision = ref.read(mealsRevisionProvider.notifier);
        messenger.showSnackBar(
          SnackBar(
            content: Text(l10n.mealsLogSaved(who ?? l10n.resultYou)),
            action: SnackBarAction(
              label: l10n.mealsLogUndo,
              onPressed: () async {
                try {
                  await repo.delete(meal.id);
                  revision.bump();
                  messenger.showSnackBar(
                    SnackBar(content: Text(l10n.mealsLogUndone)),
                  );
                } on MealsFailure catch (e) {
                  messenger.showSnackBar(
                    SnackBar(content: Text(localizedErrorCode(l10n, e.code))),
                  );
                }
              },
            ),
          ),
        );
    }
  }
}
