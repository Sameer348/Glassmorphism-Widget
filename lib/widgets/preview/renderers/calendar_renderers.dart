import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../data/preview_data.dart';
import '../../../models/widget_options.dart';
import '../../../models/widget_size.dart';
import '../../../models/widget_style.dart';
import '../preview_environment.dart';
import '../widget_style_scope.dart';
import 'renderer_parts.dart';

class CalendarContent extends StatelessWidget {
  const CalendarContent({super.key, required this.options, required this.size});

  final CalendarOptions options;
  final WidgetSize size;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    return LiveTime(
      builder: (context, now) {
        if (style.layout.style == LayoutStyle.detailed &&
            size != WidgetSize.small) {
          return Row(
            children: [
              Expanded(flex: 2, child: _TodayView(now: now)),
              const SizedBox(width: 16),
              Expanded(
                flex: 3,
                child: _AgendaView(maxEvents: options.maxEvents),
              ),
            ],
          );
        }
        return switch (options.view) {
          CalendarView.today => _TodayView(now: now),
          CalendarView.month => _MonthView(
            now: now,
            weekStartsMonday: options.weekStartsMonday,
          ),
          CalendarView.agenda => _AgendaView(
            maxEvents: size == WidgetSize.large
                ? options.maxEvents + 2
                : options.maxEvents,
            now: now,
          ),
        };
      },
    );
  }
}

class _TodayView extends StatelessWidget {
  const _TodayView({required this.now});

  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final tag = context.localeTag;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: style.crossAxis,
      children: [
        FlexText(
          DateFormat('EEEE', tag).format(now).toUpperCase(),
          style.style(13, accented: true, weight: FontWeight.w700),
        ),
        FlexText(
          DateFormat('d', tag).format(now),
          style.style(76, weight: FontWeight.w300),
        ),
        FlexText(
          DateFormat.yMMMM(tag).format(now),
          style.style(14, secondary: true),
        ),
      ],
    );
  }
}

class _MonthView extends StatelessWidget {
  const _MonthView({required this.now, required this.weekStartsMonday});

  final DateTime now;
  final bool weekStartsMonday;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final tag = context.localeTag;
    final first = DateTime(now.year, now.month);
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    final startWeekday = weekStartsMonday ? DateTime.monday : DateTime.sunday;
    final leading = (first.weekday - startWeekday) % 7;
    final headerDays = [
      for (var i = 0; i < 7; i++)
        DateFormat(
          'EEEEE',
          tag,
        ).format(first.subtract(Duration(days: leading - i))),
    ];
    final cells = <int?>[
      ...List<int?>.filled(leading, null),
      for (var day = 1; day <= daysInMonth; day++) day,
    ];
    while (cells.length % 7 != 0) {
      cells.add(null);
    }

    Widget cell(String text, {bool header = false, bool today = false}) =>
        Expanded(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: today
                  ? BoxDecoration(color: style.accent, shape: BoxShape.circle)
                  : null,
              child: Text(
                text,
                style: style.style(
                  header ? 10 : 12,
                  secondary: header,
                  weight: today || header ? FontWeight.w700 : null,
                ),
              ),
            ),
          ),
        );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FitText(
          DateFormat('MMMM', tag).format(now),
          style.style(15, accented: true, weight: FontWeight.w700),
          alignment: AlignmentDirectional.centerStart,
        ),
        const SizedBox(height: 4),
        Expanded(
          child: Column(
            children: [
              Expanded(
                child: Row(
                  children: [for (final d in headerDays) cell(d, header: true)],
                ),
              ),
              for (var week = 0; week < cells.length ~/ 7; week++)
                Expanded(
                  child: Row(
                    children: [
                      for (final day in cells.skip(week * 7).take(7))
                        cell(day?.toString() ?? '', today: day == now.day),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AgendaView extends StatelessWidget {
  const _AgendaView({required this.maxEvents, this.now});

  final int maxEvents;
  final DateTime? now;

  @override
  Widget build(BuildContext context) {
    final style = WidgetStyleScope.of(context);
    final all = PreviewEnvironment.dataOf(context).events;
    final scale = style.textScale;
    final rowHeight = 10 + 26 * 1.15 * scale;
    final headerHeight = 10 + 13 * 1.15 * scale;
    return LayoutBuilder(
      builder: (context, constraints) {
        final room = constraints.maxHeight - (now != null ? headerHeight : 0);
        final fits = (room / rowHeight).floor().clamp(0, all.length);
        final events = all.take(fits < maxEvents ? fits : maxEvents);
        return _list(context, style, events);
      },
    );
  }

  Widget _list(
    BuildContext context,
    WidgetVisualStyle style,
    Iterable<SampleEvent> events,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (now != null) ...[
          Text(
            context.l10n.previewUpNext,
            style: style.style(13, accented: true, weight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
        ],
        for (final event in events)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Row(
              children: [
                Container(
                  width: 3,
                  height: 30,
                  decoration: BoxDecoration(
                    color: style.accent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        event.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: style.style(14, weight: FontWeight.w600),
                      ),
                      Text(event.time, style: style.style(12, secondary: true)),
                    ],
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
