import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/extensions/catalog_l10n.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/extensions/label_extensions.dart';
import '../../features/favorites/application/favorites_controller.dart';
import '../../features/gallery/application/preview_config_provider.dart';
import '../../models/widget_definition.dart';
import '../glass/glass_card.dart';
import '../preview/preview_wallpaper.dart';
import '../preview/widget_preview.dart';
import 'widget_badge.dart';

/// Catalog card: live preview on a wallpaper, name, category and badge.
class WidgetPreviewCard extends ConsumerWidget {
  const WidgetPreviewCard({
    super.key,
    required this.definition,
    required this.onTap,
  });

  final WidgetDefinition definition;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final config = ref.watch(previewConfigProvider(definition.id));
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final category = l10n.category(definition.category);

    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.all(10),
      semanticLabel: [
        definition.localizedName(context.l10n),
        category,
        if (definition.isPremium) l10n.badgePremium,
      ].join(', '),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: PreviewWallpaper(
                    borderRadius: BorderRadius.circular(18),
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Center(
                        child: config == null
                            ? const SizedBox.shrink()
                            : ExcludeSemantics(
                                child: WidgetPreview(config: config),
                              ),
                      ),
                    ),
                  ),
                ),
                PositionedDirectional(
                  top: 0,
                  end: 0,
                  child: _FavoriteButton(id: definition.id),
                ),
              ],
            ),
          ),
          const SizedBox(height: 10),
          // Already part of the card's label; read once, not twice.
          ExcludeSemantics(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          definition.localizedName(context.l10n),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall,
                        ),
                        Text(
                          category,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  if (definition.isPremium)
                    const WidgetBadge(kind: BadgeKind.premium, compact: true),
                ],
              ),
            ),
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _FavoriteButton extends ConsumerWidget {
  const _FavoriteButton({required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final favorite = ref.watch(isFavoriteProvider(id));
    return IconButton(
      tooltip: favorite ? l10n.removeFavorite : l10n.addFavorite,
      isSelected: favorite,
      iconSize: 20,
      color: Colors.white,
      icon: const Icon(Icons.favorite_border_rounded),
      selectedIcon: Icon(
        Icons.favorite_rounded,
        color: Theme.of(context).colorScheme.primary,
      ),
      onPressed: () => ref.read(favoritesProvider.notifier).toggle(id),
    );
  }
}
