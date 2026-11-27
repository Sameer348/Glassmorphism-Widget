import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/errors/app_error.dart';
import '../models/widget_config.dart';
import '../models/widget_type.dart';

/// Native widget kinds. Names match `WidgetKind.id` in Kotlin.
enum NativeWidgetKind {
  digitalClock,
  dateClock,
  battery,
  weather,
  calendar,
  photo;

  /// The native widget that renders designs of [type], if any.
  static NativeWidgetKind? forType(WidgetType type) => switch (type) {
    WidgetType.digitalClock || WidgetType.clock => digitalClock,
    WidgetType.date => dateClock,
    WidgetType.battery => battery,
    WidgetType.weather => weather,
    WidgetType.calendar => calendar,
    WidgetType.photo => photo,
    _ => null,
  };
}

/// A Glassform widget currently on the Home Screen.
@immutable
class PlacedWidget {
  const PlacedWidget({required this.id, required this.kind, this.designId});

  final int id;
  final NativeWidgetKind? kind;

  /// Saved design it shows, or null for the default look.
  final String? designId;
}

/// Calendar permission as the platform reports it.
enum CalendarAccess { granted, denied, notDetermined, unavailable }

/// Talks to the native Home Screen widget layer. Data stays in the app's
/// own process and storage; nothing is sent over a network.
abstract interface class NativeWidgetRepository {
  /// Whether this platform has native widgets for [type] yet.
  bool supports(WidgetType type);

  /// Shares saved designs with native widgets and refreshes them.
  Future<void> syncDesigns(List<WidgetConfig> configs);

  Future<List<PlacedWidget>> placedWidgets();

  /// Whether the app can change which design a placed widget shows.
  /// Android: yes. iOS: no; the user picks it under Edit Widget.
  bool get canAssignDesigns;

  /// Points a placed widget at [designId] (null = default look).
  Future<bool> assignDesign(int widgetId, String? designId);

  /// Whether the launcher lets the app ask to place a widget.
  Future<bool> canRequestPin();

  /// Asks the launcher to place a widget showing [designId]. Returns false
  /// when the launcher declines or cannot do it; the user then adds the
  /// widget from the launcher's widget picker.
  Future<bool> requestPin(NativeWidgetKind kind, {String? designId});

  /// Directory where photos for widgets are stored, readable by the widget
  /// process (Android files dir, iOS App Group). Null if unsupported.
  Future<String?> photoDirectory();

  /// Re-encodes the picked image at [sourcePath] into the photo directory:
  /// downscaled, orientation applied, and saved as a JPEG **without any
  /// metadata** (no EXIF, GPS location or camera details). Returns the new
  /// file name.
  Future<String?> importPhoto(String sourcePath);

  Future<CalendarAccess> calendarAccess();

  /// Shows the system calendar permission prompt. Call only after the user
  /// asked for events and saw why access is needed.
  Future<CalendarAccess> requestCalendarAccess();
}

/// Android and iOS implementation over a platform channel. Kotlin
/// (`FlutterWidgetBridge`) and Swift (`WidgetBridge`) implement the same
/// methods; iOS reports `canRequestPin` as false because apps can't place
/// widgets there.
class ChannelWidgetRepository implements NativeWidgetRepository {
  const ChannelWidgetRepository();

  @override
  bool get canAssignDesigns => defaultTargetPlatform == TargetPlatform.android;

  @override
  Future<bool> assignDesign(int widgetId, String? designId) async =>
      await _guard<bool?>(
        () => _channel.invokeMethod<bool>('assignDesign', {
          'appWidgetId': widgetId,
          'designId': designId,
        }),
      ) ??
      false;

  static const MethodChannel _channel = MethodChannel(
    'com.qurat.glassform/widgets',
  );

  @override
  bool supports(WidgetType type) => NativeWidgetKind.forType(type) != null;

  @override
  Future<void> syncDesigns(List<WidgetConfig> configs) => _guard(
    () => _channel.invokeMethod<void>('syncDesigns', {
      'document': encodeDesignsDocument(configs, supports),
    }),
  );

  @override
  Future<List<PlacedWidget>> placedWidgets() async {
    final raw = await _guard(
      () => _channel.invokeListMethod<Map<Object?, Object?>>('placedWidgets'),
    );
    return [
      for (final entry in raw ?? const <Map<Object?, Object?>>[])
        if (entry['appWidgetId'] case final int id)
          PlacedWidget(
            id: id,
            kind: NativeWidgetKind.values
                .where((k) => k.name == entry['kind'])
                .firstOrNull,
            designId: entry['designId'] as String?,
          ),
    ];
  }

  @override
  Future<bool> canRequestPin() async =>
      await _guard<bool?>(() => _channel.invokeMethod<bool>('canRequestPin')) ??
      false;

  @override
  Future<bool> requestPin(NativeWidgetKind kind, {String? designId}) async =>
      await _guard<bool?>(
        () => _channel.invokeMethod<bool>('requestPin', {
          'kind': kind.name,
          'designId': designId,
        }),
      ) ??
      false;

  @override
  Future<String?> photoDirectory() =>
      _guard(() => _channel.invokeMethod<String>('photoDirectory'));

  @override
  Future<String?> importPhoto(String sourcePath) => _guard(
    () => _channel.invokeMethod<String>('importPhoto', {'path': sourcePath}),
  );

  @override
  Future<CalendarAccess> calendarAccess() async => _access(
    await _guard(() => _channel.invokeMethod<String>('calendarAccess')),
  );

  @override
  Future<CalendarAccess> requestCalendarAccess() async => _access(
    await _guard(() => _channel.invokeMethod<String>('requestCalendarAccess')),
  );

  static CalendarAccess _access(String? name) =>
      CalendarAccess.values.firstWhere(
        (a) => a.name == name,
        orElse: () => CalendarAccess.unavailable,
      );

  Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on PlatformException catch (error) {
      throw WidgetError(
        'Native widget call failed: ${error.code}',
        cause: error,
      );
    } on MissingPluginException catch (error) {
      throw WidgetError('Native widgets unavailable', cause: error);
    }
  }
}

/// Platforms without native widgets (web, desktop).
class UnsupportedWidgetRepository implements NativeWidgetRepository {
  const UnsupportedWidgetRepository();

  @override
  bool get canAssignDesigns => false;

  @override
  Future<bool> assignDesign(int widgetId, String? designId) async => false;

  @override
  bool supports(WidgetType type) => false;

  @override
  Future<void> syncDesigns(List<WidgetConfig> configs) async {}

  @override
  Future<List<PlacedWidget>> placedWidgets() async => const [];

  @override
  Future<bool> canRequestPin() async => false;

  @override
  Future<bool> requestPin(NativeWidgetKind kind, {String? designId}) async =>
      false;

  @override
  Future<String?> photoDirectory() async => null;

  @override
  Future<String?> importPhoto(String sourcePath) async => null;

  @override
  Future<CalendarAccess> calendarAccess() async => CalendarAccess.unavailable;

  @override
  Future<CalendarAccess> requestCalendarAccess() async =>
      CalendarAccess.unavailable;
}

/// The document native widgets read: `{"schemaVersion": 1, "designs": {id: config}}`.
/// Only designs a native widget can show are included.
String encodeDesignsDocument(
  List<WidgetConfig> configs,
  bool Function(WidgetType type) include,
) => jsonEncode({
  'schemaVersion': kWidgetConfigSchemaVersion,
  'designs': {
    for (final config in configs)
      if (include(config.type)) config.id: config.toJson(),
  },
});

final nativeWidgetRepositoryProvider = Provider<NativeWidgetRepository>((ref) {
  if (!kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS)) {
    return const ChannelWidgetRepository();
  }
  return const UnsupportedWidgetRepository();
});
