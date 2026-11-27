import 'package:flutter/material.dart';

import '../../models/widget_config.dart';
import '../../models/widget_style.dart';

/// Resolved visual tokens for one widget preview, shared by all renderers
/// so each renderer only describes layout.
@immutable
class WidgetVisualStyle {
  WidgetVisualStyle.fromConfig(WidgetConfig config, TargetPlatform platform)
    : text = config.colors.text,
      secondaryText = config.colors.secondaryText,
      accent = config.colors.accent,
      layout = config.layout,
      _typography = config.typography,
      _fontFamily = _family(config.typography.font, platform);

  final Color text;
  final Color secondaryText;
  final Color accent;
  final WidgetLayout layout;
  final WidgetTypography _typography;
  final String? _fontFamily;

  static String? _family(WidgetFont font, TargetPlatform platform) {
    final apple =
        platform == TargetPlatform.iOS || platform == TargetPlatform.macOS;
    return switch (font) {
      WidgetFont.system => null,
      WidgetFont.serif => apple ? 'Georgia' : 'serif',
      WidgetFont.mono => apple ? 'Menlo' : 'monospace',
    };
  }

  FontWeight get _weight => switch (_typography.weight) {
    WidgetFontWeight.light => FontWeight.w300,
    WidgetFontWeight.regular => FontWeight.w400,
    WidgetFontWeight.medium => FontWeight.w500,
    WidgetFontWeight.bold => FontWeight.w700,
  };

  /// Text style at [size] logical px on the reference canvas.
  TextStyle style(
    double size, {
    bool secondary = false,
    bool accented = false,
    FontWeight? weight,
    bool tabular = false,
  }) => TextStyle(
    fontSize: size * _typography.scale,
    fontWeight: weight ?? _weight,
    fontFamily: _fontFamily,
    color: accented ? accent : (secondary ? secondaryText : text),
    height: 1.15,
    letterSpacing: size >= 40 ? -size * 0.02 : 0,
    fontFeatures: tabular ? const [FontFeature.tabularFigures()] : null,
  );

  CrossAxisAlignment get crossAxis => switch (layout.alignment) {
    WidgetAlignment.start => CrossAxisAlignment.start,
    WidgetAlignment.center => CrossAxisAlignment.center,
    WidgetAlignment.end => CrossAxisAlignment.end,
  };

  MainAxisAlignment get mainAxis => switch (layout.alignment) {
    WidgetAlignment.start => MainAxisAlignment.start,
    WidgetAlignment.center => MainAxisAlignment.center,
    WidgetAlignment.end => MainAxisAlignment.end,
  };

  TextAlign get textAlign => switch (layout.alignment) {
    WidgetAlignment.start => TextAlign.start,
    WidgetAlignment.center => TextAlign.center,
    WidgetAlignment.end => TextAlign.end,
  };

  /// Start and end follow the reading direction, as native widgets do.
  AlignmentGeometry get alignment => switch (layout.alignment) {
    WidgetAlignment.start => AlignmentDirectional.centerStart,
    WidgetAlignment.center => Alignment.center,
    WidgetAlignment.end => AlignmentDirectional.centerEnd,
  };

  /// User text scale, for layouts that budget space per line.
  double get textScale => _typography.scale;

  bool get showIcons => layout.iconStyle != WidgetIconStyle.hidden;

  IconData icon(IconData outlined, IconData filled) =>
      layout.iconStyle == WidgetIconStyle.filled ? filled : outlined;
}

class WidgetStyleScope extends InheritedWidget {
  const WidgetStyleScope({
    super.key,
    required this.style,
    required super.child,
  });

  final WidgetVisualStyle style;

  static WidgetVisualStyle of(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<WidgetStyleScope>();
    assert(scope != null, 'WidgetStyleScope missing above a renderer');
    return scope!.style;
  }

  @override
  bool updateShouldNotify(WidgetStyleScope oldWidget) =>
      style != oldWidget.style;
}
