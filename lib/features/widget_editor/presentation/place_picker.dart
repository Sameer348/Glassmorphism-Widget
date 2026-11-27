import 'package:flutter/material.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../data/places.dart';

/// Searchable list of cities from the offline [Places] list. Picking a city
/// needs no network and no location permission.
Future<Place?> showPlacePicker(BuildContext context) {
  return showModalBottomSheet<Place>(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    builder: (context) =>
        const FractionallySizedBox(heightFactor: 0.85, child: _PlacePicker()),
  );
}

class _PlacePicker extends StatefulWidget {
  const _PlacePicker();

  @override
  State<_PlacePicker> createState() => _PlacePickerState();
}

class _PlacePickerState extends State<_PlacePicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final results = Places.search(_query, limit: 60);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: TextField(
            autofocus: true,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: l10n.searchCities,
              prefixIcon: const Icon(Icons.search_rounded),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? Center(child: Text(l10n.noCitiesFound))
              : ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final place = results[index];
                    return ListTile(
                      leading: const Icon(Icons.location_city_rounded),
                      title: Text(place.name),
                      subtitle: Text(place.country),
                      onTap: () => Navigator.of(context).pop(place),
                    );
                  },
                ),
        ),
      ],
    );
  }
}
