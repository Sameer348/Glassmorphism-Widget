import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/category_card.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/common/widget_carousel.dart';
import '../../../widgets/glass/glass_card.dart';
import '../../favorites/application/favorites_controller.dart';
import '../../gallery/application/catalog_providers.dart';
import '../../premium/application/premium_controller.dart';
import '../application/recents_controller.dart';

/// Number of recommended widgets on Home.
const int _recommendedCount = 8;

final _recommendedProvider = Provider((ref) {
  final favorites = ref.watch(favoritesProvider).toSet();
  return ref
      .watch(catalogProvider)
      .where((w) => !w.isFeatured && !favorites.contains(w.id))
      .take(_recommendedCount)
      .toList(growable: false);
});

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final featured = ref.watch(featuredWidgetsProvider);
    final recents = ref.watch(recentWidgetsProvider);
    final favorites = ref.watch(favoriteWidgetsProvider);
    final recommended = ref.watch(_recommendedProvider);
    final isPremium = ref.watch(isPremiumProvider);

    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = Breakpoints.pagePadding(constraints.maxWidth);
        Widget padded(Widget child) => Padding(
          padding: EdgeInsets.symmetric(horizontal: padding),
          child: child,
        );
        return ContentWidth(
          child: CustomScrollView(
            slivers: [
              SliverSafeArea(
                bottom: false,
                sliver: SliverToBoxAdapter(child: padded(const _Header())),
              ),
              SliverList.list(
                children: [
                  padded(
                    SectionHeader(
                      title: l10n.homeFeatured,
                      actionLabel: l10n.seeAll,
                      onAction: () => context.go(Routes.explore),
                    ),
                  ),
                  WidgetCarousel(
                    widgets: featured,
                    height: 250,
                    horizontalPadding: padding,
                  ),
                  if (recents.isNotEmpty) ...[
                    padded(SectionHeader(title: l10n.homeRecent)),
                    WidgetCarousel(
                      widgets: recents,
                      horizontalPadding: padding,
                    ),
                  ],
                  if (favorites.isNotEmpty) ...[
                    padded(
                      SectionHeader(
                        title: l10n.homeFavorites,
                        actionLabel: l10n.seeAll,
                        onAction: () => context.go(Routes.favorites),
                      ),
                    ),
                    WidgetCarousel(
                      widgets: favorites,
                      horizontalPadding: padding,
                    ),
                  ],
                  padded(SectionHeader(title: l10n.homeCategories)),
                  padded(const _CategoryGrid()),
                  padded(SectionHeader(title: l10n.homeRecommended)),
                  WidgetCarousel(
                    widgets: recommended,
                    horizontalPadding: padding,
                  ),
                  if (!isPremium) ...[
                    const SizedBox(height: 28),
                    padded(const _PremiumBanner()),
                  ],
                  SizedBox(height: MediaQuery.paddingOf(context).bottom + 24),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Header extends StatelessWidget {
  const _Header();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final hour = DateTime.now().hour;
    final greeting = hour < 12
        ? l10n.greetingMorning
        : hour < 18
        ? l10n.greetingAfternoon
        : l10n.greetingEvening;
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(greeting, style: textTheme.headlineLarge),
                ),
                const SizedBox(height: 4),
                Text(l10n.homeSubtitle, style: textTheme.bodyMedium),
              ],
            ),
          ),
          IconButton(
            tooltip: l10n.themesTitle,
            icon: const Icon(Icons.palette_outlined),
            onPressed: () => context.push(Routes.themes),
          ),
        ],
      ),
    );
  }
}

class _CategoryGrid extends ConsumerWidget {
  const _CategoryGrid();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categories = ref.watch(availableCategoriesProvider);
    final catalog = ref.watch(catalogProvider);
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = (constraints.maxWidth / 170).floor().clamp(2, 5);
        const spacing = 12.0;
        final width =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;
        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: [
            for (final category in categories)
              SizedBox(
                width: width,
                child: CategoryCard(
                  category: category,
                  count: catalog.where((w) => w.category == category).length,
                  onTap: () => context.go(Routes.exploreCategory(category)),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _PremiumBanner extends StatelessWidget {
  const _PremiumBanner();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      onTap: () => context.push(Routes.premium),
      semanticLabel: l10n.premiumBannerTitle,
      padding: const EdgeInsets.all(20),
      child: Row(
        children: [
          const Icon(AppIcons.premium, color: AppColors.premiumGold, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.premiumBannerTitle, style: textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(l10n.premiumBannerBody, style: textTheme.bodySmall),
              ],
            ),
          ),
          const Icon(Icons.chevron_right_rounded),
        ],
      ),
    );
  }
}
