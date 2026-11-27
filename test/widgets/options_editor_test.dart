import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/features/widget_editor/presentation/options_editor.dart';
import 'package:glassform/models/widget_options.dart';
import 'package:glassform/widgets/glass/glass_chip.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

/// Every control in every options family must change the design.
void main() {
  // One catalog widget per options family.
  final families = <Type, WidgetOptions>{
    for (final definition in WidgetCatalog.all)
      definition.defaultOptions.runtimeType: definition.defaultOptions,
  };

  test('the catalog covers every options family', () {
    expect(families.length, 13);
  });

  for (final MapEntry(key: type, value: initial) in families.entries) {
    testWidgets('$type: every control changes the design', (tester) async {
      setSurface(tester, const Size(420, 2400));
      final harness = await TestHarness.create();
      var current = initial;
      final changes = <WidgetOptions>[];
      Future<void> pump() => tester.pumpWidget(
        testApp(
          SingleChildScrollView(
            child: OptionsEditor(
              options: current,
              onChanged: (o) {
                changes.add(o);
                current = o;
              },
            ),
          ),
          overrides: harness.overrides,
        ),
      );
      await pump();
      await tester.pumpAndSettle();

      var interactions = 0;
      Future<void> expectChange(String what) async {
        await tester.pump(const Duration(milliseconds: 400)); // debounce
        expect(changes, isNotEmpty, reason: '$type: $what did nothing');
        changes.clear();
        interactions++;
        await pump();
        await tester.pumpAndSettle();
      }

      for (var i = 0; i < find.byType(Switch).evaluate().length; i++) {
        await tester.tap(find.byType(Switch).at(i));
        await expectChange('switch $i');
      }
      final chipLabels = tester
          .widgetList<GlassChip>(find.byType(GlassChip))
          .where((chip) => !chip.selected)
          .map((chip) => chip.label)
          .toList();
      for (final label in chipLabels) {
        final chip = find.widgetWithText(GlassChip, label);
        if (chip.evaluate().isEmpty) continue; // the row changed meanwhile
        await tester.tap(chip.first);
        await expectChange('chip "$label"');
      }
      for (var i = 0; i < find.byType(Slider).evaluate().length; i++) {
        await tester.drag(find.byType(Slider).at(i), const Offset(120, 0));
        await expectChange('slider $i');
      }
      for (var i = 0; i < find.byType(TextField).evaluate().length; i++) {
        await tester.enterText(find.byType(TextField).at(i), 'Test $i');
        await expectChange('text field $i');
      }
      // Families with only pickers/dialogs (place, date, photos) are covered
      // in their own tests; everything else must have had controls.
      if (initial is! PhotoOptions) {
        expect(interactions, greaterThan(0), reason: '$type has no controls');
      }
    });
  }
}
