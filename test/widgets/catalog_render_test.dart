import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/models/widget_config_factory.dart';
import 'package:glassform/models/widget_style.dart';
import 'package:glassform/widgets/preview/widget_preview.dart';

import '../helpers/test_harness.dart';

/// Every catalog widget must render in every supported size and density,
/// in both themes, without overflow or exceptions.
void main() {
  for (final brightness in Brightness.values) {
    for (final definition in WidgetCatalog.all) {
      testWidgets('${definition.id} renders (${brightness.name})', (
        tester,
      ) async {
        for (final size in definition.supportedSizes) {
          for (final density in LayoutStyle.values) {
            for (final scale in [0.8, 1.4]) {
              final config = definition
                  .createConfig(id: 't', now: kTestNow, size: size)
                  .copyWith
                  .layout(style: density)
                  .copyWith
                  .typography(scale: scale);
              await tester.pumpWidget(
                testApp(
                  Center(
                    child: SizedBox(
                      width: 360,
                      child: WidgetPreview(
                        config: config,
                        quality: PreviewQuality.full,
                      ),
                    ),
                  ),
                  brightness: brightness,
                ),
              );
              expect(
                tester.takeException(),
                isNull,
                reason: '${definition.id} $size $density x$scale',
              );
            }
          }
        }
      });
    }
  }
}
