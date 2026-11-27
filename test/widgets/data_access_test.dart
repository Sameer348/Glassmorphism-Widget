import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/features/widget_editor/presentation/options_editor.dart';
import 'package:glassform/models/widget_options.dart';
import 'package:glassform/repositories/native_widget_repository.dart';
import 'package:glassform/repositories/photo_repository.dart';

import '../helpers/test_harness.dart';

class _FakePhotos implements PhotoRepository {
  int? requested;

  @override
  Future<List<String>> pickPhotos({required int count}) async {
    requested = count;
    return List.generate(count, (i) => 'p$i.jpg');
  }
}

void main() {
  testWidgets('calendar access is explained, then requested only on Continue', (
    tester,
  ) async {
    final harness = await TestHarness.create();
    WidgetOptions? changed;
    await tester.pumpWidget(
      testApp(
        SingleChildScrollView(
          child: OptionsEditor(
            options: const WidgetOptions.calendar(view: CalendarView.agenda),
            onChanged: (o) => changed = o,
          ),
        ),
        overrides: harness.overrides,
      ),
    );
    await tester.pumpAndSettle();
    expect(changed, isNull);
    expect(harness.nativeWidgets.calendarRequests, 0, reason: 'never on open');

    await tester.tap(find.text('Allow calendar access'));
    await tester.pumpAndSettle();
    expect(find.text('Calendar access'), findsWidgets);

    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(harness.nativeWidgets.calendarRequests, 0);

    await tester.tap(find.text('Allow calendar access'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(harness.nativeWidgets.calendarRequests, 1);
    expect(find.textContaining('Allowed.'), findsOneWidget);
  });

  testWidgets('today view never shows the calendar permission control', (
    tester,
  ) async {
    final harness = await TestHarness.create();
    await tester.pumpWidget(
      testApp(
        SingleChildScrollView(
          child: OptionsEditor(
            options: const WidgetOptions.calendar(),
            onChanged: (_) {},
          ),
        ),
        overrides: harness.overrides,
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Allow calendar access'), findsNothing);
  });

  testWidgets('choosing photos stores the picked file names', (tester) async {
    final harness = await TestHarness.create();
    harness.nativeWidgets.photoDir = '/tmp/widget_photos';
    final photos = _FakePhotos();
    WidgetOptions? changed;
    await tester.pumpWidget(
      testApp(
        SingleChildScrollView(
          child: OptionsEditor(
            options: const WidgetOptions.photo(photoCount: 4),
            onChanged: (o) => changed = o,
          ),
        ),
        overrides: [
          ...harness.overrides,
          photoRepositoryProvider.overrideWithValue(photos),
        ],
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('Choose photos'));
    await tester.pumpAndSettle();
    expect(photos.requested, 4);
    expect((changed! as PhotoOptions).photos, [
      'p0.jpg',
      'p1.jpg',
      'p2.jpg',
      'p3.jpg',
    ]);
  });

  testWidgets(
    'photo choosing is disabled where photo widgets are unsupported',
    (tester) async {
      final harness = await TestHarness.create(); // photoDir stays null
      await tester.pumpWidget(
        testApp(
          SingleChildScrollView(
            child: OptionsEditor(
              options: const WidgetOptions.photo(),
              onChanged: (_) {},
            ),
          ),
          overrides: harness.overrides,
        ),
      );
      await tester.pumpAndSettle();
      expect(find.textContaining("aren't available"), findsOneWidget);
    },
  );

  test('unsupported platforms report calendar access as unavailable', () async {
    const repo = UnsupportedWidgetRepository();
    expect(await repo.calendarAccess(), CalendarAccess.unavailable);
    expect(await repo.photoDirectory(), isNull);
  });
}
