import 'package:flutter/material.dart';

import '../../app/theme/glass_theme.dart';
import 'glass_container.dart';

/// A tappable glass surface with an accessible label.
class GlassCard extends StatelessWidget {
  /// Fill of a selected card. primaryContainer is pale in light and deep in
  /// dark themes, so normal text stays readable on it with every accent
  /// (tested against WCAG 4.5:1 for all accents in both themes).
  static Color selectedTint(ColorScheme scheme) => scheme.primaryContainer;
  static const double selectedOpacity = 0.85;

  const GlassCard({
    super.key,
    required this.child,
    this.onTap,
    this.semanticLabel,
    this.padding = const EdgeInsets.all(16),
    this.blur = false,
    this.selected = false,
  });

  final Widget child;
  final VoidCallback? onTap;
  final String? semanticLabel;
  final EdgeInsetsGeometry padding;
  final bool blur;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final glass = GlassTheme.of(context);
    final radius = BorderRadius.circular(glass.cornerRadius);
    final scheme = Theme.of(context).colorScheme;

    Widget content = Padding(padding: padding, child: child);
    if (onTap != null) {
      content = Material(
        type: MaterialType.transparency,
        child: InkWell(borderRadius: radius, onTap: onTap, child: content),
      );
    }

    final card = GlassContainer(
      blur: blur,
      borderRadius: radius,
      tint: selected ? selectedTint(scheme) : null,
      opacity: selected ? selectedOpacity : null,
      child: content,
    );

    return Semantics(
      button: onTap != null,
      selected: selected,
      label: semanticLabel,
      container: true,
      child: card,
    );
  }
}
