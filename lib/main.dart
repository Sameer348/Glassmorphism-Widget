import 'dart:async';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app/app.dart';
import 'core/diagnostics/diagnostics_log.dart';
import 'core/logging/app_logger.dart';
import 'core/storage/document_store.dart';
import 'features/settings/application/diagnostics_controller.dart';
import 'repositories/preferences_repository.dart';
import 'repositories/purchase_repository.dart';
import 'repositories/widget_repository.dart';

/// Attribution required by MET Norway's data licence.
const String _metLicense =
    'Weather forecasts are provided by MET Norway (the Norwegian '
    'Meteorological Institute) through api.met.no and are licensed under '
    'the Creative Commons Attribution 4.0 International licence (CC BY 4.0).';

/// Local file holding saved widget designs.
const String _configsFileName = 'widget_configs.json';

/// Local file holding the on-device diagnostics log.
const String _diagnosticsFileName = 'diagnostics.json';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  LicenseRegistry.addLicense(
    () => Stream.value(
      const LicenseEntryWithLineBreaks([
        'MET Norway weather data',
      ], _metLicense),
    ),
  );

  // Independent startup reads run in parallel.
  final prefsFuture = SharedPreferences.getInstance();
  final supportDir = await getApplicationSupportDirectory();

  // Errors are recorded on the device only (Settings → Diagnostics).
  // Nothing is reported off-device: no crash-reporting service.
  final diagnostics = DiagnosticsLog(
    store: FileDocumentStore(File('${supportDir.path}/$_diagnosticsFileName')),
  );
  AppLogger.sink = diagnostics.record;
  // Not awaited: the log isn't needed for the first frame, and entries
  // recorded meanwhile are kept after the loaded ones.
  unawaited(diagnostics.load());
  FlutterError.onError = (details) {
    FlutterError.presentError(details);
    AppLogger.error(
      'Flutter',
      'Unhandled framework error',
      details.exception,
      details.stack,
    );
  };
  PlatformDispatcher.instance.onError = (error, stack) {
    AppLogger.error('Dart', 'Unhandled error', error, stack);
    return true;
  };

  final prefs = await prefsFuture;
  final store = FileDocumentStore(File('${supportDir.path}/$_configsFileName'));

  runApp(
    ProviderScope(
      overrides: [
        diagnosticsLogProvider.overrideWithValue(diagnostics),
        preferencesRepositoryProvider.overrideWithValue(
          PreferencesRepository(prefs),
        ),
        widgetRepositoryProvider.overrideWithValue(
          LocalWidgetRepository(store: store),
        ),
        purchaseRepositoryProvider.overrideWithValue(
          // Real App Store / Google Play purchases on phones; elsewhere a
          // stand-in that offers nothing.
          defaultTargetPlatform == TargetPlatform.android ||
                  defaultTargetPlatform == TargetPlatform.iOS
              ? StorePurchaseRepository(prefs, InAppPurchaseGateway())
              : MockPurchaseRepository(prefs),
        ),
      ],
      child: const GlassformApp(),
    ),
  );
}
