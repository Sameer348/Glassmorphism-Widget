import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../models/widget_options.dart';
import '../../../models/widget_size.dart';
import '../../../models/widget_style.dart';
import '../preview_environment.dart';
import '../widget_style_scope.dart';
import 'renderer_parts.dart';

String _time(BuildContext context, DateTime now, ClockOptions options) {
  final h24 = use24Hour(context, options.timeFormat);
  final pattern = '${h24 ? 'HH' : 'h'}:mm${options.showSeconds ? ':ss' : ''}';
  return DateFormat(pattern, context.localeTag).format(now);
}

String _period(BuildContext context, DateTime now, ClockOptions options) =>
    use24Hour(context, options.timeFormat)
    ? ''
    : DateFormat('a', context.localeTag).format(now);

double _timeSize(WidgetSize size) => switch (size) {
  WidgetSize.small => 46,
  WidgetSize.medium => 64,
  WidgetSize.large => 96,
};

/// Digital time with an optional date line.
class DigitalClockContent extends StatelessWidget {
  const DigitalClockContent({
    super.key,
    required this.options,
    required this.size,
  });

  final ClockOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final compact = style.layout.style == LayoutStyle.compact;
    return LiveTime(
      everySecond: options.showSeconds,
      builder: (context, now) {
        final period = _period(context, now, options);
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: style.crossAxis,
          children: [
            FlexText(
              period.isEmpty
                  ? _time(context, now, options)
                  : '${_time(context, now, options)} $period',
              style.style(_timeSize(size), tabular: true),
            ),
            if (options.showDate && !compact) ...[
              const SizedBox(height: 6),
              FlexText(
                DateFormat.MMMMEEEEd(context.localeTag).format(now),
                style.style(15, secondary: true),
              ),
            ],
          ],
        );
      },
    );
  }
}

/// Typographic clock with weekday and date; pairs well with serif.
class ElegantClockContent extends StatelessWidget {
  const ElegantClockContent({
    super.key,
    required this.options,
    required this.size,
  });

  final ClockOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    return LiveTime(
      everySecond: options.showSeconds,
      builder: (context, now) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: style.crossAxis,
        children: [
          FlexText(
            DateFormat('EEEE', context.localeTag).format(now).toUpperCase(),
            style.style(12, accented: true, weight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          FlexText(
            _time(context, now, options),
            style.style(_timeSize(size) * 0.9, tabular: true),
          ),
          if (options.showDate)
            FlexText(
              DateFormat.yMMMMd(context.localeTag).format(now),
              style.style(14, secondary: true),
            ),
        ],
      ),
    );
  }
}

/// Large date with the time underneath.
class DateTimeContent extends StatelessWidget {
  const DateTimeContent({super.key, required this.options, required this.size});

  final ClockOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final wide = size != WidgetSize.small;
    return LiveTime(
      everySecond: options.showSeconds,
      builder: (context, now) {
        final date = Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: style.crossAxis,
          children: [
            FlexText(
              DateFormat('EEE', context.localeTag).format(now).toUpperCase(),
              style.style(13, accented: true, weight: FontWeight.w700),
            ),
            FlexText(
              DateFormat('d', context.localeTag).format(now),
              style.style(wide ? 72 : 56, weight: FontWeight.w300),
            ),
            FlexText(
              DateFormat('MMMM', context.localeTag).format(now),
              style.style(14, secondary: true),
            ),
          ],
        );
        final time = FitText(
          _time(context, now, options),
          style.style(wide ? 44 : 22, tabular: true),
        );
        if (!wide) {
          return Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: style.crossAxis,
            children: [
              Expanded(child: date),
              time,
            ],
          );
        }
        return Row(
          children: [
            Expanded(child: date),
            const SizedBox(width: 16),
            Expanded(child: Center(child: time)),
          ],
        );
      },
    );
  }
}

/// Analog dial drawn with a painter.
class AnalogClockContent extends StatelessWidget {
  const AnalogClockContent({super.key, required this.options});

  final ClockOptions options;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    return LiveTime(
      everySecond: options.showSeconds,
      builder: (context, now) => Center(
        child: AspectRatio(
          aspectRatio: 1,
          child: CustomPaint(
            painter: _DialPainter(
              time: now,
              showSeconds: options.showSeconds,
              hand: style.text,
              tick: style.secondaryText,
              accent: style.accent,
            ),
          ),
        ),
      ),
    );
  }
}

class _DialPainter extends CustomPainter {
  const _DialPainter({
    required this.time,
    required this.showSeconds,
    required this.hand,
    required this.tick,
    required this.accent,
  });

  final DateTime time;
  final bool showSeconds;
  final Color hand;
  final Color tick;
  final Color accent;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2;
    final tickPaint = Paint()
      ..color = tick
      ..strokeCap = StrokeCap.round;

    for (var i = 0; i < 12; i++) {
      final angle = i * math.pi / 6;
      final major = i % 3 == 0;
      tickPaint.strokeWidth = major ? 3 : 1.5;
      final outer = radius * 0.92;
      final inner = radius * (major ? 0.78 : 0.84);
      canvas.drawLine(
        center + Offset(math.sin(angle), -math.cos(angle)) * inner,
        center + Offset(math.sin(angle), -math.cos(angle)) * outer,
        tickPaint,
      );
    }

    void drawHand(double turns, double length, double width, Color color) {
      final angle = turns * 2 * math.pi;
      canvas.drawLine(
        center,
        center + Offset(math.sin(angle), -math.cos(angle)) * radius * length,
        Paint()
          ..color = color
          ..strokeWidth = width
          ..strokeCap = StrokeCap.round,
      );
    }

    final minutes = time.minute + time.second / 60;
    drawHand((time.hour % 12 + minutes / 60) / 12, 0.5, 5, hand);
    drawHand(minutes / 60, 0.72, 3.5, hand);
    if (showSeconds) drawHand(time.second / 60, 0.8, 1.5, accent);
    canvas.drawCircle(center, 5, Paint()..color = accent);
  }

  @override
  bool shouldRepaint(_DialPainter old) =>
      old.time != time ||
      old.hand != hand ||
      old.tick != tick ||
      old.accent != accent ||
      old.showSeconds != showSeconds;
}

/// Local time plus configured cities.
///
/// Preview uses fixed standard-time offsets for a few well-known zones;
/// native widgets use the platform time-zone database (DST-aware).
class WorldClockContent extends StatelessWidget {
  const WorldClockContent({
    super.key,
    required this.options,
    required this.size,
  });

  final ClockOptions options;
  final WidgetSize size;

  static const Map<String, int> _sampleOffsetsMinutes = {
    'Europe/London': 0,
    'Europe/Paris': 60,
    'Asia/Tokyo': 540,
    'Asia/Dubai': 240,
    'Asia/Kolkata': 330,
    'Asia/Karachi': 300,
    'America/New_York': -300,
    'America/Los_Angeles': -480,
    'Australia/Sydney': 600,
  };

  static String cityName(String zoneId) =>
      zoneId.split('/').last.replaceAll('_', ' ');

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final zones = options.timeZones
        .take(size == WidgetSize.large ? 5 : 2)
        .toList();
    return LiveTime(
      builder: (context, now) {
        final h24 = use24Hour(context, options.timeFormat);
        final format = DateFormat(h24 ? 'HH:mm' : 'h:mm a', context.localeTag);
        Widget row(String label, DateTime time, {bool local = false}) => Row(
          children: [
            Expanded(
              child: FitText(
                label,
                style.style(15, secondary: !local, accented: local),
                alignment: AlignmentDirectional.centerStart,
              ),
            ),
            Text(format.format(time), style: style.style(26, tabular: true)),
          ],
        );
        return Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            row(context.l10n.previewLocalTime, now, local: true),
            for (final zone in zones)
              row(
                cityName(zone),
                now.toUtc().add(
                  Duration(minutes: _sampleOffsetsMinutes[zone] ?? 0),
                ),
              ),
          ],
        );
      },
    );
  }
}
