import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/theme_catalog.dart';

/// Read access to glass presets. A future remote or downloadable pack
/// source would plug in here (it must stay optional and privacy-safe).
class ThemeRepository {
  const ThemeRepository();

  List<GlassPreset> getPresets() => ThemeCatalog.presets;

  GlassPreset getPreset(String? id) => ThemeCatalog.byId(id);
}

final themeRepositoryProvider = Provider<ThemeRepository>(
  (ref) => const ThemeRepository(),
);
