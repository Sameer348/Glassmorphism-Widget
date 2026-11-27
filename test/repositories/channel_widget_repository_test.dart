import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/core/errors/app_error.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/models/widget_type.dart';
import 'package:glassform/repositories/native_widget_repository.dart';

import '../helpers/test_harness.dart';

/// The Dart side of the native bridge, against a mocked channel: method
/// names, payloads and result mapping must match what Kotlin and Swift
/// implement (FlutterWidgetBridge.kt, WidgetBridge.swift).
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const channel = MethodChannel('com.qurat.glassform/widgets');
  const repo = ChannelWidgetRepository();
  final calls = <MethodCall>[];
  late Object? Function(MethodCall call) answer;

  setUp(() {
    calls.clear();
    answer = (_) => null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          return answer(call);
        });
  });

  tearDown(
    () => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null),
  );

  test('syncDesigns sends only designs a native widget can show', () async {
    final clock = WidgetCatalog.all
        .firstWhere((d) => d.id == 'clock_minimal_digital')
        .createConfig(id: 'c1', now: kTestNow);
    final quote = WidgetCatalog.all
        .firstWhere((d) => d.type == WidgetType.quote)
        .createConfig(id: 'q1', now: kTestNow);
    await repo.syncDesigns([clock, quote]);

    expect(calls.single.method, 'syncDesigns');
    final document = jsonDecode(
      (calls.single.arguments as Map)['document'] as String,
    ) as Map<String, Object?>;
    expect(document['schemaVersion'], 1);
    expect((document['designs']! as Map).keys, ['c1']);
  });

  test(
    'placedWidgets maps kinds, keeps unknown ones, skips entries without an id',
    () async {
      answer = (_) => [
        {'appWidgetId': 7, 'kind': 'battery', 'designId': 'b1'},
        {'appWidgetId': 8, 'kind': 'digitalClock'},
        {'kind': 'weather'}, // no id
        {'appWidgetId': 9, 'kind': 'somethingNew'}, // unknown kind
      ];
      final placed = await repo.placedWidgets();
      expect(placed.map((p) => p.id), [7, 8, 9]);
      expect(placed[0].kind, NativeWidgetKind.battery);
      expect(placed[0].designId, 'b1');
      expect(placed[1].kind, NativeWidgetKind.digitalClock);
      expect(placed[1].designId, isNull);
      // A kind from a newer native build is listed, just without a type.
      expect(placed[2].kind, isNull);
    },
  );

  test('requestPin and assignDesign send kind and design ids', () async {
    answer = (_) => true;
    expect(
      await repo.requestPin(NativeWidgetKind.weather, designId: 'w1'),
      isTrue,
    );
    await repo.assignDesign(12, null);
    expect(calls[0].method, 'requestPin');
    expect(calls[0].arguments, {'kind': 'weather', 'designId': 'w1'});
    expect(calls[1].method, 'assignDesign');
    expect((calls[1].arguments as Map)['appWidgetId'], 12);
    expect((calls[1].arguments as Map)['designId'], isNull);
  });

  test('null answers fall back safely', () async {
    expect(await repo.canRequestPin(), isFalse);
    expect(await repo.photoDirectory(), isNull);
    expect(await repo.calendarAccess(), CalendarAccess.unavailable);
  });

  test('calendar access names map to the enum', () async {
    for (final access in CalendarAccess.values) {
      answer = (_) => access.name;
      expect(await repo.calendarAccess(), access);
      expect(await repo.requestCalendarAccess(), access);
    }
  });

  test('importPhoto passes the source path', () async {
    answer = (_) => 'copy.jpg';
    expect(await repo.importPhoto('/tmp/picked.heic'), 'copy.jpg');
    expect(calls.single.arguments, {'path': '/tmp/picked.heic'});
  });

  test('platform errors become WidgetError', () async {
    answer = (_) => throw PlatformException(code: 'no_app_group');
    await expectLater(repo.syncDesigns(const []), throwsA(isA<WidgetError>()));
  });

  test('a missing plugin becomes WidgetError', () async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
    await expectLater(repo.placedWidgets(), throwsA(isA<WidgetError>()));
  });
}
