import 'package:flutter/material.dart';

/// A named accent palette that can drive the app theme or a widget accent.
///
/// Palettes are data, so new ones can be added without touching widgets.
@immutable
class AccentPalette {
  const AccentPalette({required this.id, required this.seed});

  final String id;
  final Color seed;
}

/// Centralized color tokens. Nothing outside `app/theme` should hardcode
/// surface or background colors.
abstract final class AppColors {
  static const AccentPalette neutral = AccentPalette(
    id: 'neutral',
    seed: Color(0xFF9AA4B2),
  );
  static const AccentPalette blue = AccentPalette(
    id: 'blue',
    seed: Color(0xFF4F8DFF),
  );
  static const AccentPalette purple = AccentPalette(
    id: 'purple',
    seed: Color(0xFF8B6CFF),
  );
  static const AccentPalette pink = AccentPalette(
    id: 'pink',
    seed: Color(0xFFFF6FAE),
  );
  static const AccentPalette green = AccentPalette(
    id: 'green',
    seed: Color(0xFF3CCB8F),
  );
  static const AccentPalette orange = AccentPalette(
    id: 'orange',
    seed: Color(0xFFFF9F45),
  );
  static const AccentPalette red = AccentPalette(
    id: 'red',
    seed: Color(0xFFFF5C5C),
  );

  static const List<AccentPalette> palettes = [
    purple,
    blue,
    pink,
    green,
    orange,
    red,
    neutral,
  ];

  static const AccentPalette defaultPalette = purple;

  static AccentPalette paletteById(String? id) => palettes.firstWhere(
    (palette) => palette.id == id,
    orElse: () => defaultPalette,
  );

  /// Swatches offered by the widget editor color pickers.
  static const List<Color> widgetSwatches = [
    Color(0xFFFFFFFF),
    Color(0xFFE6E9F0),
    Color(0xFFB8C0CC),
    Color(0xFF1C1F26),
    Color(0xFF000000),
    Color(0xFF8B6CFF),
    Color(0xFF4F8DFF),
    Color(0xFF38C6F4),
    Color(0xFF3CCB8F),
    Color(0xFFC6E85B),
    Color(0xFFFFD166),
    Color(0xFFFF9F45),
    Color(0xFFFF5C5C),
    Color(0xFFFF6FAE),
  ];

  // Backdrop gradients for the app shell.
  static const List<Color> darkBackdrop = [
    Color(0xFF0B0D1A),
    Color(0xFF151933),
    Color(0xFF1E1538),
  ];
  static const List<Color> lightBackdrop = [
    Color(0xFFF3F4FA),
    Color(0xFFE7EAF7),
    Color(0xFFF1E9F7),
  ];

  // Procedural preview wallpaper blobs (original, generated in code).
  static const List<Color> wallpaperDark = [
    Color(0xFF2A1B5C),
    Color(0xFF0E3B5C),
    Color(0xFF5C1B48),
    Color(0xFF101225),
  ];
  static const List<Color> wallpaperLight = [
    Color(0xFFB9A6FF),
    Color(0xFF8FD3FF),
    Color(0xFFFFB3D9),
    Color(0xFFEDEFFC),
  ];

  static const Color premiumGold = Color(0xFFFFC857);
}
