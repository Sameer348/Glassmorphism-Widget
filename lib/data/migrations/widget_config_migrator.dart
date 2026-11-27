import '../../core/errors/app_error.dart';
import '../../core/storage/document_store.dart' show JsonMap;
import '../../models/widget_config.dart';

/// Upgrades the JSON of a stored config by one schema version.
typedef ConfigMigrationStep = JsonMap Function(JsonMap json);

/// Upgrades stored widget configurations to the current schema.
///
/// Steps are keyed by the version they upgrade *from*: step `1` turns a v1
/// document into a v2 document. Migration works on raw JSON so a step never
/// depends on today's Dart model. A document that cannot be migrated raises
/// [ConfigurationError]; callers keep the original JSON instead of
/// discarding it.
class WidgetConfigMigrator {
  const WidgetConfigMigrator({
    this.currentVersion = kWidgetConfigSchemaVersion,
    this.steps = productionSteps,
  });

  /// Registered production migrations. Empty while the schema is at v1.
  static const Map<int, ConfigMigrationStep> productionSteps = {};

  final int currentVersion;
  final Map<int, ConfigMigrationStep> steps;

  bool needsMigration(JsonMap json) => _versionOf(json) < currentVersion;

  JsonMap migrate(JsonMap json) {
    var version = _versionOf(json);
    if (version > currentVersion) {
      throw ConfigurationError(
        'Config schema v$version is newer than supported v$currentVersion',
      );
    }
    var document = Map<String, Object?>.of(json);
    while (version < currentVersion) {
      final step = steps[version];
      if (step == null) {
        throw ConfigurationError('No migration from schema v$version');
      }
      document = Map<String, Object?>.of(step(document));
      version += 1;
      document['schemaVersion'] = version;
    }
    return document;
  }

  int _versionOf(JsonMap json) {
    final version = json['schemaVersion'];
    if (version is int && version >= 1) return version;
    throw ConfigurationError('Missing or invalid schemaVersion: $version');
  }
}
