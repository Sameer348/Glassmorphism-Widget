import 'dart:math';

/// Generates random, non-identifying local ids for saved configurations.
/// Ids never leave the device and carry no device or user information.
abstract final class IdGenerator {
  static final Random _random = Random.secure();

  static String newId() {
    final buffer = StringBuffer();
    for (var i = 0; i < 16; i++) {
      buffer.write(_random.nextInt(256).toRadixString(16).padLeft(2, '0'));
    }
    return buffer.toString();
  }
}
