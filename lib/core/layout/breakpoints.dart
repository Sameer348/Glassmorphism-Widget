import 'package:flutter/widgets.dart';

enum WindowClass { compact, medium, expanded }

/// Material 3 window size classes, measured on available width.
abstract final class Breakpoints {
  static const double medium = 600;
  static const double expanded = 840;
  static const double maxContentWidth = 1200;

  static WindowClass of(double width) {
    if (width >= expanded) return WindowClass.expanded;
    if (width >= medium) return WindowClass.medium;
    return WindowClass.compact;
  }

  static WindowClass ofContext(BuildContext context) =>
      of(MediaQuery.sizeOf(context).width);

  /// Horizontal page padding that grows with the window.
  static double pagePadding(double width) => switch (of(width)) {
    WindowClass.compact => 20,
    WindowClass.medium => 28,
    WindowClass.expanded => 36,
  };

  /// Grid columns for widget previews at a given content width.
  static int galleryColumns(double width) => (width / 190).floor().clamp(2, 6);
}
