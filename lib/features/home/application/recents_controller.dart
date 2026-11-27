import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../models/widget_definition.dart';
import '../../../repositories/preferences_repository.dart';
import '../../gallery/application/catalog_providers.dart';

/// Recently viewed catalog ids, stored only on this device.
class RecentsController extends Notifier<List<String>> {
  @override
  List<String> build() => ref.watch(preferencesRepositoryProvider).recents;

  Future<void> recordView(String id) async {
    if (state.isNotEmpty && state.first == id) return;
    state = [
      id,
      ...state.where((recent) => recent != id),
    ].take(PreferencesRepository.maxRecents).toList();
    await ref.read(preferencesRepositoryProvider).setRecents(state);
  }
}

final recentsProvider = NotifierProvider<RecentsController, List<String>>(
  RecentsController.new,
);

final recentWidgetsProvider = Provider<List<WidgetDefinition>>((ref) {
  final ids = ref.watch(recentsProvider);
  return [for (final id in ids) ?ref.watch(widgetDefinitionProvider(id))];
});
