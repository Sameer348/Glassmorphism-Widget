import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/logging/app_logger.dart';
import '../../../widgets/common/confirm_dialog.dart';
import '../../../widgets/common/state_views.dart';
import '../application/data_reset_service.dart';

/// Confirms, then erases all local data and restarts onboarding.
Future<void> confirmAndResetData(BuildContext context, WidgetRef ref) async {
  final l10n = context.l10n;
  final confirmed = await confirmDialog(
    context,
    title: l10n.resetData,
    message: l10n.resetDataBody,
    confirmLabel: l10n.reset,
    destructive: true,
  );
  if (!confirmed || !context.mounted) return;
  try {
    await ref.read(dataResetServiceProvider)();
    if (context.mounted) context.go(Routes.onboarding);
  } on Object catch (error) {
    AppLogger.error('Settings', 'Reset failed', error);
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(ErrorView.messageFor(l10n, error))),
      );
    }
  }
}
