import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/features/installed_widgets/application/native_widgets_controller.dart';
import 'package:glassform/features/installed_widgets/application/saved_configs_controller.dart';
import 'package:glassform/models/widget_config.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/models/widget_type.dart';
import 'package:glassform/repositories/native_widget_repository.dart';

import '../helpers/test_harness.dart';

WidgetConfig _design(String widgetId, String id) => WidgetCatalog.all
    .firstWhere((w) => w.id == widgetId)
    .createConfig(id: id, now: kTestNow);

void main() {
  test('kinds cover exactly the natively supported widget types', () {
    final supported = WidgetType.values.where(
      (t) => NativeWidgetKind.forType(t) != null,
    );
    expect(
      supported,
      unorderedEquals([
        WidgetType.digitalClock,
        WidgetType.clock,
        WidgetType.date,
        WidgetType.battery,
        WidgetType.weather,
        WidgetType.calendar,
        WidgetType.photo,
      ]),
    );
  });

  test('designs document matches the native contract', () {
    final clock = _design('clock_minimal_digital', 'a');
    final weather = _design('weather_current', 'b');
    final doc = jsonDecode(
      encodeDesignsDocument([clock, weather], (t) => t != WidgetType.weather),
    ) as Map<String, Object?>;

    expect(doc['schemaVersion'], kWidgetConfigSchemaVersion);
    final designs = doc['designs']! as Map<String, Object?>;
    expect(designs.keys, ['a'], reason: 'unsupported types are not shared');
    expect(WidgetConfig.fromJson(designs['a']! as Map<String, Object?>), clock);
  });

  test('saved designs are synced on start and after every change', () async {
    final harness = await TestHarness.create();
    await harness.repository.saveConfiguration(_design('battery_ring', 'x'));
    final container = harness.container();

    container.read(nativeWidgetSyncProvider);
    await container.read(savedConfigsProvider.future);
    await Future<void>.delayed(Duration.zero);
    expect(harness.nativeWidgets.syncs.last.map((c) => c.id), ['x']);

    await container
        .read(savedConfigsProvider.notifier)
        .save(_design('clock_analog', 'y'));
    expect(harness.nativeWidgets.syncs.last.map((c) => c.id), ['y', 'x']);

    await container.read(savedConfigsProvider.notifier).delete('x');
    expect(harness.nativeWidgets.syncs.last.map((c) => c.id), ['y']);
  });

  test('placement counts group placed widgets by design', () async {
    final harness = await TestHarness.create();
    harness.nativeWidgets.placed = const [
      PlacedWidget(id: 1, kind: NativeWidgetKind.battery, designId: 'x'),
      PlacedWidget(id: 2, kind: NativeWidgetKind.battery, designId: 'x'),
      PlacedWidget(id: 3, kind: NativeWidgetKind.digitalClock),
    ];
    final container = harness.container();
    await container.read(placedWidgetsProvider.future);
    expect(container.read(placementCountsProvider), {'x': 2});
  });

  test('unsupported platforms expose no widgets and never pin', () async {
    const repo = UnsupportedWidgetRepository();
    expect(WidgetType.values.where(repo.supports), isEmpty);
    expect(await repo.canRequestPin(), isFalse);
    expect(await repo.requestPin(NativeWidgetKind.battery), isFalse);
  });
}
