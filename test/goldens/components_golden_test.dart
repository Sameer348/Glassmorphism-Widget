@Tags(['golden'])
library;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/widgets/common/widget_preview_card.dart';
import 'package:glassform/widgets/glass/glass_card.dart';
import 'package:glassform/widgets/preview/preview_wallpaper.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

void main() {
  for (final brightness in Brightness.values) {
    testWidgets('GlassCard (${brightness.name})', (tester) async {
      setSurface(tester, const Size(320, 200));
      await tester.pumpWidget(
        testApp(
          const PreviewWallpaper(
            child: Center(
              child: SizedBox(
                width: 240,
                child: GlassCard(child: SizedBox(height: 80)),
              ),
            ),
          ),
          brightness: brightness,
        ),
      );
      await expectLater(
        find.byType(PreviewWallpaper),
        matchesGoldenFile('goldens/glass_card_${brightness.name}.png'),
      );
    });

    testWidgets('WidgetPreviewCard (${brightness.name})', (tester) async {
      setSurface(tester, const Size(240, 300));
      final harness = await TestHarness.create();
      await tester.pumpWidget(
        testApp(
          Center(
            child: SizedBox(
              width: 200,
              height: 250,
              child: WidgetPreviewCard(
                definition: WidgetCatalog.all.firstWhere(
                  (w) => w.id == 'clock_glass_digital',
                ),
                onTap: () {},
              ),
            ),
          ),
          brightness: brightness,
          overrides: harness.overrides,
        ),
      );
      await expectLater(
        find.byType(WidgetPreviewCard),
        matchesGoldenFile('goldens/widget_preview_card_${brightness.name}.png'),
      );
    });
  }
}
