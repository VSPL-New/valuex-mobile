import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/core/widgets/reservation_timer.dart';
import 'package:valuex_mobile/core/widgets/square_back_button.dart';
import 'package:valuex_mobile/features/payment/domain/payment_status.dart';
import 'package:valuex_mobile/l10n/app_localizations_hi.dart';

import '../../helpers/fonts.dart';
import '../cart/cart_fixtures.dart';
import 'checkout_fixtures.dart';
import 'checkout_harness.dart';

void main() {
  setUpAll(loadBrandFonts);

  late CheckoutHarness h;

  setUp(() => h = CheckoutHarness());

  Finder payButton(String label) => find.text(label);

  group('step one: review the chosen lines', () {
    testWidgets('shows the item, shipping and total, with no platform fee row', (tester) async {
      h.cartHoldsReadyLine();
      await h.open(tester);

      expect(find.text('Checkout'), findsOneWidget);
      expect(find.text('Order summary'), findsOneWidget);
      expect(find.text('Hero phone'), findsOneWidget);
      expect(find.text('Sold by Asha K'), findsOneWidget);
      expect(find.text('Item price'), findsOneWidget);
      expect(find.text('Shipping'), findsOneWidget);
      expect(find.text('Platform fee'), findsNothing);
      expect(find.text('Total'), findsOneWidget);
      expect(find.text('₹1,060'), findsOneWidget);
      expect(find.byType(ReservationTimer), findsNothing);
    });

    testWidgets('Continue stays off until the terms are ticked', (tester) async {
      h.cartHoldsReadyLine();
      await h.open(tester);

      await tester.tap(find.text('Continue to payment'), warnIfMissed: false);
      await tester.pump();
      verifyNever(() => h.checkouts.start(
            itemIds: any(named: 'itemIds'),
            termsAccepted: any(named: 'termsAccepted'),
            clientRequestId: any(named: 'clientRequestId'),
          ));

      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      expect(tester.widget<Checkbox>(find.byType(Checkbox)).value, isTrue);
    });

    testWidgets('a line with no delivery choice says so and opens the delivery screen',
        (tester) async {
      h.cartHolds([
        groupJson('s1', 'Asha K', [lineJson('i1', agreedPrice: 1000)]),
      ]);
      await h.open(tester);

      expect(find.text('Choose how to receive each item'), findsOneWidget);
      await tester.tap(find.byType(Checkbox));
      await tester.pump();
      await tester.tap(find.text('Continue to payment'), warnIfMissed: false);
      await tester.pump();
      verifyNever(() => h.checkouts.start(
            itemIds: any(named: 'itemIds'),
            termsAccepted: any(named: 'termsAccepted'),
            clientRequestId: any(named: 'clientRequestId'),
          ));

      await tester.tap(find.text('Choose delivery'));
      await CheckoutHarness.settle(tester);

      expect(find.text('delivery screen i1'), findsOneWidget);
    });

    testWidgets('a Pay at Pickup line is reviewed with the warning and its amount paid at pickup',
        (tester) async {
      h.cartHolds([
        groupJson('s1', 'Asha K', [
          lineJson(
            'i1',
            agreedPrice: 1000,
            delivery: deliveryJson(mode: 'SELF_PICKUP', payment: 'PAY_AT_PICKUP'),
          ),
        ]),
      ]);
      await h.open(tester);

      expect(find.text('Pay at Pickup is not protected by escrow'), findsOneWidget);
      expect(find.text('Pay now'), findsOneWidget);
      expect(find.text('Pay at pickup'), findsOneWidget);
      expect(find.textContaining('I will pay the seller directly'), findsOneWidget);
      expect(find.text('Continue to confirm'), findsOneWidget);
      expect(find.text('Change'), findsOneWidget);
    });

    testWidgets('an escrow line and a Pay at Pickup line together split the total', (tester) async {
      h.cartHolds([
        groupJson('s1', 'Asha K', [
          lineJson('i1', agreedPrice: 1000, delivery: deliveryJson(mode: 'DELIVERY', cost: 60)),
          lineJson(
            'i2',
            title: 'Desk',
            agreedPrice: 500,
            delivery: deliveryJson(mode: 'SELF_PICKUP', payment: 'PAY_AT_PICKUP'),
          ),
        ]),
      ]);
      await h.open(tester, location: '/checkout/new');

      expect(find.text('₹1,060'), findsWidgets);
      expect(find.text('₹500'), findsWidgets);
      expect(find.textContaining('Items marked Pay at Pickup'), findsOneWidget);
      expect(find.text('Continue to payment'), findsOneWidget);
    });

    testWidgets('a line whose seller switched Pay at Pickup off says so and cannot go on',
        (tester) async {
      h.cartHolds([
        groupJson('s1', 'Asha K', [
          lineJson('i1', agreedPrice: 1000, problem: 'ERROR_SELLER_DISABLED_PAY_AT_PICKUP'),
        ]),
      ]);
      await h.open(tester);

      expect(find.text('Seller requires advance payment'), findsOneWidget);
      expect(find.text('Choose delivery'), findsOneWidget);
    });

    testWidgets('a line that can no longer be bought shows why', (tester) async {
      h.cartHolds([
        groupJson('s1', 'Asha K', [
          lineJson('i1', status: 'EXPIRED', problem: 'ERROR_CART_EXPIRED'),
        ]),
      ]);
      await h.open(tester);

      expect(find.text('Cart item expired. Please add again'), findsOneWidget);
      expect(find.text('Choose delivery'), findsNothing);
    });

    testWidgets('without item ids every line that can be bought is reviewed', (tester) async {
      h.cartHolds([
        groupJson('s1', 'Asha K', [
          lineJson('i1', agreedPrice: 1000, delivery: deliveryJson(mode: 'DELIVERY', cost: 60)),
          lineJson('i2', title: 'Desk', status: 'PENDING'),
        ]),
      ]);
      await h.open(tester, location: '/checkout/new');

      expect(find.text('Hero phone'), findsOneWidget);
      expect(find.text('Desk'), findsNothing);
    });

    testWidgets('lines that are gone from the cart leave nothing to check out', (tester) async {
      h.cartHolds([]);
      await h.open(tester);

      expect(find.text('Nothing to check out'), findsOneWidget);
      await tester.tap(find.text('Back to cart'));
      await CheckoutHarness.settle(tester);
      expect(find.text('cart screen'), findsOneWidget);
    });

    testWidgets('a cart that cannot be read shows Retry', (tester) async {
      when(() => h.cart.get()).thenThrow(
        const ApiError(type: ApiErrorType.network, message: 'offline'),
      );
      await h.open(tester);

      expect(find.text('Retry'), findsOneWidget);
    });

    testWidgets('back with nothing before it returns to the cart', (tester) async {
      h.cartHoldsReadyLine();
      await h.open(tester);

      await tester.tap(find.byType(SquareBackButton));
      await CheckoutHarness.settle(tester);

      expect(find.text('cart screen'), findsOneWidget);
    });
  });

  group('starting the checkout', () {
    testWidgets('sends the line and the terms, then shows the server summary and the countdown',
        (tester) async {
      h.cartHoldsReadyLine();
      h.whenStarted().thenAnswer((_) async => checkoutOf());
      await h.open(tester);

      await acceptAndContinue(tester);

      final sent = verify(() => h.checkouts.start(
            itemIds: captureAny(named: 'itemIds'),
            termsAccepted: captureAny(named: 'termsAccepted'),
            clientRequestId: captureAny(named: 'clientRequestId'),
          )).captured;
      expect(sent[0], ['i1']);
      expect(sent[1], true);
      expect(find.byType(ReservationTimer), findsOneWidget);
      expect(find.textContaining('left'), findsWidgets);
      expect(find.text('Pay ₹1,060'), findsOneWidget);
      expect(find.text('Platform fee'), findsNothing);
      expect(find.text('Cancel checkout'), findsOneWidget);
    });

    testWidgets('shows the platform fee row only when the server charges one', (tester) async {
      h.cartHoldsReadyLine();
      h.whenStarted().thenAnswer((_) async => checkoutOf(fee: 25));
      await h.open(tester);

      await acceptAndContinue(tester);

      expect(find.text('Platform fee'), findsOneWidget);
      expect(find.text('₹25'), findsOneWidget);
      expect(find.text('Pay ₹1,085'), findsOneWidget);
    });

    testWidgets('a self-pickup line has no shipping row when nothing is delivered', (tester) async {
      h.cartHoldsReadyLine();
      h.whenStarted().thenAnswer((_) async => checkoutOf(lines: [
            checkoutLineJson('i1', mode: 'SELF_PICKUP', shipping: 0),
          ]));
      await h.open(tester);

      await acceptAndContinue(tester);

      expect(find.text('Shipping'), findsNothing);
      expect(find.text('Self-pickup'), findsOneWidget);
      expect(find.text('Pay ₹1,000'), findsOneWidget);
    });

    testWidgets('another open checkout can be resumed', (tester) async {
      h.cartHoldsReadyLine();
      h.whenStarted().thenAnswer((_) async =>
          throw checkoutRefusal('ERROR_CHECKOUT_IN_PROGRESS', details: {'checkoutId': 'c-old'}));
      h.serverHolds(checkoutOf(id: 'c-old'));
      await h.open(tester);

      await acceptAndContinue(tester);
      expect(find.textContaining('You already have a checkout in progress'), findsOneWidget);

      await tester.tap(find.text('Resume checkout'));
      await CheckoutHarness.settle(tester);

      verify(() => h.checkouts.get('c-old')).called(1);
      expect(find.text('Pay ₹1,060'), findsOneWidget);
    });

    testWidgets('another open checkout can be cancelled to start this one', (tester) async {
      h.cartHoldsReadyLine();
      var calls = 0;
      h.whenStarted().thenAnswer((_) async {
        if (++calls == 1) {
          throw checkoutRefusal('ERROR_CHECKOUT_IN_PROGRESS', details: {'checkoutId': 'c-old'});
        }
        return checkoutOf(id: 'c-new');
      });
      when(() => h.checkouts.cancel('c-old')).thenAnswer((_) async {});
      await h.open(tester);

      await acceptAndContinue(tester);
      await tester.tap(find.text('Cancel it and continue'));
      await CheckoutHarness.settle(tester);

      verify(() => h.checkouts.cancel('c-old')).called(1);
      expect(find.text('Pay ₹1,060'), findsOneWidget);
    });

    for (final (code, text, details) in [
      (
        'ERROR_SHIPPING_CHANGED',
        'Shipping cost has changed to ₹80. Please review',
        {'shippingCost': '80'}
      ),
      ('ERROR_PRICE_CHANGED', 'Price has changed. Please review', <String, String>{}),
      ('ERROR_ITEM_UNAVAILABLE', 'This item is no longer available', <String, String>{}),
      (
        'ERROR_SELLER_DISABLED_PAY_AT_PICKUP',
        'Seller requires advance payment',
        <String, String>{}
      ),
      ('ERROR_DELIVERY_NOT_CHOSEN', 'Choose how to receive each item', <String, String>{}),
      ('ERROR_CHECKOUT_UNAVAILABLE', 'Checkout is coming soon', <String, String>{}),
    ]) {
      testWidgets('$code is told in words and the cart is read again', (tester) async {
        h.cartHoldsReadyLine();
        h.whenStarted().thenAnswer((_) async => throw checkoutRefusal(code, details: details));
        await h.open(tester);

        await acceptAndContinue(tester);

        expect(find.text(text), findsAtLeastNWidgets(1));
        verify(() => h.cart.get()).called(greaterThan(1));
      });
    }
  });

  group('Pay at Pickup (US-022)', () {
    List<Map<String, dynamic>> pickupLines() => [
          checkoutLineJson('i1', mode: 'SELF_PICKUP', shipping: 0, payNow: false),
        ];

    Future<void> pickupScreen(WidgetTester tester) async {
      h.cartHolds([
        groupJson('s1', 'Asha K', [
          lineJson(
            'i1',
            agreedPrice: 1000,
            delivery: deliveryJson(mode: 'SELF_PICKUP', payment: 'PAY_AT_PICKUP'),
          ),
        ]),
      ]);
      h.whenStarted().thenAnswer((_) async => checkoutOf(lines: pickupLines()));
      await h.open(tester);
      await acceptAndContinue(tester, label: 'Continue to confirm');
    }

    testWidgets('a checkout of Pay at Pickup lines is confirmed, not paid', (tester) async {
      await pickupScreen(tester);

      expect(find.text('Confirm order'), findsOneWidget);
      expect(find.text('Pay ₹1,000'), findsNothing);
      expect(find.text('Pay at Pickup is not protected by escrow'), findsOneWidget);
      expect(find.text('Pay ₹1,000 to the seller at pickup'), findsOneWidget);
      expect(find.text('Pay at pickup'), findsOneWidget);
      expect(find.byType(ReservationTimer), findsOneWidget);
    });

    testWidgets('Confirm order sends no payment and opens the confirmation with its status',
        (tester) async {
      await pickupScreen(tester);
      final ordered = checkoutOf(status: 'PAID', lines: [
        checkoutLineJson('i1',
            mode: 'SELF_PICKUP',
            shipping: 0,
            payNow: false,
            outcome: 'ORDERED',
            orderId: 'o1',
            orderNumber: 'VX-200'),
      ]);
      when(() => h.checkouts.confirm('c1')).thenAnswer((_) async => ordered);
      h.serverHolds(ordered);

      await tester.tap(find.text('Confirm order'));
      await CheckoutHarness.settle(tester);

      verify(() => h.checkouts.confirm('c1')).called(1);
      verifyNever(() => h.checkouts.createPayment(any()));
      expect(h.flow.started, 0);
      expect(find.text('Order confirmed'), findsOneWidget);
      expect(find.text('Order VX-200'), findsOneWidget);
      expect(find.text('Pending Pickup Payment'), findsOneWidget);
      expect(find.text('Paid by escrow'), findsNothing);
    });

    testWidgets('a refused confirmation says why and keeps the checkout', (tester) async {
      await pickupScreen(tester);
      when(() => h.checkouts.confirm('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_PAYMENT_REQUIRED'));
      h.serverHolds(checkoutOf(lines: pickupLines()));

      await tester.tap(find.text('Confirm order'));
      await CheckoutHarness.settle(tester);

      expect(find.text('This checkout needs an online payment'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('an item that could not be ordered is listed as not charged', (tester) async {
      await pickupScreen(tester);
      final partial = checkoutOf(status: 'PARTIALLY_FULFILLED', lines: [
        checkoutLineJson('i1', mode: 'SELF_PICKUP', shipping: 0, payNow: false, outcome: 'DROPPED'),
      ]);
      when(() => h.checkouts.confirm('c1')).thenAnswer((_) async => partial);
      h.serverHolds(partial);

      await tester.tap(find.text('Confirm order'));
      await CheckoutHarness.settle(tester);

      expect(find.text('Not ordered'), findsOneWidget);
      expect(find.textContaining('Nothing was charged'), findsOneWidget);
    });

    testWidgets('a mixed checkout is still paid online for the escrow part', (tester) async {
      h.cartHoldsReadyLine();
      h.whenStarted().thenAnswer((_) async => checkoutOf(lines: [
            checkoutLineJson('i1'),
            checkoutLineJson('i2',
                title: 'Desk', mode: 'SELF_PICKUP', price: 500, shipping: 0, payNow: false),
          ]));
      await h.open(tester);

      await acceptAndContinue(tester);

      expect(find.text('Pay ₹1,060'), findsOneWidget);
      expect(find.text('Confirm order'), findsNothing);
      expect(find.text('Pay ₹500 to the seller at pickup'), findsOneWidget);
      expect(find.text('Pay now'), findsOneWidget);
      expect(find.text('Pay at pickup'), findsOneWidget);
    });
  });

  group('step two: paying', () {
    Future<void> payScreen(WidgetTester tester, {Locale locale = const Locale('en')}) async {
      h.cartHoldsReadyLine();
      h.whenStarted().thenAnswer((_) async => checkoutOf());
      when(() => h.checkouts.createPayment('c1')).thenAnswer((_) async => checkoutPaymentRequest);
      await h.open(tester, locale: locale);
      await acceptAndContinue(
        tester,
        label: locale.languageCode == 'hi'
            ? AppLocalizationsHi().checkoutContinue
            : 'Continue to payment',
      );
    }

    testWidgets('a confirmed payment opens the order confirmation', (tester) async {
      await payScreen(tester);
      h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));

      await tester.tap(payButton('Pay ₹1,060'));
      await CheckoutHarness.settle(tester);

      expect(h.flow.started, 1);
      expect(find.text('Order confirmed'), findsOneWidget);
      expect(find.text('Order VX-100'), findsOneWidget);
      expect(find.text('Order VX-101'), findsOneWidget);
    });

    testWidgets('a failed payment keeps the buyer here with the reason and Try again',
        (tester) async {
      await payScreen(tester);
      h.flow.result = PaymentResult.failed;
      h.serverHolds(checkoutOf(
        status: 'PAYMENT_FAILED',
        paymentId: 'p1',
        lastFailure: 'ERROR_INSUFFICIENT_BALANCE',
      ));
      when(() => h.payments.getStatus('p1'))
          .thenAnswer((_) async => paymentStatusOf('PAYMENT_FAILED'));

      await tester.tap(payButton('Pay ₹1,060'));
      await CheckoutHarness.settle(tester);

      expect(find.text('Payment failed due to insufficient funds'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
      expect(find.byType(ReservationTimer), findsOneWidget);

      h.flow.result = PaymentResult.cancelled;
      await tester.tap(find.text('Try again'));
      await CheckoutHarness.settle(tester);

      expect(h.flow.started, 2);
    });

    testWidgets('a general failure says Payment unsuccessful', (tester) async {
      await payScreen(tester);
      h.flow.result = PaymentResult.failed;
      h.serverHolds(checkoutOf(status: 'PAYMENT_FAILED', paymentId: 'p1'));

      await tester.tap(payButton('Pay ₹1,060'));
      await CheckoutHarness.settle(tester);

      expect(find.text('Payment unsuccessful. Please try again'), findsOneWidget);
    });

    testWidgets('the gateway being unavailable shows its text and a retry', (tester) async {
      await payScreen(tester);
      when(() => h.checkouts.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_GATEWAY_UNAVAILABLE', status: 503));

      await tester.tap(payButton('Pay ₹1,060'));
      await CheckoutHarness.settle(tester);

      expect(find.text('Payment service temporarily unavailable'), findsOneWidget);
      expect(find.text('Try again'), findsOneWidget);
    });

    testWidgets('a payment after the deadline says the cart is still saved and goes back to it',
        (tester) async {
      await payScreen(tester);
      when(() => h.checkouts.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_PAYMENT_TIMEOUT'));

      await tester.tap(payButton('Pay ₹1,060'));
      await CheckoutHarness.settle(tester);

      expect(find.text('Payment timed out'), findsOneWidget);
      expect(find.text('Payment timed out. Your cart is still saved'), findsOneWidget);

      await tester.tap(find.text('Back to cart'));
      await CheckoutHarness.settle(tester);
      expect(find.text('cart screen'), findsOneWidget);
    });

    testWidgets('a closed checkout says the cart is still saved and goes back to it',
        (tester) async {
      await payScreen(tester);
      when(() => h.checkouts.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_CLOSED'));

      await tester.tap(payButton('Pay ₹1,060'));
      await CheckoutHarness.settle(tester);

      expect(find.text('Checkout closed'), findsOneWidget);
      expect(find.text('This checkout is closed. Your cart is still saved'), findsOneWidget);

      await tester.tap(find.text('Back to cart'));
      await CheckoutHarness.settle(tester);
      expect(find.text('cart screen'), findsOneWidget);
    });

    testWidgets('a payment on a checkout that is already paid opens the confirmation',
        (tester) async {
      await payScreen(tester);
      when(() => h.checkouts.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_ALREADY_PAID'));
      h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));

      await tester.tap(payButton('Pay ₹1,060'));
      await CheckoutHarness.settle(tester);

      expect(find.text('Order confirmed'), findsOneWidget);
    });

    testWidgets('a payment still being confirmed shows Check again instead of Pay', (tester) async {
      await payScreen(tester);
      h.flow.result = PaymentResult.pending;

      await tester.tap(payButton('Pay ₹1,060'));
      await CheckoutHarness.settle(tester);

      expect(find.text("We're confirming your payment"), findsOneWidget);
      expect(find.text('Check again'), findsOneWidget);
      expect(find.text('Pay ₹1,060'), findsNothing);

      h.serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));
      await tester.tap(find.text('Check again'));
      await CheckoutHarness.settle(tester);

      expect(find.text('Order confirmed'), findsOneWidget);
    });

    testWidgets('a repeated tap on Pay reaches the gateway once', (tester) async {
      await payScreen(tester);
      h.flow.result = PaymentResult.cancelled;
      h.flow.gate = Completer<void>();

      await tester.tap(payButton('Pay ₹1,060'));
      await tester.pump();
      await tester.tap(find.byType(InkWell).last, warnIfMissed: false);
      await tester.pump();
      h.flow.gate!.complete();
      await CheckoutHarness.settle(tester);

      expect(h.flow.started, 1);
      verify(() => h.checkouts.createPayment('c1')).called(1);
    });

    testWidgets('Cancel checkout gives it up and returns to the cart', (tester) async {
      await payScreen(tester);
      when(() => h.checkouts.cancel('c1')).thenAnswer((_) async {});

      await tester.tap(find.text('Cancel checkout'));
      await CheckoutHarness.settle(tester);

      verify(() => h.checkouts.cancel('c1')).called(1);
      expect(find.text('cart screen'), findsOneWidget);
    });

    testWidgets('a deadline that has passed shows the timed out view', (tester) async {
      h.cartHoldsReadyLine();
      h.whenStarted().thenAnswer((_) async => checkoutOf(deadlineIn: Duration.zero));
      h.serverHolds(checkoutOf(deadlineIn: Duration.zero));
      await h.open(tester);

      await acceptAndContinue(tester);

      expect(find.text('Payment timed out. Your cart is still saved'), findsOneWidget);
      expect(find.text('Back to cart'), findsOneWidget);
    });

    testWidgets('shows the Hindi texts when the language is Hindi', (tester) async {
      final hi = AppLocalizationsHi();
      await payScreen(tester, locale: const Locale('hi'));
      when(() => h.checkouts.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_PAYMENT_TIMEOUT'));

      await tester.tap(find.text(hi.checkoutPay('₹1,060')));
      await CheckoutHarness.settle(tester);

      expect(find.text(hi.checkoutErrorTimeout), findsOneWidget);
      expect(hi.checkoutErrorTimeout, isNot('Payment timed out. Your cart is still saved'));
    });
  });

  group('reopening a started checkout', () {
    testWidgets('shows its summary to pay', (tester) async {
      h.serverHolds(checkoutOf());
      await h.open(tester, location: '/checkout/c1');

      expect(find.text('Pay ₹1,060'), findsOneWidget);
      expect(find.byType(Checkbox), findsNothing);
    });

    testWidgets('a payment that went through while the app was closed opens the confirmation',
        (tester) async {
      var reads = 0;
      when(() => h.checkouts.get('c1')).thenAnswer((_) async {
        reads++;
        return reads == 1
            ? checkoutOf(status: 'PAYMENT_PENDING', paymentId: 'p1')
            : checkoutOf(status: 'PAID', lines: orderedLines());
      });
      when(() => h.payments.getStatus('p1')).thenAnswer((_) async => paymentStatusOf('PAID'));
      await h.open(tester, location: '/checkout/c1');

      verifyNever(() => h.checkouts.createPayment(any()));
      expect(find.text('Order confirmed'), findsOneWidget);
    });

    testWidgets('an expired checkout says the cart is still saved', (tester) async {
      h.serverHolds(checkoutOf(status: 'EXPIRED'));
      await h.open(tester, location: '/checkout/c1');

      expect(find.text('Payment timed out. Your cart is still saved'), findsOneWidget);
    });

    testWidgets('a cancelled checkout returns to the cart', (tester) async {
      h.serverHolds(checkoutOf(status: 'CANCELLED'));
      await h.open(tester, location: '/checkout/c1');

      expect(find.text('cart screen'), findsOneWidget);
    });

    testWidgets('a checkout that was not found says so, and one that cannot be read offers Retry',
        (tester) async {
      when(() => h.checkouts.get('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_NOT_FOUND', status: 404));
      await h.open(tester, location: '/checkout/c1');
      expect(find.text('This checkout was not found'), findsOneWidget);

      when(() => h.checkouts.get('c1')).thenAnswer(
          (_) async => throw const ApiError(type: ApiErrorType.network, message: 'offline'));
      await tester.tap(find.text('Retry'));
      await CheckoutHarness.settle(tester);
      expect(find.text("We couldn't load this checkout"), findsOneWidget);

      h.serverHolds(checkoutOf());
      await tester.tap(find.text('Retry'));
      await CheckoutHarness.settle(tester);
      expect(find.text('Pay ₹1,060'), findsOneWidget);
    });
  });

  group('layout and accessibility', () {
    for (final locale in ['en', 'hi']) {
      testWidgets('review does not overflow at 320 px and 200 percent text in $locale',
          (tester) async {
        h.cartHolds([
          groupJson('s1', 'Asha K', [
            lineJson('i1', agreedPrice: 1000, delivery: deliveryJson(mode: 'DELIVERY', cost: 60)),
            lineJson('i2', title: 'Desk with a very long name that wraps'),
          ]),
        ]);
        await h.open(tester,
            location: '/checkout/new?items=i1,i2',
            locale: Locale(locale),
            textScale: 2,
            size: const Size(320, 640));

        expect(tester.takeException(), isNull);
      });

      testWidgets('the pay step does not overflow at 320 px and 200 percent text in $locale',
          (tester) async {
        h.serverHolds(checkoutOf(
          status: 'PAYMENT_FAILED',
          fee: 25,
          lastFailure: 'ERROR_INSUFFICIENT_BALANCE',
          lines: orderedLines(),
        ));
        await h.open(tester,
            location: '/checkout/c1',
            locale: Locale(locale),
            textScale: 2,
            size: const Size(320, 640));

        expect(tester.takeException(), isNull);
      });
    }

    testWidgets('the summary rows, lines and countdown are read out', (tester) async {
      final handle = tester.ensureSemantics();
      h.serverHolds(checkoutOf());
      await h.open(tester, location: '/checkout/c1');

      expect(tester.getSemantics(find.text('Checkout')), isSemantics(isHeader: true));
      expect(find.bySemanticsLabel(RegExp(r'^Hero phone, ₹1,060, from Asha K')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'^Total, ₹1,060')), findsOneWidget);
      expect(find.bySemanticsLabel(RegExp(r'minutes? left to complete your purchase')),
          findsOneWidget);
      handle.dispose();
    });

    testWidgets('the pay step passes the tap target and label guidelines', (tester) async {
      final handle = tester.ensureSemantics();
      h.serverHolds(checkoutOf());
      await h.open(tester, location: '/checkout/c1');

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });

    testWidgets('the review step passes the tap target and label guidelines', (tester) async {
      final handle = tester.ensureSemantics();
      h.cartHoldsReadyLine();
      await h.open(tester);

      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
    });
  });
}
