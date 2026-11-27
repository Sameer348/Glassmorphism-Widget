import 'dart:ui' show Color;

import 'package:freezed_annotation/freezed_annotation.dart';

import '../core/utils/color_hex.dart';

part 'widget_style.freezed.dart';
part 'widget_style.g.dart';

/// Glass surface of a widget. Every field has a default so older stored
/// configs gain new fields safely when the schema grows.
@freezed
abstract class GlassStyle with _$GlassStyle {
  const factory GlassStyle({
    @ColorHexConverter() @Default(Color(0xFFFFFFFF)) Color tint,
    @Default(0.16) double opacity,
    @Default(20) double blur,
    @Default(true) bool borderEnabled,
    @Default(0.22) double borderOpacity,
    @Default(1) double borderWidth,
    @Default(24) double cornerRadius,
    @Default(true) bool shadowEnabled,
    @Default(0.18) double shadowOpacity,
    @Default(false) bool gradientEnabled,
    @ColorHexConverter() @Default(Color(0xFF8B6CFF)) Color gradientColor,
  }) = _GlassStyle;

  factory GlassStyle.fromJson(Map<String, Object?> json) =>
      _$GlassStyleFromJson(json);
}

@freezed
abstract class WidgetColors with _$WidgetColors {
  const factory WidgetColors({
    @ColorHexConverter() @Default(Color(0xFFFFFFFF)) Color text,
    @ColorHexConverter() @Default(Color(0xB3FFFFFF)) Color secondaryText,
    @ColorHexConverter() @Default(Color(0xFF8B6CFF)) Color accent,
  }) = _WidgetColors;

  factory WidgetColors.fromJson(Map<String, Object?> json) =>
      _$WidgetColorsFromJson(json);
}

/// Fonts are generic families so every platform can map them natively
/// (iOS `Font.Design`, Android `Typeface`) without bundling font files.
enum WidgetFont { system, serif, mono }

enum WidgetFontWeight { light, regular, medium, bold }

@freezed
abstract class WidgetTypography with _$WidgetTypography {
  const factory WidgetTypography({
    @Default(WidgetFont.system) WidgetFont font,
    @Default(WidgetFontWeight.regular) WidgetFontWeight weight,
    @Default(1.0) double scale,
  }) = _WidgetTypography;

  factory WidgetTypography.fromJson(Map<String, Object?> json) =>
      _$WidgetTypographyFromJson(json);
}

enum WidgetAlignment { start, center, end }

enum WidgetIconStyle { outlined, filled, hidden }

/// Density of a widget's content. Renderers decide what each density shows.
enum LayoutStyle { compact, standard, detailed }

@freezed
abstract class WidgetLayout with _$WidgetLayout {
  const factory WidgetLayout({
    @Default(WidgetAlignment.start) WidgetAlignment alignment,
    @Default(16) double padding,
    @Default(WidgetIconStyle.outlined) WidgetIconStyle iconStyle,
    @Default(LayoutStyle.standard) LayoutStyle style,
  }) = _WidgetLayout;

  factory WidgetLayout.fromJson(Map<String, Object?> json) =>
      _$WidgetLayoutFromJson(json);
}
