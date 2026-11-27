import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:glassform/features/premium/presentation/premium_screen.dart';
import 'package:glassform/repositories/purchase_repository.dart';

import '../helpers/surface.dart';
import '../helpers/test_harness.dart';

void main() {
  testWidgets('shows the store price and unlocks', (tester) async {
    setSurface(tester, kTablet);
    final harness = await TestHarness.create();
    await tester.pumpWidget(
      testApp(const PremiumScreen(), overrides: harness.overrides),
    );
    await tester.pumpAndSettle();

    expect(find.text(r'Unlock Premium · $4.99'), findsOneWidget);
    expect(find.text('One-time purchase. No subscription.'), findsOneWidget);
    await tester.tap(find.text(r'Unlock Premium · $4.99'));
    await tester.pumpAndSettle();
    expect(find.text('Premium is active'), findsOneWidget);
    expect(find.text('Restore purchases'), findsNothing);
  });

  testWidgets('without a store it says so and still offers restore', (
    tester,
  ) async {
    setSurface(tester, kTablet);
    final harness = await TestHarness.create();
    await tester.pumpWidget(
      testApp(
        const PremiumScreen(),
        overrides: harness.overridesWith(
          purchases: MockPurchaseRepository(harness.prefs),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.textContaining('store isn’t available'), findsOneWidget);
    expect(find.text('Try again'), findsOneWidget);
    expect(find.text('Restore purchases'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsNothing);
  });
}
