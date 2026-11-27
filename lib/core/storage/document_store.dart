import 'dart:convert';
import 'dart:io';

import '../errors/app_error.dart';

typedef JsonMap = Map<String, Object?>;

/// Persists one JSON document. Implementations must never leave a
/// half-written document behind.
abstract interface class DocumentStore {
  Future<JsonMap?> read();
  Future<void> write(JsonMap document);

  /// Copies the current document aside (before risky changes such as
  /// schema migrations). No-op when nothing is stored.
  Future<void> backup(String suffix);

  Future<void> clear();
}

/// File-backed store using write-to-temp-then-rename for atomic updates.
class FileDocumentStore implements DocumentStore {
  FileDocumentStore(this.file);

  final File file;

  @override
  Future<JsonMap?> read() async {
    try {
      if (!await file.exists()) return null;
      final text = await file.readAsString();
      if (text.trim().isEmpty) return null;
      final decoded = jsonDecode(text);
      if (decoded is! Map<String, Object?>) {
        throw const StorageError('Stored document is not a JSON object');
      }
      return decoded;
    } on AppError {
      rethrow;
    } on Object catch (error) {
      throw StorageError(
        'Could not read ${file.uri.pathSegments.last}',
        cause: error,
      );
    }
  }

  @override
  Future<void> write(JsonMap document) async {
    try {
      await file.parent.create(recursive: true);
      final temp = File('${file.path}.tmp');
      await temp.writeAsString(jsonEncode(document), flush: true);
      await temp.rename(file.path);
    } on Object catch (error) {
      throw StorageError(
        'Could not write ${file.uri.pathSegments.last}',
        cause: error,
      );
    }
  }

  @override
  Future<void> backup(String suffix) async {
    try {
      if (await file.exists()) await file.copy('${file.path}.$suffix.bak');
    } on Object catch (error) {
      throw StorageError('Could not back up document', cause: error);
    }
  }

  @override
  Future<void> clear() async {
    try {
      if (await file.exists()) await file.delete();
    } on Object catch (error) {
      throw StorageError('Could not clear document', cause: error);
    }
  }
}

/// In-memory store for tests and previews.
class MemoryDocumentStore implements DocumentStore {
  MemoryDocumentStore([JsonMap? initial])
    : _document = initial == null ? null : _copy(initial);

  JsonMap? _document;
  final Map<String, JsonMap> backups = {};

  @override
  Future<JsonMap?> read() async => _document == null ? null : _copy(_document!);

  @override
  Future<void> write(JsonMap document) async => _document = _copy(document);

  @override
  Future<void> backup(String suffix) async {
    if (_document != null) backups[suffix] = _copy(_document!);
  }

  @override
  Future<void> clear() async => _document = null;

  static JsonMap _copy(JsonMap value) =>
      jsonDecode(jsonEncode(value)) as JsonMap;
}
