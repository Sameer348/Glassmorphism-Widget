import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';

/// Procedurally painted wallpaper behind previews, so glass has something
/// to show through. Original artwork generated in code; no image assets.
class PreviewWallpaper extends StatelessWidget {
  const PreviewWallpaper({super.key, this.child, this.borderRadius});

  final Widget? child;
  final BorderRadius? borderRadius;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    final colors = dark ? AppColors.wallpaperDark : AppColors.wallpaperLight;
    return ClipRRect(
      borderRadius: borderRadius ?? BorderRadius.zero,
      child: CustomPaint(painter: _WallpaperPainter(colors), child: child),
    );
  }
}

class _WallpaperPainter extends CustomPainter {
  const _WallpaperPainter(this.colors);

  final List<Color> colors;

  static const List<(Offset, double)> _blobs = [
    (Offset(0.15, 0.2), 0.75),
    (Offset(0.9, 0.35), 0.7),
    (Offset(0.45, 0.95), 0.8),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(rect, Paint()..color = colors.last);
    final extent = size.longestSide;
    for (var i = 0; i < _blobs.length; i++) {
      final (position, radius) = _blobs[i];
      final center = Offset(
        position.dx * size.width,
        position.dy * size.height,
      );
      final r = radius * extent;
      canvas.drawCircle(
        center,
        r,
        Paint()
          ..shader = RadialGradient(
            colors: [colors[i], colors[i].withValues(alpha: 0)],
          ).createShader(Rect.fromCircle(center: center, radius: r)),
      );
    }
  }

  @override
  bool shouldRepaint(_WallpaperPainter oldDelegate) =>
      oldDelegate.colors != colors;
}
