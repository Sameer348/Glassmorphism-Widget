import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/app/routes.dart';
import 'package:glassform/features/widget_editor/application/widget_editor_controller.dart';
import 'package:glassform/features/widget_editor/presentation/widget_editor_screen.dart';
import 'package:glassform/l10n/app_localizations.dart';
import 'package:glassform/models/widget_config.dart';
import 'package:glassform/models/widget_options.dart';
import 'package:glassform/widgets/glass/glass_chip.dart';
import 'package:go_router/go_router.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

const _sections = ['Appearance', 'Colors', 'Glass', 'Typography', 'Layout'];

void main() {
  late ProviderContainer container;
  late EditorSession session;

  Future<void> open(
    WidgetTester tester,
    String id, {
    bool premium = false,
  }) async {
    setSurface(tester, const Size(420, 3000));
    final harness = await TestHarness.create(
      prefs: {if (premium) 'dev_mock_premium': true},
    );
    session = EditorSession(definitionId: id);
    await tester.pumpWidget(
      testApp(WidgetEditorScreen(widgetId: id), overrides: harness.overrides),
    );
    await tester.pumpAndSettle();
    container = ProviderScope.containerOf(
      tester.element(find.byType(WidgetEditorScreen)),
    );
  }

  WidgetConfig config() => container.read(widgetEditorProvider(session)).config;

  Future<void> openSection(WidgetTester tester, String name) async {
    final chip = find.widgetWithText(GlassChip, name);
    // The tab bar builds lazily: scroll it until the tab exists.
    await tester.dragUntilVisible(
      chip,
      find
          .byWidgetPredicate(
            (w) => w is ListView && w.scrollDirection == Axis.horizontal,
          )
          .first,
      const Offset(-120, 0),
    );
    await tester.tap(chip);
    await tester.pumpAndSettle();
  }

  for (final id in ['clock_minimal_digital', 'weather_forecast']) {
    testWidgets('$id: every style control changes the design', (tester) async {
      // Premium, so the premium glass styles are applicable too.
      await open(tester, id, premium: true);
      for (final section in _sections) {
        await openSection(tester, section);
        // The section chips themselves are not style controls.
        bool isSectionChip(GlassChip chip) =>
            [..._sections, 'Data', 'Advanced'].contains(chip.label);
        Future<void> expectChange(
          String what,
          Future<void> Function() act,
        ) async {
          final before = config();
          await act();
          await tester.pumpAndSettle();
          expect(
            config(),
            isNot(before),
            reason: '$section: $what did nothing',
          );
        }

        for (var i = 0; i < find.byType(Switch).evaluate().length; i++) {
          await expectChange('switch $i', () async {
            await tester.ensureVisible(find.byType(Switch).at(i));
            await tester.tap(find.byType(Switch).at(i));
          });
        }
        final chips = tester
            .widgetList<GlassChip>(find.byType(GlassChip))
            .where((c) => !c.selected && !isSectionChip(c))
            .map((c) => c.label)
            .toList();
        for (final label in chips) {
          final chip = find.widgetWithText(GlassChip, label);
          if (chip.evaluate().isEmpty) continue;
          await expectChange('chip "$label"', () async {
            await tester.ensureVisible(chip.first);
            await tester.tap(chip.first);
          });
        }
        for (var i = 0; i < find.byType(Slider).evaluate().length; i++) {
          await expectChange('slider $i', () async {
            await tester.ensureVisible(find.byType(Slider).at(i));
            await tester.drag(find.byType(Slider).at(i), const Offset(-150, 0));
          });
        }
      }
      expect(container.read(widgetEditorProvider(session)).hasChanges, isTrue);
    });
  }

  testWidgets('a locked premium style opens Premium instead of applying', (
    tester,
  ) async {
    setSurface(tester, const Size(420, 3000));
    final harness = await TestHarness.create();
    const id = 'clock_minimal_digital';
    session = const EditorSession(definitionId: id);
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, _) => const WidgetEditorScreen(widgetId: id),
        ),
        GoRoute(
          path: Routes.premium,
          builder: (_, _) => const Scaffold(body: Text('PREMIUM PAGE')),
        ),
      ],
    );
    await tester.pumpWidget(
      ProviderScope(
        overrides: harness.overrides,
        child: MaterialApp.router(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          routerConfig: router,
        ),
      ),
    );
    await tester.pumpAndSettle();
    container = ProviderScope.containerOf(
      tester.element(find.byType(WidgetEditorScreen)),
    );
    final before = config().glass;
    await tester.tap(find.widgetWithText(GlassChip, 'Aurora'));
    await tester.pumpAndSettle();
    expect(find.text('PREMIUM PAGE'), findsOneWidget);
    expect(config().glass, before);
  });

  testWidgets('a color swatch changes the text color', (tester) async {
    await open(tester, 'clock_minimal_digital');
    await openSection(tester, 'Colors');
    final before = config().colors.text;
    await tester.tap(find.bySemanticsLabel('Text: Blue'));
    await tester.pumpAndSettle();
    expect(config().colors.text, isNot(before));
  });

  testWidgets('reset to defaults restores the look and keeps the name', (
    tester,
  ) async {
    await open(tester, 'clock_minimal_digital');
    final original = config();
    await openSection(tester, 'Glass');
    await tester.drag(find.byType(Slider).first, const Offset(-150, 0));
    await tester.pumpAndSettle();
    expect(config().glass, isNot(original.glass));

    await openSection(tester, 'Advanced');
    final reset = find.text('Reset to defaults');
    await tester.ensureVisible(reset);
    await tester.tap(reset);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reset').last);
    await tester.pumpAndSettle();
    expect(config().glass, original.glass);
    expect(config().name, original.name);
  });

  testWidgets('weather place picker searches and sets the city', (
    tester,
  ) async {
    await open(tester, 'weather_current');
    await openSection(tester, 'Data');
    final choose = find.text('Choose a place');
    await tester.ensureVisible(choose);
    await tester.tap(choose);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Oslo');
    await tester.pumpAndSettle();
    await tester.tap(find.text('Oslo').last);
    await tester.pumpAndSettle();
    final options = config().options as WeatherOptions;
    expect(options.placeName, 'Oslo');
    expect(options.latitude, isNotNull);
    expect(options.longitude, isNotNull);
    expect(find.text('Oslo, NO'), findsOneWidget);
  });

  testWidgets('countdown date picker sets the target date', (tester) async {
    await open(tester, 'utility_countdown');
    await openSection(tester, 'Data');
    final before = (config().options as CountdownOptions).targetDate;
    final button = find.byIcon(Icons.event_rounded);
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();
    // Pick another day in the visible month, then confirm.
    final days = find.descendant(
      of: find.byType(CalendarDatePicker),
      matching: find.byType(Text),
    );
    expect(days, findsWidgets);
    await tester.tap(find.text('28').last);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    final after = (config().options as CountdownOptions).targetDate;
    expect(after, isNot(before));
    expect(after, matches(RegExp(r'^\d{4}-\d{2}-28$')));
  });

  // Found while taking screenshots: with an action button, Flutter kept the
  // "Design saved" bar on screen forever, even across tabs.
  testWidgets('the saved message goes away on its own', (tester) async {
    await open(tester, 'clock_minimal_digital');
    await tester.tap(find.text('Save'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Design saved'), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    await tester.pumpAndSettle();
    expect(find.text('Design saved'), findsNothing);
  });
}
