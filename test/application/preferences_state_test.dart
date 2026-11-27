import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/app/theme/app_colors.dart';
import 'package:glassform/data/theme_catalog.dart';
import 'package:glassform/features/favorites/application/favorites_controller.dart';
import 'package:glassform/features/home/application/recents_controller.dart';
import 'package:glassform/features/onboarding/application/onboarding_controller.dart';
import 'package:glassform/features/settings/application/appearance_controller.dart';
import 'package:glassform/features/settings/application/data_reset_service.dart';
import 'package:glassform/repositories/preferences_repository.dart';

import '../helpers/test_harness.dart';

void main() {
  test('favorites toggle and persist', () async {
    final harness = await TestHarness.create();
    final container = harness.container();
    final favorites = container.read(favoritesProvider.notifier);

    await favorites.toggle('clock_analog');
    await favorites.toggle('battery_ring');
    expect(container.read(favoritesProvider), ['battery_ring', 'clock_analog']);
    expect(container.read(isFavoriteProvider('clock_analog')), isTrue);
    expect(container.read(favoriteWidgetsProvider).map((w) => w.id), [
      'battery_ring',
      'clock_analog',
    ]);

    await favorites.toggle('clock_analog');
    expect(harness.prefs.getStringList('favorite_widget_ids'), [
      'battery_ring',
    ]);
  });

  test('favorites skip ids that are no longer in the catalog', () async {
    final harness = await TestHarness.create(
      prefs: {
        'favorite_widget_ids': ['retired_widget', 'clock_analog'],
      },
    );
    final container = harness.container();
    expect(container.read(favoriteWidgetsProvider).map((w) => w.id), [
      'clock_analog',
    ]);
  });

  test('recents are deduplicated and capped', () async {
    final harness = await TestHarness.create();
    final container = harness.container();
    final recents = container.read(recentsProvider.notifier);
    for (var i = 0; i < 20; i++) {
      await recents.recordView('id_$i');
    }
    await recents.recordView('id_5');
    final state = container.read(recentsProvider);
    expect(state.length, PreferencesRepository.maxRecents);
    expect(state.first, 'id_5');
    expect(state.where((id) => id == 'id_5').length, 1);
  });

  test('appearance persists theme mode, accent and default glass', () async {
    final harness = await TestHarness.create();
    final container = harness.container();
    final appearance = container.read(appearanceProvider.notifier);

    expect(container.read(appearanceProvider).themeMode, ThemeMode.system);
    await appearance.setThemeMode(ThemeMode.dark);
    await appearance.setAccent(AppColors.green);
    await appearance.setDefaultGlassPreset(ThemeCatalog.byId('smoke'));

    final reloaded = harness.container().read(appearanceProvider);
    expect(reloaded.themeMode, ThemeMode.dark);
    expect(reloaded.accent, AppColors.green);
    expect(reloaded.defaultGlassPreset.id, 'smoke');
  });

  test('onboarding completion persists and reset clears everything', () async {
    final harness = await TestHarness.create(onboarded: false);
    final container = harness.container();
    expect(container.read(onboardingCompletedProvider), isFalse);

    await container.read(onboardingCompletedProvider.notifier).complete();
    await container.read(favoritesProvider.notifier).toggle('clock_analog');
    expect(harness.prefs.getBool('onboarding_completed'), isTrue);

    await container.read(dataResetServiceProvider)();
    expect(container.read(onboardingCompletedProvider), isFalse);
    expect(container.read(favoritesProvider), isEmpty);
    expect(harness.prefs.getKeys(), isEmpty);
  });
}
