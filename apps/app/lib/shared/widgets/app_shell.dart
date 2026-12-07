import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/l10n/app_localizations.dart';
import '../../core/theme/sn_colors.dart';
import '../../core/theme/tokens.g.dart';
import '../../features/modes/mode_layouts.dart';
import '../../features/modes/mode_providers.dart';
import '../../features/modes/presentation/destinations.dart';

/// The signed-in shell: a bottom navigation bar of the focused mode's five
/// tabs (`kModeLayouts[mode].tabs`) over the branches Home, History, Family,
/// Protein and Profile. Scan (always tab 2), Compare and Search are not
/// branches: their tabs push full-screen routes above the shell, so the
/// camera only runs while the scanner is on screen. A branch that is not in
/// the bar (opened from "You & more") shows the bar with "You & more"
/// selected. Android back on any other tab goes to Home first; only Home
/// leaves the app.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  /// Bar position of the Scan action (the same in every mode).
  static const scanIndex = 1;

  void _onSelected(BuildContext context, String key) {
    final branch = kShellBranches.indexOf(key);
    if (branch < 0) {
      openDestination(context, key);
      return;
    }
    // Re-selecting the current tab returns it to its first page.
    shell.goBranch(branch, initialLocation: branch == shell.currentIndex);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final c = SnColors.of(context);
    final tabs = layoutFor(ref.watch(activeModeProvider)).tabs;
    final current = kShellBranches[shell.currentIndex];
    final inBar = tabs.indexOf(current);
    // Opened from "You & more" (the last tab): keep that tab lit.
    final selected = inBar >= 0 ? inBar : tabs.indexOf('profile');
    // Large text: only the selected tab keeps its label, so none wrap.
    final largeText = MediaQuery.textScalerOf(context).scale(1) > 1.3;
    final onHome = current == 'home';
    return PopScope(
      canPop: onHome,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && !onHome) shell.goBranch(kShellBranches.indexOf('home'));
      },
      child: Scaffold(
        body: shell,
        bottomNavigationBar: Semantics(
          label: l10n.navLabel,
          container: true,
          child: NavigationBar(
            selectedIndex: selected < 0 ? 0 : selected,
            labelBehavior: largeText
                ? NavigationDestinationLabelBehavior.onlyShowSelected
                : NavigationDestinationLabelBehavior.alwaysShow,
            onDestinationSelected: (i) => _onSelected(context, tabs[i]),
            destinations: [
              for (final key in tabs)
                if (key == 'scan')
                  NavigationDestination(
                    // The scan action stands out in the brand colour.
                    icon: Container(
                      padding: const EdgeInsets.all(SnTokens.space2),
                      decoration: BoxDecoration(
                        color: c.brand,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        destinationIcon(key),
                        color: c.textInverse,
                        size: SnTokens.fontSizeLg,
                      ),
                    ),
                    label: destinationLabel(l10n, key),
                  )
                else
                  NavigationDestination(
                    icon: Icon(destinationIcon(key)),
                    selectedIcon: Icon(destinationIcon(key, selected: true)),
                    label: destinationLabel(l10n, key),
                  ),
            ],
          ),
        ),
      ),
    );
  }
}
