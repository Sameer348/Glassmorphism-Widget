import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../core/extensions/context_extensions.dart';
import '../features/favorites/presentation/favorites_screen.dart';
import '../features/gallery/presentation/explore_screen.dart';
import '../features/home/presentation/home_screen.dart';
import '../features/installed_widgets/presentation/installed_screen.dart';
import '../features/onboarding/application/onboarding_controller.dart';
import '../features/onboarding/presentation/onboarding_screen.dart';
import '../features/premium/presentation/premium_screen.dart';
import '../features/settings/presentation/about_screen.dart';
import '../features/settings/presentation/diagnostics_screen.dart';
import '../features/settings/presentation/privacy_screen.dart';
import '../features/settings/presentation/settings_screen.dart';
import '../features/themes/presentation/themes_screen.dart';
import '../features/widget_details/presentation/widget_details_screen.dart';
import '../features/widget_editor/presentation/widget_editor_screen.dart';
import '../models/widget_category.dart';
import '../models/widget_size.dart';
import '../widgets/common/app_background.dart';
import '../widgets/common/state_views.dart';
import 'app_shell.dart';
import 'routes.dart';

T? _enumByName<T extends Enum>(List<T> values, String? name) {
  for (final value in values) {
    if (value.name == name) return value;
  }
  return null;
}

final routerProvider = Provider<GoRouter>((ref) {
  final router = GoRouter(
    initialLocation: Routes.home,
    redirect: (context, state) {
      final onboarded = ref.read(onboardingCompletedProvider);
      final location = state.matchedLocation;
      if (!onboarded && location != Routes.onboarding) return Routes.onboarding;
      if (location == '/') return Routes.home;
      return null;
    },
    errorBuilder: (context, state) => GlassScaffold(
      appBar: AppBar(),
      body: EmptyView(
        icon: Icons.explore_off_outlined,
        title: context.l10n.notFoundTitle,
        message: context.l10n.notFoundBody,
        actionLabel: context.l10n.goHome,
        onAction: () => context.go(Routes.home),
      ),
    ),
    routes: [
      GoRoute(path: '/', redirect: (_, _) => Routes.home),
      GoRoute(
        path: Routes.onboarding,
        builder: (_, _) => const OnboardingScreen(),
      ),
      StatefulShellRoute.indexedStack(
        builder: (_, _, shell) => AppShell(shell: shell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(path: Routes.home, builder: (_, _) => const HomeScreen()),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.explore,
                builder: (_, state) => ExploreScreen(
                  initialCategory: _enumByName(
                    WidgetCategory.values,
                    state.uri.queryParameters['category'],
                  ),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.favorites,
                builder: (_, _) => const FavoritesScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.installed,
                builder: (_, _) => const InstalledScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: Routes.settings,
                builder: (_, _) => const SettingsScreen(),
                routes: [
                  GoRoute(
                    path: 'about',
                    builder: (_, _) => const AboutScreen(),
                  ),
                  GoRoute(
                    path: 'privacy',
                    builder: (_, _) => const PrivacyScreen(),
                  ),
                  GoRoute(
                    path: 'diagnostics',
                    builder: (_, _) => const DiagnosticsScreen(),
                  ),
                  GoRoute(
                    path: 'licenses',
                    builder: (context, _) =>
                        LicensePage(applicationName: context.l10n.appTitle),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/widget/:id',
        builder: (_, state) =>
            WidgetDetailsScreen(widgetId: state.pathParameters['id']!),
        routes: [
          GoRoute(
            path: 'edit',
            builder: (_, state) => WidgetEditorScreen(
              widgetId: state.pathParameters['id']!,
              configId: state.uri.queryParameters['config'],
              initialSize: _enumByName(
                WidgetSize.values,
                state.uri.queryParameters['size'],
              ),
            ),
          ),
        ],
      ),
      GoRoute(path: Routes.themes, builder: (_, _) => const ThemesScreen()),
      GoRoute(path: Routes.premium, builder: (_, _) => const PremiumScreen()),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
