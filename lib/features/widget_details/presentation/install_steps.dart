import 'package:flutter/material.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../widgets/glass/glass_card.dart';

/// Explains how a design reaches the Home Screen. Truthful per platform and
/// widget: [available] is false where native widgets don't exist yet.
class InstallSteps extends StatelessWidget {
  const InstallSteps({super.key, required this.available});

  final bool available;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final isIos = Theme.of(context).platform == TargetPlatform.iOS;
    final steps = [
      l10n.installStepChoose,
      l10n.installStepCustomize,
      l10n.installStepSave,
      isIos ? l10n.installStepAddIos : l10n.installStepAddAndroid,
    ];
    return GlassCard(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Semantics(
            header: true,
            child: Text(l10n.installTitle, style: textTheme.titleMedium),
          ),
          const SizedBox(height: 14),
          for (var i = 0; i < steps.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 13,
                    backgroundColor: Theme.of(context).colorScheme.primary
                        .withValues(alpha: 0.18),
                    child: Text('${i + 1}', style: textTheme.labelMedium),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: Text(steps[i], style: textTheme.bodyMedium)),
                ],
              ),
            ),
          Text(
            !available
                ? l10n.installComingSoon
                : isIos
                ? l10n.installAvailableIos
                : l10n.installAvailableAndroid,
            style: textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
