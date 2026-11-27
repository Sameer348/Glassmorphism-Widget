import 'package:flutter/material.dart';

import '../../../core/layout/breakpoints.dart';
import '../../../models/widget_definition.dart';
import '../../../widgets/common/widget_preview_card.dart';

/// Lazily built responsive grid of widget cards.
class WidgetSliverGrid extends StatelessWidget {
  const WidgetSliverGrid({
    super.key,
    required this.widgets,
    required this.horizontalPadding,
    required this.onTap,
  });

  final List<WidgetDefinition> widgets;
  final double horizontalPadding;
  final ValueChanged<WidgetDefinition> onTap;

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: EdgeInsets.fromLTRB(
        horizontalPadding,
        4,
        horizontalPadding,
        MediaQuery.paddingOf(context).bottom + 24,
      ),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) => SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: Breakpoints.galleryColumns(
              constraints.crossAxisExtent,
            ),
            mainAxisSpacing: 14,
            crossAxisSpacing: 14,
            childAspectRatio: 0.8,
          ),
          itemCount: widgets.length,
          itemBuilder: (context, index) => WidgetPreviewCard(
            definition: widgets[index],
            onTap: () => onTap(widgets[index]),
          ),
        ),
      ),
    );
  }
}
