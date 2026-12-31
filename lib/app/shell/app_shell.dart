import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/app_update/app_update_prompt.dart';
import '../../l10n/generated/app_localizations.dart';
import 'floating_nav_bar.dart';

/// Hosts the main sections and the floating navigation bar.
class AppShell extends StatelessWidget {
  const AppShell({required this.navigationShell, super.key});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    return Scaffold(
      // Content scrolls behind the bar; its height is part of the bottom
      // padding that MediaQuery reports to the pages.
      extendBody: true,
      body: AppUpdatePrompt(child: navigationShell),
      bottomNavigationBar: FloatingNavBar(
        selectedIndex: navigationShell.currentIndex,
        onSelected: (index) => navigationShell.goBranch(
          index,
          // Tapping the current tab again returns to its first screen.
          initialLocation: index == navigationShell.currentIndex,
        ),
        // The order must match the branches in app_router.dart.
        items: [
          (icon: Icons.blur_circular, label: l10n.navDhikr),
          (icon: Icons.menu_book_outlined, label: l10n.navQuran),
          (icon: Icons.bar_chart_rounded, label: l10n.navAnalytics),
        ],
      ),
    );
  }
}
