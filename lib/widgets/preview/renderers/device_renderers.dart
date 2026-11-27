import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../models/widget_options.dart';
import '../../../models/widget_size.dart';
import '../../../models/widget_style.dart';
import '../../../repositories/photo_repository.dart';
import '../preview_environment.dart';
import '../widget_style_scope.dart';
import 'renderer_parts.dart';

class BatteryContent extends StatelessWidget {
  const BatteryContent({super.key, required this.options, required this.size});

  final BatteryOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final l10n = context.l10n;
    final percent = '${(data.batteryLevel * 100).round()}%';
    final charging = options.showChargingStatus
        ? (data.isCharging ? l10n.previewCharging : l10n.previewOnBattery)
        : null;

    if (options.display == BatteryDisplay.ring) {
      return Center(
        child: ProgressRing(
          value: data.batteryLevel,
          diameter: size == WidgetSize.small ? 124 : 150,
          stroke: 11,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (data.isCharging && options.showChargingStatus)
                Icon(Icons.bolt_rounded, color: style.accent, size: 18),
              Text(percent, style: style.style(28, weight: FontWeight.w600)),
            ],
          ),
        ),
      );
    }

    final detailed = style.layout.style == LayoutStyle.detailed;
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: style.crossAxis,
      children: [
        WidgetIcon(
          data.isCharging
              ? Icons.battery_charging_full_outlined
              : Icons.battery_5_bar_outlined,
          data.isCharging
              ? Icons.battery_charging_full_rounded
              : Icons.battery_5_bar_rounded,
          size: 28,
        ),
        FlexText(
          percent,
          style.style(52, weight: FontWeight.w300, tabular: true),
        ),
        if (detailed) ProgressBar(value: data.batteryLevel),
        if (charging != null)
          FlexText(charging, style.style(13, secondary: true)),
      ],
    );
  }
}

class PhotoContent extends ConsumerWidget {
  const PhotoContent({super.key, required this.options});

  final PhotoOptions options;

  /// Original gradient placeholders shown until the user picks photos.
  static const List<List<Color>> _placeholders = [
    [Color(0xFFFFB38A), Color(0xFF8B6CFF)],
    [Color(0xFF38C6F4), Color(0xFF3CCB8F)],
    [Color(0xFFFF6FAE), Color(0xFFFFD166)],
    [Color(0xFF4F8DFF), Color(0xFF1C1F26)],
  ];

  static Widget _placeholder(int index) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: _placeholders[index % _placeholders.length],
      ),
    ),
    child: Center(
      child: Icon(
        Icons.landscape_rounded,
        color: Colors.white.withValues(alpha: 0.55),
        size: 34,
      ),
    ),
  );

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = options.photoCount.clamp(1, 4);
    final directory = ref.watch(photoDirectoryProvider).value;
    Widget tile(int index) => ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: SizedBox.expand(
        child: directory != null && index < options.photos.length
            ? LayoutBuilder(
                // Decode at the tile's pixel size: previews are drawn at
                // their reference size, so a collage tile needs ~240 px,
                // not the full 1080 px copy.
                builder: (context, constraints) => Image.file(
                  File('$directory/${options.photos[index]}'),
                  fit: BoxFit.cover,
                  cacheWidth:
                      (constraints.maxWidth *
                              MediaQuery.devicePixelRatioOf(context))
                          .round()
                          .clamp(64, 1080),
                  // Placeholder while decoding, so the tile is never empty.
                  frameBuilder: (_, child, frame, sync) =>
                      frame == null && !sync ? _placeholder(index) : child,
                  errorBuilder: (_, _, _) => _placeholder(index),
                ),
              )
            : _placeholder(index),
      ),
    );

    if (count == 1) return tile(0);
    return Column(
      children: [
        for (var row = 0; row < 2; row++) ...[
          if (row > 0) const SizedBox(height: 6),
          Expanded(
            child: Row(
              children: [
                Expanded(child: tile(row * 2)),
                const SizedBox(width: 6),
                Expanded(child: tile(row * 2 + 1)),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class MusicContent extends StatelessWidget {
  const MusicContent({super.key, required this.options, required this.size});

  final MusicOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final art = AspectRatio(
      aspectRatio: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [style.accent, style.accent.withValues(alpha: 0.35)],
          ),
        ),
        child: Icon(
          Icons.graphic_eq_rounded,
          color: Colors.white.withValues(alpha: 0.8),
          size: 40,
        ),
      ),
    );

    if (style.layout.style == LayoutStyle.compact || size == WidgetSize.small) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(child: Center(child: art)),
          const SizedBox(height: 8),
          Text(
            data.trackTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style.style(14, weight: FontWeight.w600),
          ),
          Text(
            data.trackArtist,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style.style(12, secondary: true),
          ),
        ],
      );
    }

    return Row(
      children: [
        if (options.showArtwork) ...[
          Flexible(child: art),
          const SizedBox(width: 14),
        ],
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.trackTitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style.style(18, weight: FontWeight.w600),
              ),
              Text(
                data.trackArtist,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: style.style(14, secondary: true),
              ),
              if (options.showControls) ...[
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Icon(
                      Icons.skip_previous_rounded,
                      color: style.text,
                      size: 28,
                    ),
                    Icon(
                      Icons.play_circle_fill_rounded,
                      color: style.accent,
                      size: 40,
                    ),
                    Icon(Icons.skip_next_rounded, color: style.text, size: 28),
                  ],
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class StepsContent extends StatelessWidget {
  const StepsContent({super.key, required this.options, required this.size});

  final FitnessOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final data = PreviewEnvironment.dataOf(context);
    final l10n = context.l10n;
    final progress = options.dailyGoal <= 0
        ? 0.0
        : data.steps / options.dailyGoal;
    final steps = Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: style.crossAxis,
      children: [
        const WidgetIcon(
          Icons.directions_walk_rounded,
          Icons.directions_walk_rounded,
          size: 26,
        ),
        FlexText(
          '${data.steps}',
          style.style(40, weight: FontWeight.w600, tabular: true),
        ),
        FlexText(
          l10n.previewStepsGoal(options.dailyGoal),
          style.style(12, secondary: true),
        ),
        if (options.showProgress) ProgressBar(value: progress),
      ],
    );

    if (style.layout.style != LayoutStyle.detailed ||
        size == WidgetSize.small) {
      return steps;
    }

    Widget stat(String value, String label) => Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FitText(value, style.style(22, weight: FontWeight.w600)),
        FitText(label, style.style(12, secondary: true)),
      ],
    );

    return Row(
      children: [
        Expanded(child: steps),
        const SizedBox(width: 18),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              stat(
                l10n.previewKm(data.distanceKm.toStringAsFixed(1)),
                l10n.previewDistance,
              ),
              stat(l10n.previewMinutes(data.activeMinutes), l10n.previewActive),
            ],
          ),
        ),
      ],
    );
  }
}
