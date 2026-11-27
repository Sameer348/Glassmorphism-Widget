import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Small local preferences. Holds no secrets and no personal data: only
/// catalog ids and appearance choices.
class PreferencesRepository {
  PreferencesRepository(this._prefs);

  final SharedPreferences _prefs;

  static const String _onboardingKey = 'onboarding_completed';
  static const String _favoritesKey = 'favorite_widget_ids';
  static const String _recentsKey = 'recent_widget_ids';
  static const String _themeModeKey = 'theme_mode';
  static const String _accentKey = 'accent_palette_id';
  static const String _glassPresetKey = 'default_glass_preset_id';
  static const int maxRecents = 12;

  bool get onboardingCompleted => _prefs.getBool(_onboardingKey) ?? false;
  Future<void> setOnboardingCompleted(bool value) =>
      _prefs.setBool(_onboardingKey, value);

  List<String> get favorites => _prefs.getStringList(_favoritesKey) ?? const [];
  Future<void> setFavorites(List<String> ids) =>
      _prefs.setStringList(_favoritesKey, ids);

  List<String> get recents => _prefs.getStringList(_recentsKey) ?? const [];
  Future<void> setRecents(List<String> ids) =>
      _prefs.setStringList(_recentsKey, ids.take(maxRecents).toList());

  ThemeMode get themeMode => ThemeMode.values.firstWhere(
    (mode) => mode.name == _prefs.getString(_themeModeKey),
    orElse: () => ThemeMode.system,
  );
  Future<void> setThemeMode(ThemeMode mode) =>
      _prefs.setString(_themeModeKey, mode.name);

  String? get accentPaletteId => _prefs.getString(_accentKey);
  Future<void> setAccentPaletteId(String id) =>
      _prefs.setString(_accentKey, id);

  String? get defaultGlassPresetId => _prefs.getString(_glassPresetKey);
  Future<void> setDefaultGlassPresetId(String id) =>
      _prefs.setString(_glassPresetKey, id);

  /// Removes every preference this app wrote.
  Future<void> clearAll() => _prefs.clear();
}

/// Overridden in `main.dart` with an instance backed by loaded prefs.
final preferencesRepositoryProvider = Provider<PreferencesRepository>(
  (ref) =>
      throw UnimplementedError('preferencesRepositoryProvider not overridden'),
);
