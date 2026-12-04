import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/features/auth/domain/entities/account_status.dart';
import 'package:valuex_mobile/features/order/data/mock_seller_order_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/seller_order_providers.dart';

import 'helpers/app_harness.dart';
import 'helpers/fonts.dart';
import 'helpers/accessibility.dart';

/// Every screen must pass Flutter's accessibility guidelines. Add a screen here when it is built:
/// a new screen that fails tap target size, labels or text contrast breaks this test.
void main() {
  setUpAll(loadBrandFonts);

  final screens = <String, AccountStatus?>{
    'onboarding': null,
    RouteNames.createAccount: null,
    RouteNames.signIn: null,
    RouteNames.signupMobile: null,
    RouteNames.signupEmail: AccountStatus.emailVerificationPending,
    RouteNames.signupAadhaar: AccountStatus.identityVerificationPending,
    RouteNames.signupProfile: AccountStatus.signupPending,
    RouteNames.terms: AccountStatus.signupPending,
    RouteNames.accountBlocked: AccountStatus.suspended,
    RouteNames.home: AccountStatus.active,
    RouteNames.categories: AccountStatus.active,
    RouteNames.search: AccountStatus.active,
    RouteNames.searchCategories: AccountStatus.active,
    RouteNames.photoSearch: AccountStatus.active,
    RouteNames.premiumPlans: AccountStatus.active,
    RouteNames.language: AccountStatus.active,
    RouteNames.sellerOrders: AccountStatus.active,
    RouteNames.sellerOrderPacking('mock-1000'): AccountStatus.active,
    RouteNames.sellerOrderPickup('mock-0999'): AccountStatus.active,
  };

  final guidelines = <String, AccessibilityGuideline>{
    'android tap target (48 dp)': androidTapTargetGuideline,
    'ios tap target (44 pt)': iOSTapTargetGuideline,
    'labelled tap targets': labeledTapTargetGuideline,
    'text contrast (4.5:1)': textContrast,
  };

  for (final entry in screens.entries) {
    for (final guideline in guidelines.entries) {
      testWidgets('${entry.key} passes ${guideline.key}', (tester) async {
        final handle = tester.ensureSemantics();
        final harness = AppHarness(tester, extraOverrides: [
          // Incoming Orders shows the Make sample orders, so its cards are checked too.
          sellerOrderRepositoryProvider.overrideWithValue(MockSellerOrderRepository()),
        ]);
        if (entry.value != null) harness.signedInAs(entry.value!);
        await harness.launch(location: entry.key == 'onboarding' ? null : entry.key);

        await expectLater(tester, meetsGuideline(guideline.value));
        handle.dispose();
        await harness.dispose();
      });
    }
  }

  testWidgets('the splash screen passes the text guidelines', (tester) async {
    final handle = tester.ensureSemantics();
    final harness = AppHarness(tester);
    await harness.launch(waitOutSplash: false);

    await expectLater(tester, meetsGuideline(textContrast));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await tester.pump(const Duration(seconds: 3));
    handle.dispose();
    await harness.dispose();
  });
}
