import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/l10n_provider.dart';
import '../../../core/extensions/catalog_l10n.dart';
import '../../../l10n/app_localizations.dart';
import '../../../models/widget_category.dart';
import '../../../models/widget_definition.dart';
import 'catalog_providers.dart';

@immutable
class GalleryFilter {
  const GalleryFilter({this.query = '', this.category, this.freeOnly = false});

  final String query;
  final WidgetCategory? category;
  final bool freeOnly;

  GalleryFilter copyWith({
    String? query,
    WidgetCategory? Function()? category,
    bool? freeOnly,
  }) => GalleryFilter(
    query: query ?? this.query,
    category: category != null ? category() : this.category,
    freeOnly: freeOnly ?? this.freeOnly,
  );

  /// Matches the localized name and description, and the English ones too,
  /// so either finds a widget.
  bool matches(WidgetDefinition widget, [AppLocalizations? l10n]) {
    if (category != null && widget.category != category) return false;
    if (freeOnly && widget.isPremium) return false;
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return true;
    final texts = [
      widget.name,
      widget.description,
      if (l10n != null) ...[
        widget.localizedName(l10n),
        widget.localizedDescription(l10n),
      ],
    ];
    return texts.any((text) => text.toLowerCase().contains(q)) ||
        widget.category.name.contains(q);
  }
}

class GalleryFilterController extends Notifier<GalleryFilter> {
  @override
  GalleryFilter build() => const GalleryFilter();

  void setQuery(String query) => state = state.copyWith(query: query);

  void setCategory(WidgetCategory? category) =>
      state = state.copyWith(category: () => category);

  void setFreeOnly(bool value) => state = state.copyWith(freeOnly: value);
}

final galleryFilterProvider =
    NotifierProvider<GalleryFilterController, GalleryFilter>(
      GalleryFilterController.new,
    );

final filteredWidgetsProvider = Provider<List<WidgetDefinition>>((ref) {
  final filter = ref.watch(galleryFilterProvider);
  final l10n = ref.watch(l10nProvider);
  return ref
      .watch(catalogProvider)
      .where((widget) => filter.matches(widget, l10n))
      .toList(growable: false);
});
