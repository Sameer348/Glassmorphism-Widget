import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/models/widget_options.dart';
import 'package:glassform/widgets/preview/widget_preview.dart';

import '../helpers/test_harness.dart';

void main() {
  testWidgets('previews paint on their own layer', (tester) async {
    final config = WidgetCatalog.all.first.createConfig(id: 't', now: kTestNow);
    await tester.pumpWidget(
      testApp(Center(child: WidgetPreview(config: config))),
    );
    expect(
      find.descendant(
        of: find.byType(WidgetPreview),
        matching: find.byType(RepaintBoundary),
      ),
      findsWidgets,
    );
  });

  testWidgets('photos decode at tile size, not full resolution', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final harness = await TestHarness.create();
    harness.nativeWidgets.photoDir = '/tmp/glassform-test-photos';
    final collage = WidgetCatalog.all.firstWhere(
      (d) => d.id == 'photo_collage',
    );
    final base = collage.createConfig(id: 't', now: kTestNow);
    final config = base.copyWith(
      options: (base.options as PhotoOptions).copyWith(
        photos: ['a.jpg', 'b.jpg', 'c.jpg', 'd.jpg'],
      ),
    );
    await tester.pumpWidget(
      testApp(
        Center(
          child: SizedBox(width: 360, child: WidgetPreview(config: config)),
        ),
        overrides: harness.overrides,
      ),
    );
    await tester.pump();
    final images = tester.widgetList<Image>(find.byType(Image)).toList();
    expect(images, hasLength(4));
    for (final image in images) {
      final width = (image.image as ResizeImage).width!;
      // A collage tile is under half the widget: far below the 1080 px copy.
      expect(width, lessThan(600));
      expect(width, greaterThanOrEqualTo(64));
    }
  });
}
