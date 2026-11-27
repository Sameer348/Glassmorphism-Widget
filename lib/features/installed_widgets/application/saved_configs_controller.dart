import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/widget_config.dart';
import '../../../repositories/widget_repository.dart';

@immutable
class SavedConfigsState {
  const SavedConfigsState({required this.configs, this.unreadableCount = 0});

  final List<WidgetConfig> configs;

  /// Stored designs this version could not open. They are preserved.
  final int unreadableCount;

  WidgetConfig? byId(String id) {
    for (final config in configs) {
      if (config.id == id) return config;
    }
    return null;
  }
}

/// Saved widget designs, newest first.
class SavedConfigsController extends AsyncNotifier<SavedConfigsState> {
  WidgetRepository get _repository => ref.read(widgetRepositoryProvider);

  @override
  Future<SavedConfigsState> build() async {
    final result = await ref
        .watch(widgetRepositoryProvider)
        .loadConfigurations();
    return SavedConfigsState(
      configs: result.configs,
      unreadableCount: result.unreadableIds.length,
    );
  }

  Future<void> save(WidgetConfig config) async {
    await _repository.saveConfiguration(config);
    final current = state.value ?? const SavedConfigsState(configs: []);
    state = AsyncData(
      SavedConfigsState(
        configs: [
          config,
          ...current.configs.where((existing) => existing.id != config.id),
        ],
        unreadableCount: current.unreadableCount,
      ),
    );
  }

  Future<void> delete(String configId) async {
    await _repository.deleteConfiguration(configId);
    final current = state.value;
    if (current == null) return;
    state = AsyncData(
      SavedConfigsState(
        configs: current.configs.where((c) => c.id != configId).toList(),
        unreadableCount: current.unreadableCount,
      ),
    );
  }
}

final savedConfigsProvider =
    AsyncNotifierProvider<SavedConfigsController, SavedConfigsState>(
      SavedConfigsController.new,
    );
