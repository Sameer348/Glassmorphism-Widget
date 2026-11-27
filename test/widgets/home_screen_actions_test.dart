import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/app/routes.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/features/installed_widgets/presentation/add_to_home_screen.dart';
import 'package:glassform/features/settings/presentation/settings_screen.dart';
import 'package:glassform/l10n/app_localizations.dart';
import 'package:glassform/models/widget_config.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/models/widget_type.dart';
import 'package:glassform/repositories/native_widget_repository.dart';
import 'package:go_router/go_router.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

void main() {
  WidgetConfig design(String id) => WidgetCatalog.all
      .firstWhere((d) => d.id == id)
      .createConfig(id: 'd-$id', now: kTestNow);

  Future<void> pressAdd(
    WidgetTester tester,
    TestHarness harness,
    WidgetConfig config,
  ) async {
    await tester.pumpWidget(
      testApp(
        Consumer(
          builder: (context, ref, _) => TextButton(
            onPressed: () => addToHomeScreen(context, ref, config),
            child: const Text('ADD'),
          ),
        ),
        overrides: harness.overrides,
      ),
    );
    await tester.tap(find.text('ADD'));
    await tester.pump();
  }

  group('Add to Home Screen', () {
    testWidgets('asks the launcher with the kind and design', (tester) async {
      final harness = await TestHarness.create();
      harness.nativeWidgets.pinSupported = true;
      await pressAdd(tester, harness, design('battery_charging'));
      expect(harness.nativeWidgets.pinRequests, [
        (NativeWidgetKind.battery, 'd-battery_charging'),
      ]);
      expect(find.byType(SnackBar), findsNothing);
    });

    testWidgets('explains the widget picker when the launcher cannot pin', (
      tester,
    ) async {
      final harness = await TestHarness.create();
      harness.nativeWidgets.pinSupported = false;
      await pressAdd(tester, harness, design('battery_charging'));
      expect(find.textContaining('tap Widgets'), findsOneWidget);
    });

    testWidgets('gives iPhone steps on iOS', (tester) async {
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      addTearDown(() => debugDefaultTargetPlatformOverride = null);
      final harness = await TestHarness.create();
      harness.nativeWidgets.pinSupported = false;
      await pressAdd(tester, harness, design('battery_charging'));
      expect(find.textContaining('Edit Widget'), findsOneWidget);
      debugDefaultTargetPlatformOverride = null;
    });

    testWidgets('types without a native widget make no request', (
      tester,
    ) async {
      final harness = await TestHarness.create();
      harness.nativeWidgets.pinSupported = true;
      final quote = WidgetCatalog.all
          .firstWhere((d) => d.type == WidgetType.quote)
          .createConfig(id: 'q', now: kTestNow);
      await pressAdd(tester, harness, quote);
      expect(harness.nativeWidgets.pinRequests, isEmpty);
      expect(find.byType(SnackBar), findsOneWidget);
    });
  });

  group('Reset app data', () {
    Future<TestHarness> openSettings(WidgetTester tester) async {
      setSurface(tester, kPhone);
      final harness = await TestHarness.create(
        prefs: {
          'favorites': ['x'],
        },
      );
      await harness.repository.saveConfiguration(design('battery_charging'));
      final router = GoRouter(
        routes: [
          GoRoute(
            path: '/',
            // The app shell provides the Scaffold around tab screens.
            builder: (_, _) => const Scaffold(body: SettingsScreen()),
          ),
          GoRoute(
            path: Routes.onboarding,
            builder: (_, _) => const Scaffold(body: Text('ONBOARDING')),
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
      await tester.tap(find.text('Reset app data'));
      await tester.pumpAndSettle();
      return harness;
    }

    testWidgets('cancel keeps everything', (tester) async {
      final harness = await openSettings(tester);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(
        (await harness.repository.loadConfigurations()).configs,
        hasLength(1),
      );
      expect(harness.prefs.getBool('onboarding_completed'), isTrue);
      expect(find.text('ONBOARDING'), findsNothing);
    });

    testWidgets('reset erases designs and settings, then restarts onboarding', (
      tester,
    ) async {
      final harness = await openSettings(tester);
      await tester.tap(find.text('Reset').last);
      await tester.pumpAndSettle();
      expect((await harness.repository.loadConfigurations()).configs, isEmpty);
      expect(harness.prefs.getBool('onboarding_completed'), isNot(true));
      expect(harness.prefs.getStringList('favorites'), isNull);
      expect(find.text('ONBOARDING'), findsOneWidget);
    });
  });
}
