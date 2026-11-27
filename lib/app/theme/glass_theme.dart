import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';

import 'app_colors.dart';

/// Design tokens for the app's glass surfaces.
///
/// Read with `GlassTheme.of(context)`; never hardcode these values in
/// widgets.
@immutable
class GlassTheme extends ThemeExtension<GlassTheme> {
  const GlassTheme({
    required this.blur,
    required this.opacity,
    required this.borderOpacity,
    required this.borderWidth,
    required this.cornerRadius,
    required this.shadowBlur,
    required this.shadowOpacity,
    required this.tintColor,
    required this.backdrop,
  });

  static const GlassTheme dark = GlassTheme(
    blur: 20,
    opacity: 0.10,
    borderOpacity: 0.16,
    borderWidth: 1,
    cornerRadius: 24,
    shadowBlur: 24,
    shadowOpacity: 0.28,
    tintColor: Color(0xFFFFFFFF),
    backdrop: AppColors.darkBackdrop,
  );

  static const GlassTheme light = GlassTheme(
    blur: 20,
    opacity: 0.55,
    borderOpacity: 0.70,
    borderWidth: 1,
    cornerRadius: 24,
    shadowBlur: 24,
    shadowOpacity: 0.08,
    tintColor: Color(0xFFFFFFFF),
    backdrop: AppColors.lightBackdrop,
  );

  final double blur;
  final double opacity;
  final double borderOpacity;
  final double borderWidth;
  final double cornerRadius;
  final double shadowBlur;
  final double shadowOpacity;
  final Color tintColor;

  /// Gradient painted behind the app shell so glass surfaces have depth.
  final List<Color> backdrop;

  static GlassTheme of(BuildContext context) =>
      Theme.of(context).extension<GlassTheme>() ?? dark;

  /// A stronger, more legible variant used when the user asks the OS for
  /// higher contrast.
  GlassTheme highContrast() => copyWith(
    opacity: (opacity + 0.25).clamp(0, 0.9),
    borderOpacity: (borderOpacity + 0.3).clamp(0, 1),
    borderWidth: borderWidth + 0.5,
  );

  @override
  GlassTheme copyWith({
    double? blur,
    double? opacity,
    double? borderOpacity,
    double? borderWidth,
    double? cornerRadius,
    double? shadowBlur,
    double? shadowOpacity,
    Color? tintColor,
    List<Color>? backdrop,
  }) {
    return GlassTheme(
      blur: blur ?? this.blur,
      opacity: opacity ?? this.opacity,
      borderOpacity: borderOpacity ?? this.borderOpacity,
      borderWidth: borderWidth ?? this.borderWidth,
      cornerRadius: cornerRadius ?? this.cornerRadius,
      shadowBlur: shadowBlur ?? this.shadowBlur,
      shadowOpacity: shadowOpacity ?? this.shadowOpacity,
      tintColor: tintColor ?? this.tintColor,
      backdrop: backdrop ?? this.backdrop,
    );
  }

  @override
  GlassTheme lerp(GlassTheme? other, double t) {
    if (other == null) return this;
    return GlassTheme(
      blur: lerpDouble(blur, other.blur, t)!,
      opacity: lerpDouble(opacity, other.opacity, t)!,
      borderOpacity: lerpDouble(borderOpacity, other.borderOpacity, t)!,
      borderWidth: lerpDouble(borderWidth, other.borderWidth, t)!,
      cornerRadius: lerpDouble(cornerRadius, other.cornerRadius, t)!,
      shadowBlur: lerpDouble(shadowBlur, other.shadowBlur, t)!,
      shadowOpacity: lerpDouble(shadowOpacity, other.shadowOpacity, t)!,
      tintColor: Color.lerp(tintColor, other.tintColor, t)!,
      backdrop: t < 0.5 ? backdrop : other.backdrop,
    );
  }
}
