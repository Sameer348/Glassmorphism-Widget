import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../app/theme/glass_theme.dart';

/// The base translucent surface of the design system.
///
/// Backdrop blur is expensive, so it is opt-in via [blur]. Most scrolling
/// surfaces use the translucent fill alone, which reads as glass over the
/// app backdrop at a fraction of the cost.
class GlassContainer extends StatelessWidget {
  const GlassContainer({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.borderRadius,
    this.blur = false,
    this.opacity,
    this.tint,
    this.shadow = true,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final BorderRadius? borderRadius;
  final bool blur;
  final double? opacity;
  final Color? tint;
  final bool shadow;

  @override
  Widget build(BuildContext context) {
    var glass = GlassTheme.of(context);
    if (MediaQuery.highContrastOf(context)) glass = glass.highContrast();
    final radius = borderRadius ?? BorderRadius.circular(glass.cornerRadius);
    final tintColor = tint ?? glass.tintColor;

    final decorated = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            tintColor.withValues(alpha: (opacity ?? glass.opacity) * 1.35),
            tintColor.withValues(alpha: (opacity ?? glass.opacity) * 0.65),
          ],
        ),
        border: Border.all(
          color: Colors.white.withValues(alpha: glass.borderOpacity),
          width: glass.borderWidth,
        ),
      ),
      child: Padding(padding: padding, child: child),
    );

    Widget surface = ClipRRect(
      borderRadius: radius,
      child: blur
          ? BackdropFilter(
              filter: ImageFilter.blur(sigmaX: glass.blur, sigmaY: glass.blur),
              child: decorated,
            )
          : decorated,
    );

    if (shadow && glass.shadowOpacity > 0) {
      surface = DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: glass.shadowOpacity),
              blurRadius: glass.shadowBlur,
              offset: Offset(0, glass.shadowBlur / 3),
            ),
          ],
        ),
        child: surface,
      );
    }
    return surface;
  }
}
