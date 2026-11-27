import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/features/installed_widgets/presentation/installed_screen.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/repositories/native_widget_repository.dart';
import 'package:glassform/widgets/common/widget_preview_card.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

Future<TestHarness> _harness({required bool assignable}) async {
  final harness = await TestHarness.create();
  await harness.repository.saveConfiguration(
    WidgetCatalog.all
        .firstWhere((w) => w.id == 'battery_ring')
        .createConfig(id: 'ring', now: kTestNow),
  );
  harness.nativeWidgets
    ..assignable = assignable
    ..placed = const [
      PlacedWidget(id: 7, kind: NativeWidgetKind.battery, designId: 'ring'),
      PlacedWidget(id: 8, kind: NativeWidgetKind.weather),
    ];
  return harness;
}

void main() {
  testWidgets('Android: lists placed widgets and switches a design', (
    tester,
  ) async {
    setSurface(tester, kPhone);
    final harness = await _harness(assignable: true);
    await tester.pumpWidget(
      testApp(const InstalledScreen(), overrides: harness.overrides),
    );
    await tester.pumpAndSettle();

    // Section header plus the saved design's "on Home Screen" status.
    expect(find.text('On your Home Screen'), findsNWidgets(2));
    expect(find.text('Glass Battery'), findsOneWidget);
    expect(
      find.text('Battery Ring'),
      findsWidgets,
    ); // design shown + saved tile
    expect(find.text('Glass Weather'), findsOneWidget);
    expect(find.text('Default look'), findsOneWidget);

    await tester.tap(find.text('Change').first);
    await tester.pumpAndSettle();
    expect(find.text('Design for Glass Battery'), findsOneWidget);
    await tester.tap(find.text('Default look').last);
    await tester.pumpAndSettle();

    expect(harness.nativeWidgets.assignments, [(7, null)]);
  });

  testWidgets('iOS: explains Edit Widget and offers no Change button', (
    tester,
  ) async {
    setSurface(tester, kPhone);
    final harness = await _harness(assignable: false);
    await tester.pumpWidget(
      testApp(const InstalledScreen(), overrides: harness.overrides),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('tap Edit Widget'), findsOneWidget);
    expect(find.text('Change'), findsNothing);
  });

  testWidgets('catalog card heart toggles a favorite', (tester) async {
    final harness = await TestHarness.create();
    await tester.pumpWidget(
      testApp(
        Center(
          child: SizedBox(
            width: 200,
            height: 250,
            child: WidgetPreviewCard(
              definition: WidgetCatalog.all.first,
              onTap: () {},
            ),
          ),
        ),
        overrides: harness.overrides,
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Add to favorites'));
    await tester.pumpAndSettle();
    expect(harness.prefs.getStringList('favorite_widget_ids'), [
      WidgetCatalog.all.first.id,
    ]);
    expect(find.byTooltip('Remove from favorites'), findsOneWidget);
  });
}
