import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../models/widget_options.dart';
import '../widget_style_scope.dart';

/// Icon that honours the widget's icon style (outlined, filled, hidden).
class WidgetIcon extends StatelessWidget {
  const WidgetIcon(
    this.outlined,
    this.filled, {
    super.key,
    this.size = 22,
    this.accented = true,
  });

  final IconData outlined;
  final IconData filled;
  final double size;
  final bool accented;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    if (!style.showIcons) return const SizedBox.shrink();
    return Icon(
      style.icon(outlined, filled),
      size: size,
      color: accented ? style.accent : style.text,
    );
  }
}

/// Single-line text that shrinks instead of overflowing.
class FitText extends StatelessWidget {
  const FitText(this.text, this.style, {super.key, this.alignment});

  final String text;
  final TextStyle style;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: alignment ?? WidgetStyleScope.of(context).alignment,
      child: Text(text, style: style, maxLines: 1),
    );
  }
}

/// [FitText] for vertical stacks: shrinks to the space its [Flex] parent
/// gives it in both directions, so large text scales never overflow.
/// Must be a direct child of a Row or Column.
class FlexText extends StatelessWidget {
  const FlexText(this.text, this.style, {super.key, this.alignment});

  final String text;
  final TextStyle style;
  final AlignmentGeometry? alignment;

  @override
  Widget build(BuildContext context) =>
      Flexible(child: FitText(text, style, alignment: alignment));
}

class ProgressRing extends StatelessWidget {
  const ProgressRing({
    super.key,
    required this.value,
    required this.diameter,
    this.stroke = 10,
    this.child,
  });

  final double value;
  final double diameter;
  final double stroke;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    return SizedBox.square(
      dimension: diameter,
      child: CustomPaint(
        painter: _RingPainter(
          value: value.clamp(0, 1),
          stroke: stroke,
          color: style.accent,
          track: style.text.withValues(alpha: 0.14),
        ),
        child: Center(child: child),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.value,
    required this.stroke,
    required this.color,
    required this.track,
  });

  final double value;
  final double stroke;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, math.pi * 2, false, base..color = track);
    canvas.drawArc(
      rect,
      -math.pi / 2,
      math.pi * 2 * value,
      false,
      base..color = color,
    );
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.value != value || old.color != color || old.track != track;
}

class ProgressBar extends StatelessWidget {
  const ProgressBar({super.key, required this.value, this.height = 8});

  final double value;
  final double height;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    return ClipRRect(
      borderRadius: BorderRadius.circular(height),
      child: SizedBox(
        height: height,
        child: Stack(
          fit: StackFit.expand,
          children: [
            ColoredBox(color: style.text.withValues(alpha: 0.14)),
            FractionallySizedBox(
              alignment: AlignmentDirectional.centerStart,
              widthFactor: value.clamp(0, 1),
              child: ColoredBox(color: style.accent),
            ),
          ],
        ),
      ),
    );
  }
}

/// Whether to show 24-hour time for a [TimeFormat].
bool use24Hour(BuildContext context, TimeFormat format) => switch (format) {
  TimeFormat.h24 => true,
  TimeFormat.h12 => false,
  TimeFormat.system => MediaQuery.alwaysUse24HourFormatOf(context),
};
