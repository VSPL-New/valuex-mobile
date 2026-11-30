import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/l10n/app_localizations_hi.dart';

import '../../helpers/fonts.dart';
import 'checkout_fixtures.dart';
import 'checkout_harness.dart';

void main() {
  setUpAll(loadBrandFonts);

  late CheckoutHarness h;

  setUp(() => h = CheckoutHarness());

  const location = '/checkout/c1/confirmation';

  testWidgets('shows one card for each order with its number, seller, amount and escrow note',
      (tester) async {
    h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));
    await h.open(tester, location: location);

    expect(find.text('Order confirmed'), findsOneWidget);
    expect(find.text('Your 2 orders are placed'), findsOneWidget);
    expect(find.text('Order VX-100'), findsOneWidget);
    expect(find.text('Order VX-101'), findsOneWidget);
    expect(find.text('Hero phone'), findsOneWidget);
    expect(find.text('Old sofa'), findsOneWidget);
    expect(find.text('Sold by Asha K'), findsOneWidget);
    expect(find.text('Sold by Ravi'), findsOneWidget);
    expect(find.text('₹1,060'), findsOneWidget);
    expect(find.text('₹1,100'), findsOneWidget);
    expect(find.text('Paid by escrow'), findsNWidgets(2));
    expect(find.text('Track order'), findsNWidgets(2));
    expect(find.text('Refunded'), findsNothing);
  });

  testWidgets('a single order reads as one', (tester) async {
    h.serverHolds(checkoutOf(status: 'PAID', lines: [orderedLines().first]));
    await h.open(tester, location: location);

    expect(find.text('Your order is placed'), findsOneWidget);
  });

  testWidgets('Track order opens the existing tracking screen of that order', (tester) async {
    h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));
    await h.open(tester, location: location);

    await tester.tap(find.text('Track order').last);
    await CheckoutHarness.settle(tester);

    expect(find.text('tracking screen o2'), findsOneWidget);
  });

  testWidgets('Continue shopping goes Home', (tester) async {
    h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));
    await h.open(tester, location: location);

    await tester.tap(find.text('Continue shopping'));
    await CheckoutHarness.settle(tester);

    expect(find.text('home screen'), findsOneWidget);
  });

  testWidgets('a partly fulfilled checkout also lists the refunded item', (tester) async {
    h.serverHolds(checkoutOf(status: 'PARTIALLY_FULFILLED', lines: [
      orderedLines().first,
      checkoutLineJson('i2', title: 'Old sofa', seller: 'Ravi', outcome: 'REFUNDED'),
    ]));
    await h.open(tester, location: location);

    expect(find.text('Your order is placed'), findsOneWidget);
    expect(find.text('Refunded'), findsOneWidget);
    expect(find.text('Old sofa'), findsOneWidget);
    expect(find.text('We could not complete this item. The money for it has been refunded.'),
        findsOneWidget);
    expect(find.text('Track order'), findsOneWidget);
  });

  testWidgets('orders still being made are told, and Check again reads them', (tester) async {
    var reads = 0;
    when(() => h.checkouts.get('c1')).thenAnswer((_) async {
      reads++;
      // Reads 1 to 16 (the screen's first look and its polling) find one order missing.
      return reads <= 16
          ? checkoutOf(status: 'PAID', lines: [
              orderedLines().first,
              checkoutLineJson('i2', title: 'Old sofa', seller: 'Ravi'),
            ])
          : checkoutOf(status: 'PAID', lines: orderedLines());
    });
    await h.open(tester, location: location);

    expect(find.textContaining("We're still placing 1 order"), findsOneWidget);
    expect(find.text('Order VX-101'), findsNothing);

    await tester.tap(find.text('Check again'));
    await CheckoutHarness.settle(tester);

    expect(find.textContaining("We're still placing"), findsNothing);
    expect(find.text('Order VX-101'), findsOneWidget);
  });

  testWidgets('a checkout that is not paid opens the checkout screen instead', (tester) async {
    h.serverHolds(checkoutOf());
    await h.open(tester, location: location);

    expect(find.text('Pay ₹1,060'), findsOneWidget);
  });

  testWidgets('a checkout that cannot be read shows its error and Retry', (tester) async {
    when(() => h.checkouts.get('c1')).thenAnswer(
        (_) async => throw const ApiError(type: ApiErrorType.network, message: 'offline'));
    await h.open(tester, location: location);

    expect(find.text("We couldn't load this checkout"), findsOneWidget);

    h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));
    await tester.tap(find.text('Retry'));
    await CheckoutHarness.settle(tester);

    expect(find.text('Order VX-100'), findsOneWidget);
  });

  testWidgets('a checkout that was not found says so', (tester) async {
    when(() => h.checkouts.get('c1'))
        .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_NOT_FOUND', status: 404));
    await h.open(tester, location: location);

    expect(find.text('This checkout was not found'), findsOneWidget);
  });

  testWidgets('shows the Hindi texts when the language is Hindi', (tester) async {
    final hi = AppLocalizationsHi();
    h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));
    await h.open(tester, location: location, locale: const Locale('hi'));

    expect(find.text(hi.checkoutConfirmedTitle), findsOneWidget);
    expect(find.text(hi.checkoutPaidByEscrow), findsNWidgets(2));
    expect(hi.checkoutPaidByEscrow, isNot('Paid by escrow'));
  });

  testWidgets('each order card is one spoken sentence and the page passes the guidelines',
      (tester) async {
    final handle = tester.ensureSemantics();
    h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));
    await h.open(tester, location: location);

    expect(
      find.bySemanticsLabel(
          RegExp(r'^Order VX-100\. Hero phone, ₹1,060, from Asha K\. Paid by escrow')),
      findsOneWidget,
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    handle.dispose();
  });

  for (final locale in ['en', 'hi']) {
    testWidgets('does not overflow at 320 px and 200 percent text in $locale', (tester) async {
      h.serverHolds(checkoutOf(status: 'PARTIALLY_FULFILLED', lines: [
        ...orderedLines(),
        checkoutLineJson('i3', title: 'A table with a long name', outcome: 'REFUNDED'),
        checkoutLineJson('i4'),
      ]));
      await h.open(tester,
          location: location, locale: Locale(locale), textScale: 2, size: const Size(320, 640));

      expect(tester.takeException(), isNull);
    });
  }
}
