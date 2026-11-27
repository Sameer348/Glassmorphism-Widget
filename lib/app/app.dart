import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/installed_widgets/application/native_widgets_controller.dart';
import '../features/settings/application/appearance_controller.dart';
import '../l10n/app_localizations.dart';
import '../widgets/preview/preview_environment.dart';
import 'router.dart';
import 'theme/app_theme.dart';
import 'theme/headline_capped_text_scaler.dart';
import 'theme/reduced_motion.dart';

class GlassformApp extends ConsumerWidget {
  const GlassformApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(nativeWidgetSyncProvider);
    final router = ref.watch(routerProvider);
    final appearance = ref.watch(appearanceProvider);
    return MaterialApp.router(
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(appearance.accent),
      darkTheme: AppTheme.dark(appearance.accent),
      themeMode: appearance.themeMode,
      routerConfig: router,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) => AnnotatedRegion<SystemUiOverlayStyle>(
        // For screens without an AppBar (the tabs).
        value: AppTheme.overlayStyle(Theme.of(context).brightness),
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: HeadlineCappedTextScaler(
              MediaQuery.textScalerOf(context),
            ),
          ),
          child: ReducedMotion(
            child: PreviewEnvironment(
              fixedTime: ref.watch(previewClockProvider),
              child: child ?? const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
  }
}
