import 'dart:ui' show Color;

import 'package:json_annotation/json_annotation.dart';

/// Serializes colors as `#AARRGGBB` so Kotlin and Swift can parse them
/// without knowing anything about Flutter.
class ColorHexConverter implements JsonConverter<Color, String> {
  const ColorHexConverter();

  @override
  Color fromJson(String json) => colorFromHex(json);

  @override
  String toJson(Color color) => colorToHex(color);
}

String colorToHex(Color color) =>
    '#${color.toARGB32().toRadixString(16).padLeft(8, '0').toUpperCase()}';

/// Parses `#RRGGBB` or `#AARRGGBB`. Throws [FormatException] otherwise.
Color colorFromHex(String hex) {
  final cleaned = hex.startsWith('#') ? hex.substring(1) : hex;
  final normalized = switch (cleaned.length) {
    6 => 'FF$cleaned',
    8 => cleaned,
    _ => throw FormatException('Invalid color: $hex'),
  };
  final value = int.tryParse(normalized, radix: 16);
  if (value == null) throw FormatException('Invalid color: $hex');
  return Color(value);
}
