import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/logging/app_logger.dart';

/// The one-time Premium unlock. Same id in App Store Connect and Play Console.
const String kPremiumProductId = 'glassform_premium';

@immutable
class Entitlements {
  const Entitlements({required this.isPremium});

  static const Entitlements free = Entitlements(isPremium: false);

  final bool isPremium;
}

/// What the store offers, with the localized price it reports.
@immutable
class StoreOffer {
  const StoreOffer({required this.price});

  final String price;
}

enum PurchaseOutcome { purchased, pending, cancelled, unavailable, failed }

/// Payment-provider-agnostic purchase API.
abstract interface class PurchaseRepository {
  /// The Premium offer, or null when the store or product isn't available
  /// (offline, unsupported platform, product not configured).
  Future<StoreOffer?> loadOffer();

  /// Cached entitlement; never contacts the store.
  Future<Entitlements> loadEntitlements();

  Future<PurchaseOutcome> purchasePremium();

  /// Asks the store for past purchases. Only call on a user's request: on
  /// iOS it can show an Apple ID sign-in prompt.
  Future<Entitlements> restorePurchases();

  /// Emits when the entitlement changes outside a direct call (e.g. a
  /// pending payment completes later).
  Stream<Entitlements> get entitlementChanges;
}

/// Thin wrapper around [InAppPurchase] so purchase logic can be tested.
abstract interface class StoreGateway {
  Stream<List<PurchaseDetails>> get purchaseStream;
  Future<bool> isAvailable();
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids);
  Future<bool> buyNonConsumable(PurchaseParam param);
  Future<void> restorePurchases();
  Future<void> completePurchase(PurchaseDetails purchase);
}

class InAppPurchaseGateway implements StoreGateway {
  InAppPurchase get _iap => InAppPurchase.instance;

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => _iap.purchaseStream;

  @override
  Future<bool> isAvailable() => _iap.isAvailable();

  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) =>
      _iap.queryProductDetails(ids);

  @override
  Future<bool> buyNonConsumable(PurchaseParam param) =>
      _iap.buyNonConsumable(purchaseParam: param);

  @override
  Future<void> restorePurchases() => _iap.restorePurchases();

  @override
  Future<void> completePurchase(PurchaseDetails purchase) =>
      _iap.completePurchase(purchase);
}

/// Real purchases through the App Store / Google Play via the official
/// `in_app_purchase` plugin. No third-party SDK and no Glassform server:
/// the store's result is trusted and cached on the device (there is no
/// server-side receipt validation by design).
class StorePurchaseRepository implements PurchaseRepository {
  StorePurchaseRepository(
    this._prefs,
    this._store, {
    @visibleForTesting this.restoreWait = const Duration(seconds: 15),
  });

  static const String _tag = 'Purchases';
  static const String _entitledKey = 'premium_entitled';

  final SharedPreferences _prefs;
  final StoreGateway _store;

  /// How long restore waits for the store to report past purchases.
  final Duration restoreWait;
  StreamSubscription<List<PurchaseDetails>>? _subscription;
  final StreamController<Entitlements> _changes =
      StreamController<Entitlements>.broadcast();

  ProductDetails? _product;
  Completer<PurchaseOutcome>? _buying;
  Completer<void>? _restoring;

  @override
  Stream<Entitlements> get entitlementChanges => _changes.stream;

  Entitlements get _current =>
      Entitlements(isPremium: _prefs.getBool(_entitledKey) ?? false);

  @override
  Future<Entitlements> loadEntitlements() async => _current;

  /// Starts listening for store transactions. Deliberately lazy: merely
  /// launching the app never wakes the store. Unfinished transactions (e.g.
  /// an Ask to Buy approved later) are re-delivered once listening starts,
  /// i.e. the next time the Premium page opens.
  void _ensureListening() {
    _subscription ??= _store.purchaseStream.listen(
      _onPurchases,
      onError: (Object error) =>
          AppLogger.warning(_tag, 'Purchase stream error', error),
    );
  }

  @override
  Future<StoreOffer?> loadOffer() async {
    _ensureListening();
    try {
      if (!await _store.isAvailable()) return null;
      final response = await _store.queryProductDetails({kPremiumProductId});
      if (response.error != null) {
        AppLogger.warning(
          _tag,
          'Product query failed: ${response.error!.code}',
        );
      }
      _product = response.productDetails
          .where((p) => p.id == kPremiumProductId)
          .firstOrNull;
      final product = _product;
      return product == null ? null : StoreOffer(price: product.price);
    } on Object catch (error) {
      AppLogger.warning(_tag, 'Store unavailable', error);
      return null;
    }
  }

  @override
  Future<PurchaseOutcome> purchasePremium() async {
    _ensureListening();
    final product = _product ?? (await loadOffer() == null ? null : _product);
    if (product == null) return PurchaseOutcome.unavailable;
    if (_buying != null) return _buying!.future;
    final completer = _buying = Completer<PurchaseOutcome>();
    try {
      final started = await _store.buyNonConsumable(
        PurchaseParam(productDetails: product),
      );
      if (!started) _finishBuy(PurchaseOutcome.failed);
    } on Object catch (error) {
      AppLogger.warning(_tag, 'Purchase could not start', error);
      _finishBuy(PurchaseOutcome.failed);
    }
    return completer.future;
  }

  @override
  Future<Entitlements> restorePurchases() async {
    _ensureListening();
    final completer = _restoring = Completer<void>();
    try {
      await _store.restorePurchases();
      // Restored purchases arrive on the stream; none may come at all.
      await completer.future.timeout(restoreWait, onTimeout: () {});
    } on Object catch (error) {
      AppLogger.warning(_tag, 'Restore failed', error);
    } finally {
      _restoring = null;
    }
    return _current;
  }

  Future<void> _onPurchases(List<PurchaseDetails> purchases) async {
    final restoring = _restoring;
    for (final purchase in purchases) {
      if (purchase.productID != kPremiumProductId) continue;
      switch (purchase.status) {
        case PurchaseStatus.purchased:
        case PurchaseStatus.restored:
          await _grant();
          _finishBuy(PurchaseOutcome.purchased);
          if (_restoring?.isCompleted == false) _restoring!.complete();
        case PurchaseStatus.pending:
          _finishBuy(PurchaseOutcome.pending);
        case PurchaseStatus.canceled:
          _finishBuy(PurchaseOutcome.cancelled);
        case PurchaseStatus.error:
          AppLogger.warning(_tag, 'Purchase error: ${purchase.error?.code}');
          _finishBuy(PurchaseOutcome.failed);
      }
      // Required by both stores, or the purchase is refunded / re-sent.
      if (purchase.pendingCompletePurchase) {
        try {
          await _store.completePurchase(purchase);
        } on Object catch (error) {
          AppLogger.warning(_tag, 'Could not complete purchase', error);
        }
      }
    }
    // The store reports a restore as one batch, possibly empty (Google
    // Play always does). Finish waiting then instead of at the timeout.
    if (restoring != null && !restoring.isCompleted) restoring.complete();
  }

  Future<void> _grant() async {
    if (_current.isPremium) return;
    await _prefs.setBool(_entitledKey, true);
    _changes.add(_current);
  }

  void _finishBuy(PurchaseOutcome outcome) {
    final buying = _buying;
    if (buying != null && !buying.isCompleted) buying.complete(outcome);
    _buying = null;
  }

  @visibleForTesting
  Future<void> dispose() async {
    await _subscription?.cancel();
    await _changes.close();
  }
}

/// Stand-in for platforms without a store (and for tests). Contacts nothing.
/// With [allowMockPurchases] it simulates an instant successful purchase.
class MockPurchaseRepository implements PurchaseRepository {
  MockPurchaseRepository(this._prefs, {this.allowMockPurchases = false});

  static const String _key = 'dev_mock_premium';

  final SharedPreferences _prefs;
  final bool allowMockPurchases;

  @override
  Stream<Entitlements> get entitlementChanges => const Stream.empty();

  @override
  Future<StoreOffer?> loadOffer() async =>
      allowMockPurchases ? const StoreOffer(price: r'$4.99') : null;

  @override
  Future<Entitlements> loadEntitlements() async => Entitlements(
    isPremium: allowMockPurchases && (_prefs.getBool(_key) ?? false),
  );

  @override
  Future<PurchaseOutcome> purchasePremium() async {
    if (!allowMockPurchases) return PurchaseOutcome.unavailable;
    await _prefs.setBool(_key, true);
    return PurchaseOutcome.purchased;
  }

  @override
  Future<Entitlements> restorePurchases() => loadEntitlements();
}

final purchaseRepositoryProvider = Provider<PurchaseRepository>(
  (ref) =>
      throw UnimplementedError('purchaseRepositoryProvider not overridden'),
);
