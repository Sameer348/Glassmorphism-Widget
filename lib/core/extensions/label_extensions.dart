import 'package:flutter/foundation.dart';

import '../../l10n/app_localizations.dart';
import '../../models/widget_category.dart';
import '../../models/widget_definition.dart';
import '../../models/widget_size.dart';

/// Localized labels for model enums, kept out of the models themselves.
extension WidgetLabels on AppLocalizations {
  String category(WidgetCategory category) => switch (category) {
    WidgetCategory.clock => categoryClock,
    WidgetCategory.weather => categoryWeather,
    WidgetCategory.calendar => categoryCalendar,
    WidgetCategory.battery => categoryBattery,
    WidgetCategory.photo => categoryPhoto,
    WidgetCategory.quote => categoryQuote,
    WidgetCategory.music => categoryMusic,
    WidgetCategory.fitness => categoryFitness,
    WidgetCategory.system => categorySystem,
    WidgetCategory.utility => categoryUtility,
  };

  String size(WidgetSize size) => switch (size) {
    WidgetSize.small => sizeSmall,
    WidgetSize.medium => sizeMedium,
    WidgetSize.large => sizeLarge,
  };

  /// Explains what a live widget will need, or null when nothing.
  String? requirement(WidgetRequirement requirement, TargetPlatform platform) =>
      switch (requirement) {
        WidgetRequirement.none => null,
        WidgetRequirement.location => requirementLocation,
        WidgetRequirement.calendar => requirementCalendar,
        WidgetRequirement.photos => requirementPhotos,
        WidgetRequirement.health => requirementHealth,
        WidgetRequirement.mediaAccess =>
          platform == TargetPlatform.iOS
              ? requirementMediaIos
              : requirementMediaAndroid,
      };
}
