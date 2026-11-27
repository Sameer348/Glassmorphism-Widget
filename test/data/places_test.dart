import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/places.dart';
import 'package:glassform/models/widget_options.dart';

void main() {
  test('every place has valid, coarse coordinates and a country code', () {
    for (final place in Places.all) {
      expect(place.latitude, inInclusiveRange(-90, 90), reason: place.label);
      expect(place.longitude, inInclusiveRange(-180, 180), reason: place.label);
      expect(
        place.country,
        matches(RegExp(r'^[A-Z]{2}$')),
        reason: place.label,
      );
      // Two decimals at most (about 1 km): no precise positions.
      expect(
        (place.latitude * 100).roundToDouble(),
        closeTo(place.latitude * 100, 1e-6),
      );
      expect(
        (place.longitude * 100).roundToDouble(),
        closeTo(place.longitude * 100, 1e-6),
      );
    }
  });

  test('name + country pairs are unique', () {
    final labels = Places.all.map((p) => p.label).toList();
    expect(labels.toSet().length, labels.length);
  });

  test('search ranks prefix matches first and matches country codes', () {
    final results = Places.search('lo');
    expect(results.first.name.toLowerCase(), startsWith('lo'));
    expect(
      Places.search(
        'pk',
      ).every((p) => p.country == 'PK' || p.name.toLowerCase().contains('pk')),
      isTrue,
    );
    expect(Places.search('zzzz'), isEmpty);
    expect(Places.search(''), isNotEmpty);
  });

  test('weather place fields round-trip and default to "not chosen"', () {
    const empty = WidgetOptions.weather();
    expect((empty as WeatherOptions).placeName, isEmpty);
    expect(empty.latitude, isNull);

    const chosen = WidgetOptions.weather(
      placeName: 'Oslo',
      placeCountry: 'NO',
      latitude: 59.91,
      longitude: 10.75,
    );
    expect(WidgetOptions.fromJson(chosen.toJson()), chosen);
    // Older documents without place fields still load.
    expect(
      WidgetOptions.fromJson({'kind': 'weather'}),
      const WidgetOptions.weather(),
    );
  });
}
