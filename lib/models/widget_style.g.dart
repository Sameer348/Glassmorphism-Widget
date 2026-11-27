// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'widget_style.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GlassStyle _$GlassStyleFromJson(Map<String, dynamic> json) => _GlassStyle(
  tint: json['tint'] == null
      ? const Color(0xFFFFFFFF)
      : const ColorHexConverter().fromJson(json['tint'] as String),
  opacity: (json['opacity'] as num?)?.toDouble() ?? 0.16,
  blur: (json['blur'] as num?)?.toDouble() ?? 20,
  borderEnabled: json['borderEnabled'] as bool? ?? true,
  borderOpacity: (json['borderOpacity'] as num?)?.toDouble() ?? 0.22,
  borderWidth: (json['borderWidth'] as num?)?.toDouble() ?? 1,
  cornerRadius: (json['cornerRadius'] as num?)?.toDouble() ?? 24,
  shadowEnabled: json['shadowEnabled'] as bool? ?? true,
  shadowOpacity: (json['shadowOpacity'] as num?)?.toDouble() ?? 0.18,
  gradientEnabled: json['gradientEnabled'] as bool? ?? false,
  gradientColor: json['gradientColor'] == null
      ? const Color(0xFF8B6CFF)
      : const ColorHexConverter().fromJson(json['gradientColor'] as String),
);

Map<String, dynamic> _$GlassStyleToJson(_GlassStyle instance) =>
    <String, dynamic>{
      'tint': const ColorHexConverter().toJson(instance.tint),
      'opacity': instance.opacity,
      'blur': instance.blur,
      'borderEnabled': instance.borderEnabled,
      'borderOpacity': instance.borderOpacity,
      'borderWidth': instance.borderWidth,
      'cornerRadius': instance.cornerRadius,
      'shadowEnabled': instance.shadowEnabled,
      'shadowOpacity': instance.shadowOpacity,
      'gradientEnabled': instance.gradientEnabled,
      'gradientColor': const ColorHexConverter().toJson(instance.gradientColor),
    };

_WidgetColors _$WidgetColorsFromJson(Map<String, dynamic> json) =>
    _WidgetColors(
      text: json['text'] == null
          ? const Color(0xFFFFFFFF)
          : const ColorHexConverter().fromJson(json['text'] as String),
      secondaryText: json['secondaryText'] == null
          ? const Color(0xB3FFFFFF)
          : const ColorHexConverter().fromJson(json['secondaryText'] as String),
      accent: json['accent'] == null
          ? const Color(0xFF8B6CFF)
          : const ColorHexConverter().fromJson(json['accent'] as String),
    );

Map<String, dynamic> _$WidgetColorsToJson(_WidgetColors instance) =>
    <String, dynamic>{
      'text': const ColorHexConverter().toJson(instance.text),
      'secondaryText': const ColorHexConverter().toJson(instance.secondaryText),
      'accent': const ColorHexConverter().toJson(instance.accent),
    };

_WidgetTypography _$WidgetTypographyFromJson(Map<String, dynamic> json) =>
    _WidgetTypography(
      font:
          $enumDecodeNullable(_$WidgetFontEnumMap, json['font']) ??
          WidgetFont.system,
      weight:
          $enumDecodeNullable(_$WidgetFontWeightEnumMap, json['weight']) ??
          WidgetFontWeight.regular,
      scale: (json['scale'] as num?)?.toDouble() ?? 1.0,
    );

Map<String, dynamic> _$WidgetTypographyToJson(_WidgetTypography instance) =>
    <String, dynamic>{
      'font': _$WidgetFontEnumMap[instance.font]!,
      'weight': _$WidgetFontWeightEnumMap[instance.weight]!,
      'scale': instance.scale,
    };

const _$WidgetFontEnumMap = {
  WidgetFont.system: 'system',
  WidgetFont.serif: 'serif',
  WidgetFont.mono: 'mono',
};

const _$WidgetFontWeightEnumMap = {
  WidgetFontWeight.light: 'light',
  WidgetFontWeight.regular: 'regular',
  WidgetFontWeight.medium: 'medium',
  WidgetFontWeight.bold: 'bold',
};

_WidgetLayout _$WidgetLayoutFromJson(Map<String, dynamic> json) =>
    _WidgetLayout(
      alignment:
          $enumDecodeNullable(_$WidgetAlignmentEnumMap, json['alignment']) ??
          WidgetAlignment.start,
      padding: (json['padding'] as num?)?.toDouble() ?? 16,
      iconStyle:
          $enumDecodeNullable(_$WidgetIconStyleEnumMap, json['iconStyle']) ??
          WidgetIconStyle.outlined,
      style:
          $enumDecodeNullable(_$LayoutStyleEnumMap, json['style']) ??
          LayoutStyle.standard,
    );

Map<String, dynamic> _$WidgetLayoutToJson(_WidgetLayout instance) =>
    <String, dynamic>{
      'alignment': _$WidgetAlignmentEnumMap[instance.alignment]!,
      'padding': instance.padding,
      'iconStyle': _$WidgetIconStyleEnumMap[instance.iconStyle]!,
      'style': _$LayoutStyleEnumMap[instance.style]!,
    };

const _$WidgetAlignmentEnumMap = {
  WidgetAlignment.start: 'start',
  WidgetAlignment.center: 'center',
  WidgetAlignment.end: 'end',
};

const _$WidgetIconStyleEnumMap = {
  WidgetIconStyle.outlined: 'outlined',
  WidgetIconStyle.filled: 'filled',
  WidgetIconStyle.hidden: 'hidden',
};

const _$LayoutStyleEnumMap = {
  LayoutStyle.compact: 'compact',
  LayoutStyle.standard: 'standard',
  LayoutStyle.detailed: 'detailed',
};
