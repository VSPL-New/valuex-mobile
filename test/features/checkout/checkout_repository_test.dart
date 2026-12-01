import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_client.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/cart/domain/delivery.dart';
import 'package:valuex_mobile/features/checkout/data/checkout_repository.dart';
import 'package:valuex_mobile/features/checkout/domain/checkout.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_secure_storage.dart';
import 'checkout_fixtures.dart';

final _config = AppConfig.parse(
  env: 'dev',
  apiBaseUrl: 'http://localhost:8080/api/v1',
  aadhaarFlow: 'sandbox',
);

void main() {
  late FakeHttpAdapter adapter;
  late CheckoutRepository repository;

  void answer(ResponseBody Function(RequestOptions options) reply) {
    adapter = FakeHttpAdapter((options) async => reply(options));
    repository = CheckoutRepository(ApiClient(FakeSecureStorage(), _config, adapter: adapter));
  }

  group('the checkout as the server sends it', () {
    test('reads the status, deadline, payment and every line with its amounts', () {
      final checkout = Checkout.fromJson(checkoutJson(
        status: 'PAYMENT_FAILED',
        paymentId: 'p1',
        lastFailure: 'ERROR_INSUFFICIENT_BALANCE',
        attempts: 1,
        lines: orderedLines(),
      ));

      expect(checkout.checkoutId, 'c1');
      expect(checkout.status, CheckoutStatus.paymentFailed);
      expect(checkout.status.isOpen, isTrue);
      expect(checkout.status.isPaid, isFalse);
      expect(checkout.paymentId, 'p1');
      expect(checkout.lastFailureReason, Checkout.insufficientBalance);
      expect(checkout.attemptsUsed, 1);
      expect(checkout.deadlineAt.difference(checkout.serverTime), const Duration(minutes: 15));
      expect(checkout.summary.itemsTotal, 2100);
      expect(checkout.summary.shippingTotal, 60);
      expect(checkout.summary.buyerFee, 0);
      expect(checkout.summary.grandTotal, 2160);
      final line = checkout.summary.lines.first;
      expect(line.itemId, 'i1');
      expect(line.deliveryMode, DeliveryMode.delivery);
      expect(line.amount, 1060);
      expect(line.outcome, CheckoutLineOutcome.ordered);
      expect(line.orderNumber, 'VX-100');
      expect(checkout.summary.lines.last.deliveryMode, DeliveryMode.selfPickup);
    });

    test('money may arrive as a number or as a decimal string', () {
      final json = checkoutJson();
      final summary = <String, dynamic>{...(json['summary'] as Map<String, dynamic>)};
      summary['grandTotal'] = '1060.00';
      summary['buyerFee'] = null;
      json['summary'] = summary;

      final checkout = Checkout.fromJson(json);

      expect(checkout.summary.grandTotal, 1060);
      expect(checkout.summary.buyerFee, 0);
    });

    test('maps every status and treats an unknown one as unknown, not open', () {
      expect(CheckoutStatus.fromApi('CHECKOUT_STARTED'), CheckoutStatus.started);
      expect(CheckoutStatus.fromApi('PAYMENT_PENDING'), CheckoutStatus.paymentPending);
      expect(CheckoutStatus.fromApi('PAID'), CheckoutStatus.paid);
      expect(CheckoutStatus.fromApi('PARTIALLY_FULFILLED'), CheckoutStatus.partiallyFulfilled);
      expect(CheckoutStatus.fromApi('EXPIRED'), CheckoutStatus.expired);
      expect(CheckoutStatus.fromApi('CANCELLED'), CheckoutStatus.cancelled);
      expect(CheckoutStatus.fromApi('SOMETHING'), CheckoutStatus.unknown);
      expect(CheckoutStatus.unknown.isOpen, isFalse);
      expect(CheckoutStatus.partiallyFulfilled.isPaid, isTrue);
      expect(CheckoutStatus.expired.isOpen, isFalse);
    });

    test('maps every line outcome and defaults to pending', () {
      expect(CheckoutLineOutcome.fromApi('ORDERED'), CheckoutLineOutcome.ordered);
      expect(CheckoutLineOutcome.fromApi('REFUNDED'), CheckoutLineOutcome.refunded);
      expect(CheckoutLineOutcome.fromApi('DROPPED'), CheckoutLineOutcome.dropped);
      expect(CheckoutLineOutcome.fromApi('FAILED'), CheckoutLineOutcome.failed);
      expect(CheckoutLineOutcome.fromApi(null), CheckoutLineOutcome.pending);
    });

    test('tells a checkout of Pay at Pickup lines only from a mixed one and an online one', () {
      final pickupOnly = checkoutOf(lines: [
        checkoutLineJson('i1', mode: 'SELF_PICKUP', shipping: 0, payNow: false),
      ]);
      final mixed = checkoutOf(lines: [
        checkoutLineJson('i1'),
        checkoutLineJson('i2', mode: 'SELF_PICKUP', shipping: 0, payNow: false),
      ]);

      expect(pickupOnly.isPickupOnly, isTrue);
      expect(pickupOnly.hasPayAtPickup, isTrue);
      expect(pickupOnly.summary.grandTotal, 0);
      expect(pickupOnly.summary.payAtPickupTotal, 1000);
      expect(mixed.isPickupOnly, isFalse);
      expect(mixed.hasPayAtPickup, isTrue);
      expect(mixed.summary.grandTotal, 1060);
      expect(mixed.summary.payAtPickupTotal, 1000);
      expect(checkoutOf().isPickupOnly, isFalse);
      expect(checkoutOf().hasPayAtPickup, isFalse);
    });

    test('lists the Pay at Pickup items that could not be ordered', () {
      final checkout = checkoutOf(status: 'PARTIALLY_FULFILLED', lines: [
        checkoutLineJson('i1', mode: 'SELF_PICKUP', shipping: 0, payNow: false, outcome: 'DROPPED'),
        checkoutLineJson('i2', outcome: 'ORDERED', orderId: 'o1', orderNumber: 'VX-100'),
      ]);

      expect(checkout.droppedLines.map((l) => l.itemId), ['i1']);
      expect(checkout.ordersPending, isFalse);
    });

    test('splits ordered and refunded lines and knows when orders are still being made', () {
      final partial = checkoutOf(status: 'PARTIALLY_FULFILLED', lines: [
        checkoutLineJson('i1', outcome: 'ORDERED', orderId: 'o1', orderNumber: 'VX-100'),
        checkoutLineJson('i2', outcome: 'REFUNDED'),
        checkoutLineJson('i3'),
      ]);

      expect(partial.orderedLines.map((l) => l.itemId), ['i1']);
      expect(partial.refundedLines.map((l) => l.itemId), ['i2']);
      expect(partial.ordersPending, isTrue);
      expect(checkoutOf(status: 'PAID', lines: orderedLines()).ordersPending, isFalse);
      expect(checkoutOf(status: 'PAYMENT_PENDING').ordersPending, isFalse);
    });
  });

  group('requests', () {
    test('start sends the chosen lines, the terms and the request id, never an amount', () async {
      answer((options) => FakeHttpAdapter.ok(checkoutJson()));

      final checkout = await repository.start(
        itemIds: ['i1', 'i2'],
        termsAccepted: true,
        clientRequestId: 'req-1',
      );

      final request = adapter.requests.single;
      expect(request.method, 'POST');
      expect(request.path, '/checkouts');
      expect(request.data, {
        'itemIds': ['i1', 'i2'],
        'termsAccepted': true,
        'clientRequestId': 'req-1',
      });
      expect(checkout.status, CheckoutStatus.started);
    });

    test('get reads one checkout by id', () async {
      answer((options) => FakeHttpAdapter.ok(checkoutJson(id: 'c9', status: 'PAID')));

      final checkout = await repository.get('c9');

      expect(adapter.requests.single.method, 'GET');
      expect(adapter.requests.single.path, '/checkouts/c9');
      expect(checkout.status, CheckoutStatus.paid);
    });

    test('createPayment asks for the gateway order of the checkout without sending an amount',
        () async {
      answer((options) => FakeHttpAdapter.ok({
            'paymentId': 'p1',
            'orderId': 'gw-1',
            'amount': 1060.0,
            'currency': 'INR',
            'publicKey': 'k',
            'expiresAt': '2026-11-30T10:15:00Z',
          }));

      final request = await repository.createPayment('c1');

      expect(adapter.requests.single.method, 'POST');
      expect(adapter.requests.single.path, '/checkouts/c1/payment');
      expect(adapter.requests.single.data, isNull);
      expect(request.paymentId, 'p1');
      expect(request.amount, 1060);
    });

    test('confirm posts to the checkout with no body and reads the checkout it answers', () async {
      answer((options) => FakeHttpAdapter.ok(checkoutJson(status: 'PAID')));

      final checkout = await repository.confirm('c1');

      expect(adapter.requests.single.method, 'POST');
      expect(adapter.requests.single.path, '/checkouts/c1/confirm');
      expect(adapter.requests.single.data, isNull);
      expect(checkout.status, CheckoutStatus.paid);
    });

    test('cancel answers with no body', () async {
      answer((options) => ResponseBody.fromString('', 204));

      await repository.cancel('c1');

      expect(adapter.requests.single.method, 'POST');
      expect(adapter.requests.single.path, '/checkouts/c1/cancel');
    });
  });

  group('refusals', () {
    test('keep the code and the details the screens need', () async {
      answer((options) => FakeHttpAdapter.error(
            409,
            'ERROR_CHECKOUT_IN_PROGRESS',
            'open',
            details: {'checkoutId': 'c7'},
          ));

      await expectLater(
        repository.start(itemIds: [], termsAccepted: true, clientRequestId: 'r'),
        throwsA(isA<ApiError>()
            .having((e) => e.code, 'code', 'ERROR_CHECKOUT_IN_PROGRESS')
            .having((e) => e.details['checkoutId'], 'checkoutId', 'c7')),
      );
    });

    test('a payment refused after the deadline carries its code', () async {
      answer((options) => FakeHttpAdapter.error(409, 'ERROR_PAYMENT_TIMEOUT', 'late'));

      await expectLater(
        repository.createPayment('c1'),
        throwsA(isA<ApiError>().having((e) => e.code, 'code', 'ERROR_PAYMENT_TIMEOUT')),
      );
    });
  });
}
