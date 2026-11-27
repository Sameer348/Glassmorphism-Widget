import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/app/theme/app_colors.dart';
import 'package:glassform/app/theme/app_theme.dart';
import 'package:glassform/app/theme/glass_theme.dart';

void main() {
  test('themes carry the glass extension and brightness', () {
    final dark = AppTheme.dark(AppColors.blue);
    final light = AppTheme.light(AppColors.blue);
    expect(dark.brightness, Brightness.dark);
    expect(light.brightness, Brightness.light);
    expect(dark.extension<GlassTheme>(), GlassTheme.dark);
    expect(light.extension<GlassTheme>(), GlassTheme.light);
  });

  test('high contrast strengthens glass without exceeding bounds', () {
    final strong = GlassTheme.light.highContrast();
    expect(strong.opacity, greaterThan(GlassTheme.light.opacity));
    expect(strong.borderOpacity, lessThanOrEqualTo(1));
  });

  test('glass theme lerps', () {
    final mid = GlassTheme.dark.lerp(GlassTheme.light, 0.5);
    expect(mid.opacity, closeTo((0.10 + 0.55) / 2, 1e-9));
  });

  test('unknown accent ids fall back to the default palette', () {
    expect(AppColors.paletteById('nope'), AppColors.defaultPalette);
    expect(AppColors.paletteById('green'), AppColors.green);
  });
}
