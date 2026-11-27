import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/app/theme/app_colors.dart';
import 'package:glassform/app/theme/app_theme.dart';
import 'package:glassform/app/theme/headline_capped_text_scaler.dart';
import 'package:glassform/app/theme/reduced_motion.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/features/favorites/presentation/favorites_screen.dart';
import 'package:glassform/features/gallery/presentation/explore_screen.dart';
import 'package:glassform/features/home/presentation/home_screen.dart';
import 'package:glassform/features/installed_widgets/presentation/installed_screen.dart';
import 'package:glassform/features/onboarding/presentation/onboarding_screen.dart';
import 'package:glassform/features/premium/presentation/premium_screen.dart';
import 'package:glassform/features/settings/presentation/about_screen.dart';
import 'package:glassform/features/settings/presentation/diagnostics_screen.dart';
import 'package:glassform/features/settings/presentation/privacy_screen.dart';
import 'package:glassform/features/settings/presentation/settings_screen.dart';
import 'package:glassform/features/themes/presentation/themes_screen.dart';
import 'package:glassform/features/widget_details/presentation/widget_details_screen.dart';
import 'package:glassform/features/widget_editor/presentation/widget_editor_screen.dart';
import 'package:glassform/widgets/common/app_background.dart';
import 'package:glassform/widgets/common/section_header.dart';
import 'package:glassform/widgets/common/widget_preview_card.dart';
import 'package:glassform/widgets/glass/glass_button.dart';
import 'package:glassform/widgets/glass/glass_card.dart';
import 'package:glassform/widgets/glass/glass_chip.dart';
import 'package:glassform/widgets/glass/glass_navigation_bar.dart';
import 'package:glassform/widgets/glass/glass_slider.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

final _screens = <String, Widget Function()>{
  'home': () => const HomeScreen(),
  'explore': () => const ExploreScreen(),
  'favorites': () => const FavoritesScreen(),
  'installed': () => const InstalledScreen(),
  'settings': () => const SettingsScreen(),
  'themes': () => const ThemesScreen(),
  'premium': () => const PremiumScreen(),
  'privacy': () => const PrivacyScreen(),
  'about': () => const AboutScreen(),
  'diagnostics': () => const DiagnosticsScreen(),
  'onboarding': () => const OnboardingScreen(),
  'details': () => const WidgetDetailsScreen(widgetId: 'weather_forecast'),
  'editor': () => const WidgetEditorScreen(widgetId: 'clock_minimal_digital'),
};

Future<void> _expectGuidelines(WidgetTester tester, {bool ios = true}) async {
  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  if (ios) await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(textContrastGuideline));
}

/// Activates [node] the way VoiceOver/TalkBack do: through semantics, not a
/// pointer hit test.
void _semanticTap(WidgetTester tester, SemanticsNode node) => tester
    .binding
    .renderViews
    .first
    .owner!
    .semanticsOwner!
    .performAction(node.id, SemanticsAction.tap);

void main() {
  group('screens meet tap target, label and contrast guidelines', () {
    for (final brightness in Brightness.values) {
      for (final MapEntry(key: name, value: build) in _screens.entries) {
        testWidgets('$name (${brightness.name})', (tester) async {
          setSurface(tester, kPhone);
          final harness = await TestHarness.create();
          final handle = tester.ensureSemantics();
          await tester.pumpWidget(
            testApp(
              // The app shell paints this background behind every screen.
              AppBackground(child: build()),
              overrides: harness.overrides,
              brightness: brightness,
            ),
          );
          await tester.pump(const Duration(milliseconds: 500));
          await _expectGuidelines(tester);
          handle.dispose();
        });
      }
    }
  });

  // Found on a real device: a selected card was unreadable with the red
  // accent. The screen-level guideline can't see it (it averages over the
  // card), so check the blended fill directly: WCAG 4.5:1 for normal text.
  test('selected cards keep 4.5:1 text contrast with every accent', () {
    double ratio(Color a, Color b) {
      final la = a.computeLuminance();
      final lb = b.computeLuminance();
      return (math.max(la, lb) + 0.05) / (math.min(la, lb) + 0.05);
    }

    for (final brightness in Brightness.values) {
      for (final palette in AppColors.palettes) {
        final theme = brightness == Brightness.dark
            ? AppTheme.dark(palette)
            : AppTheme.light(palette);
        final scheme = theme.colorScheme;
        final tint = GlassCard.selectedTint(scheme);
        const opacity = GlassCard.selectedOpacity;
        final backdrops = brightness == Brightness.dark
            ? AppColors.darkBackdrop
            : AppColors.lightBackdrop;
        // GlassContainer draws the tint as a gradient: 1.35x to 0.65x.
        for (final alpha in [math.min(1.0, opacity * 1.35), opacity * 0.65]) {
          for (final backdrop in backdrops) {
            final fill = Color.alphaBlend(
              tint.withValues(alpha: alpha),
              backdrop,
            );
            expect(
              ratio(scheme.onSurface, fill),
              greaterThanOrEqualTo(4.5),
              reason: '${palette.id} ${brightness.name} alpha $alpha',
            );
          }
        }
      }
    }
  });

  group('text contrast holds for every accent color', () {
    for (final brightness in Brightness.values) {
      for (final palette in AppColors.palettes) {
        testWidgets('${palette.id} (${brightness.name})', (tester) async {
          setSurface(tester, const Size(390, 1400));
          final harness = await TestHarness.create();
          final handle = tester.ensureSemantics();
          await tester.pumpWidget(
            testApp(
              const AppBackground(child: ThemesScreen()),
              overrides: harness.overrides,
              brightness: brightness,
              accent: palette,
            ),
          );
          await tester.pump(const Duration(milliseconds: 300));
          await expectLater(tester, meetsGuideline(textContrastGuideline));
          handle.dispose();
        });
      }
    }
  });

  test('status bar icons contrast with the theme', () {
    expect(
      AppTheme.overlayStyle(Brightness.light).statusBarIconBrightness,
      Brightness.dark,
    );
    expect(
      AppTheme.overlayStyle(Brightness.dark).statusBarIconBrightness,
      Brightness.light,
    );
    expect(
      AppTheme.light(AppColors.defaultPalette).appBarTheme.systemOverlayStyle,
      AppTheme.overlayStyle(Brightness.light),
    );
  });

  group('every editor section meets the guidelines', () {
    for (final id in [
      'clock_minimal_digital',
      'weather_forecast',
      'calendar_upcoming',
      'photo_collage',
      'utility_countdown',
    ]) {
      testWidgets(id, (tester) async {
        setSurface(tester, const Size(390, 1600));
        final harness = await TestHarness.create();
        final handle = tester.ensureSemantics();
        await tester.pumpWidget(
          testApp(
            AppBackground(child: WidgetEditorScreen(widgetId: id)),
            overrides: harness.overrides,
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));
        // The section tabs (option chips inside a section come and go).
        final sections = [
          for (final label in const [
            'Appearance',
            'Colors',
            'Glass',
            'Typography',
            'Layout',
            'Data',
          ])
            if (find.widgetWithText(GlassChip, label).evaluate().isNotEmpty)
              label,
        ];
        expect(sections, isNotEmpty);
        for (final section in sections) {
          final chip = find.widgetWithText(GlassChip, section);
          await tester.ensureVisible(chip);
          await tester.pump();
          await tester.tap(chip);
          await tester.pump(const Duration(milliseconds: 300));
          await _expectGuidelines(tester, ios: false);
        }
        handle.dispose();
      });
    }
  });

  test('headline-capped scaler: body scales fully, headings stop at 2x', () {
    const scaler = HeadlineCappedTextScaler(TextScaler.linear(3.1));
    expect(scaler.scale(16), closeTo(49.6, 0.01));
    expect(scaler.scale(28), 56);
    expect(
      const HeadlineCappedTextScaler(TextScaler.linear(1.5)).scale(28),
      42,
    );
    expect(const HeadlineCappedTextScaler(TextScaler.noScaling).scale(28), 28);
  });

  group('screens fit at the largest accessibility size (3.1x)', () {
    for (final MapEntry(key: name, value: build) in _screens.entries) {
      testWidgets(name, (tester) async {
        setSurface(tester, const Size(390, 6000));
        final harness = await TestHarness.create();
        await tester.pumpWidget(
          testApp(
            Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context).copyWith(
                  textScaler: const HeadlineCappedTextScaler(
                    TextScaler.linear(3.1),
                  ),
                ),
                child: build(),
              ),
            ),
            overrides: harness.overrides,
          ),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.takeException(), isNull);
      });
    }
  });

  Widget atScale(double scale, Widget child) => testApp(
    Builder(
      builder: (context) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: HeadlineCappedTextScaler(TextScaler.linear(scale)),
        ),
        child: child,
      ),
    ),
  );

  testWidgets('nav bar shows icons only at accessibility sizes', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    Widget bar() => Align(
      alignment: Alignment.bottomCenter,
      child: GlassNavigationBar(
        selectedIndex: 0,
        onSelected: (_) {},
        destinations: const [
          GlassNavDestination(
            icon: Icons.home_outlined,
            selectedIcon: Icons.home,
            label: 'Home',
          ),
        ],
      ),
    );
    await tester.pumpWidget(atScale(1, bar()));
    expect(find.text('Home'), findsOneWidget);
    await tester.pumpWidget(atScale(3.1, bar()));
    expect(find.text('Home'), findsNothing);
    expect(find.bySemanticsLabel('Home'), findsOneWidget);
    handle.dispose();
  });

  testWidgets('section header moves its action below at large text', (
    tester,
  ) async {
    setSurface(tester, kPhone);
    Widget header() => SectionHeader(
      title: 'Featured',
      actionLabel: 'See all',
      onAction: () {},
    );
    await tester.pumpWidget(atScale(1, header()));
    expect(
      tester.getCenter(find.text('See all')).dy,
      closeTo(tester.getCenter(find.text('Featured')).dy, 4),
    );
    await tester.pumpWidget(atScale(3.1, header()));
    expect(
      tester.getTopLeft(find.text('See all')).dy,
      greaterThan(tester.getBottomLeft(find.text('Featured')).dy),
    );
  });

  group('screens fit at 200% text size', () {
    final screens = {
      ..._screens,
      'navigation bar': () => Scaffold(
        bottomNavigationBar: GlassNavigationBar(
          selectedIndex: 0,
          onSelected: (_) {},
          destinations: [
            for (final label in [
              'Home',
              'Explore',
              'Favorites',
              'Installed',
              'Settings',
            ])
              GlassNavDestination(
                icon: Icons.home_outlined,
                selectedIcon: Icons.home,
                label: label,
              ),
          ],
        ),
      ),
    };
    for (final MapEntry(key: name, value: build) in screens.entries) {
      testWidgets(name, (tester) async {
        // Tall enough that lazy lists build every item.
        setSurface(tester, const Size(390, 4000));
        final harness = await TestHarness.create();
        await tester.pumpWidget(
          testApp(
            Builder(
              builder: (context) => MediaQuery(
                data: MediaQuery.of(context)
                    .copyWith(textScaler: const TextScaler.linear(2)),
                child: build(),
              ),
            ),
            overrides: harness.overrides,
          ),
        );
        await tester.pump(const Duration(milliseconds: 500));
        expect(tester.takeException(), isNull);
      });
    }
  });

  group('screen reader semantics', () {
    testWidgets('custom controls expose their tap action', (tester) async {
      final handle = tester.ensureSemantics();
      var taps = 0;
      await tester.pumpWidget(
        testApp(
          Column(
            children: [
              GlassButton(label: 'Save', onPressed: () => taps++),
              GlassChip(
                label: 'Glass',
                selected: true,
                onSelected: () => taps++,
              ),
              SizedBox(
                height: 120,
                child: GlassNavigationBar(
                  selectedIndex: 0,
                  onSelected: (_) => taps++,
                  destinations: const [
                    GlassNavDestination(
                      icon: Icons.home_outlined,
                      selectedIcon: Icons.home,
                      label: 'Home',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
      for (final label in ['Save', 'Glass', 'Home']) {
        final node = tester.getSemantics(find.bySemanticsLabel(label));
        expect(
          node,
          isSemantics(label: label, isButton: true, hasTapAction: true),
        );
        _semanticTap(tester, node);
      }
      expect(taps, 3, reason: 'semantic taps reach the callbacks');
      handle.dispose();
    });

    testWidgets('color swatches are named and selectable', (tester) async {
      setSurface(tester, const Size(390, 1600));
      final harness = await TestHarness.create();
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        testApp(
          const WidgetEditorScreen(widgetId: 'clock_minimal_digital'),
          overrides: harness.overrides,
        ),
      );
      await tester.pump();
      await tester.tap(find.widgetWithText(GlassChip, 'Colors'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(
        tester.getSemantics(find.bySemanticsLabel('Text: White')),
        isSemantics(isButton: true, isSelected: true, hasTapAction: true),
      );
      final blue = find.bySemanticsLabel('Text: Blue');
      expect(tester.getSize(blue), const Size(48, 48));
      _semanticTap(tester, tester.getSemantics(blue));
      await tester.pump();
      expect(
        tester.getSemantics(find.bySemanticsLabel('Text: Blue')),
        isSemantics(isSelected: true),
      );
      handle.dispose();
    });

    testWidgets('sliders read their name, then the value', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        testApp(
          GlassSlider(
            label: 'Opacity',
            value: 0.16,
            min: 0,
            max: 1,
            valueFormatter: (v) => '${(v * 100).round()}%',
            onChanged: (_) {},
          ),
        ),
      );
      expect(
        tester.getSemantics(find.byType(Slider)),
        isSemantics(label: 'Opacity', value: '16%', hasIncreaseAction: true),
      );
      handle.dispose();
    });

    testWidgets('catalog cards are announced once', (tester) async {
      final harness = await TestHarness.create();
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(
        testApp(
          SizedBox(
            width: 200,
            child: WidgetPreviewCard(
              definition: WidgetCatalog.all.first,
              onTap: () {},
            ),
          ),
          overrides: harness.overrides,
        ),
      );
      await tester.pump();
      expect(find.bySemanticsLabel('Minimal Digital, Clock'), findsOneWidget);
      expect(
        find.bySemanticsLabel(
          RegExp('Minimal Digital.*Minimal Digital', dotAll: true),
        ),
        findsNothing,
      );
      handle.dispose();
    });
  });

  testWidgets('Reduce Motion swaps slides for a fade', (tester) async {
    late PageTransitionsTheme theme;
    await tester.pumpWidget(
      MaterialApp(
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: ReducedMotion(child: child!),
        ),
        home: Builder(
          builder: (context) {
            theme = Theme.of(context).pageTransitionsTheme;
            return const SizedBox();
          },
        ),
      ),
    );
    for (final platform in TargetPlatform.values) {
      expect(theme.builders[platform], isA<FadePageTransitionsBuilder>());
    }
  });
}
