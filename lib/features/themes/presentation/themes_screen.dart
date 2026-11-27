import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../app/theme/app_colors.dart';
import '../../../core/extensions/catalog_l10n.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../data/theme_catalog.dart';
import '../../../repositories/theme_repository.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/section_header.dart';
import '../../../widgets/common/widget_badge.dart';
import '../../../widgets/glass/glass_card.dart';
import '../../../widgets/preview/preview_wallpaper.dart';
import '../../../widgets/preview/widget_preview.dart';
import '../../gallery/application/preview_config_provider.dart';
import '../../premium/application/premium_controller.dart';
import '../../settings/application/appearance_controller.dart';

/// App appearance and the default glass style for new designs.
class ThemesScreen extends ConsumerWidget {
  const ThemesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final appearance = ref.watch(appearanceProvider);
    final controller = ref.read(appearanceProvider.notifier);
    final presets = ref.watch(themeRepositoryProvider).getPresets();

    return GlassScaffold(
      appBar: AppBar(title: Text(l10n.themesTitle)),
      body: ContentWidth(
        maxWidth: 900,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 32),
          children: [
            SectionHeader(title: l10n.appearanceMode),
            SegmentedButton<ThemeMode>(
              segments: [
                ButtonSegment(
                  value: ThemeMode.system,
                  label: Text(l10n.followSystem),
                ),
                ButtonSegment(
                  value: ThemeMode.light,
                  label: Text(l10n.themeLight),
                ),
                ButtonSegment(
                  value: ThemeMode.dark,
                  label: Text(l10n.themeDark),
                ),
              ],
              selected: {appearance.themeMode},
              onSelectionChanged: (modes) =>
                  controller.setThemeMode(modes.first),
            ),
            SectionHeader(title: l10n.accentColor),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final palette in AppColors.palettes)
                  _AccentDot(
                    palette: palette,
                    selected: palette.id == appearance.accent.id,
                    onTap: () => controller.setAccent(palette),
                  ),
              ],
            ),
            SectionHeader(title: l10n.defaultGlassStyle),
            Text(
              l10n.defaultGlassStyleBody,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            LayoutBuilder(
              builder: (context, constraints) {
                final columns = (constraints.maxWidth / 200).floor().clamp(
                  2,
                  4,
                );
                const spacing = 12.0;
                final width =
                    (constraints.maxWidth - spacing * (columns - 1)) / columns;
                return Wrap(
                  spacing: spacing,
                  runSpacing: spacing,
                  children: [
                    for (final preset in presets)
                      SizedBox(
                        width: width,
                        child: _PresetCard(
                          preset: preset,
                          selected:
                              preset.id == appearance.defaultGlassPreset.id,
                        ),
                      ),
                  ],
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _AccentDot extends StatelessWidget {
  const _AccentDot({
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  final AccentPalette palette;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: context.l10n.accentNamed(palette.id),
      onTap: onTap,
      excludeSemantics: true,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            color: palette.seed,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected
                  ? Theme.of(context).colorScheme.onSurface
                  : Colors.transparent,
              width: 3,
            ),
          ),
          child: selected
              ? const Icon(Icons.check_rounded, color: Colors.white)
              : null,
        ),
      ),
    );
  }
}

class _PresetCard extends ConsumerWidget {
  const _PresetCard({required this.preset, required this.selected});

  final GlassPreset preset;
  final bool selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sample = ref.watch(previewConfigProvider('clock_minimal_digital'));
    final locked = preset.isPremium && !ref.watch(isPremiumProvider);
    return GlassCard(
      selected: selected,
      padding: const EdgeInsets.all(10),
      semanticLabel: preset.localizedName(context.l10n),
      onTap: () => locked
          ? context.push(Routes.premium)
          : ref.read(appearanceProvider.notifier).setDefaultGlassPreset(preset),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AspectRatio(
            aspectRatio: 1.3,
            child: PreviewWallpaper(
              borderRadius: BorderRadius.circular(16),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Center(
                  child: sample == null
                      ? null
                      : WidgetPreview(
                          config: sample.copyWith(glass: preset.style),
                        ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          // Wraps instead of overflowing at large text sizes.
          Wrap(
            spacing: 8,
            runSpacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              Text(
                preset.localizedName(context.l10n),
                style: Theme.of(context).textTheme.titleSmall,
              ),
              if (preset.isPremium)
                WidgetBadge(
                  kind: locked ? BadgeKind.locked : BadgeKind.premium,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
