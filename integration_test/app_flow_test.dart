import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/main.dart' as app;
import 'package:glassform/widgets/glass/glass_card.dart';
import 'package:glassform/widgets/glass/glass_chip.dart';
import 'package:integration_test/integration_test.dart';

/// End to end on a real device or simulator: the real `main()`, real
/// storage, real native bridge. Run with:
///
///     flutter test integration_test -d <device>
///
/// It creates one design and deletes it again, so it leaves no data behind.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  Future<void> settle(WidgetTester tester) async {
    // Live clocks keep scheduling frames, so pumpAndSettle would wait for
    // their timers; pump a fixed amount instead.
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 150));
    }
  }

  Future<void> tapText(WidgetTester tester, String text) async {
    final finder = find.text(text).first;
    await tester.ensureVisible(finder);
    await tester.tap(finder);
    await settle(tester);
  }

  testWidgets('create, find and delete a design', (tester) async {
    await app.main();
    await settle(tester);

    // First run shows onboarding; later runs go straight home.
    if (find.text('Skip').evaluate().isNotEmpty) await tapText(tester, 'Skip');
    expect(find.text('Featured'), findsOneWidget);

    // Find the widget through Explore search.
    await tapText(tester, 'Explore');
    await tester.enterText(find.byType(TextField).first, 'battery percentage');
    await settle(tester);
    await tester.tap(find.bySemanticsLabel(RegExp('^Battery Percentage')));
    await settle(tester);
    expect(find.text('Battery Percentage'), findsWidgets);

    // Customize: rename and pick a color, then save.
    await tapText(tester, 'Customize');
    final colors = find.widgetWithText(GlassChip, 'Colors');
    await tester.tap(colors);
    await settle(tester);
    await tester.tap(find.bySemanticsLabel('Text: Sky blue'));
    await settle(tester);
    final advanced = find.widgetWithText(GlassChip, 'Advanced');
    await tester.dragUntilVisible(
      advanced,
      find
          .byWidgetPredicate(
            (w) => w is ListView && w.scrollDirection == Axis.horizontal,
          )
          .first,
      const Offset(-150, 0),
    );
    await tester.tap(advanced);
    await settle(tester);
    await tester.enterText(find.byType(TextField).first, 'E2E battery');
    await tester.pump(const Duration(milliseconds: 500)); // debounce
    await tapText(tester, 'Save');
    expect(find.text('Design saved'), findsOneWidget);

    // It is listed under Installed, persisted by the real repository.
    await tester.pageBack();
    await settle(tester);
    await tester.pageBack();
    await settle(tester);
    await tapText(tester, 'Installed');
    expect(find.text('E2E battery'), findsOneWidget);

    // Delete it again, leaving nothing behind.
    // The card itself, not an inner row (the text sits in its own row).
    final card = find.ancestor(
      of: find.text('E2E battery'),
      matching: find.byType(GlassCard),
    );
    await tester.tap(
      find.descendant(of: card, matching: find.byTooltip('Delete design')),
    );
    await settle(tester);
    await tapText(tester, 'Delete');
    expect(find.text('E2E battery'), findsNothing);
  });
}
