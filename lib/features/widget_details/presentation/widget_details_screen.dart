import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/extensions/catalog_l10n.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/extensions/label_extensions.dart';
import '../../../core/layout/breakpoints.dart';
import '../../../models/widget_definition.dart';
import '../../../models/widget_size.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/state_views.dart';
import '../../../widgets/common/widget_badge.dart';
import '../../../widgets/glass/glass_button.dart';
import '../../../widgets/glass/glass_card.dart';
import '../../../widgets/glass/glass_chip.dart';
import '../../../widgets/preview/preview_wallpaper.dart';
import '../../../widgets/preview/widget_preview.dart';
import '../../favorites/application/favorites_controller.dart';
import '../../gallery/application/catalog_providers.dart';
import '../../gallery/application/preview_config_provider.dart';
import '../../home/application/recents_controller.dart';
import '../../installed_widgets/application/native_widgets_controller.dart';
import '../../premium/application/premium_controller.dart';
import 'install_steps.dart';

class WidgetDetailsScreen extends ConsumerStatefulWidget {
  const WidgetDetailsScreen({super.key, required this.widgetId});

  final String widgetId;

  @override
  ConsumerState<WidgetDetailsScreen> createState() =>
      _WidgetDetailsScreenState();
}

class _WidgetDetailsScreenState extends ConsumerState<WidgetDetailsScreen> {
  WidgetSize? _size;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      if (ref.read(widgetDefinitionProvider(widget.widgetId)) != null) {
        ref.read(recentsProvider.notifier).recordView(widget.widgetId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final definition = ref.watch(widgetDefinitionProvider(widget.widgetId));
    if (definition == null) {
      return GlassScaffold(
        appBar: AppBar(),
        body: EmptyView(
          icon: Icons.widgets_outlined,
          title: l10n.notFoundTitle,
          message: l10n.notFoundBody,
          actionLabel: l10n.goHome,
          onAction: () => context.go(Routes.home),
        ),
      );
    }
    final isFavorite = ref.watch(isFavoriteProvider(definition.id));
    final size = _size ?? definition.defaultSize;

    return GlassScaffold(
      appBar: AppBar(
        title: Text(definition.localizedName(context.l10n)),
        actions: [
          IconButton(
            tooltip: isFavorite ? l10n.removeFavorite : l10n.addFavorite,
            isSelected: isFavorite,
            icon: const Icon(Icons.favorite_border_rounded),
            selectedIcon: const Icon(Icons.favorite_rounded),
            onPressed: () =>
                ref.read(favoritesProvider.notifier).toggle(definition.id),
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final wide =
              Breakpoints.of(constraints.maxWidth) == WindowClass.expanded;
          final padding = Breakpoints.pagePadding(constraints.maxWidth);
          final preview = _PreviewPanel(definition: definition, size: size);
          final info = _InfoPanel(
            definition: definition,
            size: size,
            onSize: (value) => setState(() => _size = value),
          );
          if (wide) {
            return ContentWidth(
              child: Padding(
                padding: EdgeInsets.all(padding),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(child: preview),
                    SizedBox(width: padding),
                    Expanded(child: SingleChildScrollView(child: info)),
                  ],
                ),
              ),
            );
          }
          return ListView(
            padding: EdgeInsets.fromLTRB(padding, 8, padding, 32),
            children: [
              SizedBox(
                height: (constraints.maxHeight * 0.42).clamp(240, 420),
                child: preview,
              ),
              const SizedBox(height: 20),
              info,
            ],
          );
        },
      ),
    );
  }
}

class _PreviewPanel extends ConsumerWidget {
  const _PreviewPanel({required this.definition, required this.size});

  final WidgetDefinition definition;
  final WidgetSize size;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(previewConfigProvider(definition.id));
    return PreviewWallpaper(
      borderRadius: BorderRadius.circular(32),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Center(
          child: config == null
              ? const SizedBox.shrink()
              : WidgetPreview(
                  config: config.copyWith(size: size),
                  quality: PreviewQuality.full,
                  semanticLabel: context.l10n.previewOf(
                    definition.localizedName(context.l10n),
                  ),
                ),
        ),
      ),
    );
  }
}

class _InfoPanel extends ConsumerWidget {
  const _InfoPanel({
    required this.definition,
    required this.size,
    required this.onSize,
  });

  final WidgetDefinition definition;
  final WidgetSize size;
  final ValueChanged<WidgetSize> onSize;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final isPremium = ref.watch(isPremiumProvider);
    final locked = definition.isPremium && !isPremium;
    final requirement = l10n.requirement(
      definition.requirement,
      Theme.of(context).platform,
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Wraps instead of overflowing at large text sizes.
        Wrap(
          spacing: 10,
          runSpacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              l10n.category(definition.category),
              style: textTheme.labelLarge,
            ),
            WidgetBadge(
              kind: !definition.isPremium
                  ? BadgeKind.free
                  : locked
                  ? BadgeKind.locked
                  : BadgeKind.premium,
            ),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          definition.localizedDescription(context.l10n),
          style: textTheme.bodyLarge,
        ),
        if (definition.supportedSizes.length > 1) ...[
          const SizedBox(height: 20),
          Text(l10n.sizeLabel, style: textTheme.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final option in definition.supportedSizes)
                GlassChip(
                  label: l10n.size(option),
                  selected: option == size,
                  onSelected: () => onSize(option),
                ),
            ],
          ),
        ],
        if (requirement != null) ...[
          const SizedBox(height: 20),
          GlassCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.shield_outlined, size: 20),
                const SizedBox(width: 12),
                Expanded(child: Text(requirement, style: textTheme.bodyMedium)),
              ],
            ),
          ),
        ],
        const SizedBox(height: 24),
        GlassButton(
          label: l10n.customize,
          icon: Icons.tune_rounded,
          expand: true,
          onPressed: () =>
              context.push(Routes.editWidget(definition.id, size: size)),
        ),
        if (locked) ...[
          const SizedBox(height: 10),
          GlassButton(
            label: l10n.unlockWithPremium,
            icon: Icons.auto_awesome_rounded,
            variant: GlassButtonVariant.glass,
            expand: true,
            onPressed: () => context.push(Routes.premium),
          ),
        ],
        const SizedBox(height: 28),
        InstallSteps(
          available: ref.watch(homeScreenSupportProvider(definition.type)),
        ),
      ],
    );
  }
}
