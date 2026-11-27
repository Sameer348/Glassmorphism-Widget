import 'dart:async';

import 'package:flutter/foundation.dart';

/// Delays an action until input settles (e.g. search typing).
class Debouncer {
  Debouncer({this.duration = const Duration(milliseconds: 250)});

  final Duration duration;
  Timer? _timer;

  void run(VoidCallback action) {
    _timer?.cancel();
    _timer = Timer(duration, action);
  }

  void dispose() => _timer?.cancel();
}
