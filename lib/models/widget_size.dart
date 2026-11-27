import 'dart:ui' show Size;

/// Platform-neutral widget size.
///
/// [referenceSize] is the logical canvas previews are laid out on before
/// being scaled to fit; it approximates a typical phone home-screen slot.
/// Native mappings (documented in WIDGETS.md):
/// - iOS: small → systemSmall, medium → systemMedium, large → systemLarge.
/// - Android: small → 2x2 cells, medium → 4x2, large → 4x4, with responsive
///   layouts filling whatever size the launcher actually grants.
enum WidgetSize {
  small(Size(170, 170), columns: 2, rows: 2),
  medium(Size(364, 170), columns: 4, rows: 2),
  large(Size(364, 382), columns: 4, rows: 4);

  const WidgetSize(
    this.referenceSize, {
    required this.columns,
    required this.rows,
  });

  final Size referenceSize;
  final int columns;
  final int rows;

  double get aspectRatio => referenceSize.width / referenceSize.height;
}
