import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/routes.dart';
import '../../models/widget_definition.dart';
import 'widget_preview_card.dart';

/// Horizontal, lazily built row of preview cards.
class WidgetCarousel extends StatelessWidget {
  const WidgetCarousel({
    super.key,
    required this.widgets,
    this.height = 230,
    this.horizontalPadding = 20,
  });

  final List<WidgetDefinition> widgets;
  final double height;
  final double horizontalPadding;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
        itemCount: widgets.length,
        separatorBuilder: (_, _) => const SizedBox(width: 14),
        itemBuilder: (context, index) {
          final widget = widgets[index];
          return SizedBox(
            width: height * 0.86,
            child: WidgetPreviewCard(
              definition: widget,
              onTap: () => context.push(Routes.widget(widget.id)),
            ),
          );
        },
      ),
    );
  }
}
