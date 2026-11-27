import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/extensions/context_extensions.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/glass/glass_button.dart';
import '../../../widgets/glass/glass_card.dart';
import 'reset_data_action.dart';

/// Plain-language privacy summary. Every statement here must match the
/// shipped implementation; update it whenever behaviour changes
/// (see DEVELOPMENT.md → Privacy checklist).
class PrivacyScreen extends ConsumerWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final items = [
      (Icons.block_rounded, l10n.privacyNoAdsTitle, l10n.privacyNoAdsBody),
      (
        Icons.visibility_off_outlined,
        l10n.privacyNoTrackingTitle,
        l10n.privacyNoTrackingBody,
      ),
      (
        Icons.person_off_outlined,
        l10n.privacyNoAccountTitle,
        l10n.privacyNoAccountBody,
      ),
      (
        Icons.phone_iphone_rounded,
        l10n.privacyLocalTitle,
        l10n.privacyLocalBody,
      ),
      (
        Icons.wifi_off_rounded,
        l10n.privacyNetworkTitle,
        l10n.privacyNetworkBody,
      ),
      (
        Icons.verified_user_outlined,
        l10n.privacyPermissionsTitle,
        l10n.privacyPermissionsBody,
      ),
      (
        Icons.shopping_bag_outlined,
        l10n.privacyPurchasesTitle,
        l10n.privacyPurchasesBody,
      ),
    ];
    return GlassScaffold(
      appBar: AppBar(title: Text(l10n.privacyTitle)),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              Text(l10n.privacyIntro, style: textTheme.bodyLarge),
              const SizedBox(height: 16),
              for (final (icon, title, body) in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassCard(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          icon,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(title, style: textTheme.titleMedium),
                              const SizedBox(height: 4),
                              Text(body, style: textTheme.bodyMedium),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Text(l10n.privacyManageData, style: textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(l10n.resetDataSubtitle, style: textTheme.bodyMedium),
              const SizedBox(height: 12),
              GlassButton(
                label: l10n.resetData,
                icon: Icons.delete_sweep_outlined,
                variant: GlassButtonVariant.glass,
                onPressed: () => confirmAndResetData(context, ref),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
