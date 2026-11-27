import 'package:flutter/foundation.dart';

/// Which customization controls a widget supports. The editor hides
/// controls for unsupported capabilities.
@immutable
class WidgetCapabilities {
  const WidgetCapabilities({
    this.supportsTint = true,
    this.supportsBlur = true,
    this.supportsBorder = true,
    this.supportsShadow = true,
    this.supportsGradient = true,
    this.supportsFont = true,
    this.supportsAccent = true,
    this.supportsAlignment = true,
    this.supportsIconStyle = true,
  });

  final bool supportsTint;
  final bool supportsBlur;
  final bool supportsBorder;
  final bool supportsShadow;
  final bool supportsGradient;
  final bool supportsFont;
  final bool supportsAccent;
  final bool supportsAlignment;
  final bool supportsIconStyle;

  static const WidgetCapabilities all = WidgetCapabilities();

  /// Image-first widgets: no text alignment or icon styling.
  static const WidgetCapabilities imageFirst = WidgetCapabilities(
    supportsAlignment: false,
    supportsIconStyle: false,
  );

  /// Dial-based widgets draw their own geometry.
  static const WidgetCapabilities dial = WidgetCapabilities(
    supportsAlignment: false,
    supportsIconStyle: false,
  );
}
