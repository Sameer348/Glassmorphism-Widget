import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/widget_definition.dart';
import '../../../repositories/preferences_repository.dart';
import '../../gallery/application/catalog_providers.dart';

/// Favorite catalog ids, most recent first.
class FavoritesController extends Notifier<List<String>> {
  @override
  List<String> build() => ref.watch(preferencesRepositoryProvider).favorites;

  bool isFavorite(String id) => state.contains(id);

  Future<void> toggle(String id) async {
    state = state.contains(id)
        ? state.where((favorite) => favorite != id).toList()
        : [id, ...state];
    await ref.read(preferencesRepositoryProvider).setFavorites(state);
  }
}

final favoritesProvider = NotifierProvider<FavoritesController, List<String>>(
  FavoritesController.new,
);

final isFavoriteProvider = Provider.family<bool, String>(
  (ref, id) => ref.watch(favoritesProvider).contains(id),
);

/// Favorites resolved against the catalog; ids no longer in the catalog
/// are skipped (but kept in storage).
final favoriteWidgetsProvider = Provider<List<WidgetDefinition>>((ref) {
  final ids = ref.watch(favoritesProvider);
  return [for (final id in ids) ?ref.watch(widgetDefinitionProvider(id))];
});
