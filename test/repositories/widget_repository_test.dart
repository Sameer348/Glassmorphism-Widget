import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/core/storage/document_store.dart';
import 'package:glassform/data/migrations/widget_config_migrator.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/models/widget_config.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/repositories/widget_repository.dart';

WidgetConfig _config(String id, {int minute = 0}) => WidgetCatalog.all.first
    .createConfig(id: id, now: DateTime.utc(2026, 1, 1, 0, minute));

void main() {
  group('LocalWidgetRepository', () {
    test('exposes the catalog', () {
      final repo = LocalWidgetRepository(store: MemoryDocumentStore());
      expect(repo.getWidgets(), WidgetCatalog.all);
      expect(repo.getWidget('clock_analog')?.name, 'Analog');
      expect(repo.getWidget('nope'), isNull);
    });

    test('saves, reloads newest-first and deletes', () async {
      final store = MemoryDocumentStore();
      final repo = LocalWidgetRepository(store: store);
      await repo.saveConfiguration(_config('a'));
      await repo.saveConfiguration(_config('b', minute: 5));

      final reloaded = await LocalWidgetRepository(store: store)
          .loadConfigurations();
      expect(reloaded.configs.map((c) => c.id), ['b', 'a']);
      expect(reloaded.unreadableIds, isEmpty);

      await repo.deleteConfiguration('a');
      final afterDelete = await LocalWidgetRepository(store: store)
          .loadConfigurations();
      expect(afterDelete.configs.map((c) => c.id), ['b']);
    });

    test('keeps unreadable entries untouched across saves', () async {
      final future = {'schemaVersion': 99, 'id': 'future'};
      final store = MemoryDocumentStore({
        'storeVersion': 1,
        'configs': {'future': future, 'junk': 42},
      });
      final repo = LocalWidgetRepository(store: store);

      final result = await repo.loadConfigurations();
      expect(result.configs, isEmpty);
      expect(result.unreadableIds, unorderedEquals(['future', 'junk']));

      await repo.saveConfiguration(_config('new'));
      final stored = (await store.read())!['configs']! as Map<String, Object?>;
      expect(stored['future'], future);
      expect(stored['junk'], 42);
      expect(stored.containsKey('new'), isTrue);
    });

    test('migrates old documents, backing up the original first', () async {
      final v2Json = _config('old').toJson()..['schemaVersion'] = 2;
      final legacy = Map<String, Object?>.of(v2Json)
        ..['schemaVersion'] = 1
        ..['title'] = v2Json['name']
        ..remove('name');
      final store = MemoryDocumentStore({
        'storeVersion': 1,
        'configs': {'old': legacy},
      });
      final repo = LocalWidgetRepository(
        store: store,
        migrator: WidgetConfigMigrator(
          currentVersion: 2,
          steps: {
            1: (json) => {...json, 'name': json['title']}..remove('title'),
          },
        ),
      );

      final result = await repo.loadConfigurations();
      expect(result.configs.single.name, _config('old').name);
      expect(result.configs.single.schemaVersion, 2);
      expect(store.backups.keys, ['pre-migration-v2']);
      final stored = (await store.read())!['configs']! as Map<String, Object?>;
      expect((stored['old']! as Map)['schemaVersion'], 2);
    });

    test('deleteAll clears storage', () async {
      final store = MemoryDocumentStore();
      final repo = LocalWidgetRepository(store: store);
      await repo.saveConfiguration(_config('a'));
      await repo.deleteAllConfigurations();
      expect(await store.read(), isNull);
      expect((await repo.loadConfigurations()).configs, isEmpty);
    });
  });
}
