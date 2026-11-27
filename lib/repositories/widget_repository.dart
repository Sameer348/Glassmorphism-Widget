import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/errors/app_error.dart';
import '../core/logging/app_logger.dart';
import '../core/storage/document_store.dart';
import '../data/migrations/widget_config_migrator.dart';
import '../data/widget_catalog.dart';
import '../models/widget_config.dart';
import '../models/widget_definition.dart';

/// Result of loading saved designs. [unreadableIds] are stored entries
/// that could not be parsed or migrated; they are kept on disk untouched.
@immutable
class ConfigLoadResult {
  const ConfigLoadResult({required this.configs, required this.unreadableIds});

  final List<WidgetConfig> configs;
  final List<String> unreadableIds;
}

abstract interface class WidgetRepository {
  List<WidgetDefinition> getWidgets();
  WidgetDefinition? getWidget(String id);

  Future<ConfigLoadResult> loadConfigurations();
  Future<void> saveConfiguration(WidgetConfig config);
  Future<void> deleteConfiguration(String configId);
  Future<void> deleteAllConfigurations();
}

/// Catalog in code, saved designs in a local JSON document. Nothing leaves
/// the device.
class LocalWidgetRepository implements WidgetRepository {
  LocalWidgetRepository({
    required this._store,
    List<WidgetDefinition> catalog = WidgetCatalog.all,
    this._migrator = const WidgetConfigMigrator(),
  }) : _catalog = catalog,
       _byId = {for (final widget in catalog) widget.id: widget};

  static const String _tag = 'WidgetRepository';
  static const int _storeVersion = 1;
  static const String _configsKey = 'configs';

  final DocumentStore _store;
  final List<WidgetDefinition> _catalog;
  final Map<String, WidgetDefinition> _byId;
  final WidgetConfigMigrator _migrator;

  /// Raw stored entries by config id, including unreadable ones, so a save
  /// never drops data this version of the app could not understand.
  Map<String, Object?>? _raw;
  Future<void> _pendingWrite = Future<void>.value();

  @override
  List<WidgetDefinition> getWidgets() => _catalog;

  @override
  WidgetDefinition? getWidget(String id) => _byId[id];

  @override
  Future<ConfigLoadResult> loadConfigurations() async {
    final raw = await _loadRaw();
    final configs = <WidgetConfig>[];
    final unreadable = <String>[];
    final migrated = <String, JsonMap>{};

    for (final entry in raw.entries) {
      final value = entry.value;
      try {
        if (value is! Map<String, Object?>) {
          throw ConfigurationError('Config ${entry.key} is not an object');
        }
        final needsMigration = _migrator.needsMigration(value);
        final json = _migrator.migrate(value);
        configs.add(WidgetConfig.fromJson(json));
        if (needsMigration) migrated[entry.key] = json;
      } on Object catch (error) {
        AppLogger.warning(
          _tag,
          'Keeping unreadable config ${entry.key}',
          error,
        );
        unreadable.add(entry.key);
      }
    }

    if (migrated.isNotEmpty) {
      raw.addAll(migrated);
      await _store.backup('pre-migration-v${_migrator.currentVersion}');
      await _persist();
    }
    configs.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return ConfigLoadResult(configs: configs, unreadableIds: unreadable);
  }

  @override
  Future<void> saveConfiguration(WidgetConfig config) async {
    final raw = await _loadRaw();
    raw[config.id] = config.toJson();
    await _persist();
  }

  @override
  Future<void> deleteConfiguration(String configId) async {
    final raw = await _loadRaw();
    if (raw.remove(configId) != null) await _persist();
  }

  @override
  Future<void> deleteAllConfigurations() async {
    _raw = {};
    await _serialized(_store.clear);
  }

  Future<Map<String, Object?>> _loadRaw() async {
    final cached = _raw;
    if (cached != null) return cached;
    final document = await _store.read();
    final entries = document?[_configsKey];
    final raw = <String, Object?>{
      if (entries is Map<String, Object?>) ...entries,
    };
    return _raw = raw;
  }

  Future<void> _persist() {
    final snapshot = <String, Object?>{
      'storeVersion': _storeVersion,
      _configsKey: Map<String, Object?>.of(_raw ?? const {}),
    };
    return _serialized(() => _store.write(snapshot));
  }

  /// Runs writes one after another so concurrent saves cannot interleave.
  Future<void> _serialized(Future<void> Function() action) {
    final next = _pendingWrite.then((_) => action());
    _pendingWrite = next.catchError((Object _) {});
    return next;
  }
}

/// Overridden in `main.dart` (and in tests) with a configured instance.
final widgetRepositoryProvider = Provider<WidgetRepository>(
  (ref) => throw UnimplementedError('widgetRepositoryProvider not overridden'),
);
