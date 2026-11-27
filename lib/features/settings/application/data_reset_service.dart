import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../repositories/preferences_repository.dart';
import '../../../repositories/widget_repository.dart';
import '../../favorites/application/favorites_controller.dart';
import '../../home/application/recents_controller.dart';
import '../../installed_widgets/application/saved_configs_controller.dart';
import '../../onboarding/application/onboarding_controller.dart';
import '../../premium/application/premium_controller.dart';
import 'appearance_controller.dart';
import 'diagnostics_controller.dart';

/// Erases everything Glassform stored on this device.
final dataResetServiceProvider = Provider<Future<void> Function()>((ref) {
  return () async {
    await ref.read(widgetRepositoryProvider).deleteAllConfigurations();
    await ref.read(preferencesRepositoryProvider).clearAll();
    await ref.read(diagnosticsLogProvider).clear();
    ref
      ..invalidate(savedConfigsProvider)
      ..invalidate(favoritesProvider)
      ..invalidate(recentsProvider)
      ..invalidate(appearanceProvider)
      ..invalidate(premiumProvider)
      ..invalidate(onboardingCompletedProvider);
  };
});
