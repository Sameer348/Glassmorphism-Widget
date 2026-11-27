import 'package:flutter/material.dart';

import '../../data/preview_data.dart';
import '../../models/widget_category.dart';

/// Central icon mapping. Uses Material Symbols bundled with Flutter
/// (Apache 2.0); no third-party icon sets.
abstract final class AppIcons {
  static IconData category(WidgetCategory category) => switch (category) {
    WidgetCategory.clock => Icons.schedule_rounded,
    WidgetCategory.weather => Icons.wb_sunny_outlined,
    WidgetCategory.calendar => Icons.calendar_today_rounded,
    WidgetCategory.battery => Icons.battery_5_bar_rounded,
    WidgetCategory.photo => Icons.photo_outlined,
    WidgetCategory.quote => Icons.format_quote_rounded,
    WidgetCategory.music => Icons.music_note_rounded,
    WidgetCategory.fitness => Icons.directions_walk_rounded,
    WidgetCategory.system => Icons.memory_rounded,
    WidgetCategory.utility => Icons.widgets_outlined,
  };

  /// (outlined, filled) pair for a weather condition.
  static (IconData, IconData) weather(WeatherCondition condition) =>
      switch (condition) {
        WeatherCondition.sunny => (Icons.wb_sunny_outlined, Icons.wb_sunny),
        WeatherCondition.partlyCloudy => (
          Icons.wb_cloudy_outlined,
          Icons.wb_cloudy,
        ),
        WeatherCondition.cloudy => (Icons.cloud_outlined, Icons.cloud),
        WeatherCondition.rain => (Icons.water_drop_outlined, Icons.water_drop),
        WeatherCondition.snow => (Icons.ac_unit_outlined, Icons.ac_unit),
        WeatherCondition.storm => (
          Icons.thunderstorm_outlined,
          Icons.thunderstorm,
        ),
      };

  static const IconData home = Icons.home_outlined;
  static const IconData homeSelected = Icons.home_rounded;
  static const IconData explore = Icons.explore_outlined;
  static const IconData exploreSelected = Icons.explore_rounded;
  static const IconData favorites = Icons.favorite_border_rounded;
  static const IconData favoritesSelected = Icons.favorite_rounded;
  static const IconData installed = Icons.widgets_outlined;
  static const IconData installedSelected = Icons.widgets_rounded;
  static const IconData settings = Icons.settings_outlined;
  static const IconData settingsSelected = Icons.settings_rounded;
  static const IconData premium = Icons.auto_awesome_rounded;
  static const IconData lock = Icons.lock_rounded;
}
