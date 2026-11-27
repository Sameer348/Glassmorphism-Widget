import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../core/logging/app_logger.dart';
import '../../../models/widget_config.dart';
import '../../../repositories/native_widget_repository.dart';
import '../application/native_widgets_controller.dart';

/// Asks the launcher to place [config]. Android shows its own confirmation;
/// if the launcher can't, explains how to add it from the widget picker.
Future<void> addToHomeScreen(
  BuildContext context,
  WidgetRef ref,
  WidgetConfig config,
) async {
  final l10n = context.l10n;
  final messenger = ScaffoldMessenger.of(context);
  final ios = Theme.of(context).platform == TargetPlatform.iOS;
  final kind = NativeWidgetKind.forType(config.type);
  var requested = false;
  if (kind != null) {
    try {
      requested = await ref
          .read(nativeWidgetRepositoryProvider)
          .requestPin(kind, designId: config.id);
    } on Object catch (error) {
      AppLogger.warning('NativeWidgets', 'Pin request failed', error);
    }
  }
  ref.invalidate(placedWidgetsProvider);
  if (!requested) {
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 8),
        content: Text(
          ios ? l10n.addToHomeScreenIos : l10n.addToHomeScreenFallback,
        ),
      ),
    );
  }
}
