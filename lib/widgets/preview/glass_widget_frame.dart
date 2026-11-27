import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../models/widget_style.dart';

/// Preview fidelity. [full] uses a real backdrop blur (editor, details);
/// [lite] skips it for grids where many previews are on screen.
enum PreviewQuality { full, lite }

/// Paints a widget's glass surface from its [GlassStyle].
///
/// Native mapping: iOS renders blur with a material background; Android
/// launchers cannot blur wallpaper, so Android approximates blur with
/// opacity. The lite preview matches what Android shows.
class GlassWidgetFrame extends StatelessWidget {
  const GlassWidgetFrame({
    super.key,
    required this.glass,
    required this.quality,
    required this.child,
  });

  final GlassStyle glass;
  final PreviewQuality quality;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(glass.cornerRadius);
    final top = glass.tint.withValues(alpha: (glass.opacity * 1.4).clamp(0, 1));
    final bottom = (glass.gradientEnabled ? glass.gradientColor : glass.tint)
        .withValues(alpha: (glass.opacity * 0.8).clamp(0, 1));

    final surface = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [top, bottom],
        ),
        border: glass.borderEnabled
            ? Border.all(
                color: Colors.white.withValues(alpha: glass.borderOpacity),
                width: glass.borderWidth,
              )
            : null,
      ),
      child: child,
    );

    final blurred = quality == PreviewQuality.full && glass.blur > 0;
    final clipped = ClipRRect(
      borderRadius: radius,
      child: blurred
          ? BackdropFilter(
              filter: ImageFilter.blur(
                sigmaX: glass.blur / 2,
                sigmaY: glass.blur / 2,
              ),
              child: surface,
            )
          : surface,
    );

    if (!glass.shadowEnabled || glass.shadowOpacity <= 0) return clipped;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: radius,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: glass.shadowOpacity),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: clipped,
    );
  }
}
