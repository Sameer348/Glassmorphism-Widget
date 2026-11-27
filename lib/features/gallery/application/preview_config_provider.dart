import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_provider.dart';
import '../../../core/extensions/catalog_l10n.dart';
import '../../../models/widget_config.dart';
import '../../../models/widget_config_factory.dart';
import '../../../models/widget_style.dart';
import '../../settings/application/appearance_controller.dart';
import 'catalog_providers.dart';

/// Fixed timestamp for catalog previews (never persisted).
final DateTime _previewEpoch = DateTime.utc(2026);

/// The design a catalog card shows: the widget's defaults with the user's
/// preferred glass style, exactly what the editor will start from.
final previewConfigProvider = Provider.family<WidgetConfig?, String>((ref, id) {
  final definition = ref.watch(widgetDefinitionProvider(id));
  if (definition == null) return null;
  final preset = ref.watch(
    appearanceProvider.select((settings) => settings.defaultGlassPreset),
  );
  return definition.createConfig(
    id: 'preview_$id',
    now: _previewEpoch,
    name: definition.localizedName(ref.watch(l10nProvider)),
    glass: definition.glass == const GlassStyle() ? preset.style : null,
  );
});
