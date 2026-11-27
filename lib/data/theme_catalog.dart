import 'dart:ui' show Color;

import 'package:flutter/foundation.dart';

import '../models/widget_style.dart';

/// A named glass look users can apply to any widget.
@immutable
class GlassPreset {
  const GlassPreset({
    required this.id,
    required this.name,
    required this.style,
    this.isPremium = false,
  });

  final String id;
  final String name;
  final GlassStyle style;
  final bool isPremium;
}

/// Original glass presets. Add new looks here; nothing else changes.
abstract final class ThemeCatalog {
  static const GlassPreset frost = GlassPreset(
    id: 'frost',
    name: 'Frost',
    style: GlassStyle(),
  );

  static const List<GlassPreset> presets = [
    frost,
    GlassPreset(
      id: 'clear',
      name: 'Clear',
      style: GlassStyle(opacity: 0.06, blur: 12, borderOpacity: 0.3),
    ),
    GlassPreset(
      id: 'smoke',
      name: 'Smoke',
      style: GlassStyle(
        tint: Color(0xFF0E1016),
        opacity: 0.42,
        borderOpacity: 0.12,
        shadowOpacity: 0.3,
      ),
    ),
    GlassPreset(
      id: 'milk',
      name: 'Milk',
      style: GlassStyle(opacity: 0.34, blur: 28, borderOpacity: 0.4),
    ),
    GlassPreset(
      id: 'aurora',
      name: 'Aurora',
      isPremium: true,
      style: GlassStyle(
        opacity: 0.18,
        gradientEnabled: true,
        gradientColor: Color(0xFF38C6F4),
        tint: Color(0xFF8B6CFF),
      ),
    ),
    GlassPreset(
      id: 'ember',
      name: 'Ember',
      isPremium: true,
      style: GlassStyle(
        opacity: 0.2,
        gradientEnabled: true,
        tint: Color(0xFFFF9F45),
        gradientColor: Color(0xFFFF5C5C),
      ),
    ),
    GlassPreset(
      id: 'lagoon',
      name: 'Lagoon',
      isPremium: true,
      style: GlassStyle(
        opacity: 0.2,
        gradientEnabled: true,
        tint: Color(0xFF3CCB8F),
        gradientColor: Color(0xFF4F8DFF),
        cornerRadius: 30,
      ),
    ),
  ];

  static GlassPreset byId(String? id) =>
      presets.firstWhere((preset) => preset.id == id, orElse: () => frost);
}
