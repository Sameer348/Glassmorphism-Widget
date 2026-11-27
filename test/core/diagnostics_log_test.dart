import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/core/diagnostics/diagnostics_log.dart';
import 'package:glassform/core/errors/app_error.dart';
import 'package:glassform/core/logging/app_logger.dart';
import 'package:glassform/core/storage/document_store.dart';

void main() {
  group('scrubDiagnosticText', () {
    test('removes coordinates, quoted text, paths, emails and tokens', () {
      final scrubbed = scrubDiagnosticText(
        'Failed at 59.91,10.75 for "Dentist with Sam" in '
        '/var/mobile/Containers/Data/photo_1.jpg mail a@b.com '
        'key ${'x' * 40}',
      );
      expect(scrubbed, isNot(contains('59.91')));
      expect(scrubbed, isNot(contains('Dentist')));
      expect(scrubbed, isNot(contains('photo_1')));
      expect(scrubbed, isNot(contains('a@b.com')));
      expect(scrubbed, isNot(contains('xxxx')));
      expect(scrubbed, contains('Failed at'));
    });

    test('drops URL queries and keeps only the first line', () {
      final scrubbed = scrubDiagnosticText(
        'GET https://api.met.no/forecast?lat=59.91&lon=10.75 failed\n'
        '{"note": "my secret note"}',
      );
      expect(scrubbed, 'GET https://api.met.no/forecast?<query> failed');
    });

    test('caps length', () {
      expect(scrubDiagnosticText('a ' * 500).length, lessThanOrEqualTo(240));
    });
  });

  test('ownFrames keeps only Glassform frames without columns', () {
    final trace = StackTrace.fromString(
      '#0      Foo.bar (package:glassform/a/b.dart:12:5)\n'
      '#1      State.build (package:flutter/src/widgets/framework.dart:1:1)\n'
      '#2      main (package:glassform/main.dart:40:3)\n',
    );
    expect(ownFrames(trace), ['Foo.bar (a/b.dart:12)', 'main (main.dart:40)']);
    expect(ownFrames(null), isEmpty);
  });

  test('records warnings and errors only, newest first', () {
    final log = DiagnosticsLog()
      ..record(LogLevel.info, 'T', 'ignored')
      ..record(LogLevel.warning, 'T', 'first')
      ..record(
        LogLevel.error,
        'T',
        'second',
        const StorageError('Could not read "x"'),
      );
    expect(log.entries.map((e) => e.message), ['second', 'first']);
    expect(log.entries.first.error, startsWith('StorageError'));
    expect(log.entries.first.error, isNot(contains('"x"')));
  });

  test('keeps at most maxEntries', () {
    final log = DiagnosticsLog();
    for (var i = 0; i < DiagnosticsLog.maxEntries + 5; i++) {
      log.record(LogLevel.warning, 'T', 'n$i');
    }
    expect(log.entries, hasLength(DiagnosticsLog.maxEntries));
    expect(log.entries.first.message, 'n${DiagnosticsLog.maxEntries + 4}');
  });

  test('persists, drops old entries on load, and clears', () async {
    final store = MemoryDocumentStore();
    var now = DateTime(2026, 11, 2);
    final first = DiagnosticsLog(store: store, clock: () => now)
      ..record(LogLevel.error, 'T', 'old');
    now = DateTime(2026, 11, 20);
    first.record(LogLevel.error, 'T', 'recent');
    await first.flush();

    now = DateTime(2026, 12, 5);
    final second = DiagnosticsLog(store: store, clock: () => now);
    await second.load();
    expect(second.entries.map((e) => e.message), ['recent']);

    await second.clear();
    expect(second.entries, isEmpty);
    expect(await store.read(), isNull);
  });

  test('report contains only what the screen shows', () {
    final log = DiagnosticsLog()..record(LogLevel.error, 'Editor', 'boom');
    final report = log.report(platform: 'iOS');
    expect(report, contains('Platform: iOS'));
    expect(report, contains('ERROR [Editor] boom'));
  });

  test('AppLogger forwards to the sink', () {
    final log = DiagnosticsLog();
    AppLogger.sink = log.record;
    addTearDown(() => AppLogger.sink = null);
    AppLogger.warning('Tag', 'message');
    expect(log.entries.single.tag, 'Tag');
  });
}
