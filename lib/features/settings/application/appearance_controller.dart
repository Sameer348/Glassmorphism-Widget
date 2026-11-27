import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../data/theme_catalog.dart';
import '../../../repositories/preferences_repository.dart';
import '../../../repositories/theme_repository.dart';

@immutable
class AppearanceSettings {
  const AppearanceSettings({
    required this.themeMode,
    required this.accent,
    required this.defaultGlassPreset,
  });

  final ThemeMode themeMode;
  final AccentPalette accent;
  final GlassPreset defaultGlassPreset;

  AppearanceSettings copyWith({
    ThemeMode? themeMode,
    AccentPalette? accent,
    GlassPreset? defaultGlassPreset,
  }) => AppearanceSettings(
    themeMode: themeMode ?? this.themeMode,
    accent: accent ?? this.accent,
    defaultGlassPreset: defaultGlassPreset ?? this.defaultGlassPreset,
  );
}

class AppearanceController extends Notifier<AppearanceSettings> {
  @override
  AppearanceSettings build() {
    final prefs = ref.watch(preferencesRepositoryProvider);
    return AppearanceSettings(
      themeMode: prefs.themeMode,
      accent: AppColors.paletteById(prefs.accentPaletteId),
      defaultGlassPreset: ref
          .watch(themeRepositoryProvider)
          .getPreset(prefs.defaultGlassPresetId),
    );
  }

  PreferencesRepository get _prefs => ref.read(preferencesRepositoryProvider);

  Future<void> setThemeMode(ThemeMode mode) async {
    state = state.copyWith(themeMode: mode);
    await _prefs.setThemeMode(mode);
  }

  Future<void> setAccent(AccentPalette accent) async {
    state = state.copyWith(accent: accent);
    await _prefs.setAccentPaletteId(accent.id);
  }

  Future<void> setDefaultGlassPreset(GlassPreset preset) async {
    state = state.copyWith(defaultGlassPreset: preset);
    await _prefs.setDefaultGlassPresetId(preset.id);
  }
}

final appearanceProvider =
    NotifierProvider<AppearanceController, AppearanceSettings>(
      AppearanceController.new,
    );
