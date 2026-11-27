import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/core/errors/app_error.dart';
import 'package:glassform/core/storage/document_store.dart';

void main() {
  late Directory dir;
  late File file;

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('glassform_store');
    file = File('${dir.path}/doc.json');
  });

  tearDown(() => dir.delete(recursive: true));

  test('returns null when nothing is stored', () async {
    expect(await FileDocumentStore(file).read(), isNull);
  });

  test('writes atomically and reads back', () async {
    final store = FileDocumentStore(file);
    await store.write({
      'a': 1,
      'b': ['x'],
    });
    expect(await store.read(), {
      'a': 1,
      'b': ['x'],
    });
    expect(File('${file.path}.tmp').existsSync(), isFalse);
  });

  test('backs up and clears', () async {
    final store = FileDocumentStore(file);
    await store.write({'a': 1});
    await store.backup('v1');
    expect(File('${file.path}.v1.bak').existsSync(), isTrue);
    await store.clear();
    expect(await store.read(), isNull);
  });

  test('reports corrupt files as StorageError', () async {
    await file.writeAsString('{not json');
    expect(FileDocumentStore(file).read(), throwsA(isA<StorageError>()));
    await file.writeAsString('[1, 2]');
    expect(FileDocumentStore(file).read(), throwsA(isA<StorageError>()));
  });
}
