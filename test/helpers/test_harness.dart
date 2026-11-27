import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:glassform/app/l10n_provider.dart';
import 'package:glassform/app/theme/app_colors.dart';
import 'package:glassform/app/theme/app_theme.dart';
import 'package:glassform/core/storage/document_store.dart';
import 'package:glassform/l10n/app_localizations.dart';
import 'package:glassform/repositories/native_widget_repository.dart';
import 'package:glassform/repositories/preferences_repository.dart';
import 'package:glassform/repositories/purchase_repository.dart';
import 'package:glassform/repositories/widget_repository.dart';
import 'package:glassform/widgets/preview/preview_environment.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'fake_native_widgets.dart';

/// Fixed clock for deterministic previews and goldens.
final DateTime kTestNow = DateTime(2026, 3, 14, 9, 41);

/// In-memory dependencies for tests. Nothing touches disk or network.
class TestHarness {
  TestHarness._(this.prefs, this.store, this.repository, this.purchases);

  final FakeNativeWidgetRepository nativeWidgets = FakeNativeWidgetRepository();

  final SharedPreferences prefs;
  final MemoryDocumentStore store;
  final LocalWidgetRepository repository;
  final MockPurchaseRepository purchases;

  /// Locale for code that reads strings outside widgets.
  Locale locale = const Locale('en');

  static Future<TestHarness> create({
    Map<String, Object> prefs = const {},
    JsonMap? stored,
    bool onboarded = true,
  }) async {
    SharedPreferences.setMockInitialValues({
      if (onboarded) 'onboarding_completed': true,
      ...prefs,
    });
    final shared = await SharedPreferences.getInstance();
    final store = MemoryDocumentStore(stored);
    return TestHarness._(
      shared,
      store,
      LocalWidgetRepository(store: store),
      MockPurchaseRepository(shared, allowMockPurchases: true),
    );
  }

  List<Override> overridesWith({PurchaseRepository? purchases}) => [
    preferencesRepositoryProvider.overrideWithValue(
      PreferencesRepository(prefs),
    ),
    widgetRepositoryProvider.overrideWithValue(repository),
    purchaseRepositoryProvider.overrideWithValue(purchases ?? this.purchases),
    previewClockProvider.overrideWithValue(kTestNow),
    nativeWidgetRepositoryProvider.overrideWithValue(nativeWidgets),
    appLocaleProvider.overrideWith(() => FixedLocaleController(locale)),
  ];

  List<Override> get overrides => overridesWith();

  ProviderContainer container({PurchaseRepository? purchases}) =>
      ProviderContainer.test(overrides: overridesWith(purchases: purchases));
}

/// Wraps [child] in themed, localized app scaffolding.
Widget testApp(
  Widget child, {
  Brightness brightness = Brightness.dark,
  List<Override> overrides = const [],
  Locale? locale,
  AccentPalette? accent,
}) {
  return ProviderScope(
    overrides: overrides,
    child: MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: locale,
      theme: brightness == Brightness.dark
          ? AppTheme.dark(accent ?? AppColors.defaultPalette)
          : AppTheme.light(accent ?? AppColors.defaultPalette),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      home: PreviewEnvironment(
        fixedTime: kTestNow,
        child: Scaffold(body: child),
      ),
    ),
  );
}
