import 'dart:convert';

import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/core/utils/color_hex.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/models/widget_config.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/models/widget_options.dart';
import 'package:glassform/models/widget_size.dart';
import 'package:glassform/models/widget_style.dart';
import 'package:glassform/models/widget_type.dart';

void main() {
  final now = DateTime.utc(2026, 1, 2, 3, 4, 5);

  group('WidgetConfig JSON', () {
    test('round-trips every catalog definition through a JSON string', () {
      for (final definition in WidgetCatalog.all) {
        for (final size in definition.supportedSizes) {
          final config = definition.createConfig(id: 'x', now: now, size: size);
          final decoded = WidgetConfig.fromJson(
            jsonDecode(jsonEncode(config.toJson())) as Map<String, Object?>,
          );
          expect(
            decoded.copyWith(updatedAt: config.updatedAt),
            config,
            reason: '${definition.id} $size',
          );
          expect(decoded.updatedAt.isAtSameMomentAs(config.updatedAt), isTrue);
        }
      }
    });

    test('uses the documented platform-neutral shape', () {
      final config = WidgetCatalog.all.first.createConfig(id: 'abc', now: now);
      final json =
          jsonDecode(jsonEncode(config.toJson())) as Map<String, Object?>;

      expect(json['schemaVersion'], kWidgetConfigSchemaVersion);
      expect(json['id'], 'abc');
      expect(json['type'], 'digitalClock');
      expect(json['size'], 'small');
      final glass = json['glass']! as Map<String, Object?>;
      expect(glass['tint'], matches(RegExp(r'^#[0-9A-F]{8}$')));
      final options = json['options']! as Map<String, Object?>;
      expect(options['kind'], 'clock');
      expect(json['updatedAt'], '2026-01-02T03:04:05.000Z');
    });

    test('always writes updatedAt in UTC, even for local times', () {
      final local = DateTime(2026, 11, 26, 14, 15, 30);
      final config = WidgetCatalog.all.first.createConfig(id: 'a', now: local);
      final written = config.toJson()['updatedAt']! as String;
      expect(written, endsWith('Z'));
      expect(DateTime.parse(written), local.toUtc());
    });

    test('still reads older offset-less timestamps', () {
      final json =
          WidgetCatalog.all.first.createConfig(id: 'a', now: now).toJson()
            ..['updatedAt'] = '2026-11-26T14:15:30.165277';
      expect(
        WidgetConfig.fromJson(json).updatedAt,
        DateTime(2026, 11, 26, 14, 15, 30, 165, 277),
      );
    });

    test('fills defaults for fields missing from older documents', () {
      final config = WidgetConfig.fromJson({
        'schemaVersion': 1,
        'id': 'a',
        'widgetId': 'clock_analog',
        'type': 'analogClock',
        'size': 'small',
        'name': 'Analog',
        'options': {'kind': 'clock'},
        'updatedAt': '2026-01-01T00:00:00.000Z',
      });
      expect(config.glass, const GlassStyle());
      expect(config.options, const WidgetOptions.clock());
      expect(config.type, WidgetType.analogClock);
      expect(config.size, WidgetSize.small);
    });

    test('rejects an unknown options kind', () {
      expect(
        () => WidgetOptions.fromJson({'kind': 'teleporter'}),
        throwsA(isA<Exception>()),
      );
    });
  });

  group('color hex', () {
    test('round-trips ARGB colors', () {
      const color = Color(0x80FF6FAE);
      expect(colorToHex(color), '#80FF6FAE');
      expect(colorFromHex('#80FF6FAE'), color);
    });

    test('accepts RRGGBB as opaque', () {
      expect(colorFromHex('#FF0000'), const Color(0xFFFF0000));
    });

    test('rejects malformed values', () {
      expect(() => colorFromHex('#12'), throwsFormatException);
      expect(() => colorFromHex('#GGGGGG'), throwsFormatException);
    });
  });
}
