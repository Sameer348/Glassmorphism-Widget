import 'package:flutter/material.dart';

import '../../app/theme/glass_theme.dart';
import 'glass_container.dart';

enum GlassButtonVariant { primary, glass }

/// Pill button. [GlassButtonVariant.primary] uses the accent color for the
/// main call to action; [GlassButtonVariant.glass] is a translucent
/// secondary action.
class GlassButton extends StatelessWidget {
  const GlassButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.variant = GlassButtonVariant.primary,
    this.expand = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final GlassButtonVariant variant;
  final bool expand;

  static const double _minHeight = 52;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final radius = BorderRadius.circular(GlassTheme.of(context).cornerRadius);
    final enabled = onPressed != null;
    final isPrimary = variant == GlassButtonVariant.primary;
    final foreground = isPrimary ? scheme.onPrimary : scheme.onSurface;

    final content = ConstrainedBox(
      constraints: const BoxConstraints(minHeight: _minHeight),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22),
        child: Row(
          mainAxisSize: expand ? MainAxisSize.max : MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 20, color: foreground),
              const SizedBox(width: 8),
            ],
            Flexible(
              child: Text(
                label,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: foreground),
              ),
            ),
          ],
        ),
      ),
    );

    final tappable = Material(
      type: MaterialType.transparency,
      child: InkWell(borderRadius: radius, onTap: onPressed, child: content),
    );

    final Widget surface = isPrimary
        ? DecoratedBox(
            decoration: BoxDecoration(
              borderRadius: radius,
              gradient: LinearGradient(
                colors: [
                  scheme.primary,
                  Color.lerp(scheme.primary, scheme.tertiary, 0.45)!,
                ],
              ),
            ),
            child: tappable,
          )
        : GlassContainer(borderRadius: radius, shadow: false, child: tappable);

    return Semantics(
      button: true,
      enabled: enabled,
      label: label,
      // excludeSemantics drops the InkWell's action, so expose it here.
      onTap: enabled ? onPressed : null,
      excludeSemantics: true,
      child: Opacity(opacity: enabled ? 1 : 0.45, child: surface),
    );
  }
}
