import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/extensions/catalog_l10n.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/extensions/label_extensions.dart';
import '../../../l10n/app_localizations.dart';
import '../../../models/widget_style.dart';
import '../../../repositories/theme_repository.dart';
import '../../../widgets/common/confirm_dialog.dart';
import '../../../widgets/common/widget_badge.dart';
import '../../../widgets/glass/glass_button.dart';
import '../../../widgets/glass/glass_chip.dart';
import '../../../widgets/glass/glass_slider.dart';
import '../../premium/application/premium_controller.dart';
import '../application/widget_editor_controller.dart';
import 'editor_controls.dart';
import 'options_editor.dart';

enum EditorSection {
  appearance,
  colors,
  glass,
  typography,
  layout,
  data,
  advanced,
}

extension EditorSectionLabel on EditorSection {
  String label(AppLocalizations l10n) => switch (this) {
    EditorSection.appearance => l10n.editorAppearance,
    EditorSection.colors => l10n.editorColors,
    EditorSection.glass => l10n.editorGlass,
    EditorSection.typography => l10n.editorTypography,
    EditorSection.layout => l10n.editorLayout,
    EditorSection.data => l10n.editorData,
    EditorSection.advanced => l10n.editorAdvanced,
  };
}

/// Sections shown for a widget, based on its capabilities.
List<EditorSection> sectionsFor(WidgetEditorState state) => [
  for (final section in EditorSection.values)
    if (section != EditorSection.typography ||
        state.definition.capabilities.supportsFont)
      section,
];

String _percent(double value) => '${(value * 100).round()}%';

/// Controls for one [EditorSection].
class EditorSectionPanel extends ConsumerWidget {
  const EditorSectionPanel({
    super.key,
    required this.session,
    required this.section,
  });

  final EditorSession session;
  final EditorSection section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(widgetEditorProvider(session));
    final controller = ref.read(widgetEditorProvider(session).notifier);
    return switch (section) {
      EditorSection.appearance => _AppearanceSection(state, controller),
      EditorSection.colors => _ColorsSection(state, controller),
      EditorSection.glass => _GlassSection(state, controller),
      EditorSection.typography => _TypographySection(state, controller),
      EditorSection.layout => _LayoutSection(state, controller),
      EditorSection.data => OptionsEditor(
        options: state.config.options,
        onChanged: controller.setOptions,
      ),
      EditorSection.advanced => _AdvancedSection(state, controller),
    };
  }
}

class _AppearanceSection extends ConsumerWidget {
  const _AppearanceSection(this.state, this.controller);

  final WidgetEditorState state;
  final WidgetEditorController controller;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final presets = ref.watch(themeRepositoryProvider).getPresets();
    final isPremium = ref.watch(isPremiumProvider);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (state.definition.supportedSizes.length > 1)
          ChoiceChips(
            label: l10n.sizeLabel,
            values: state.definition.supportedSizes,
            selected: state.config.size,
            labelOf: l10n.size,
            onSelected: controller.setSize,
          ),
        EditorGroup(
          title: l10n.glassStyles,
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final preset in presets)
                GlassChip(
                  label: preset.localizedName(context.l10n),
                  icon: preset.isPremium && !isPremium
                      ? Icons.lock_rounded
                      : null,
                  selected: state.config.glass == preset.style,
                  onSelected: () => preset.isPremium && !isPremium
                      ? context.push(Routes.premium)
                      : controller.applyGlassPreset(preset.style),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ColorsSection extends StatelessWidget {
  const _ColorsSection(this.state, this.controller);

  final WidgetEditorState state;
  final WidgetEditorController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colors = state.config.colors;
    final glass = state.config.glass;
    final caps = state.definition.capabilities;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ColorSwatchPicker(
          label: l10n.colorText,
          value: colors.text,
          onChanged: (c) => controller.updateColors((x) => x.copyWith(text: c)),
        ),
        ColorSwatchPicker(
          label: l10n.colorSecondaryText,
          value: colors.secondaryText,
          onChanged: (c) => controller.updateColors(
            (x) => x.copyWith(secondaryText: c.withValues(alpha: 0.7)),
          ),
        ),
        if (caps.supportsAccent)
          ColorSwatchPicker(
            label: l10n.colorAccent,
            value: colors.accent,
            onChanged: (c) =>
                controller.updateColors((x) => x.copyWith(accent: c)),
          ),
        if (caps.supportsTint)
          ColorSwatchPicker(
            label: l10n.colorTint,
            value: glass.tint,
            onChanged: (c) =>
                controller.updateGlass((x) => x.copyWith(tint: c)),
          ),
        if (caps.supportsGradient) ...[
          ToggleRow(
            label: l10n.gradient,
            value: glass.gradientEnabled,
            onChanged: (v) =>
                controller.updateGlass((x) => x.copyWith(gradientEnabled: v)),
          ),
          if (glass.gradientEnabled)
            ColorSwatchPicker(
              label: l10n.colorGradient,
              value: glass.gradientColor,
              onChanged: (c) =>
                  controller.updateGlass((x) => x.copyWith(gradientColor: c)),
            ),
        ],
      ],
    );
  }
}

class _GlassSection extends StatelessWidget {
  const _GlassSection(this.state, this.controller);

  final WidgetEditorState state;
  final WidgetEditorController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final glass = state.config.glass;
    final caps = state.definition.capabilities;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassSlider(
          label: l10n.glassOpacity,
          value: glass.opacity,
          min: 0,
          max: 0.8,
          valueFormatter: _percent,
          onChanged: (v) =>
              controller.updateGlass((x) => x.copyWith(opacity: v)),
        ),
        if (caps.supportsBlur)
          GlassSlider(
            label: l10n.glassBlur,
            value: glass.blur,
            min: 0,
            max: 40,
            divisions: 40,
            onChanged: (v) =>
                controller.updateGlass((x) => x.copyWith(blur: v)),
          ),
        GlassSlider(
          label: l10n.glassCornerRadius,
          value: glass.cornerRadius,
          min: 0,
          max: 44,
          divisions: 44,
          onChanged: (v) =>
              controller.updateGlass((x) => x.copyWith(cornerRadius: v)),
        ),
        if (caps.supportsBorder) ...[
          ToggleRow(
            label: l10n.glassBorder,
            value: glass.borderEnabled,
            onChanged: (v) =>
                controller.updateGlass((x) => x.copyWith(borderEnabled: v)),
          ),
          if (glass.borderEnabled) ...[
            GlassSlider(
              label: l10n.glassBorderOpacity,
              value: glass.borderOpacity,
              min: 0,
              max: 1,
              valueFormatter: _percent,
              onChanged: (v) =>
                  controller.updateGlass((x) => x.copyWith(borderOpacity: v)),
            ),
            GlassSlider(
              label: l10n.glassBorderWidth,
              value: glass.borderWidth,
              min: 0.5,
              max: 4,
              divisions: 7,
              valueFormatter: (v) => v.toStringAsFixed(1),
              onChanged: (v) =>
                  controller.updateGlass((x) => x.copyWith(borderWidth: v)),
            ),
          ],
        ],
        if (caps.supportsShadow) ...[
          ToggleRow(
            label: l10n.glassShadow,
            value: glass.shadowEnabled,
            onChanged: (v) =>
                controller.updateGlass((x) => x.copyWith(shadowEnabled: v)),
          ),
          if (glass.shadowEnabled)
            GlassSlider(
              label: l10n.glassShadowOpacity,
              value: glass.shadowOpacity,
              min: 0,
              max: 0.6,
              valueFormatter: _percent,
              onChanged: (v) =>
                  controller.updateGlass((x) => x.copyWith(shadowOpacity: v)),
            ),
        ],
      ],
    );
  }
}

class _TypographySection extends StatelessWidget {
  const _TypographySection(this.state, this.controller);

  final WidgetEditorState state;
  final WidgetEditorController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final typography = state.config.typography;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ChoiceChips(
          label: l10n.fontLabel,
          values: WidgetFont.values,
          selected: typography.font,
          labelOf: (f) => switch (f) {
            WidgetFont.system => l10n.fontSystem,
            WidgetFont.serif => l10n.fontSerif,
            WidgetFont.mono => l10n.fontMono,
          },
          onSelected: (f) =>
              controller.updateTypography((x) => x.copyWith(font: f)),
        ),
        ChoiceChips(
          label: l10n.fontWeightLabel,
          values: WidgetFontWeight.values,
          selected: typography.weight,
          labelOf: (w) => switch (w) {
            WidgetFontWeight.light => l10n.weightLight,
            WidgetFontWeight.regular => l10n.weightRegular,
            WidgetFontWeight.medium => l10n.weightMedium,
            WidgetFontWeight.bold => l10n.weightBold,
          },
          onSelected: (w) =>
              controller.updateTypography((x) => x.copyWith(weight: w)),
        ),
        GlassSlider(
          label: l10n.fontSizeLabel,
          value: typography.scale,
          min: 0.8,
          max: 1.4,
          divisions: 12,
          valueFormatter: _percent,
          onChanged: (v) =>
              controller.updateTypography((x) => x.copyWith(scale: v)),
        ),
      ],
    );
  }
}

class _LayoutSection extends StatelessWidget {
  const _LayoutSection(this.state, this.controller);

  final WidgetEditorState state;
  final WidgetEditorController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final layout = state.config.layout;
    final caps = state.definition.capabilities;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (caps.supportsAlignment)
          ChoiceChips(
            label: l10n.alignmentLabel,
            values: WidgetAlignment.values,
            selected: layout.alignment,
            labelOf: (a) => switch (a) {
              WidgetAlignment.start => l10n.alignStart,
              WidgetAlignment.center => l10n.alignCenter,
              WidgetAlignment.end => l10n.alignEnd,
            },
            onSelected: (a) =>
                controller.updateLayout((x) => x.copyWith(alignment: a)),
          ),
        ChoiceChips(
          label: l10n.densityLabel,
          values: LayoutStyle.values,
          selected: layout.style,
          labelOf: (s) => switch (s) {
            LayoutStyle.compact => l10n.densityCompact,
            LayoutStyle.standard => l10n.densityStandard,
            LayoutStyle.detailed => l10n.densityDetailed,
          },
          onSelected: (s) =>
              controller.updateLayout((x) => x.copyWith(style: s)),
        ),
        if (caps.supportsIconStyle)
          ChoiceChips(
            label: l10n.iconStyleLabel,
            values: WidgetIconStyle.values,
            selected: layout.iconStyle,
            labelOf: (s) => switch (s) {
              WidgetIconStyle.outlined => l10n.iconOutlined,
              WidgetIconStyle.filled => l10n.iconFilled,
              WidgetIconStyle.hidden => l10n.iconHidden,
            },
            onSelected: (s) =>
                controller.updateLayout((x) => x.copyWith(iconStyle: s)),
          ),
        GlassSlider(
          label: l10n.paddingLabel,
          value: layout.padding,
          min: 8,
          max: 28,
          divisions: 10,
          onChanged: (v) =>
              controller.updateLayout((x) => x.copyWith(padding: v)),
        ),
      ],
    );
  }
}

class _AdvancedSection extends StatelessWidget {
  const _AdvancedSection(this.state, this.controller);

  final WidgetEditorState state;
  final WidgetEditorController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DebouncedTextField(
          label: l10n.designName,
          initialValue: state.config.name,
          maxLength: 40,
          onChanged: controller.setName,
        ),
        GlassButton(
          label: l10n.resetToDefaults,
          icon: Icons.restart_alt_rounded,
          variant: GlassButtonVariant.glass,
          onPressed: () async {
            final confirmed = await confirmDialog(
              context,
              title: l10n.resetToDefaults,
              message: l10n.resetToDefaultsBody,
              confirmLabel: l10n.reset,
            );
            if (confirmed) controller.resetToDefaults();
          },
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            Text(
              l10n.category(state.definition.category),
              style: textTheme.bodySmall,
            ),
            const SizedBox(width: 8),
            if (state.definition.isPremium)
              const WidgetBadge(kind: BadgeKind.premium),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          l10n.schemaInfo(state.config.schemaVersion),
          style: textTheme.bodySmall,
        ),
      ],
    );
  }
}
