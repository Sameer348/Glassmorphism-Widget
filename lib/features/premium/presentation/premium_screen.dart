import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/app_icons.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../repositories/purchase_repository.dart';
import '../../../widgets/common/app_background.dart';
import '../../../widgets/common/state_views.dart';
import '../../../widgets/glass/glass_button.dart';
import '../../../widgets/glass/glass_card.dart';
import '../application/premium_controller.dart';

/// Honest, low-pressure premium page: what is free, what premium adds,
/// the store's real price, and a restore option. No timers, no fake
/// discounts.
class PremiumScreen extends ConsumerWidget {
  const PremiumScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final premium = ref.watch(premiumProvider);
    return GlassScaffold(
      appBar: AppBar(title: Text(l10n.premiumTitle)),
      body: premium.when(
        loading: () => const LoadingView(),
        error: (error, _) => ErrorView(
          error: error,
          onRetry: () => ref.invalidate(premiumProvider),
        ),
        data: (state) => _PremiumContent(state: state),
      ),
    );
  }
}

class _PremiumContent extends ConsumerStatefulWidget {
  const _PremiumContent({required this.state});

  final PremiumState state;

  @override
  ConsumerState<_PremiumContent> createState() => _PremiumContentState();
}

class _PremiumContentState extends ConsumerState<_PremiumContent> {
  bool _busy = false;
  bool _pending = false;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _buy() => _run(() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final outcome = await ref.read(premiumProvider.notifier).purchase();
    if (!mounted) return;
    setState(() => _pending = outcome == PurchaseOutcome.pending);
    final message = switch (outcome) {
      PurchaseOutcome.purchased => l10n.premiumUnlocked,
      PurchaseOutcome.failed => l10n.premiumPurchaseFailed,
      PurchaseOutcome.unavailable => l10n.premiumUnavailable,
      PurchaseOutcome.pending || PurchaseOutcome.cancelled => null,
    };
    if (message != null) {
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  });

  Future<void> _restore() => _run(() async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final restored = await ref.read(premiumProvider.notifier).restore();
    messenger.showSnackBar(
      SnackBar(
        content: Text(restored ? l10n.premiumUnlocked : l10n.nothingToRestore),
      ),
    );
  });

  @override
  Widget build(BuildContext context) {
    final state = widget.state;
    final l10n = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final benefits = [
      (Icons.widgets_rounded, l10n.premiumBenefitWidgets),
      (Icons.blur_on_rounded, l10n.premiumBenefitStyles),
      (Icons.tune_rounded, l10n.premiumBenefitCustomization),
      (Icons.favorite_rounded, l10n.premiumBenefitSupport),
    ];
    final offerAsync = ref.watch(premiumOfferProvider);
    final offer = offerAsync.value;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
          children: [
            const Icon(
              AppIcons.premium,
              color: AppColors.premiumGold,
              size: 48,
            ),
            const SizedBox(height: 12),
            Text(
              state.isPremium ? l10n.premiumActive : l10n.premiumHeadline,
              style: textTheme.headlineMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              l10n.premiumFreeForever,
              style: textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            GlassCard(
              child: Column(
                children: [
                  for (final (icon, text) in benefits)
                    ListTile(
                      leading: Icon(
                        icon,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      title: Text(text),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            if (!state.isPremium) ...[
              if (_pending) ...[
                Text(
                  l10n.premiumPending,
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
              ],
              if (offerAsync.isLoading && !offerAsync.hasValue)
                const Center(child: CircularProgressIndicator())
              else if (offer != null) ...[
                GlassButton(
                  label: l10n.premiumBuy(offer.price),
                  expand: true,
                  onPressed: _busy ? null : _buy,
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.premiumOneTime,
                  style: textTheme.bodySmall,
                  textAlign: TextAlign.center,
                ),
              ] else ...[
                Text(
                  l10n.premiumUnavailable,
                  style: textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 10),
                GlassButton(
                  label: l10n.premiumRetry,
                  variant: GlassButtonVariant.glass,
                  expand: true,
                  onPressed: _busy
                      ? null
                      : () => ref.invalidate(premiumOfferProvider),
                ),
              ],
              const SizedBox(height: 10),
              GlassButton(
                label: l10n.restorePurchases,
                variant: GlassButtonVariant.glass,
                expand: true,
                onPressed: _busy ? null : _restore,
              ),
              if (_busy) ...[
                const SizedBox(height: 16),
                const Center(child: CircularProgressIndicator()),
              ],
            ],
            const SizedBox(height: 20),
            Text(
              l10n.premiumNoAds,
              style: textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
