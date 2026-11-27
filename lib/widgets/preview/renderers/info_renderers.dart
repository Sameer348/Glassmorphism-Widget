import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../models/widget_options.dart';
import '../../../models/widget_size.dart';
import '../../../models/widget_style.dart';
import '../preview_environment.dart';
import '../widget_style_scope.dart';
import 'renderer_parts.dart';

class QuoteContent extends StatelessWidget {
  const QuoteContent({super.key, required this.options, required this.size});

  final QuoteOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final compact = style.layout.style == LayoutStyle.compact;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: style.crossAxis,
      children: [
        if (!compact)
          const WidgetIcon(
            Icons.format_quote_outlined,
            Icons.format_quote_rounded,
            size: 30,
          ),
        Flexible(
          child: Text(
            data.quote,
            textAlign: style.textAlign,
            maxLines: size == WidgetSize.small ? 4 : 5,
            overflow: TextOverflow.ellipsis,
            style: style.style(size == WidgetSize.large ? 28 : 20),
          ),
        ),
        if (options.showAuthor) ...[
          const SizedBox(height: 10),
          Text(
            '— ${data.quoteAuthor}',
            style: style.style(13, secondary: true),
          ),
        ],
      ],
    );
  }
}

class StorageContent extends StatelessWidget {
  const StorageContent({super.key, required this.options, required this.size});

  final SystemOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final l10n = context.l10n;
    final free = (data.storageTotalGb - data.storageUsedGb).round();
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: style.crossAxis,
      children: [
        Row(
          mainAxisAlignment: style.mainAxis,
          children: [
            const WidgetIcon(
              Icons.sd_storage_outlined,
              Icons.sd_storage_rounded,
            ),
            if (options.showLabels) ...[
              const SizedBox(width: 6),
              Flexible(
                child: Text(
                  l10n.previewStorage,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: style.style(14, weight: FontWeight.w600),
                ),
              ),
            ],
          ],
        ),
        FlexText(
          l10n.previewGbFree(free),
          style.style(34, weight: FontWeight.w600),
        ),
        ProgressBar(value: data.storageUsedGb / data.storageTotalGb),
        FlexText(
          l10n.previewGbUsedOf(
            data.storageUsedGb.round(),
            data.storageTotalGb.round(),
          ),
          style.style(12, secondary: true),
        ),
      ],
    );
  }
}

class NetworkContent extends StatelessWidget {
  const NetworkContent({super.key, required this.options});

  final SystemOptions options;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final l10n = context.l10n;
    final bars = (data.networkSignal * 4).round();
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: style.crossAxis,
      children: [
        const WidgetIcon(Icons.wifi_rounded, Icons.wifi_rounded, size: 30),
        FlexText(data.networkName, style.style(30, weight: FontWeight.w600)),
        Row(
          mainAxisAlignment: style.mainAxis,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            for (var i = 0; i < 4; i++)
              Container(
                width: 8,
                height: 8.0 + i * 6,
                margin: const EdgeInsets.only(right: 4),
                decoration: BoxDecoration(
                  color: i < bars
                      ? style.accent
                      : style.text.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
          ],
        ),
        if (options.showLabels)
          FlexText(l10n.previewConnected, style.style(12, secondary: true)),
      ],
    );
  }
}

class DeviceInfoContent extends StatelessWidget {
  const DeviceInfoContent({super.key, required this.options});

  final SystemOptions options;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final l10n = context.l10n;
    Widget row(String label, String value) => Row(
      children: [
        if (options.showLabels)
          Expanded(child: Text(label, style: style.style(13, secondary: true))),
        Flexible(
          child: Text(
            value,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style.style(15, weight: FontWeight.w600),
          ),
        ),
      ],
    );
    final platform = Theme.of(context).platform == TargetPlatform.iOS
        ? 'iOS'
        : 'Android';
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const WidgetIcon(
              Icons.smartphone_outlined,
              Icons.smartphone_rounded,
            ),
            const SizedBox(width: 8),
            Text(
              data.deviceName,
              style: style.style(18, weight: FontWeight.w600),
            ),
          ],
        ),
        row(l10n.previewSystem, platform),
        row(l10n.previewMemory, '${(data.memoryLoad * 100).round()}%'),
        row(
          l10n.previewStorage,
          l10n.previewGbUsedOf(
            data.storageUsedGb.round(),
            data.storageTotalGb.round(),
          ),
        ),
      ],
    );
  }
}

class SystemMonitorContent extends StatelessWidget {
  const SystemMonitorContent({super.key, required this.options});

  final SystemOptions options;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final l10n = context.l10n;
    Widget meter(String label, double value) => Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ProgressRing(
            value: value,
            diameter: 84,
            stroke: 8,
            child: Text(
              '${(value * 100).round()}%',
              style: style.style(17, weight: FontWeight.w600),
            ),
          ),
          if (options.showLabels) ...[
            const SizedBox(height: 8),
            Text(label, style: style.style(12, secondary: true)),
          ],
        ],
      ),
    );
    return Row(
      children: [
        meter(l10n.previewCpu, data.cpuLoad),
        meter(l10n.previewMemory, data.memoryLoad),
      ],
    );
  }
}

class CountdownContent extends StatelessWidget {
  const CountdownContent({super.key, required this.options});

  final CountdownOptions options;

  /// Parses `yyyy-MM-dd`; falls back to next New Year's Day.
  static DateTime resolveTarget(String raw, DateTime now) {
    final parsed = DateTime.tryParse(raw);
    if (parsed != null) return DateTime(parsed.year, parsed.month, parsed.day);
    return DateTime(now.year + 1);
  }

  static int daysUntil(DateTime target, DateTime now) {
    final today = DateTime(now.year, now.month, now.day);
    return math.max(0, target.difference(today).inHours ~/ 24);
  }

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final l10n = context.l10n;
    return LiveTime(
      builder: (context, now) {
        final target = resolveTarget(options.targetDate, now);
        final days = daysUntil(target, now);
        return Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: style.crossAxis,
          children: [
            FlexText(
              options.title.isEmpty
                  ? l10n.previewCountdownDefault
                  : options.title,
              style.style(14, accented: true, weight: FontWeight.w700),
            ),
            FlexText(
              '$days',
              style.style(64, weight: FontWeight.w300, tabular: true),
            ),
            FlexText(
              l10n.previewDaysLeft(days),
              style.style(13, secondary: true),
            ),
          ],
        );
      },
    );
  }
}

class CompassContent extends StatelessWidget {
  const CompassContent({super.key, required this.options});

  final CompassOptions options;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final heading = PreviewEnvironment.dataOf(context).headingDegrees;
    return Center(
      child: AspectRatio(
        aspectRatio: 1,
        child: CustomPaint(
          painter: _CompassPainter(
            heading: heading,
            needle: style.accent,
            ring: style.secondaryText,
          ),
          child: options.showDegrees
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 46),
                    child: Text(
                      '${heading.round()}°',
                      style: style.style(16, weight: FontWeight.w600),
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}

class _CompassPainter extends CustomPainter {
  const _CompassPainter({
    required this.heading,
    required this.needle,
    required this.ring,
  });

  final double heading;
  final Color needle;
  final Color ring;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 * 0.92;
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = ring,
    );
    final tick = Paint()
      ..color = ring
      ..strokeWidth = 1.5;
    for (var i = 0; i < 36; i++) {
      final angle = i * math.pi / 18;
      final direction = Offset(math.sin(angle), -math.cos(angle));
      canvas.drawLine(
        center + direction * radius * (i % 9 == 0 ? 0.82 : 0.9),
        center + direction * radius,
        tick,
      );
    }
    final angle = heading * math.pi / 180;
    final direction = Offset(math.sin(angle), -math.cos(angle));
    final normal = Offset(-direction.dy, direction.dx);
    final path = Path()
      ..moveTo(
        center.dx + direction.dx * radius * 0.7,
        center.dy + direction.dy * radius * 0.7,
      )
      ..lineTo(center.dx + normal.dx * 7, center.dy + normal.dy * 7)
      ..lineTo(center.dx - normal.dx * 7, center.dy - normal.dy * 7)
      ..close();
    canvas.drawPath(path, Paint()..color = needle);
  }

  @override
  bool shouldRepaint(_CompassPainter old) =>
      old.heading != heading || old.needle != needle || old.ring != ring;
}

class NotesContent extends StatelessWidget {
  const NotesContent({super.key, required this.options, required this.size});

  final NotesOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final text = options.text.trim().isEmpty
        ? PreviewEnvironment.dataOf(context).note
        : options.text;
    return Column(
      crossAxisAlignment: style.crossAxis,
      children: [
        Row(
          mainAxisAlignment: style.mainAxis,
          children: [
            const WidgetIcon(
              Icons.sticky_note_2_outlined,
              Icons.sticky_note_2_rounded,
              size: 20,
            ),
            const SizedBox(width: 6),
            Text(
              context.l10n.previewNote,
              style: style.style(13, accented: true, weight: FontWeight.w700),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Expanded(
          child: Text(
            text,
            textAlign: style.textAlign,
            overflow: TextOverflow.fade,
            style: style.style(size == WidgetSize.small ? 15 : 18),
          ),
        ),
      ],
    );
  }
}

class ShortcutContent extends StatelessWidget {
  const ShortcutContent({super.key, required this.options});

  final ShortcutOptions options;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: style.crossAxis,
      children: [
        Container(
          width: 64,
          height: 64,
          decoration: BoxDecoration(
            color: style.accent.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Icon(
            Icons.auto_awesome_rounded,
            color: Colors.white,
            size: 32,
          ),
        ),
        const SizedBox(height: 12),
        FlexText(
          options.label.isEmpty ? context.l10n.appTitle : options.label,
          style.style(16, weight: FontWeight.w600),
        ),
      ],
    );
  }
}
