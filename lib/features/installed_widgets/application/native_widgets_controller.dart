import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/logging/app_logger.dart';
import '../../../models/widget_type.dart';
import '../../../repositories/native_widget_repository.dart';
import 'saved_configs_controller.dart';

/// Keeps native widgets in step with saved designs. Watched once by the app
/// root; every save or delete re-syncs (local IPC only).
final nativeWidgetSyncProvider = Provider<void>((ref) {
  final repository = ref.watch(nativeWidgetRepositoryProvider);
  ref.listen(savedConfigsProvider, (_, next) {
    final configs = next.value?.configs;
    if (configs == null) return;
    unawaited(
      repository.syncDesigns(configs).catchError((Object error) {
        AppLogger.warning('NativeWidgets', 'Sync failed', error);
      }),
    );
  }, fireImmediately: true);
});

/// Whether the current platform can show [type] on the Home Screen now.
final homeScreenSupportProvider = Provider.family<bool, WidgetType>(
  (ref, type) => ref.watch(nativeWidgetRepositoryProvider).supports(type),
);

final canRequestPinProvider = FutureProvider<bool>((ref) async {
  try {
    return await ref.watch(nativeWidgetRepositoryProvider).canRequestPin();
  } on Object {
    return false;
  }
});

/// Widgets currently on the Home Screen. Invalidate to refresh.
final placedWidgetsProvider = FutureProvider<List<PlacedWidget>>((ref) async {
  try {
    return await ref.watch(nativeWidgetRepositoryProvider).placedWidgets();
  } on Object catch (error) {
    AppLogger.warning('NativeWidgets', 'Could not list placed widgets', error);
    return const [];
  }
});

/// Number of placed widgets showing each design id.
final placementCountsProvider = Provider<Map<String, int>>((ref) {
  final placed = ref.watch(placedWidgetsProvider).value ?? const [];
  final counts = <String, int>{};
  for (final widget in placed) {
    final id = widget.designId;
    if (id != null) counts[id] = (counts[id] ?? 0) + 1;
  }
  return counts;
});
