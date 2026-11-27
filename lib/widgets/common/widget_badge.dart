import 'package:flutter/material.dart';

import '../../app/theme/app_colors.dart';
import '../../core/constants/app_icons.dart';
import '../../core/extensions/context_extensions.dart';

enum BadgeKind { premium, locked, free }

/// Small pill that clearly marks free, premium and locked content.
class WidgetBadge extends StatelessWidget {
  const WidgetBadge({super.key, required this.kind, this.compact = false});

  final BadgeKind kind;

  /// Icon-only variant for tight spaces such as grid cards.
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final (label, icon, color) = switch (kind) {
      BadgeKind.premium => (
        l10n.badgePremium,
        AppIcons.premium,
        AppColors.premiumGold,
      ),
      BadgeKind.locked => (
        l10n.badgeLocked,
        AppIcons.lock,
        AppColors.premiumGold,
      ),
      BadgeKind.free => (l10n.badgeFree, null, scheme.primary),
    };
    return Semantics(
      label: label,
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: color.withValues(alpha: 0.4)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) Icon(icon, size: 12, color: color),
            if (icon != null && !compact) const SizedBox(width: 4),
            if (!compact || icon == null)
              // Truncates rather than overflows in tight spots at large
              // text sizes; screen readers get the full label above.
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.labelSmall
                      ?.copyWith(color: color),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
