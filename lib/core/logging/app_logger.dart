import 'dart:developer' as developer;

import 'package:flutter/foundation.dart';

import '../errors/app_error.dart';

enum LogLevel { debug, info, warning, error }

/// Receives every log call before level filtering.
typedef LogSink = void Function(
  LogLevel level,
  String tag,
  String message, [
  Object? error,
  StackTrace? stackTrace,
]);

/// Local-only structured logger.
///
/// Logs go to the platform console and, through [sink], to the on-device
/// diagnostics log. They are never transmitted anywhere.
/// Debug builds log everything; release builds log warnings and errors only.
///
/// Never pass personal data here: no locations, calendar events, photos,
/// health data, contacts, tokens or keys. Log ids and error types instead.
abstract final class AppLogger {
  static LogLevel minimumLevel = kReleaseMode
      ? LogLevel.warning
      : LogLevel.debug;

  /// Local recorder for warnings and errors (the diagnostics log).
  static LogSink? sink;

  static void debug(String tag, String message) =>
      _log(LogLevel.debug, tag, message);

  static void info(String tag, String message) =>
      _log(LogLevel.info, tag, message);

  static void warning(String tag, String message, [Object? error]) =>
      _log(LogLevel.warning, tag, message, error);

  static void error(
    String tag,
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) => _log(LogLevel.error, tag, message, error, stackTrace);

  static void _log(
    LogLevel level,
    String tag,
    String message, [
    Object? error,
    StackTrace? stackTrace,
  ]) {
    sink?.call(level, tag, message, error, stackTrace);
    if (level.index < minimumLevel.index) return;
    if (kDebugMode) {
      final cause = error is AppError && error.cause != null
          ? ' (cause: ${error.cause})'
          : '';
      debugPrint(
        '[$tag] ${level.name}: $message${error == null ? '' : ' $error$cause'}',
      );
    }
    developer.log(
      '[${level.name.toUpperCase()}] $message',
      name: 'glassform.$tag',
      level: switch (level) {
        LogLevel.debug => 500,
        LogLevel.info => 800,
        LogLevel.warning => 900,
        LogLevel.error => 1000,
      },
      error: error,
      // Stack traces stay out of release logs.
      stackTrace: kReleaseMode ? null : stackTrace,
    );
  }
}
