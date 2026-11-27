import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/state_views.dart';
import '../../gallery/presentation/widget_grid.dart';
import '../application/favorites_controller.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final favorites = ref.watch(favoriteWidgetsProvider);
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = Breakpoints.pagePadding(constraints.maxWidth);
        return ContentWidth(
          child: CustomScrollView(
            slivers: [
              SliverSafeArea(
                bottom: false,
                sliver: SliverPadding(
                  padding: EdgeInsets.fromLTRB(padding, 16, padding, 16),
                  sliver: SliverToBoxAdapter(
                    child: Semantics(
                      header: true,
                      child: Text(
                        l10n.navFavorites,
                        style: Theme.of(context).textTheme.headlineLarge,
                      ),
                    ),
                  ),
                ),
              ),
              if (favorites.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyView(
                    icon: Icons.favorite_border_rounded,
                    title: l10n.favoritesEmptyTitle,
                    message: l10n.favoritesEmptyBody,
                    actionLabel: l10n.browseWidgets,
                    onAction: () => context.go(Routes.explore),
                  ),
                )
              else
                WidgetSliverGrid(
                  widgets: favorites,
                  horizontalPadding: padding,
                  onTap: (widget) => context.push(Routes.widget(widget.id)),
                ),
            ],
          ),
        );
      },
    );
  }
}
