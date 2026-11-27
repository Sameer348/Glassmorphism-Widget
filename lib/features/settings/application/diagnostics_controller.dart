import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/diagnostics/diagnostics_log.dart';

/// The app's diagnostics log. `main.dart` overrides it with a file-backed
/// log; the default keeps entries in memory only.
final diagnosticsLogProvider = Provider<DiagnosticsLog>((ref) {
  final log = DiagnosticsLog();
  ref.onDispose(log.dispose);
  return log;
});

/// Recorded entries, newest first. Rebuilds when the log changes.
final diagnosticEntriesProvider = Provider<List<DiagnosticEntry>>((ref) {
  final log = ref.watch(diagnosticsLogProvider);
  void changed() => ref.invalidateSelf();
  log.addListener(changed);
  ref.onDispose(() => log.removeListener(changed));
  return log.entries;
});
