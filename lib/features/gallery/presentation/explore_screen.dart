import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/extensions/label_extensions.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../core/utils/debouncer.dart';
import '../../../models/widget_category.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/state_views.dart';
import '../../../widgets/glass/glass_chip.dart';
import '../application/catalog_providers.dart';
import '../application/gallery_filter.dart';
import 'widget_grid.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key, this.initialCategory});

  final WidgetCategory? initialCategory;

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  final Debouncer _debouncer = Debouncer();
  late final TextEditingController _search = TextEditingController(
    text: ref.read(galleryFilterProvider).query,
  );

  @override
  void initState() {
    super.initState();
    _applyCategory(widget.initialCategory);
  }

  @override
  void didUpdateWidget(ExploreScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialCategory != widget.initialCategory) {
      _applyCategory(widget.initialCategory);
    }
  }

  void _applyCategory(WidgetCategory? category) {
    if (category == null) return;
    // Defer: providers cannot be modified during build.
    Future.microtask(
      () => ref.read(galleryFilterProvider.notifier).setCategory(category),
    );
  }

  @override
  void dispose() {
    _debouncer.dispose();
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final filter = ref.watch(galleryFilterProvider);
    final widgets = ref.watch(filteredWidgetsProvider);
    final categories = ref.watch(availableCategoriesProvider);
    final notifier = ref.read(galleryFilterProvider.notifier);

    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = Breakpoints.pagePadding(constraints.maxWidth);
        return ContentWidth(
          child: CustomScrollView(
            slivers: [
              SliverSafeArea(
                bottom: false,
                sliver: SliverPadding(
                  padding: EdgeInsets.fromLTRB(padding, 16, padding, 0),
                  sliver: SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            l10n.navExplore,
                            style: Theme.of(context).textTheme.headlineLarge,
                          ),
                        ),
                        const SizedBox(height: 16),
                        TextField(
                          controller: _search,
                          textInputAction: TextInputAction.search,
                          decoration: InputDecoration(
                            hintText: l10n.searchHint,
                            prefixIcon: const Icon(Icons.search_rounded),
                          ),
                          onChanged: (value) =>
                              _debouncer.run(() => notifier.setQuery(value)),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 72,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.fromLTRB(padding, 12, padding, 12),
                    children: [
                      GlassChip(
                        label: l10n.filterAll,
                        selected: filter.category == null,
                        onSelected: () => notifier.setCategory(null),
                      ),
                      for (final category in categories) ...[
                        const SizedBox(width: 8),
                        GlassChip(
                          label: l10n.category(category),
                          icon: AppIcons.category(category),
                          selected: filter.category == category,
                          onSelected: () => notifier.setCategory(category),
                        ),
                      ],
                      const SizedBox(width: 8),
                      GlassChip(
                        label: l10n.filterFreeOnly,
                        selected: filter.freeOnly,
                        onSelected: () =>
                            notifier.setFreeOnly(!filter.freeOnly),
                      ),
                    ],
                  ),
                ),
              ),
              if (widgets.isEmpty)
                SliverFillRemaining(
                  hasScrollBody: false,
                  child: EmptyView(
                    icon: Icons.search_off_rounded,
                    title: l10n.exploreEmptyTitle,
                    message: l10n.exploreEmptyBody,
                  ),
                )
              else
                WidgetSliverGrid(
                  widgets: widgets,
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
