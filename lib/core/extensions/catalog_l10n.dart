// Localized text for catalog data. Catalog definitions keep English
// `name`/`description` as stable fallbacks; the UI shows these instead.
// Regenerate the switch arms when catalog ids change: a test fails if an id
// has no localized name.
import '../../data/theme_catalog.dart';
import '../../l10n/app_localizations.dart';
import '../../models/widget_definition.dart';

extension WidgetDefinitionL10n on WidgetDefinition {
  /// Localized catalog name, or null for an id without a translation key.
  String? localizedNameOrNull(AppLocalizations l10n) => switch (id) {
    'clock_minimal_digital' => l10n.catalogClockMinimalDigitalName,
    'clock_large_digital' => l10n.catalogClockLargeDigitalName,
    'clock_glass_digital' => l10n.catalogClockGlassDigitalName,
    'clock_elegant' => l10n.catalogClockElegantName,
    'clock_analog' => l10n.catalogClockAnalogName,
    'clock_date_time' => l10n.catalogClockDateTimeName,
    'clock_world' => l10n.catalogClockWorldName,
    'weather_current' => l10n.catalogWeatherCurrentName,
    'weather_temperature' => l10n.catalogWeatherTemperatureName,
    'weather_forecast' => l10n.catalogWeatherForecastName,
    'weather_minimal' => l10n.catalogWeatherMinimalName,
    'weather_sun' => l10n.catalogWeatherSunName,
    'calendar_today' => l10n.catalogCalendarTodayName,
    'calendar_month' => l10n.catalogCalendarMonthName,
    'calendar_upcoming' => l10n.catalogCalendarUpcomingName,
    'calendar_date' => l10n.catalogCalendarDateName,
    'battery_percentage' => l10n.catalogBatteryPercentageName,
    'battery_ring' => l10n.catalogBatteryRingName,
    'battery_charging' => l10n.catalogBatteryChargingName,
    'photo_single' => l10n.catalogPhotoSingleName,
    'photo_collage' => l10n.catalogPhotoCollageName,
    'quote_daily' => l10n.catalogQuoteDailyName,
    'quote_minimal' => l10n.catalogQuoteMinimalName,
    'music_now_playing' => l10n.catalogMusicNowPlayingName,
    'music_album_art' => l10n.catalogMusicAlbumArtName,
    'fitness_steps' => l10n.catalogFitnessStepsName,
    'fitness_activity' => l10n.catalogFitnessActivityName,
    'system_storage' => l10n.catalogSystemStorageName,
    'system_device_info' => l10n.catalogSystemDeviceInfoName,
    'system_network' => l10n.catalogSystemNetworkName,
    'system_monitor' => l10n.catalogSystemMonitorName,
    'utility_countdown' => l10n.catalogUtilityCountdownName,
    'utility_compass' => l10n.catalogUtilityCompassName,
    'utility_notes' => l10n.catalogUtilityNotesName,
    'utility_shortcut' => l10n.catalogUtilityShortcutName,
    _ => null,
  };

  String? localizedDescriptionOrNull(AppLocalizations l10n) => switch (id) {
    'clock_minimal_digital' => l10n.catalogClockMinimalDigitalDescription,
    'clock_large_digital' => l10n.catalogClockLargeDigitalDescription,
    'clock_glass_digital' => l10n.catalogClockGlassDigitalDescription,
    'clock_elegant' => l10n.catalogClockElegantDescription,
    'clock_analog' => l10n.catalogClockAnalogDescription,
    'clock_date_time' => l10n.catalogClockDateTimeDescription,
    'clock_world' => l10n.catalogClockWorldDescription,
    'weather_current' => l10n.catalogWeatherCurrentDescription,
    'weather_temperature' => l10n.catalogWeatherTemperatureDescription,
    'weather_forecast' => l10n.catalogWeatherForecastDescription,
    'weather_minimal' => l10n.catalogWeatherMinimalDescription,
    'weather_sun' => l10n.catalogWeatherSunDescription,
    'calendar_today' => l10n.catalogCalendarTodayDescription,
    'calendar_month' => l10n.catalogCalendarMonthDescription,
    'calendar_upcoming' => l10n.catalogCalendarUpcomingDescription,
    'calendar_date' => l10n.catalogCalendarDateDescription,
    'battery_percentage' => l10n.catalogBatteryPercentageDescription,
    'battery_ring' => l10n.catalogBatteryRingDescription,
    'battery_charging' => l10n.catalogBatteryChargingDescription,
    'photo_single' => l10n.catalogPhotoSingleDescription,
    'photo_collage' => l10n.catalogPhotoCollageDescription,
    'quote_daily' => l10n.catalogQuoteDailyDescription,
    'quote_minimal' => l10n.catalogQuoteMinimalDescription,
    'music_now_playing' => l10n.catalogMusicNowPlayingDescription,
    'music_album_art' => l10n.catalogMusicAlbumArtDescription,
    'fitness_steps' => l10n.catalogFitnessStepsDescription,
    'fitness_activity' => l10n.catalogFitnessActivityDescription,
    'system_storage' => l10n.catalogSystemStorageDescription,
    'system_device_info' => l10n.catalogSystemDeviceInfoDescription,
    'system_network' => l10n.catalogSystemNetworkDescription,
    'system_monitor' => l10n.catalogSystemMonitorDescription,
    'utility_countdown' => l10n.catalogUtilityCountdownDescription,
    'utility_compass' => l10n.catalogUtilityCompassDescription,
    'utility_notes' => l10n.catalogUtilityNotesDescription,
    'utility_shortcut' => l10n.catalogUtilityShortcutDescription,
    _ => null,
  };

  String localizedName(AppLocalizations l10n) =>
      localizedNameOrNull(l10n) ?? name;

  String localizedDescription(AppLocalizations l10n) =>
      localizedDescriptionOrNull(l10n) ?? description;
}

extension GlassPresetL10n on GlassPreset {
  String? localizedNameOrNull(AppLocalizations l10n) => switch (id) {
    'frost' => l10n.glassStyleFrost,
    'clear' => l10n.glassStyleClear,
    'smoke' => l10n.glassStyleSmoke,
    'milk' => l10n.glassStyleMilk,
    'aurora' => l10n.glassStyleAurora,
    'ember' => l10n.glassStyleEmber,
    'lagoon' => l10n.glassStyleLagoon,
    _ => null,
  };

  String localizedName(AppLocalizations l10n) =>
      localizedNameOrNull(l10n) ?? name;
}
