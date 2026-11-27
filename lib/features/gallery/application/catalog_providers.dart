import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/widget_category.dart';
import '../../../models/widget_definition.dart';
import '../../../repositories/widget_repository.dart';

final catalogProvider = Provider<List<WidgetDefinition>>(
  (ref) => ref.watch(widgetRepositoryProvider).getWidgets(),
);

final widgetDefinitionProvider = Provider.family<WidgetDefinition?, String>(
  (ref, id) => ref.watch(widgetRepositoryProvider).getWidget(id),
);

final featuredWidgetsProvider = Provider<List<WidgetDefinition>>(
  (ref) => ref
      .watch(catalogProvider)
      .where((widget) => widget.isFeatured)
      .toList(growable: false),
);

/// Categories that have at least one widget, in enum order.
final availableCategoriesProvider = Provider<List<WidgetCategory>>((ref) {
  final used = ref.watch(catalogProvider).map((w) => w.category).toSet();
  return WidgetCategory.values.where(used.contains).toList(growable: false);
});
