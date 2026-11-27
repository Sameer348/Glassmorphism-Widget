import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../repositories/preferences_repository.dart';

class OnboardingController extends Notifier<bool> {
  @override
  bool build() => ref.watch(preferencesRepositoryProvider).onboardingCompleted;

  Future<void> complete() async {
    state = true;
    await ref.read(preferencesRepositoryProvider).setOnboardingCompleted(true);
  }
}

/// Whether onboarding has been completed or skipped.
final onboardingCompletedProvider =
    NotifierProvider<OnboardingController, bool>(OnboardingController.new);
