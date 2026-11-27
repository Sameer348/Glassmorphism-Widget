import 'package:flutter/widgets.dart';

/// Applies the system text size to everything, but stops headings that are
/// already large from growing past [maxHeadlineScale] times their size.
///
/// At the largest accessibility sizes (about 3.1× on iOS) a 28 pt headline
/// would become ~87 pt, wider than the screen for a single word. iOS scales
/// its own large titles less for the same reason. Body text scales fully,
/// and headings still reach 200%, as WCAG 1.4.4 asks.
@immutable
class HeadlineCappedTextScaler extends TextScaler {
  const HeadlineCappedTextScaler(
    this.base, {
    this.headlineSize = 24,
    this.maxHeadlineScale = 2,
  });

  final TextScaler base;

  /// Font sizes at or above this count as headings.
  final double headlineSize;
  final double maxHeadlineScale;

  @override
  double scale(double fontSize) {
    final scaled = base.scale(fontSize);
    if (fontSize < headlineSize) return scaled;
    final cap = fontSize * maxHeadlineScale;
    return scaled > cap ? cap : scaled;
  }

  @override
  // ignore: deprecated_member_use
  double get textScaleFactor => base.textScaleFactor;

  @override
  TextScaler clamp({
    double minScaleFactor = 0,
    double maxScaleFactor = double.infinity,
  }) => HeadlineCappedTextScaler(
    base.clamp(minScaleFactor: minScaleFactor, maxScaleFactor: maxScaleFactor),
    headlineSize: headlineSize,
    maxHeadlineScale: maxHeadlineScale,
  );

  @override
  bool operator ==(Object other) =>
      other is HeadlineCappedTextScaler &&
      other.base == base &&
      other.headlineSize == headlineSize &&
      other.maxHeadlineScale == maxHeadlineScale;

  @override
  int get hashCode => Object.hash(base, headlineSize, maxHeadlineScale);
}
