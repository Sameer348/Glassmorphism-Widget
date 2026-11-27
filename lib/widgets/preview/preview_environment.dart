import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/preview_data.dart';
import '../../l10n/app_localizations.dart';

/// Fixed preview time. Null (default) means a live clock; tests override
/// it for deterministic, timer-free previews.
final previewClockProvider = Provider<DateTime?>((ref) => null);

/// Supplies sample data and the clock to previews. Tests pin [fixedTime]
/// for deterministic output; the app leaves it null for a live clock.
class PreviewEnvironment extends InheritedWidget {
  const PreviewEnvironment({
    super.key,
    required super.child,
    this.data,
    this.fixedTime,
  });

  /// Pinned sample data; null means the sample localized for the locale.
  final PreviewData? data;
  final DateTime? fixedTime;

  static PreviewEnvironment of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<PreviewEnvironment>() ??
      const PreviewEnvironment(child: SizedBox.shrink());

  static final Map<String, PreviewData> _localized = {};

  /// Sample data for previews in the current locale.
  static PreviewData dataOf(BuildContext context) {
    final pinned = of(context).data;
    if (pinned != null) return pinned;
    final l10n = Localizations.of<AppLocalizations>(context, AppLocalizations);
    if (l10n == null) return PreviewData.sample;
    return _localized.putIfAbsent(
      l10n.localeName,
      () => PreviewData.sample.localized(l10n),
    );
  }

  @override
  bool updateShouldNotify(PreviewEnvironment oldWidget) =>
      data != oldWidget.data || fixedTime != oldWidget.fixedTime;
}

/// Rebuilds [builder] on each minute (or second) boundary only, so live
/// clocks cost one cheap rebuild per tick of the widget that shows them.
class LiveTime extends StatefulWidget {
  const LiveTime({super.key, required this.builder, this.everySecond = false});

  final Widget Function(BuildContext context, DateTime now) builder;
  final bool everySecond;

  @override
  State<LiveTime> createState() => _LiveTimeState();
}

class _LiveTimeState extends State<LiveTime> {
  Timer? _timer;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _schedule();
  }

  @override
  void didUpdateWidget(LiveTime oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.everySecond != widget.everySecond) _schedule();
  }

  void _schedule() {
    _timer?.cancel();
    if (PreviewEnvironment.of(context).fixedTime != null) return;
    final now = DateTime.now();
    final delay = widget.everySecond
        ? Duration(milliseconds: 1000 - now.millisecond)
        : Duration(seconds: 60 - now.second, milliseconds: -now.millisecond);
    _timer = Timer(delay, () {
      if (!mounted) return;
      setState(() {});
      _schedule();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(
    context,
    PreviewEnvironment.of(context).fixedTime ?? DateTime.now(),
  );
}
