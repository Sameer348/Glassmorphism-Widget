import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/data/theme_catalog.dart';
import 'package:glassform/data/widget_catalog.dart';
import 'package:glassform/models/widget_options.dart';
import 'package:glassform/models/widget_type.dart';

void main() {
  const catalog = WidgetCatalog.all;

  test('has at least the 34 launch widgets', () {
    expect(catalog.length, greaterThanOrEqualTo(34));
  });

  test('ids are unique and stable-looking', () {
    final ids = catalog.map((w) => w.id).toList();
    expect(ids.toSet().length, ids.length);
    for (final id in ids) {
      expect(id, matches(RegExp(r'^[a-z][a-z0-9_]*$')));
    }
  });

  test('every widget has sizes, a name and a description', () {
    for (final widget in catalog) {
      expect(widget.supportedSizes, isNotEmpty, reason: widget.id);
      expect(
        widget.supportedSizes.toSet().length,
        widget.supportedSizes.length,
      );
      expect(widget.name.trim(), isNotEmpty);
      expect(widget.description.trim(), isNotEmpty);
    }
  });

  test('default options belong to the family the type expects', () {
    for (final widget in catalog) {
      expect(
        widget.defaultOptions.runtimeType,
        WidgetOptions.defaultsFor(widget.type).runtimeType,
        reason: widget.id,
      );
    }
  });

  test('every widget type is represented', () {
    final used = catalog.map((w) => w.type).toSet();
    expect(used, containsAll(WidgetType.values));
  });

  test('has free and premium and featured widgets', () {
    expect(catalog.where((w) => !w.isPremium), isNotEmpty);
    expect(catalog.where((w) => w.isPremium), isNotEmpty);
    expect(catalog.where((w) => w.isFeatured), isNotEmpty);
  });

  test('glass presets have unique ids and a free default', () {
    final ids = ThemeCatalog.presets.map((p) => p.id).toList();
    expect(ids.toSet().length, ids.length);
    expect(ThemeCatalog.byId('missing'), ThemeCatalog.frost);
    expect(ThemeCatalog.frost.isPremium, isFalse);
  });
}
