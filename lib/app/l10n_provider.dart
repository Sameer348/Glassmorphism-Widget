import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../l10n/app_localizations.dart';

/// The app's locale, resolved from the device's preferred languages the same
/// way `MaterialApp` does, and updated when the user changes them.
class AppLocaleController extends Notifier<Locale> with WidgetsBindingObserver {
  @override
  Locale build() {
    final binding = WidgetsBinding.instance..addObserver(this);
    ref.onDispose(() => binding.removeObserver(this));
    return _resolve(binding.platformDispatcher.locales);
  }

  @override
  void didChangeLocales(List<Locale>? locales) =>
      state = _resolve(locales ?? const []);

  static Locale _resolve(List<Locale> preferred) =>
      basicLocaleListResolution(preferred, AppLocalizations.supportedLocales);
}

/// A fixed locale, for tests and previews.
class FixedLocaleController extends AppLocaleController {
  FixedLocaleController(this.locale);

  final Locale locale;

  @override
  Locale build() => locale;
}

final appLocaleProvider = NotifierProvider<AppLocaleController, Locale>(
  AppLocaleController.new,
);

/// Strings for code without a `BuildContext` (search, default design
/// names). Widgets should keep using `context.l10n`.
final l10nProvider = Provider<AppLocalizations>(
  (ref) => lookupAppLocalizations(ref.watch(appLocaleProvider)),
);
