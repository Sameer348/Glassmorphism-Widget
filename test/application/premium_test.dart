import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/features/premium/application/premium_controller.dart';
import 'package:glassform/repositories/purchase_repository.dart';
import 'package:in_app_purchase/in_app_purchase.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/test_harness.dart';

class FakeStoreGateway implements StoreGateway {
  final StreamController<List<PurchaseDetails>> controller =
      StreamController<List<PurchaseDetails>>.broadcast();
  bool available = true;
  bool hasProduct = true;

  /// Status the store reports after a buy; null = report nothing.
  PurchaseStatus? buyResult = PurchaseStatus.purchased;

  /// Status reported after restore; null = user owns nothing.
  PurchaseStatus? restoreResult;

  /// Whether restore reports an empty batch when nothing is owned (Google
  /// Play does); false simulates a store that stays silent.
  bool emitsEmptyRestore = true;
  final List<PurchaseDetails> completed = [];
  int queries = 0;

  @override
  Stream<List<PurchaseDetails>> get purchaseStream => controller.stream;

  @override
  Future<bool> isAvailable() async => available;

  @override
  Future<ProductDetailsResponse> queryProductDetails(Set<String> ids) async {
    queries++;
    return ProductDetailsResponse(
      productDetails: [
        if (hasProduct)
          ProductDetails(
            id: kPremiumProductId,
            title: 'Premium',
            description: 'Premium',
            price: r'$4.99',
            rawPrice: 4.99,
            currencyCode: 'USD',
          ),
      ],
      notFoundIDs: hasProduct ? const [] : [kPremiumProductId],
    );
  }

  @override
  Future<bool> buyNonConsumable(PurchaseParam param) async {
    final result = buyResult;
    if (result != null) emit(result);
    return true;
  }

  @override
  Future<void> restorePurchases() async {
    final result = restoreResult;
    if (result != null) {
      emit(result);
    } else if (emitsEmptyRestore) {
      scheduleMicrotask(() => controller.add(const []));
    }
  }

  @override
  Future<void> completePurchase(PurchaseDetails purchase) async =>
      completed.add(purchase);

  void emit(PurchaseStatus status) {
    final details = PurchaseDetails(
      productID: kPremiumProductId,
      verificationData: PurchaseVerificationData(
        localVerificationData: '',
        serverVerificationData: '',
        source: 'test',
      ),
      transactionDate: null,
      status: status,
    )..pendingCompletePurchase = status != PurchaseStatus.pending;
    // Stores deliver asynchronously.
    scheduleMicrotask(() => controller.add([details]));
  }
}

void main() {
  late FakeStoreGateway store;
  late SharedPreferences prefs;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    prefs = await SharedPreferences.getInstance();
    store = FakeStoreGateway();
  });

  StorePurchaseRepository repo() => StorePurchaseRepository(prefs, store);

  test('offer carries the store price; none when unavailable', () async {
    expect((await repo().loadOffer())?.price, r'$4.99');
    store.hasProduct = false;
    expect(await repo().loadOffer(), isNull);
    store.available = false;
    expect(await repo().loadOffer(), isNull);
  });

  test('purchase grants and caches premium and completes it', () async {
    final r = repo();
    expect(await r.purchasePremium(), PurchaseOutcome.purchased);
    expect((await r.loadEntitlements()).isPremium, isTrue);
    expect(store.completed, hasLength(1));
    // Cached: a new instance knows without the store.
    store.available = false;
    expect((await repo().loadEntitlements()).isPremium, isTrue);
  });

  test('cancel, error and pending do not grant premium', () async {
    for (final (status, outcome) in [
      (PurchaseStatus.canceled, PurchaseOutcome.cancelled),
      (PurchaseStatus.error, PurchaseOutcome.failed),
      (PurchaseStatus.pending, PurchaseOutcome.pending),
    ]) {
      store.buyResult = status;
      final r = repo();
      expect(await r.purchasePremium(), outcome);
      expect((await r.loadEntitlements()).isPremium, isFalse);
    }
  });

  test('a pending purchase that completes later emits a change', () async {
    store.buyResult = PurchaseStatus.pending;
    final r = repo();
    expect(await r.purchasePremium(), PurchaseOutcome.pending);
    final change = r.entitlementChanges.first;
    expect(store.controller.hasListener, isTrue);
    store.emit(PurchaseStatus.purchased);
    expect((await change).isPremium, isTrue);
  });

  test('purchase is unavailable without the product', () async {
    store.hasProduct = false;
    expect(await repo().purchasePremium(), PurchaseOutcome.unavailable);
  });

  test('restore grants premium when the store returns it', () async {
    store.restoreResult = PurchaseStatus.restored;
    expect((await repo().restorePurchases()).isPremium, isTrue);
  });

  test(
    'restore with nothing owned answers at once, not at the timeout',
    () async {
      final r = StorePurchaseRepository(prefs, store);
      final watch = Stopwatch()..start();
      expect((await r.restorePurchases()).isPremium, isFalse);
      expect(watch.elapsed, lessThan(const Duration(seconds: 1)));
    },
  );

  test('restore from a silent store still finishes, free', () {
    store.emitsEmptyRestore = false;
    return fakeAsyncRestore(store, prefs);
  });

  test('controller skips the store for premium users', () async {
    final harness = await TestHarness.create(prefs: {'premium_entitled': true});
    final container = harness.container(
      purchases: StorePurchaseRepository(harness.prefs, store),
    );
    final state = await container.read(premiumProvider.future);
    expect(state.isPremium, isTrue);
    expect(await container.read(premiumOfferProvider.future), isNull);
    expect(store.queries, 0);
  });

  test('controller unlocks through the mock and survives restore', () async {
    final harness = await TestHarness.create();
    final container = harness.container();
    final initial = await container.read(premiumProvider.future);
    expect(initial.isPremium, isFalse);
    expect(await container.read(premiumOfferProvider.future), isNotNull);
    expect(container.read(isPremiumProvider), isFalse);

    final outcome = await container.read(premiumProvider.notifier).purchase();
    expect(outcome, PurchaseOutcome.purchased);
    expect(container.read(isPremiumProvider), isTrue);
    expect(await container.read(premiumProvider.notifier).restore(), isTrue);
  });

  test('creating the repository does not listen to the store', () {
    repo();
    expect(store.controller.hasListener, isFalse);
  });

  test('entitlement checks never contact the store', () async {
    final harness = await TestHarness.create();
    final container = harness.container(
      purchases: StorePurchaseRepository(harness.prefs, store),
    );
    expect((await container.read(premiumProvider.future)).isPremium, isFalse);
    expect(container.read(isPremiumProvider), isFalse);
    expect(store.queries, 0);
  });

  test('the default stand-in offers and unlocks nothing', () async {
    SharedPreferences.setMockInitialValues({'dev_mock_premium': true});
    final mock = MockPurchaseRepository(await SharedPreferences.getInstance());
    expect(await mock.loadOffer(), isNull);
    expect((await mock.loadEntitlements()).isPremium, isFalse);
    expect(await mock.purchasePremium(), PurchaseOutcome.unavailable);
  });
}

/// Restore waits for purchases that never come; it must time out free.
Future<void> fakeAsyncRestore(
  FakeStoreGateway store,
  SharedPreferences prefs,
) async {
  final r = StorePurchaseRepository(
    prefs,
    store,
    restoreWait: const Duration(milliseconds: 10),
  );
  expect((await r.restorePurchases()).isPremium, isFalse);
}
