import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../app/routes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/extensions/label_extensions.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../models/widget_config.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/confirm_dialog.dart';
import '../../../widgets/common/state_views.dart';
import '../../../widgets/glass/glass_card.dart';
import '../../../widgets/preview/preview_wallpaper.dart';
import '../../../widgets/preview/widget_preview.dart';
import '../application/native_widgets_controller.dart';
import '../application/saved_configs_controller.dart';
import 'add_to_home_screen.dart';
import 'placed_widgets_section.dart';

/// Saved widget designs. Once native widgets ship (Phase 7/8) this also
/// shows which designs are placed on the Home Screen.
class InstalledScreen extends ConsumerStatefulWidget {
  const InstalledScreen({super.key});

  @override
  ConsumerState<InstalledScreen> createState() => _InstalledScreenState();
}

class _InstalledScreenState extends ConsumerState<InstalledScreen> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    // Widgets can be added or removed in the launcher while we're away.
    _lifecycle = AppLifecycleListener(
      onResume: () => ref.invalidate(placedWidgetsProvider),
    );
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final saved = ref.watch(savedConfigsProvider);
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = Breakpoints.pagePadding(constraints.maxWidth);
        final header = SliverSafeArea(
          bottom: false,
          sliver: SliverPadding(
            padding: EdgeInsets.fromLTRB(padding, 16, padding, 8),
            sliver: SliverToBoxAdapter(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Semantics(
                    header: true,
                    child: Text(
                      l10n.navInstalled,
                      style: Theme.of(context).textTheme.headlineLarge,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    l10n.installedSubtitle,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        );
        final placedCount = ref.watch(placedWidgetsProvider).value?.length ?? 0;
        final body = switch (saved) {
          AsyncData(:final value)
              when value.configs.isEmpty && placedCount == 0 =>
            SliverFillRemaining(
              hasScrollBody: false,
              child: EmptyView(
                icon: Icons.widgets_outlined,
                title: l10n.installedEmptyTitle,
                message: l10n.installedEmptyBody,
                actionLabel: l10n.browseWidgets,
                onAction: () => context.go(Routes.explore),
              ),
            ),
          AsyncData(:final value) => SliverPadding(
            padding: EdgeInsets.fromLTRB(
              padding,
              8,
              padding,
              MediaQuery.paddingOf(context).bottom + 24,
            ),
            sliver: SliverList.list(
              children: [
                const PlacedWidgetsSection(),
                if (value.unreadableCount > 0)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: GlassCard(
                      child: Text(
                        l10n.unreadableDesigns(value.unreadableCount),
                      ),
                    ),
                  ),
                if (value.configs.isEmpty)
                  Text(
                    l10n.installedEmptyBody,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                for (final config in value.configs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _SavedDesignTile(config: config),
                  ),
              ],
            ),
          ),
          AsyncError(:final error) => SliverFillRemaining(
            hasScrollBody: false,
            child: ErrorView(
              error: error,
              onRetry: () => ref.invalidate(savedConfigsProvider),
            ),
          ),
          _ => const SliverFillRemaining(
            hasScrollBody: false,
            child: LoadingView(),
          ),
        };
        return ContentWidth(
          maxWidth: 760,
          child: CustomScrollView(slivers: [header, body]),
        );
      },
    );
  }
}

class _SavedDesignTile extends ConsumerWidget {
  const _SavedDesignTile({required this.config});

  final WidgetConfig config;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final placed = ref.watch(placementCountsProvider)[config.id] ?? 0;
    final supported = ref.watch(homeScreenSupportProvider(config.type));
    final edited = DateFormat.yMMMd(context.localeTag)
        .add_jm()
        .format(config.updatedAt.toLocal());
    void edit() =>
        context.push(Routes.editWidget(config.widgetId, configId: config.id));
    return GlassCard(
      onTap: edit,
      // Everything the card shows, read once; the visible text and preview
      // below are excluded so they aren't read again.
      semanticLabel: [
        config.name,
        l10n.size(config.size),
        l10n.lastEdited(edited),
        if (placed > 0) l10n.onHomeScreen(placed),
      ].join(', '),
      padding: const EdgeInsets.all(12),
      child: Row(
        children: [
          Expanded(
            child: ExcludeSemantics(
              child: Row(
                children: [
                  SizedBox(
                    width: 112,
                    height: 92,
                    child: PreviewWallpaper(
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(10),
                        child: Center(child: WidgetPreview(config: config)),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          config.name,
                          style: textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          l10n.size(config.size),
                          style: textTheme.bodySmall,
                        ),
                        Text(
                          l10n.lastEdited(edited),
                          style: textTheme.bodySmall,
                        ),
                        if (placed > 0)
                          Text(
                            l10n.onHomeScreen(placed),
                            style: textTheme.labelMedium?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          if (supported)
            IconButton(
              tooltip: l10n.addToHomeScreen,
              icon: const Icon(Icons.add_to_home_screen_rounded),
              onPressed: () => addToHomeScreen(context, ref, config),
            ),
          IconButton(
            tooltip: l10n.deleteDesign,
            icon: const Icon(Icons.delete_outline_rounded),
            onPressed: () async {
              final confirmed = await confirmDialog(
                context,
                title: l10n.deleteDesign,
                message: placed > 0
                    ? l10n.deleteDesignPlacedBody(config.name)
                    : l10n.deleteDesignBody(config.name),
                confirmLabel: l10n.delete,
                destructive: true,
              );
              if (confirmed) {
                await ref.read(savedConfigsProvider.notifier).delete(config.id);
              }
            },
          ),
        ],
      ),
    );
  }
}
