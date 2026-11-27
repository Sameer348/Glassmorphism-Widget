import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_provider.dart';
import '../../../core/errors/app_error.dart';
import '../../../core/extensions/catalog_l10n.dart';
import '../../../core/utils/id_generator.dart';
import '../../../models/widget_config.dart';
import '../../../models/widget_config_factory.dart';
import '../../../models/widget_definition.dart';
import '../../../models/widget_options.dart';
import '../../../models/widget_size.dart';
import '../../../models/widget_style.dart';
import '../../gallery/application/catalog_providers.dart';
import '../../installed_widgets/application/saved_configs_controller.dart';
import '../../settings/application/appearance_controller.dart';

/// Identifies one editing session: a catalog widget, optionally an existing
/// saved design of it.
@immutable
class EditorSession {
  const EditorSession({
    required this.definitionId,
    this.configId,
    this.initialSize,
  });

  final String definitionId;
  final String? configId;

  /// Size for a new design (ignored when editing a saved one).
  final WidgetSize? initialSize;

  @override
  bool operator ==(Object other) =>
      other is EditorSession &&
      other.definitionId == definitionId &&
      other.configId == configId &&
      other.initialSize == initialSize;

  @override
  int get hashCode => Object.hash(definitionId, configId, initialSize);
}

@immutable
class WidgetEditorState {
  const WidgetEditorState({
    required this.definition,
    required this.config,
    required this.baseline,
    required this.isSaved,
  });

  final WidgetDefinition definition;
  final WidgetConfig config;

  /// The design as last saved, or as first created for a new design.
  final WidgetConfig baseline;

  /// Whether this design exists in storage.
  final bool isSaved;

  /// Edits not yet saved (timestamps ignored).
  bool get hasChanges =>
      baseline.copyWith(updatedAt: config.updatedAt) != config;

  bool get canSave => !isSaved || hasChanges;

  WidgetEditorState copyWith({
    WidgetConfig? config,
    WidgetConfig? baseline,
    bool? isSaved,
  }) => WidgetEditorState(
    definition: definition,
    config: config ?? this.config,
    baseline: baseline ?? this.baseline,
    isSaved: isSaved ?? this.isSaved,
  );
}

/// Holds the in-progress design. Edits are pure state updates so the
/// preview responds immediately; nothing is written until [save].
class WidgetEditorController extends Notifier<WidgetEditorState> {
  WidgetEditorController(this.session);

  final EditorSession session;

  @override
  WidgetEditorState build() {
    final definition = ref.read(widgetDefinitionProvider(session.definitionId));
    if (definition == null) {
      throw WidgetError('Unknown widget ${session.definitionId}');
    }
    final configId = session.configId;
    final existing = configId == null
        ? null
        : ref.read(savedConfigsProvider).value?.byId(configId);
    final config = existing ?? _fresh(definition);
    return WidgetEditorState(
      definition: definition,
      config: config,
      baseline: config,
      isSaved: existing != null,
    );
  }

  WidgetConfig _fresh(WidgetDefinition definition) {
    // Widgets with their own signature glass keep it; others start from
    // the user's preferred default style.
    final usesDefaultGlass = definition.glass == const GlassStyle();
    return definition.createConfig(
      id: IdGenerator.newId(),
      now: DateTime.now(),
      size: session.initialSize,
      name: definition.localizedName(ref.read(l10nProvider)),
      glass: usesDefaultGlass
          ? ref.read(appearanceProvider).defaultGlassPreset.style
          : null,
    );
  }

  void _update(WidgetConfig Function(WidgetConfig config) change) =>
      state = state.copyWith(config: change(state.config));

  void setSize(WidgetSize size) {
    if (!state.definition.supportedSizes.contains(size)) return;
    _update((c) => c.copyWith(size: size));
  }

  void setName(String name) {
    final trimmed = name.trim();
    if (trimmed.isEmpty) return;
    _update((c) => c.copyWith(name: trimmed));
  }

  void updateGlass(GlassStyle Function(GlassStyle glass) change) =>
      _update((c) => c.copyWith(glass: change(c.glass)));

  void updateColors(WidgetColors Function(WidgetColors colors) change) =>
      _update((c) => c.copyWith(colors: change(c.colors)));

  void updateTypography(
    WidgetTypography Function(WidgetTypography typography) change,
  ) => _update((c) => c.copyWith(typography: change(c.typography)));

  void updateLayout(WidgetLayout Function(WidgetLayout layout) change) =>
      _update((c) => c.copyWith(layout: change(c.layout)));

  void setOptions(WidgetOptions options) =>
      _update((c) => c.copyWith(options: options));

  void applyGlassPreset(GlassStyle style) =>
      _update((c) => c.copyWith(glass: style));

  /// Restores the catalog defaults, keeping identity and size.
  void resetToDefaults() {
    final defaults = state.definition.createConfig(
      id: state.config.id,
      now: DateTime.now(),
      size: state.config.size,
    );
    state = state.copyWith(config: defaults.copyWith(name: state.config.name));
  }

  Future<WidgetConfig> save() async {
    final saved = state.config.copyWith(updatedAt: DateTime.now());
    await ref.read(savedConfigsProvider.notifier).save(saved);
    state = state.copyWith(config: saved, baseline: saved, isSaved: true);
    return saved;
  }
}

final widgetEditorProvider = NotifierProvider.autoDispose
    .family<WidgetEditorController, WidgetEditorState, EditorSession>(
      WidgetEditorController.new,
    );
