import 'package:flutter/material.dart';

import '../../core/constants/app_icons.dart';
import '../../core/extensions/context_extensions.dart';
import '../../core/extensions/label_extensions.dart';
import '../../models/widget_category.dart';
import '../glass/glass_card.dart';

class CategoryCard extends StatelessWidget {
  const CategoryCard({
    super.key,
    required this.category,
    required this.count,
    required this.onTap,
  });

  final WidgetCategory category;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final label = l10n.category(category);
    final textTheme = Theme.of(context).textTheme;
    return GlassCard(
      onTap: onTap,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      semanticLabel: '$label, ${l10n.widgetCount(count)}',
      child: Row(
        children: [
          Icon(
            AppIcons.category(category),
            color: Theme.of(context).colorScheme.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: textTheme.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(l10n.widgetCount(count), style: textTheme.bodySmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
