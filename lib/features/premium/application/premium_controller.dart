import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../repositories/purchase_repository.dart';

@immutable
class PremiumState {
  const PremiumState({required this.isPremium});

  final bool isPremium;
}

/// Entitlement service: the single source of truth for premium access.
/// Reads only the cached entitlement, so watching it never contacts the
/// store (it's watched app-wide for premium badges).
class PremiumController extends AsyncNotifier<PremiumState> {
  PurchaseRepository get _repository => ref.read(purchaseRepositoryProvider);

  @override
  Future<PremiumState> build() async {
    final repository = ref.watch(purchaseRepositoryProvider);
    final subscription = repository.entitlementChanges.listen((entitlements) {
      state = AsyncData(PremiumState(isPremium: entitlements.isPremium));
    });
    ref.onDispose(subscription.cancel);
    final entitlements = await repository.loadEntitlements();
    return PremiumState(isPremium: entitlements.isPremium);
  }

  Future<PurchaseOutcome> purchase() async {
    final outcome = await _repository.purchasePremium();
    if (outcome == PurchaseOutcome.purchased) await _refresh();
    return outcome;
  }

  Future<bool> restore() async {
    final entitlements = await _repository.restorePurchases();
    state = AsyncData(PremiumState(isPremium: entitlements.isPremium));
    return entitlements.isPremium;
  }

  Future<void> _refresh() async {
    final entitlements = await _repository.loadEntitlements();
    state = AsyncData(PremiumState(isPremium: entitlements.isPremium));
  }
}

final premiumProvider = AsyncNotifierProvider<PremiumController, PremiumState>(
  PremiumController.new,
);

/// Synchronous view for gating UI. Treats unknown as free.
final isPremiumProvider = Provider<bool>(
  (ref) => ref.watch(premiumProvider).value?.isPremium ?? false,
);

/// The store's Premium offer. The only provider that contacts the store,
/// and only the Premium page watches it. Null for premium users (no need to
/// ask) and when the store or product is unavailable.
final premiumOfferProvider = FutureProvider.autoDispose<StoreOffer?>((
  ref,
) async {
  final premium = await ref.watch(premiumProvider.future);
  if (premium.isPremium) return null;
  return ref.read(purchaseRepositoryProvider).loadOffer();
});
