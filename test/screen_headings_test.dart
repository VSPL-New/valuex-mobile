import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/features/auth/domain/entities/account_status.dart';
import 'package:valuex_mobile/features/listing/domain/category.dart';
import 'package:valuex_mobile/features/listing/presentation/providers/category_providers.dart';
import 'package:valuex_mobile/features/order/data/mock_seller_order_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/seller_order_providers.dart';

import 'helpers/app_harness.dart';

/// Screen readers jump between headings, so every screen title must be marked as one.
void main() {
  final titles = <String, (String, AccountStatus?)>{
    RouteNames.terms: ('Terms and Conditions', AccountStatus.signupPending),
    RouteNames.accountBlocked: ('Account unavailable', AccountStatus.suspended),
    RouteNames.home: ('Featured Deals Near You', AccountStatus.active),
    RouteNames.categories: ('All categories', AccountStatus.active),
    RouteNames.search: ('Search items', AccountStatus.active),
    RouteNames.searchCategories: ('Browse categories', AccountStatus.active),
    RouteNames.photoSearch: ('AI Photo Search', AccountStatus.active),
    RouteNames.premiumPlans: ('Premium plans', AccountStatus.active),
    RouteNames.language: ('Language', AccountStatus.active),
    RouteNames.signupProfile: ('Create your profile', AccountStatus.signupPending),
    RouteNames.signupAadhaar: ('Verify Aadhaar', AccountStatus.identityVerificationPending),
    RouteNames.signupEmail: ('Verify Email', AccountStatus.emailVerificationPending),
    RouteNames.signupMobile: ('Create Account', null),
    RouteNames.sellerOrders: ('Incoming Orders', AccountStatus.active),
    RouteNames.sellerOrderPacking('mock-1000'): ('Pack & Upload Proof', AccountStatus.active),
    RouteNames.sellerOrderPickup('mock-0999'): ('Reschedule Pickup', AccountStatus.active),
  };

  for (final entry in titles.entries) {
    testWidgets('${entry.key} marks its title as a heading', (tester) async {
      final handle = tester.ensureSemantics();
      final harness = AppHarness(tester, extraOverrides: [
        categoryChildrenProvider((parentCode: null, scope: CategoryScope.popular))
            .overrideWith((_) async => const <CategoryNode>[]),
        sellerOrderRepositoryProvider.overrideWithValue(MockSellerOrderRepository()),
      ]);
      try {
        if (entry.value.$2 != null) harness.signedInAs(entry.value.$2!);
        await harness.launch(location: entry.key);
        if (entry.key == RouteNames.home) {
          await tester.scrollUntilVisible(
            find.text(entry.value.$1),
            200,
            scrollable: find.byType(Scrollable).first,
          );
        }
        expect(tester.getSemantics(find.text(entry.value.$1).first), isSemantics(isHeader: true));
      } finally {
        handle.dispose();
        await harness.dispose();
      }
    });
  }
}
