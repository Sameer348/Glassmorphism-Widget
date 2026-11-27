import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/constants/app_icons.dart';
import '../core/extensions/context_extensions.dart';
import '../core/layout/breakpoints.dart';
import '../widgets/common/app_background.dart';
import '../widgets/glass/glass_container.dart';
import '../widgets/glass/glass_navigation_bar.dart';

/// Tab shell: floating glass bar on phones, navigation rail on wide screens.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  void _select(int index) =>
      shell.goBranch(index, initialLocation: index == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final destinations = [
      GlassNavDestination(
        icon: AppIcons.home,
        selectedIcon: AppIcons.homeSelected,
        label: l10n.navHome,
      ),
      GlassNavDestination(
        icon: AppIcons.explore,
        selectedIcon: AppIcons.exploreSelected,
        label: l10n.navExplore,
      ),
      GlassNavDestination(
        icon: AppIcons.favorites,
        selectedIcon: AppIcons.favoritesSelected,
        label: l10n.navFavorites,
      ),
      GlassNavDestination(
        icon: AppIcons.installed,
        selectedIcon: AppIcons.installedSelected,
        label: l10n.navInstalled,
      ),
      GlassNavDestination(
        icon: AppIcons.settings,
        selectedIcon: AppIcons.settingsSelected,
        label: l10n.navSettings,
      ),
    ];

    final wide = Breakpoints.ofContext(context) == WindowClass.expanded;
    if (wide) {
      return AppBackground(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Row(
            children: [
              SafeArea(
                // The rail sits at the start edge; the content area handles
                // the other one.
                right: Directionality.of(context) == TextDirection.rtl,
                left: Directionality.of(context) == TextDirection.ltr,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: GlassContainer(
                    blur: true,
                    child: NavigationRail(
                      backgroundColor: Colors.transparent,
                      selectedIndex: shell.currentIndex,
                      onDestinationSelected: _select,
                      labelType: NavigationRailLabelType.all,
                      groupAlignment: 0,
                      destinations: [
                        for (final d in destinations)
                          NavigationRailDestination(
                            icon: Icon(d.icon),
                            selectedIcon: Icon(d.selectedIcon),
                            label: Text(d.label),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              Expanded(child: shell),
            ],
          ),
        ),
      );
    }

    return AppBackground(
      child: Scaffold(
        backgroundColor: Colors.transparent,
        extendBody: true,
        body: shell,
        bottomNavigationBar: GlassNavigationBar(
          destinations: destinations,
          selectedIndex: shell.currentIndex,
          onSelected: _select,
        ),
      ),
    );
  }
}
