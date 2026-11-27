// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'widget_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WidgetConfig _$WidgetConfigFromJson(
  Map<String, dynamic> json,
) => _WidgetConfig(
  schemaVersion: (json['schemaVersion'] as num).toInt(),
  id: json['id'] as String,
  widgetId: json['widgetId'] as String,
  type: $enumDecode(_$WidgetTypeEnumMap, json['type']),
  size: $enumDecode(_$WidgetSizeEnumMap, json['size']),
  name: json['name'] as String,
  glass: json['glass'] == null
      ? const GlassStyle()
      : GlassStyle.fromJson(json['glass'] as Map<String, dynamic>),
  colors: json['colors'] == null
      ? const WidgetColors()
      : WidgetColors.fromJson(json['colors'] as Map<String, dynamic>),
  typography: json['typography'] == null
      ? const WidgetTypography()
      : WidgetTypography.fromJson(json['typography'] as Map<String, dynamic>),
  layout: json['layout'] == null
      ? const WidgetLayout()
      : WidgetLayout.fromJson(json['layout'] as Map<String, dynamic>),
  options: WidgetOptions.fromJson(json['options'] as Map<String, dynamic>),
  updatedAt: const UtcDateTimeConverter().fromJson(json['updatedAt'] as String),
);

Map<String, dynamic> _$WidgetConfigToJson(_WidgetConfig instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'id': instance.id,
      'widgetId': instance.widgetId,
      'type': _$WidgetTypeEnumMap[instance.type]!,
      'size': _$WidgetSizeEnumMap[instance.size]!,
      'name': instance.name,
      'glass': instance.glass.toJson(),
      'colors': instance.colors.toJson(),
      'typography': instance.typography.toJson(),
      'layout': instance.layout.toJson(),
      'options': instance.options.toJson(),
      'updatedAt': const UtcDateTimeConverter().toJson(instance.updatedAt),
    };

const _$WidgetTypeEnumMap = {
  WidgetType.clock: 'clock',
  WidgetType.digitalClock: 'digitalClock',
  WidgetType.analogClock: 'analogClock',
  WidgetType.worldClock: 'worldClock',
  WidgetType.date: 'date',
  WidgetType.weather: 'weather',
  WidgetType.sunriseSunset: 'sunriseSunset',
  WidgetType.calendar: 'calendar',
  WidgetType.battery: 'battery',
  WidgetType.photo: 'photo',
  WidgetType.quote: 'quote',
  WidgetType.music: 'music',
  WidgetType.steps: 'steps',
  WidgetType.compass: 'compass',
  WidgetType.notes: 'notes',
  WidgetType.system: 'system',
  WidgetType.storage: 'storage',
  WidgetType.network: 'network',
  WidgetType.deviceInfo: 'deviceInfo',
  WidgetType.countdown: 'countdown',
  WidgetType.shortcut: 'shortcut',
};

const _$WidgetSizeEnumMap = {
  WidgetSize.small: 'small',
  WidgetSize.medium: 'medium',
  WidgetSize.large: 'large',
};
