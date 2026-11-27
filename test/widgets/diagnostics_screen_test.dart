import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/core/diagnostics/diagnostics_log.dart';
import 'package:glassform/core/logging/app_logger.dart';
import 'package:glassform/features/settings/application/data_reset_service.dart';
import 'package:glassform/features/settings/application/diagnostics_controller.dart';
import 'package:glassform/features/settings/presentation/diagnostics_screen.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

void main() {
  testWidgets('empty state, then entries appear and can be cleared', (
    tester,
  ) async {
    setSurface(tester, kPhone);
    final harness = await TestHarness.create();
    final log = DiagnosticsLog();
    await tester.pumpWidget(
      testApp(
        const DiagnosticsScreen(),
        overrides: [
          ...harness.overrides,
          diagnosticsLogProvider.overrideWithValue(log),
        ],
      ),
    );
    expect(find.text('No errors recorded'), findsOneWidget);

    log.record(LogLevel.error, 'Editor', 'Save failed');
    await tester.pump();
    expect(find.text('Save failed'), findsOneWidget);
    expect(find.text('Copy report'), findsOneWidget);

    await tester.tap(find.text('Clear log'));
    await tester.pump();
    expect(find.text('No errors recorded'), findsOneWidget);
  });

  test('reset app data clears the diagnostics log', () async {
    final harness = await TestHarness.create();
    final log = DiagnosticsLog()..record(LogLevel.error, 'T', 'x');
    final container = ProviderContainer.test(
      overrides: [
        ...harness.overrides,
        diagnosticsLogProvider.overrideWithValue(log),
      ],
    );
    await container.read(dataResetServiceProvider)();
    expect(log.entries, isEmpty);
  });
}
