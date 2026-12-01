import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';
import '../../../../core/network/api_error.dart';
import '../../../payment/data/payment_repository.dart';
import '../../../payment/domain/payment_status.dart';
import '../../../payment/presentation/payment_flow.dart';
import '../../data/checkout_repository.dart';
import '../../domain/checkout.dart';

/// Which checkout a screen works on: one already started ([checkoutId]), or the cart lines the buyer
/// chose to start one from ([itemIds]).
class CheckoutArgs {
  final String? checkoutId;
  final List<String> itemIds;

  const CheckoutArgs.started(String this.checkoutId) : itemIds = const [];
  const CheckoutArgs.review(this.itemIds) : checkoutId = null;

  @override
  bool operator ==(Object other) =>
      other is CheckoutArgs &&
      other.checkoutId == checkoutId &&
      other.itemIds.length == itemIds.length &&
      Iterable<int>.generate(itemIds.length).every((i) => itemIds[i] == other.itemIds[i]);

  @override
  int get hashCode => Object.hash(checkoutId, Object.hashAll(itemIds));
}

/// What the notifier is doing now; the screen disables its buttons while it is not [none].
enum CheckoutBusy { none, starting, paying, confirming, cancelling }

/// How the checkout ended for this screen.
enum CheckoutEnd {
  /// Paid: the orders are made (or being made).
  paid,

  /// The 15 minutes passed or the server says it expired. The cart is still saved.
  timedOut,

  /// The buyer gave the checkout up. The cart is still saved.
  cancelled,

  /// The server refused the call because the checkout is closed (`ERROR_CHECKOUT_CLOSED`). The cart is
  /// still saved.
  closed,
}

class CheckoutState {
  final Checkout? checkout;

  /// Reading a started checkout.
  final bool loading;
  final CheckoutBusy busy;

  /// The last refusal or failure of an action, for the screen to say in words.
  final Object? error;

  /// Why the last payment failed (`ERROR_PAYMENT_FAILED` or `ERROR_INSUFFICIENT_BALANCE`); the buyer may
  /// try again until the deadline.
  final String? failureCode;

  /// Another checkout of this buyer is open; the buyer may resume or cancel it.
  final String? inProgressId;

  /// The payment was sent but the server has not settled it yet.
  final bool confirming;
  final CheckoutEnd? end;

  const CheckoutState({
    this.checkout,
    this.loading = false,
    this.busy = CheckoutBusy.none,
    this.error,
    this.failureCode,
    this.inProgressId,
    this.confirming = false,
    this.end,
  });

  bool get isBusy => busy != CheckoutBusy.none;

  CheckoutState copyWith({
    Checkout? checkout,
    bool? loading,
    CheckoutBusy? busy,
    Object? error,
    String? failureCode,
    String? inProgressId,
    bool? confirming,
    CheckoutEnd? end,
    bool clearError = false,
  }) {
    return CheckoutState(
      checkout: checkout ?? this.checkout,
      loading: loading ?? this.loading,
      busy: busy ?? this.busy,
      error: clearError ? null : (error ?? this.error),
      failureCode: clearError ? null : (failureCode ?? this.failureCode),
      inProgressId: clearError ? null : (inProgressId ?? this.inProgressId),
      confirming: confirming ?? this.confirming,
      end: end ?? this.end,
    );
  }
}

/// How often the notifier asks the server while it waits for a payment or the orders, and how many times.
final checkoutPollIntervalProvider = Provider<Duration>((ref) => const Duration(seconds: 2));

/// Review, start, pay and settle one checkout (US-021, Sprint 5 LLD E.7). The server decides every
/// amount, status and deadline; this class only asks, shows and reports the gateway's result. A payment is
/// never offered again before the server has said what became of the one it knows (the buyer may have
/// closed the app mid-payment), so a paid payment is never paid twice.
class CheckoutNotifier extends Notifier<CheckoutState> {
  static const int maxPolls = 15;

  final CheckoutArgs args;

  CheckoutNotifier(this.args);

  /// One id per attempt: a repeated tap on Continue reaches the server as the same request.
  String? _clientRequestId;
  bool _deadlineHit = false;

  CheckoutRepository get _repository => ref.read(checkoutRepositoryProvider);
  PaymentRepository get _payments => ref.read(paymentRepositoryProvider);

  @override
  CheckoutState build() => CheckoutState(loading: args.checkoutId != null);

  /// Reads the started checkout and works out what to show: the summary to pay, the confirmation, or the
  /// end of the checkout. A payment still open on the server is followed before the buyer can pay again.
  Future<void> load() async {
    final id = state.checkout?.checkoutId ?? args.checkoutId;
    if (id == null || state.isBusy) return;
    state = state.copyWith(loading: true, clearError: true, confirming: false);
    try {
      final checkout = await _repository.get(id);
      if (!ref.mounted) return;
      await _apply(checkout);
    } on ApiError catch (error) {
      if (ref.mounted) state = state.copyWith(loading: false, error: error);
    } finally {
      _release();
    }
  }

  /// Starts the checkout from the chosen cart lines. [termsAccepted] must be true.
  Future<void> start({required bool termsAccepted}) async {
    if (state.isBusy || !termsAccepted || state.checkout != null) return;
    state = state.copyWith(busy: CheckoutBusy.starting, clearError: true);
    try {
      final checkout = await _repository.start(
        itemIds: args.itemIds,
        termsAccepted: termsAccepted,
        clientRequestId: _clientRequestId ??= const Uuid().v4(),
      );
      _clientRequestId = null;
      if (!ref.mounted) return;
      await _apply(checkout);
    } on ApiError catch (error) {
      if (!ref.mounted) return;
      state = state.copyWith(
        error: error,
        inProgressId:
            error.code == 'ERROR_CHECKOUT_IN_PROGRESS' ? error.details['checkoutId'] : null,
      );
    } finally {
      _release();
    }
  }

  /// Gives up the checkout that is already open and starts the one the buyer chose.
  Future<void> cancelInProgress({required bool termsAccepted}) async {
    final other = state.inProgressId;
    if (state.isBusy || other == null) return;
    state = state.copyWith(busy: CheckoutBusy.cancelling, clearError: true);
    try {
      await _repository.cancel(other);
    } on ApiError catch (error) {
      if (ref.mounted) state = state.copyWith(busy: CheckoutBusy.none, error: error);
      return;
    }
    if (!ref.mounted) return;
    state = state.copyWith(busy: CheckoutBusy.none);
    await start(termsAccepted: termsAccepted);
  }

  /// Gives this checkout up; the lines stay in the cart.
  Future<void> cancel() async {
    final checkout = state.checkout;
    if (state.isBusy || checkout == null) return;
    state = state.copyWith(busy: CheckoutBusy.cancelling, clearError: true);
    try {
      await _repository.cancel(checkout.checkoutId);
      if (ref.mounted) state = state.copyWith(end: CheckoutEnd.cancelled);
    } on ApiError catch (error) {
      await _refuse(error);
    } finally {
      _release();
    }
  }

  /// Pays: asks the server for the gateway order, opens the checkout, reports its result and follows the
  /// server until the payment is settled. [context] hosts the gateway's checkout.
  Future<void> pay(BuildContext context) async {
    final checkout = state.checkout;
    if (state.isBusy || checkout == null || !checkout.status.isOpen) return;
    state = state.copyWith(busy: CheckoutBusy.paying, clearError: true, confirming: false);
    try {
      if (await _alreadyPaid(checkout)) {
        await _finishPaid();
        return;
      }
      final request = await _repository.createPayment(checkout.checkoutId);
      if (!ref.mounted || !context.mounted) return;
      final result = await ref.read(paymentFlowProvider).start(context, request);
      if (!ref.mounted) return;
      switch (result) {
        case PaymentResult.confirmed:
          await _finishPaid();
        case PaymentResult.failed:
          await _afterFailure();
        case PaymentResult.pending:
          state = state.copyWith(confirming: true);
        case PaymentResult.cancelled:
          break;
      }
    } on ApiError catch (error) {
      await _refuse(error);
    } finally {
      _release();
    }
  }

  /// Confirms a checkout whose lines are all Pay at Pickup (US-022). Nothing is paid, so there is no
  /// gateway: the server commits the checkout and makes the orders, and this follows it until they exist.
  Future<void> confirm() async {
    final checkout = state.checkout;
    final canConfirm = checkout != null && checkout.status.isOpen && checkout.isPickupOnly;
    if (state.isBusy || checkout == null || !canConfirm) return;
    state = state.copyWith(busy: CheckoutBusy.confirming, clearError: true, confirming: false);
    try {
      final confirmed = await _repository.confirm(checkout.checkoutId);
      if (!ref.mounted) return;
      state = state.copyWith(checkout: confirmed);
      await _finishPaid();
    } on ApiError catch (error) {
      await _refuse(error);
    } finally {
      _release();
    }
  }

  /// The countdown reached zero. The server has the last word, so read the checkout; one that is still
  /// open is shown as timed out because the server will not take a payment after the deadline.
  Future<void> deadlineReached() async {
    if (state.checkout == null || state.end != null) return;
    if (state.isBusy) {
      _deadlineHit = true;
      return;
    }
    await load();
    if (ref.mounted && state.end == null && state.checkout?.status.isOpen == true) {
      state = state.copyWith(end: CheckoutEnd.timedOut);
    }
  }

  /// A payment the server already knows to be paid must not be paid again.
  Future<bool> _alreadyPaid(Checkout checkout) async {
    final paymentId = checkout.paymentId;
    if (paymentId == null) return false;
    try {
      return (await _payments.getStatus(paymentId)).isPaid;
    } on ApiError {
      return false;
    }
  }

  Future<void> _apply(Checkout checkout) async {
    state = state.copyWith(checkout: checkout, loading: false);
    switch (checkout.status) {
      case CheckoutStatus.paid || CheckoutStatus.partiallyFulfilled:
        await _awaitOrders(checkout);
      case CheckoutStatus.expired:
        state = state.copyWith(end: CheckoutEnd.timedOut);
      case CheckoutStatus.cancelled:
        state = state.copyWith(end: CheckoutEnd.cancelled);
      case CheckoutStatus.paymentPending when checkout.paymentId != null:
        await _followPayment(checkout.paymentId!);
      case CheckoutStatus.paymentFailed:
        state =
            state.copyWith(failureCode: checkout.lastFailureReason ?? Checkout.paymentFailedCode);
      case CheckoutStatus.started || CheckoutStatus.paymentPending || CheckoutStatus.unknown:
        break;
    }
  }

  /// A payment was sent earlier and the app does not know how it ended: ask until the server settles it.
  Future<void> _followPayment(String paymentId) async {
    final wasBusy = state.isBusy;
    if (!wasBusy) state = state.copyWith(busy: CheckoutBusy.confirming);
    for (var look = 0; look < maxPolls; look++) {
      PaymentStatus? status;
      try {
        status = await _payments.getStatus(paymentId);
      } on ApiError {
        status = null;
      }
      if (!ref.mounted) return;
      if (status != null && status.isPaid) {
        await _finishPaid();
        return;
      }
      if (status != null && status.isFailed) {
        await _afterFailure();
        return;
      }
      await Future<void>.delayed(ref.read(checkoutPollIntervalProvider));
      if (!ref.mounted) return;
    }
    state = state.copyWith(confirming: true);
  }

  /// The payment is paid: wait for the server to settle the checkout and make the orders.
  Future<void> _finishPaid() async {
    state = state.copyWith(busy: CheckoutBusy.confirming);
    final id = state.checkout!.checkoutId;
    for (var look = 0; look < maxPolls; look++) {
      try {
        final checkout = await _repository.get(id);
        if (!ref.mounted) return;
        state = state.copyWith(checkout: checkout);
        if (checkout.status.isPaid && !checkout.ordersPending) {
          state = state.copyWith(end: CheckoutEnd.paid);
          return;
        }
      } on ApiError {
        if (!ref.mounted) return;
      }
      await Future<void>.delayed(ref.read(checkoutPollIntervalProvider));
      if (!ref.mounted) return;
    }
    // Paid but still being settled: the confirmation screen keeps asking.
    state = state.copyWith(
      end: state.checkout?.status.isPaid == true ? CheckoutEnd.paid : null,
      confirming: state.checkout?.status.isPaid != true,
    );
  }

  /// Orders of a paid checkout that are still being made: ask a few times, then show what there is.
  Future<void> _awaitOrders(Checkout checkout) async {
    var current = checkout;
    for (var look = 0; look < maxPolls && current.ordersPending; look++) {
      await Future<void>.delayed(ref.read(checkoutPollIntervalProvider));
      if (!ref.mounted) return;
      try {
        current = await _repository.get(checkout.checkoutId);
      } on ApiError {
        continue;
      }
      if (!ref.mounted) return;
      state = state.copyWith(checkout: current);
    }
    state = state.copyWith(end: CheckoutEnd.paid);
  }

  /// The payment failed: read why, so the buyer sees the right text, and stay on the checkout.
  Future<void> _afterFailure() async {
    final id = state.checkout!.checkoutId;
    try {
      final checkout = await _repository.get(id);
      if (!ref.mounted) return;
      state = state.copyWith(
        checkout: checkout,
        failureCode: checkout.lastFailureReason ?? Checkout.paymentFailedCode,
      );
      if (checkout.status == CheckoutStatus.expired) {
        state = state.copyWith(end: CheckoutEnd.timedOut);
      }
    } on ApiError {
      if (ref.mounted) state = state.copyWith(failureCode: Checkout.paymentFailedCode);
    }
  }

  /// A refused call. The deadline passing ends the checkout; a conflict means the checkout moved on, so
  /// read it to see where it stands.
  Future<void> _refuse(ApiError error) async {
    if (!ref.mounted) return;
    if (error.code == 'ERROR_PAYMENT_TIMEOUT') {
      state = state.copyWith(error: error, end: CheckoutEnd.timedOut);
      return;
    }
    if (error.code == 'ERROR_CHECKOUT_CLOSED') {
      state = state.copyWith(error: error, end: CheckoutEnd.closed);
      return;
    }
    state = state.copyWith(error: error);
    final id = state.checkout?.checkoutId;
    if (error.statusCode == 409 && error.code != 'ERROR_GATEWAY_UNAVAILABLE' && id != null) {
      try {
        final checkout = await _repository.get(id);
        if (!ref.mounted) return;
        state = state.copyWith(checkout: checkout);
        if (checkout.status.isPaid) state = state.copyWith(end: CheckoutEnd.paid, clearError: true);
        if (checkout.status == CheckoutStatus.expired) {
          state = state.copyWith(end: CheckoutEnd.timedOut);
        }
        if (checkout.status == CheckoutStatus.cancelled) {
          state = state.copyWith(end: CheckoutEnd.cancelled);
        }
      } on ApiError {
        // The refusal stays on screen.
      }
    }
  }

  void _release() {
    if (!ref.mounted) return;
    state = state.copyWith(busy: CheckoutBusy.none);
    if (_deadlineHit && state.end == null && state.checkout?.status.isOpen == true) {
      state = state.copyWith(end: CheckoutEnd.timedOut);
    }
  }
}

final checkoutProvider =
    NotifierProvider.autoDispose.family<CheckoutNotifier, CheckoutState, CheckoutArgs>(
  CheckoutNotifier.new,
);
