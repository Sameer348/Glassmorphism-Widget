import 'package:freezed_annotation/freezed_annotation.dart';

import '../core/utils/utc_date_converter.dart';

import 'widget_options.dart';
import 'widget_size.dart';
import 'widget_style.dart';
import 'widget_type.dart';

part 'widget_config.freezed.dart';
part 'widget_config.g.dart';

/// Current version of the shared widget configuration schema.
///
/// Bump this and register a step in `WidgetConfigMigrator` whenever the
/// JSON shape changes incompatibly. See ARCHITECTURE.md.
const int kWidgetConfigSchemaVersion = 1;

/// One saved widget design. This exact JSON is the contract shared by the
/// Flutter preview, the Android widget layer and the iOS widget extension.
@freezed
abstract class WidgetConfig with _$WidgetConfig {
  const factory WidgetConfig({
    required int schemaVersion,

    /// Local instance id of this saved design.
    required String id,

    /// Catalog definition id this design was made from.
    required String widgetId,
    required WidgetType type,
    required WidgetSize size,
    required String name,
    @Default(GlassStyle()) GlassStyle glass,
    @Default(WidgetColors()) WidgetColors colors,
    @Default(WidgetTypography()) WidgetTypography typography,
    @Default(WidgetLayout()) WidgetLayout layout,
    required WidgetOptions options,
    @UtcDateTimeConverter() required DateTime updatedAt,
  }) = _WidgetConfig;

  factory WidgetConfig.fromJson(Map<String, Object?> json) =>
      _$WidgetConfigFromJson(json);
}
