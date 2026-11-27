import 'dart:async';

import 'package:flutter/foundation.dart';

import '../logging/app_logger.dart';
import '../storage/document_store.dart';

/// One recorded warning or error. Holds no personal content: text is
/// scrubbed by [scrubDiagnosticText] and stack traces keep only Glassform's
/// own code locations.
@immutable
class DiagnosticEntry {
  const DiagnosticEntry({
    required this.time,
    required this.level,
    required this.tag,
    required this.message,
    this.error,
    this.frames = const [],
  });

  factory DiagnosticEntry.fromJson(JsonMap json) => DiagnosticEntry(
    time: DateTime.parse(json['time']! as String).toLocal(),
    level: LogLevel.values.byName(json['level']! as String),
    tag: json['tag']! as String,
    message: json['message']! as String,
    error: json['error'] as String?,
    frames: [for (final f in (json['frames'] as List<Object?>?) ?? []) '$f'],
  );

  final DateTime time;
  final LogLevel level;
  final String tag;
  final String message;
  final String? error;
  final List<String> frames;

  JsonMap toJson() => {
    'time': time.toUtc().toIso8601String(),
    'level': level.name,
    'tag': tag,
    'message': message,
    'error': ?error,
    if (frames.isNotEmpty) 'frames': frames,
  };
}

/// Local-only record of recent warnings and errors, so a user can see what
/// went wrong and choose to share it. Never transmitted by the app.
class DiagnosticsLog extends ChangeNotifier {
  DiagnosticsLog({this._store, DateTime Function()? clock})
    : _clock = clock ?? DateTime.now;

  static const int maxEntries = 50;
  static const Duration maxAge = Duration(days: 30);

  final DocumentStore? _store;
  final DateTime Function() _clock;
  final List<DiagnosticEntry> _entries = [];
  Future<void> _pending = Future.value();
  bool _recording = false;

  /// Newest first.
  List<DiagnosticEntry> get entries => List.unmodifiable(_entries.reversed);

  Future<void> load() async {
    final store = _store;
    if (store == null) return;
    try {
      final raw = (await store.read())?['entries'];
      if (raw is! List<Object?>) return;
      final cutoff = _clock().subtract(maxAge);
      final loaded = [
        for (final item in raw)
          if (item is Map<String, Object?>) ?_tryParse(item),
      ].where((e) => e.time.isAfter(cutoff));
      // Entries recorded before load finished stay after older ones.
      _entries.insertAll(0, loaded);
      _trim();
      notifyListeners();
    } on Object catch (error) {
      // Not through AppLogger: that would record into this log.
      debugPrint('Diagnostics log unreadable: ${error.runtimeType}');
    }
  }

  /// Sink for [AppLogger]: records warnings and errors.
  void record(
    LogLevel level,
    String tag,
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    if (level.index < LogLevel.warning.index || _recording) return;
    _recording = true;
    try {
      _entries.add(
        DiagnosticEntry(
          time: _clock(),
          level: level,
          tag: tag,
          message: scrubDiagnosticText(message),
          error: error == null ? null : describeError(error),
          frames: ownFrames(stackTrace),
        ),
      );
      _trim();
      notifyListeners();
      _save();
    } finally {
      _recording = false;
    }
  }

  Future<void> clear() async {
    _entries.clear();
    notifyListeners();
    final store = _store;
    if (store == null) return;
    _pending = _pending.then((_) async {
      try {
        await store.clear();
      } on Object catch (error) {
        debugPrint('Diagnostics log not cleared: ${error.runtimeType}');
      }
    });
    await _pending;
  }

  /// Plain-text report for the user to copy. Contains only what the
  /// Diagnostics screen shows.
  String report({required String platform}) {
    final buffer = StringBuffer()
      ..writeln('Glassform diagnostics')
      ..writeln('Platform: $platform')
      ..writeln('Entries: ${_entries.length}')
      ..writeln();
    for (final entry in entries) {
      buffer.writeln(
        '${entry.time.toUtc().toIso8601String()} '
        '${entry.level.name.toUpperCase()} [${entry.tag}] ${entry.message}',
      );
      if (entry.error != null) buffer.writeln('  ${entry.error}');
      for (final frame in entry.frames) {
        buffer.writeln('    at $frame');
      }
    }
    return buffer.toString();
  }

  /// Waits for pending writes (tests).
  @visibleForTesting
  Future<void> flush() => _pending;

  void _trim() {
    if (_entries.length > maxEntries) {
      _entries.removeRange(0, _entries.length - maxEntries);
    }
  }

  void _save() {
    final store = _store;
    if (store == null) return;
    final snapshot = {
      'schemaVersion': 1,
      'entries': [for (final e in _entries) e.toJson()],
    };
    _pending = _pending.then((_) async {
      try {
        await store.write(snapshot);
      } on Object catch (error) {
        debugPrint('Diagnostics log not saved: ${error.runtimeType}');
      }
    });
  }

  static DiagnosticEntry? _tryParse(JsonMap json) {
    try {
      return DiagnosticEntry.fromJson(json);
    } on Object {
      return null;
    }
  }
}

/// Error type plus a scrubbed first line of its message.
String describeError(Object error) {
  final type = error.runtimeType.toString();
  final text = scrubDiagnosticText(error.toString());
  return text.isEmpty || text == type ? type : '$type: $text';
}

/// Removes anything that could be personal from a log line: quoted text
/// (which may hold a user's own notes or event titles), decimal numbers
/// (coordinates), URL queries, file paths, email addresses and long
/// token-like strings. Keeps the first line only, capped in length.
String scrubDiagnosticText(String text) {
  var line = text.split('\n').first.trim();
  line = line
      .replaceAll(RegExp(r'"[^"]*"'), '"…"')
      .replaceAll(RegExp(r'\S+@\S+\.\w+'), '<email>')
      .replaceAllMapped(
        RegExp(r'(https?://[^\s?#]+)[?#]\S*'),
        (m) => '${m[1]}?<query>',
      )
      .replaceAll(RegExp(r'(?<![\w:/])(?:/[^\s/:]+){2,}/?'), '<path>')
      .replaceAll(RegExp(r'-?\d+\.\d+'), '<n>')
      .replaceAll(RegExp(r'[A-Za-z0-9_\-+/=]{32,}'), '<token>');
  return line.length <= 240 ? line : '${line.substring(0, 239)}…';
}

/// Glassform's own frames from [stackTrace], as `member (file:line)`.
/// Framework and plugin frames, and anything with data, are dropped.
List<String> ownFrames(StackTrace? stackTrace, {int max = 6}) {
  if (stackTrace == null) return const [];
  final pattern = RegExp(
    r'^#\d+\s+(.+?) \(package:glassform/([^:)]+):(\d+)(?::\d+)?\)$',
  );
  return [
    for (final line in stackTrace.toString().split('\n'))
      if (pattern.firstMatch(line.trim()) case final m?)
        '${m[1]} (${m[2]}:${m[3]})',
  ].take(max).toList();
}
