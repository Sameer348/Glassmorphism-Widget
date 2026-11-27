import 'widget_config.dart';
import 'widget_definition.dart';
import 'widget_size.dart';
import 'widget_style.dart';

extension WidgetConfigFactory on WidgetDefinition {
  /// A fresh design from this definition's defaults.
  ///
  /// [glass] overrides the definition's glass style, e.g. with the user's
  /// preferred default style from the Themes screen. [name] overrides the
  /// English catalog name (callers pass the localized one).
  WidgetConfig createConfig({
    required String id,
    required DateTime now,
    WidgetSize? size,
    GlassStyle? glass,
    String? name,
  }) {
    final requested = size ?? defaultSize;
    return WidgetConfig(
      schemaVersion: kWidgetConfigSchemaVersion,
      id: id,
      widgetId: this.id,
      type: type,
      size: supportedSizes.contains(requested) ? requested : defaultSize,
      name: name ?? this.name,
      glass: glass ?? this.glass,
      colors: colors,
      typography: typography,
      layout: layout,
      options: defaultOptions,
      updatedAt: now,
    );
  }
}
