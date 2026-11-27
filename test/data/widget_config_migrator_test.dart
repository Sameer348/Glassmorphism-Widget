import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/core/errors/app_error.dart';
import 'package:glassform/data/migrations/widget_config_migrator.dart';

void main() {
  group('WidgetConfigMigrator', () {
    const migrator = WidgetConfigMigrator();

    test('leaves current-version documents unchanged', () {
      final json = {'schemaVersion': 1, 'name': 'x'};
      expect(migrator.needsMigration(json), isFalse);
      expect(migrator.migrate(json), json);
    });

    test('refuses documents from a newer schema', () {
      expect(
        () => migrator.migrate({'schemaVersion': 99}),
        throwsA(isA<ConfigurationError>()),
      );
    });

    test('refuses documents without a valid version', () {
      for (final bad in <Map<String, Object?>>[
        {},
        {'schemaVersion': '1'},
        {'schemaVersion': 0},
      ]) {
        expect(() => migrator.migrate(bad), throwsA(isA<ConfigurationError>()));
      }
    });

    test('applies chained steps in order and stamps each version', () {
      final chained = WidgetConfigMigrator(
        currentVersion: 3,
        steps: {
          1: (json) => {...json, 'title': json['name']}..remove('name'),
          2: (json) => {...json, 'title': '${json['title']}!'},
        },
      );
      final original = {'schemaVersion': 1, 'name': 'Clock'};

      expect(chained.needsMigration(original), isTrue);
      expect(chained.migrate(original), {
        'schemaVersion': 3,
        'title': 'Clock!',
      });
      expect(original, {
        'schemaVersion': 1,
        'name': 'Clock',
      }, reason: 'input untouched');
    });

    test('fails loudly when a step is missing', () {
      const gap = WidgetConfigMigrator(currentVersion: 2);
      expect(
        () => gap.migrate({'schemaVersion': 1}),
        throwsA(isA<ConfigurationError>()),
      );
    });
  });
}
