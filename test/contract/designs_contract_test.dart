import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/models/widget_config.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/models/widget_options.dart';
import 'package:glassform/models/widget_style.dart';
import 'package:glassform/repositories/native_widget_repository.dart';

/// The shared JSON contract between the app and the native widgets.
///
/// `test/fixtures/contract/designs_v1.json` is what Dart sends to native
/// code. This test pins the Dart side to it byte for byte; the Kotlin test
/// `DesignsContractTest` parses the same file. Changing the format means
/// changing both sides and regenerating the fixture deliberately:
///
///     UPDATE_CONTRACT=1 flutter test test/contract
const _fixture = 'test/fixtures/contract/designs_v1.json';

/// Fixed UTC time so the fixture doesn't depend on the machine's time zone.
final _when = DateTime.utc(2026, 3, 14, 9, 41);

WidgetConfig _design(
  String widgetId,
  WidgetConfig Function(WidgetConfig) edit,
) => edit(
  WidgetCatalog.all
      .firstWhere((d) => d.id == widgetId)
      .createConfig(id: 'contract_$widgetId', now: _when),
);

/// One customized design per native widget kind, with non-default values.
List<WidgetConfig> contractDesigns() => [
  _design(
    'clock_minimal_digital',
    (c) => c.copyWith(
      name: 'Night clock',
      options: const WidgetOptions.clock(
        timeFormat: TimeFormat.h24,
        showSeconds: true,
      ),
      colors: c.colors.copyWith(text: const Color(0xFF38C6F4)),
      typography: c.typography.copyWith(
        font: WidgetFont.serif,
        weight: WidgetFontWeight.bold,
        scale: 1.2,
      ),
      layout: c.layout.copyWith(alignment: WidgetAlignment.end),
    ),
  ),
  _design('clock_date_time', (c) => c.copyWith(name: 'Desk')),
  _design(
    'battery_ring',
    (c) => c.copyWith(
      options: const WidgetOptions.battery(
        display: BatteryDisplay.ring,
        showChargingStatus: false,
      ),
      glass: c.glass.copyWith(opacity: 0.4, cornerRadius: 12),
    ),
  ),
  _design(
    'weather_current',
    (c) => c.copyWith(
      options: const WidgetOptions.weather(
        unit: TemperatureUnit.fahrenheit,
        placeName: 'Oslo',
        placeCountry: 'NO',
        latitude: 59.91,
        longitude: 10.75,
      ),
    ),
  ),
  _design(
    'calendar_upcoming',
    (c) => c.copyWith(
      options: const WidgetOptions.calendar(
        view: CalendarView.agenda,
        maxEvents: 4,
        weekStartsMonday: false,
      ),
    ),
  ),
  _design(
    'photo_collage',
    (c) => c.copyWith(
      options: const WidgetOptions.photo(
        photoCount: 4,
        photos: ['a.jpg', 'b.jpg'],
      ),
    ),
  ),
];

String _pretty(String json) =>
    '${const JsonEncoder.withIndent('  ').convert(jsonDecode(json))}\n';

void main() {
  test('Dart encodes designs exactly as the shared contract fixture', () {
    const native = ChannelWidgetRepository();
    final encoded = _pretty(
      encodeDesignsDocument(contractDesigns(), native.supports),
    );
    final file = File(_fixture);
    if (Platform.environment['UPDATE_CONTRACT'] == '1') {
      file.writeAsStringSync(encoded);
    }
    expect(
      encoded,
      file.readAsStringSync(),
      reason:
          'The widget JSON contract changed. Update the Kotlin and Swift '
          'parsers, then regenerate with UPDATE_CONTRACT=1.',
    );
  });

  test('the fixture reads back into the same designs', () {
    final document =
        jsonDecode(File(_fixture).readAsStringSync()) as Map<String, Object?>;
    final designs = (document['designs']! as Map<String, Object?>).values
        .map((j) => WidgetConfig.fromJson(j! as Map<String, Object?>))
        .toList();
    expect(designs, hasLength(6));
    for (final (i, design) in designs.indexed) {
      expect(design.toJson(), contractDesigns()[i].toJson());
    }
  });
}
