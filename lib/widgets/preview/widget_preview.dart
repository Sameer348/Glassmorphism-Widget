import 'package:flutter/material.dart';

import '../../models/widget_config.dart';
import 'glass_widget_frame.dart';
import 'widget_renderer.dart';
import 'widget_style_scope.dart';

export 'glass_widget_frame.dart' show PreviewQuality;

/// Renders a [WidgetConfig] as it will look on the Home Screen.
///
/// Content is laid out on the size's fixed reference canvas and scaled to
/// fit, so a preview looks identical in a small grid cell and in the editor.
class WidgetPreview extends StatelessWidget {
  const WidgetPreview({
    super.key,
    required this.config,
    this.quality = PreviewQuality.lite,
    this.semanticLabel,
  });

  final WidgetConfig config;
  final PreviewQuality quality;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final reference = config.size.referenceSize;
    final style = WidgetVisualStyle.fromConfig(
      config,
      Theme.of(context).platform,
    );

    return Semantics(
      image: true,
      label: semanticLabel ?? config.name,
      excludeSemantics: true,
      // Own layer: a ticking clock or blurred glass repaints only itself,
      // not the card or list around it.
      child: RepaintBoundary(
        child: AspectRatio(
          aspectRatio: config.size.aspectRatio,
          child: FittedBox(
            child: SizedBox.fromSize(
              size: reference,
              child: MediaQuery.withNoTextScaling(
                child: WidgetStyleScope(
                  style: style,
                  child: GlassWidgetFrame(
                    glass: config.glass,
                    quality: quality,
                    child: Padding(
                      padding: EdgeInsets.all(config.layout.padding),
                      child: WidgetRenderer(config: config),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
