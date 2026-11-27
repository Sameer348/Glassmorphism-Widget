import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/app/app.dart';
import 'package:glassform/widgets/glass/glass_navigation_bar.dart';
import 'package:glassform/widgets/glass/glass_slider.dart';
import 'package:glassform/widgets/preview/widget_preview.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

Future<void> _pumpApp(WidgetTester tester, TestHarness harness) async {
  await tester.pumpWidget(
    ProviderScope(overrides: harness.overrides, child: const GlassformApp()),
  );
  await tester.pumpAndSettle();
}

/// Taps a destination in whichever navigation the layout shows.
Future<void> _tapNav(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(
      of: find.byWidgetPredicate(
        (w) => w is GlassNavigationBar || w is NavigationRail,
      ),
      matching: find.text(label),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('first launch shows onboarding, which can be skipped', (
    tester,
  ) async {
    setSurface(tester, kPhone);
    final harness = await TestHarness.create(onboarded: false);
    await _pumpApp(tester, harness);

    expect(find.text('Welcome to Glassform'), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.text('Featured'), findsOneWidget);
    expect(harness.prefs.getBool('onboarding_completed'), isTrue);
  });

  testWidgets('onboarding can be completed step by step', (tester) async {
    setSurface(tester, kPhone);
    await _pumpApp(tester, await TestHarness.create(onboarded: false));
    for (var i = 0; i < 5; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    await tester.tap(find.text('Get started'));
    await tester.pumpAndSettle();
    expect(find.text('Featured'), findsOneWidget);
  });

  testWidgets('tabs navigate and show empty states', (tester) async {
    setSurface(tester, kPhone);
    await _pumpApp(tester, await TestHarness.create());

    await _tapNav(tester, 'Favorites');
    expect(find.text('No favorites yet'), findsOneWidget);

    await _tapNav(tester, 'Installed');
    expect(find.text('No saved designs'), findsOneWidget);

    await _tapNav(tester, 'Settings');
    expect(find.text('Reset app data'), findsOneWidget);

    await _tapNav(tester, 'Explore');
    expect(find.text('Search widgets'), findsOneWidget);
  });

  testWidgets('customize, save, and find the design under Installed', (
    tester,
  ) async {
    setSurface(tester, kPhone);
    final harness = await TestHarness.create();
    await _pumpApp(tester, harness);

    await tester.tap(find.text('Minimal Digital').first);
    await tester.pumpAndSettle();
    expect(find.text('Customize'), findsOneWidget);

    await tester.tap(find.text('Customize'));
    await tester.pumpAndSettle();
    expect(find.byType(WidgetPreview), findsOneWidget);

    await tester.ensureVisible(find.text('Glass').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Glass').last);
    await tester.pumpAndSettle();
    final slider = find.descendant(
      of: find.byType(GlassSlider).first,
      matching: find.byType(Slider),
    );
    await tester.drag(slider, const Offset(60, 0));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Design saved'), findsOneWidget);
    expect(
      (await harness.repository.loadConfigurations()).configs,
      hasLength(1),
    );

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    await _tapNav(tester, 'Installed');
    expect(find.text('Minimal Digital'), findsOneWidget);
  });

  testWidgets('leaving with unsaved changes asks to discard', (tester) async {
    setSurface(tester, kPhone);
    await _pumpApp(tester, await TestHarness.create());
    await tester.tap(find.text('Minimal Digital').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Customize'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Glass').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Glass').last);
    await tester.pumpAndSettle();
    await tester.drag(find.byType(Slider).first, const Offset(60, 0));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Discard changes?'), findsOneWidget);
    await tester.tap(find.text('Discard'));
    await tester.pumpAndSettle();
    expect(find.text('Customize'), findsOneWidget);
  });

  for (final (name, size) in [
    ('small phone', kSmallPhone),
    ('tablet', kTablet),
  ]) {
    testWidgets('main screens lay out on $name', (tester) async {
      setSurface(tester, size);
      await _pumpApp(tester, await TestHarness.create());
      expect(tester.takeException(), isNull);
      await _tapNav(tester, 'Explore');
      await tester.tap(find.text('Minimal Digital').first);
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Customize'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Customize'));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
