import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/checkout/data/checkout_repository.dart';
import 'package:valuex_mobile/features/checkout/domain/checkout.dart';
import 'package:valuex_mobile/features/checkout/presentation/providers/checkout_notifier.dart';
import 'package:valuex_mobile/features/payment/data/payment_repository.dart';
import 'package:valuex_mobile/features/payment/domain/payment_status.dart';
import 'package:valuex_mobile/features/payment/presentation/payment_flow.dart';

import 'checkout_fixtures.dart';

void main() {
  late MockCheckoutRepository repository;
  late MockPaymentRepository payments;
  late FakePaymentFlow flow;
  const review = CheckoutArgs.review(['i1']);
  const started = CheckoutArgs.started('c1');

  setUp(() {
    repository = MockCheckoutRepository();
    payments = MockPaymentRepository();
    flow = FakePaymentFlow();
  });

  ProviderContainer containerFor(CheckoutArgs args) {
    final container = ProviderContainer(overrides: [
      checkoutRepositoryProvider.overrideWithValue(repository),
      paymentRepositoryProvider.overrideWithValue(payments),
      paymentFlowProvider.overrideWithValue(flow),
      checkoutPollIntervalProvider.overrideWithValue(Duration.zero),
    ]);
    addTearDown(container.dispose);
    // Keeps the auto-dispose notifier alive while the test awaits it.
    container.listen(checkoutProvider(args), (previous, next) {});
    return container;
  }

  CheckoutNotifier notifierOf(ProviderContainer container, CheckoutArgs args) =>
      container.read(checkoutProvider(args).notifier);

  CheckoutState stateOf(ProviderContainer container, CheckoutArgs args) =>
      container.read(checkoutProvider(args));

  When<Future<Checkout>> whenStarted() => when(() => repository.start(
        itemIds: any(named: 'itemIds'),
        termsAccepted: any(named: 'termsAccepted'),
        clientRequestId: any(named: 'clientRequestId'),
      ));

  void serverHolds(Checkout checkout) =>
      when(() => repository.get('c1')).thenAnswer((_) async => checkout);

  group('arguments', () {
    test('two reviews of the same lines are the same family key', () {
      expect(const CheckoutArgs.review(['a', 'b']), const CheckoutArgs.review(['a', 'b']));
      expect(const CheckoutArgs.review(['a', 'b']).hashCode,
          const CheckoutArgs.review(['a', 'b']).hashCode);
      expect(const CheckoutArgs.review(['a']), isNot(const CheckoutArgs.review(['b'])));
      expect(const CheckoutArgs.review(['a']), isNot(const CheckoutArgs.started('a')));
    });
  });

  group('starting', () {
    test('sends the chosen lines with the terms and shows the started checkout', () async {
      whenStarted().thenAnswer((_) async => checkoutOf());
      final container = containerFor(review);

      await notifierOf(container, review).start(termsAccepted: true);

      final sent = verify(() => repository.start(
            itemIds: captureAny(named: 'itemIds'),
            termsAccepted: captureAny(named: 'termsAccepted'),
            clientRequestId: captureAny(named: 'clientRequestId'),
          )).captured;
      expect(sent[0], ['i1']);
      expect(sent[1], true);
      expect(sent[2], isNotEmpty);
      final state = stateOf(container, review);
      expect(state.checkout?.checkoutId, 'c1');
      expect(state.end, isNull);
      expect(state.isBusy, isFalse);
    });

    test('does nothing until the terms are accepted', () async {
      final container = containerFor(review);

      await notifierOf(container, review).start(termsAccepted: false);

      verifyNever(() => repository.start(
            itemIds: any(named: 'itemIds'),
            termsAccepted: any(named: 'termsAccepted'),
            clientRequestId: any(named: 'clientRequestId'),
          ));
      expect(stateOf(container, review).checkout, isNull);
    });

    test('a repeated tap after a failure reaches the server as the same request', () async {
      var calls = 0;
      whenStarted().thenAnswer((_) async {
        if (++calls == 1) throw const ApiError(type: ApiErrorType.network, message: 'offline');
        return checkoutOf();
      });
      final container = containerFor(review);
      final notifier = notifierOf(container, review);

      await notifier.start(termsAccepted: true);
      expect(stateOf(container, review).error, isA<ApiError>());
      await notifier.start(termsAccepted: true);

      final ids = verify(() => repository.start(
            itemIds: any(named: 'itemIds'),
            termsAccepted: any(named: 'termsAccepted'),
            clientRequestId: captureAny(named: 'clientRequestId'),
          )).captured;
      expect(ids, hasLength(2));
      expect(ids.first, ids.last);
      expect(stateOf(container, review).checkout, isNotNull);
      expect(stateOf(container, review).error, isNull);
    });

    test('a checkout that is already paid goes straight to the end', () async {
      whenStarted().thenAnswer((_) async => checkoutOf(status: 'PAID', lines: orderedLines()));
      final container = containerFor(review);

      await notifierOf(container, review).start(termsAccepted: true);

      expect(stateOf(container, review).end, CheckoutEnd.paid);
    });

    test('another open checkout is offered for resume, and cancelling it starts this one',
        () async {
      var calls = 0;
      whenStarted().thenAnswer((_) async {
        if (++calls == 1) {
          throw checkoutRefusal('ERROR_CHECKOUT_IN_PROGRESS', details: {'checkoutId': 'c-old'});
        }
        return checkoutOf(id: 'c-new');
      });
      when(() => repository.cancel('c-old')).thenAnswer((_) async {});
      final container = containerFor(review);
      final notifier = notifierOf(container, review);

      await notifier.start(termsAccepted: true);
      expect(stateOf(container, review).inProgressId, 'c-old');

      await notifier.cancelInProgress(termsAccepted: true);

      verify(() => repository.cancel('c-old')).called(1);
      final state = stateOf(container, review);
      expect(state.inProgressId, isNull);
      expect(state.checkout?.checkoutId, 'c-new');
    });

    test('a refusal to cancel the other checkout is kept for the screen', () async {
      whenStarted().thenAnswer((_) async =>
          throw checkoutRefusal('ERROR_CHECKOUT_IN_PROGRESS', details: {'checkoutId': 'c-old'}));
      when(() => repository.cancel('c-old'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_PAYMENT_FAILED'));
      final container = containerFor(review);
      final notifier = notifierOf(container, review);
      await notifier.start(termsAccepted: true);

      await notifier.cancelInProgress(termsAccepted: true);

      final state = stateOf(container, review);
      expect((state.error as ApiError).code, 'ERROR_PAYMENT_FAILED');
      expect(state.isBusy, isFalse);
    });

    test('cancelling when no other checkout is open does nothing', () async {
      final container = containerFor(review);

      await notifierOf(container, review).cancelInProgress(termsAccepted: true);

      verifyNever(() => repository.cancel(any()));
    });
  });

  group('paying', () {
    Future<ProviderContainer> opened({String? paymentId}) async {
      serverHolds(checkoutOf(paymentId: paymentId));
      when(() => repository.createPayment('c1')).thenAnswer((_) async => checkoutPaymentRequest);
      final container = containerFor(started);
      await notifierOf(container, started).load();
      return container;
    }

    test('a confirmed payment waits for the orders and ends paid', () async {
      final container = await opened();
      var reads = 0;
      when(() => repository.get('c1')).thenAnswer((_) async {
        reads++;
        return reads == 1
            ? checkoutOf(status: 'PAYMENT_PENDING', paymentId: 'p1')
            : checkoutOf(status: 'PAID', lines: orderedLines());
      });

      await notifierOf(container, started).pay(FakeContext());

      expect(flow.started, 1);
      verify(() => repository.createPayment('c1')).called(1);
      final state = stateOf(container, started);
      expect(state.end, CheckoutEnd.paid);
      expect(state.checkout?.orderedLines, hasLength(2));
      expect(state.isBusy, isFalse);
    });

    test('a failed payment stays on the checkout with the reason and can be tried again', () async {
      final container = await opened();
      flow.result = PaymentResult.failed;
      when(() => repository.get('c1')).thenAnswer((_) async => checkoutOf(
          status: 'PAYMENT_FAILED', paymentId: 'p1', lastFailure: 'ERROR_INSUFFICIENT_BALANCE'));
      when(() => payments.getStatus('p1'))
          .thenAnswer((_) async => paymentStatusOf('PAYMENT_FAILED'));
      final notifier = notifierOf(container, started);

      await notifier.pay(FakeContext());

      var state = stateOf(container, started);
      expect(state.failureCode, Checkout.insufficientBalance);
      expect(state.end, isNull);
      expect(state.checkout?.status, CheckoutStatus.paymentFailed);

      await notifier.pay(FakeContext());

      expect(flow.started, 2);
      verify(() => repository.createPayment('c1')).called(2);
      state = stateOf(container, started);
      expect(state.isBusy, isFalse);
    });

    test('a failure whose reason cannot be read is the general failure', () async {
      final container = await opened();
      flow.result = PaymentResult.failed;
      when(() => repository.get('c1')).thenAnswer(
          (_) async => throw const ApiError(type: ApiErrorType.network, message: 'offline'));

      await notifierOf(container, started).pay(FakeContext());

      expect(stateOf(container, started).failureCode, Checkout.paymentFailedCode);
    });

    test('a payment that failed after the deadline ends the checkout', () async {
      final container = await opened();
      flow.result = PaymentResult.failed;
      when(() => repository.get('c1')).thenAnswer((_) async => checkoutOf(status: 'EXPIRED'));

      await notifierOf(container, started).pay(FakeContext());

      expect(stateOf(container, started).end, CheckoutEnd.timedOut);
    });

    test('backing out of the gateway changes nothing', () async {
      final container = await opened();
      flow.result = PaymentResult.cancelled;

      await notifierOf(container, started).pay(FakeContext());

      final state = stateOf(container, started);
      expect(state.end, isNull);
      expect(state.failureCode, isNull);
      expect(state.confirming, isFalse);
      expect(state.isBusy, isFalse);
    });

    test('a payment the server has not settled is shown as being confirmed', () async {
      final container = await opened();
      flow.result = PaymentResult.pending;

      await notifierOf(container, started).pay(FakeContext());

      expect(stateOf(container, started).confirming, isTrue);
    });

    test('the gateway being unavailable leaves the checkout open to retry', () async {
      final container = await opened();
      when(() => repository.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_GATEWAY_UNAVAILABLE', status: 503));

      await notifierOf(container, started).pay(FakeContext());

      final state = stateOf(container, started);
      expect((state.error as ApiError).code, 'ERROR_GATEWAY_UNAVAILABLE');
      expect(state.end, isNull);
      expect(state.isBusy, isFalse);
      expect(flow.started, 0);
    });

    test('a payment after the deadline ends the checkout as timed out', () async {
      final container = await opened();
      when(() => repository.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_PAYMENT_TIMEOUT'));

      await notifierOf(container, started).pay(FakeContext());

      expect(stateOf(container, started).end, CheckoutEnd.timedOut);
    });

    test('a conflict reads the checkout and follows where it moved', () async {
      final container = await opened();
      when(() => repository.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_STATE'));
      serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));

      await notifierOf(container, started).pay(FakeContext());

      final state = stateOf(container, started);
      expect(state.end, CheckoutEnd.paid);
      expect(state.error, isNull);
    });

    test('a conflict on a cancelled or expired checkout ends it that way', () async {
      final container = await opened();
      when(() => repository.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_STATE'));
      serverHolds(checkoutOf(status: 'CANCELLED'));
      await notifierOf(container, started).pay(FakeContext());
      expect(stateOf(container, started).end, CheckoutEnd.cancelled);

      final second = await opened();
      when(() => repository.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_STATE'));
      serverHolds(checkoutOf(status: 'EXPIRED'));
      await notifierOf(second, started).pay(FakeContext());
      expect(stateOf(second, started).end, CheckoutEnd.timedOut);
    });

    test('a payment on a checkout that is already paid follows it to the confirmation', () async {
      final container = await opened();
      when(() => repository.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_ALREADY_PAID'));
      serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));

      await notifierOf(container, started).pay(FakeContext());

      final state = stateOf(container, started);
      expect(state.end, CheckoutEnd.paid);
      expect(state.error, isNull);
    });

    test('a payment on a closed checkout ends it as closed without asking again', () async {
      final container = await opened();
      when(() => repository.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_CLOSED'));

      await notifierOf(container, started).pay(FakeContext());

      expect(stateOf(container, started).end, CheckoutEnd.closed);
    });

    test('a conflict that cannot be read leaves the refusal on screen', () async {
      final container = await opened();
      when(() => repository.createPayment('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_STATE'));
      when(() => repository.get('c1')).thenAnswer(
          (_) async => throw const ApiError(type: ApiErrorType.network, message: 'offline'));

      await notifierOf(container, started).pay(FakeContext());

      expect((stateOf(container, started).error as ApiError).code, 'ERROR_CHECKOUT_STATE');
    });

    test('a payment the server already knows to be paid is never paid again', () async {
      final container = await opened(paymentId: 'p1');
      when(() => payments.getStatus('p1')).thenAnswer((_) async => paymentStatusOf('PAID'));
      serverHolds(checkoutOf(status: 'PAID', paymentId: 'p1', lines: orderedLines()));

      await notifierOf(container, started).pay(FakeContext());

      verifyNever(() => repository.createPayment(any()));
      expect(flow.started, 0);
      expect(stateOf(container, started).end, CheckoutEnd.paid);
    });

    test('a payment status that cannot be read does not block paying', () async {
      final container = await opened(paymentId: 'p1');
      when(() => payments.getStatus('p1')).thenAnswer(
          (_) async => throw const ApiError(type: ApiErrorType.network, message: 'offline'));
      flow.result = PaymentResult.cancelled;

      await notifierOf(container, started).pay(FakeContext());

      expect(flow.started, 1);
    });

    test('a gateway that cannot open is a refusal on screen', () async {
      final container = await opened();
      flow.error = checkoutRefusal('ERROR_GATEWAY_UNAVAILABLE', status: 503);

      await notifierOf(container, started).pay(FakeContext());

      expect((stateOf(container, started).error as ApiError).code, 'ERROR_GATEWAY_UNAVAILABLE');
    });

    test('a second tap while paying, or before the checkout is read, does nothing', () async {
      final container = containerFor(started);

      await notifierOf(container, started).pay(FakeContext());

      verifyNever(() => repository.createPayment(any()));
    });

    test('a paid checkout whose orders are still being made ends paid after the last look',
        () async {
      final container = await opened();
      when(() => repository.get('c1')).thenAnswer((_) async =>
          checkoutOf(status: 'PAID', lines: [checkoutLineJson('i1'), checkoutLineJson('i2')]));

      await notifierOf(container, started).pay(FakeContext());

      final state = stateOf(container, started);
      expect(state.end, CheckoutEnd.paid);
      expect(state.checkout?.ordersPending, isTrue);
    });

    test('a payment the server never marks paid is shown as being confirmed', () async {
      final container = await opened();
      when(() => repository.get('c1'))
          .thenAnswer((_) async => checkoutOf(status: 'PAYMENT_PENDING', paymentId: 'p1'));

      await notifierOf(container, started).pay(FakeContext());

      final state = stateOf(container, started);
      expect(state.end, isNull);
      expect(state.confirming, isTrue);
    });
  });

  group('reopening a checkout', () {
    test('an open checkout shows its summary', () async {
      serverHolds(checkoutOf());
      final container = containerFor(started);

      expect(stateOf(container, started).loading, isTrue);
      await notifierOf(container, started).load();

      final state = stateOf(container, started);
      expect(state.loading, isFalse);
      expect(state.checkout?.summary.grandTotal, 1060);
      expect(state.end, isNull);
    });

    test('a failed read keeps the error and Retry reads again', () async {
      var calls = 0;
      when(() => repository.get('c1')).thenAnswer((_) async {
        if (++calls == 1) throw const ApiError(type: ApiErrorType.network, message: 'offline');
        return checkoutOf();
      });
      final container = containerFor(started);
      final notifier = notifierOf(container, started);

      await notifier.load();
      expect(stateOf(container, started).error, isA<ApiError>());
      expect(stateOf(container, started).checkout, isNull);

      await notifier.load();
      expect(stateOf(container, started).checkout, isNotNull);
      expect(stateOf(container, started).error, isNull);
    });

    test('a payment the app lost track of is followed to paid before another is offered', () async {
      var reads = 0;
      when(() => repository.get('c1')).thenAnswer((_) async {
        reads++;
        return reads == 1
            ? checkoutOf(status: 'PAYMENT_PENDING', paymentId: 'p1')
            : checkoutOf(status: 'PAID', lines: orderedLines());
      });
      var looks = 0;
      when(() => payments.getStatus('p1')).thenAnswer((_) async {
        looks++;
        return paymentStatusOf(looks < 3 ? 'PAYMENT_PENDING' : 'PAID');
      });
      final container = containerFor(started);

      await notifierOf(container, started).load();

      expect(looks, 3);
      verifyNever(() => repository.createPayment(any()));
      expect(stateOf(container, started).end, CheckoutEnd.paid);
      expect(stateOf(container, started).isBusy, isFalse);
    });

    test('a payment that failed meanwhile shows its reason and offers another try', () async {
      var reads = 0;
      when(() => repository.get('c1')).thenAnswer((_) async {
        reads++;
        return reads == 1
            ? checkoutOf(status: 'PAYMENT_PENDING', paymentId: 'p1')
            : checkoutOf(status: 'PAYMENT_FAILED', paymentId: 'p1');
      });
      when(() => payments.getStatus('p1'))
          .thenAnswer((_) async => paymentStatusOf('PAYMENT_FAILED'));
      final container = containerFor(started);

      await notifierOf(container, started).load();

      final state = stateOf(container, started);
      expect(state.failureCode, Checkout.paymentFailedCode);
      expect(state.end, isNull);
    });

    test('a payment still open after many looks is shown as being confirmed', () async {
      serverHolds(checkoutOf(status: 'PAYMENT_PENDING', paymentId: 'p1'));
      when(() => payments.getStatus('p1'))
          .thenAnswer((_) async => paymentStatusOf('PAYMENT_PENDING'));
      final container = containerFor(started);

      await notifierOf(container, started).load();

      expect(stateOf(container, started).confirming, isTrue);
      verify(() => payments.getStatus('p1')).called(CheckoutNotifier.maxPolls);
    });

    test('payment status reads that fail are skipped, not fatal', () async {
      serverHolds(checkoutOf(status: 'PAYMENT_PENDING', paymentId: 'p1'));
      when(() => payments.getStatus('p1')).thenAnswer(
          (_) async => throw const ApiError(type: ApiErrorType.network, message: 'offline'));
      final container = containerFor(started);

      await notifierOf(container, started).load();

      expect(stateOf(container, started).confirming, isTrue);
    });

    test('a checkout already failed shows the reason from the server', () async {
      serverHolds(checkoutOf(status: 'PAYMENT_FAILED', lastFailure: 'ERROR_INSUFFICIENT_BALANCE'));
      final container = containerFor(started);

      await notifierOf(container, started).load();

      expect(stateOf(container, started).failureCode, Checkout.insufficientBalance);
    });

    test('paid, expired and cancelled checkouts end the screen the right way', () async {
      serverHolds(checkoutOf(status: 'PARTIALLY_FULFILLED', lines: [
        checkoutLineJson('i1', outcome: 'ORDERED', orderId: 'o1', orderNumber: 'VX-1'),
        checkoutLineJson('i2', outcome: 'REFUNDED'),
      ]));
      final paid = containerFor(started);
      await notifierOf(paid, started).load();
      expect(stateOf(paid, started).end, CheckoutEnd.paid);

      serverHolds(checkoutOf(status: 'EXPIRED'));
      final expired = containerFor(started);
      await notifierOf(expired, started).load();
      expect(stateOf(expired, started).end, CheckoutEnd.timedOut);

      serverHolds(checkoutOf(status: 'CANCELLED'));
      final cancelled = containerFor(started);
      await notifierOf(cancelled, started).load();
      expect(stateOf(cancelled, started).end, CheckoutEnd.cancelled);
    });

    test('a paid checkout is read again until its orders exist', () async {
      var reads = 0;
      when(() => repository.get('c1')).thenAnswer((_) async {
        reads++;
        return reads < 3
            ? checkoutOf(status: 'PAID', lines: [checkoutLineJson('i1')])
            : checkoutOf(status: 'PAID', lines: orderedLines());
      });
      final container = containerFor(started);

      await notifierOf(container, started).load();

      expect(reads, 3);
      expect(stateOf(container, started).checkout?.ordersPending, isFalse);
      expect(stateOf(container, started).end, CheckoutEnd.paid);
    });

    test('orders that cannot be read yet are asked for again', () async {
      var reads = 0;
      when(() => repository.get('c1')).thenAnswer((_) async {
        reads++;
        if (reads == 2) throw const ApiError(type: ApiErrorType.network, message: 'offline');
        return reads == 1
            ? checkoutOf(status: 'PAID', lines: [checkoutLineJson('i1')])
            : checkoutOf(status: 'PAID', lines: orderedLines());
      });
      final container = containerFor(started);

      await notifierOf(container, started).load();

      expect(stateOf(container, started).checkout?.ordersPending, isFalse);
    });

    test('loading with no checkout to read does nothing', () async {
      final container = containerFor(review);

      await notifierOf(container, review).load();

      verifyNever(() => repository.get(any()));
    });
  });

  group('the deadline and cancelling', () {
    test('a checkout still open when the countdown ends is timed out', () async {
      serverHolds(checkoutOf());
      final container = containerFor(started);
      final notifier = notifierOf(container, started);
      await notifier.load();

      await notifier.deadlineReached();

      expect(stateOf(container, started).end, CheckoutEnd.timedOut);
    });

    test('the server may say the checkout was paid when the countdown ends', () async {
      serverHolds(checkoutOf());
      final container = containerFor(started);
      final notifier = notifierOf(container, started);
      await notifier.load();
      serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));

      await notifier.deadlineReached();

      expect(stateOf(container, started).end, CheckoutEnd.paid);
    });

    test('a countdown that ends while paying is applied when the payment attempt ends', () async {
      serverHolds(checkoutOf());
      when(() => repository.createPayment('c1')).thenAnswer((_) async => checkoutPaymentRequest);
      final container = containerFor(started);
      final notifier = notifierOf(container, started);
      await notifier.load();
      flow.result = PaymentResult.cancelled;
      final paying = notifier.pay(FakeContext());
      await notifier.deadlineReached();

      await paying;

      expect(stateOf(container, started).end, CheckoutEnd.timedOut);
    });

    test('the countdown does nothing before a checkout exists or after it ended', () async {
      final container = containerFor(review);
      await notifierOf(container, review).deadlineReached();
      verifyNever(() => repository.get(any()));

      serverHolds(checkoutOf(status: 'EXPIRED'));
      final expired = containerFor(started);
      final notifier = notifierOf(expired, started);
      await notifier.load();
      clearInteractions(repository);
      await notifier.deadlineReached();
      verifyNever(() => repository.get(any()));
    });

    test('cancelling gives the checkout up and keeps the cart', () async {
      serverHolds(checkoutOf());
      when(() => repository.cancel('c1')).thenAnswer((_) async {});
      final container = containerFor(started);
      final notifier = notifierOf(container, started);
      await notifier.load();

      await notifier.cancel();

      verify(() => repository.cancel('c1')).called(1);
      expect(stateOf(container, started).end, CheckoutEnd.cancelled);
    });

    test('cancelling a checkout that was paid meanwhile follows the server', () async {
      serverHolds(checkoutOf());
      when(() => repository.cancel('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_STATE'));
      final container = containerFor(started);
      final notifier = notifierOf(container, started);
      await notifier.load();
      serverHolds(checkoutOf(status: 'PAID', lines: orderedLines()));

      await notifier.cancel();

      expect(stateOf(container, started).end, CheckoutEnd.paid);
    });

    test('cancelling a closed checkout ends it as closed', () async {
      serverHolds(checkoutOf());
      when(() => repository.cancel('c1'))
          .thenAnswer((_) async => throw checkoutRefusal('ERROR_CHECKOUT_CLOSED'));
      final container = containerFor(started);
      final notifier = notifierOf(container, started);
      await notifier.load();

      await notifier.cancel();

      expect(stateOf(container, started).end, CheckoutEnd.closed);
    });

    test('cancelling before a checkout is read does nothing', () async {
      final container = containerFor(started);

      await notifierOf(container, started).cancel();

      verifyNever(() => repository.cancel(any()));
    });
  });
}
