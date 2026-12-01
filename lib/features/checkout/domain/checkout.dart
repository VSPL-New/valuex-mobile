import '../../cart/domain/delivery.dart';

/// Where a checkout stands, decided by the server (US-021). A checkout is open until it is paid,
/// expired or cancelled; a failed payment leaves it open so the buyer can pay again before the deadline.
enum CheckoutStatus {
  started,
  paymentPending,
  paymentFailed,
  paid,
  partiallyFulfilled,
  expired,
  cancelled,
  unknown;

  static CheckoutStatus fromApi(String? value) => switch (value) {
        'CHECKOUT_STARTED' => started,
        'PAYMENT_PENDING' => paymentPending,
        'PAYMENT_FAILED' => paymentFailed,
        'PAID' => paid,
        'PARTIALLY_FULFILLED' => partiallyFulfilled,
        'EXPIRED' => expired,
        'CANCELLED' => cancelled,
        _ => unknown,
      };

  /// The buyer can still pay.
  bool get isOpen => this == started || this == paymentPending || this == paymentFailed;

  /// The money was taken and the orders are made (or being made).
  bool get isPaid => this == paid || this == partiallyFulfilled;
}

/// What became of one line after payment. [dropped] is a Pay at Pickup item that could not be ordered:
/// nothing was paid and it is still in the cart.
enum CheckoutLineOutcome {
  pending,
  ordered,
  refunded,
  dropped,
  failed;

  static CheckoutLineOutcome fromApi(String? value) => switch (value) {
        'ORDERED' => ordered,
        'REFUNDED' => refunded,
        'DROPPED' => dropped,
        'FAILED' => failed,
        _ => pending,
      };
}

/// One item of a checkout as the server priced it. [itemId] is the cart line the buyer chose.
class CheckoutLine {
  final String itemId;
  final String listingId;
  final String title;
  final String? imageUrl;
  final String sellerName;
  final num price;
  final num shippingCost;
  final DeliveryMode? deliveryMode;
  final bool payNow;
  final CheckoutLineOutcome outcome;
  final String? orderId;
  final String? orderNumber;

  const CheckoutLine({
    required this.itemId,
    required this.listingId,
    required this.title,
    required this.imageUrl,
    required this.sellerName,
    required this.price,
    required this.shippingCost,
    required this.deliveryMode,
    required this.payNow,
    required this.outcome,
    required this.orderId,
    required this.orderNumber,
  });

  /// What this item costs the buyer: the item and its shipping.
  num get amount => price + shippingCost;

  factory CheckoutLine.fromJson(Map<String, dynamic> json) => CheckoutLine(
        itemId: json['itemId'] as String,
        listingId: json['listingId'] as String? ?? '',
        title: json['title'] as String? ?? '',
        imageUrl: json['imageUrl'] as String?,
        sellerName: json['sellerName'] as String? ?? '',
        price: _money(json['price']),
        shippingCost: _money(json['shippingCost']),
        deliveryMode: DeliveryMode.fromApi(json['deliveryMode'] as String?),
        payNow: json['payNow'] as bool? ?? true,
        outcome: CheckoutLineOutcome.fromApi(json['outcome'] as String?),
        orderId: json['orderId'] as String?,
        orderNumber: json['orderNumber'] as String?,
      );
}

/// The totals the buyer pays. [buyerFee] is zero until a platform fee is charged to buyers; the app
/// shows its row only when it is above zero. The app never sends an amount: the server pays [grandTotal].
class CheckoutSummary {
  final List<CheckoutLine> lines;
  final num itemsTotal;
  final num shippingTotal;
  final num buyerFee;
  final num payNowTotal;
  final num payAtPickupTotal;
  final num grandTotal;

  const CheckoutSummary({
    required this.lines,
    required this.itemsTotal,
    required this.shippingTotal,
    required this.buyerFee,
    required this.payNowTotal,
    required this.payAtPickupTotal,
    required this.grandTotal,
  });

  factory CheckoutSummary.fromJson(Map<String, dynamic> json) => CheckoutSummary(
        lines: [
          for (final line in json['lines'] as List<dynamic>? ?? const [])
            CheckoutLine.fromJson(line as Map<String, dynamic>),
        ],
        itemsTotal: _money(json['itemsTotal']),
        shippingTotal: _money(json['shippingTotal']),
        buyerFee: _money(json['buyerFee']),
        payNowTotal: _money(json['payNowTotal']),
        payAtPickupTotal: _money(json['payAtPickupTotal']),
        grandTotal: _money(json['grandTotal']),
      );
}

/// A checkout as the server answered. [serverTime] is the server's clock at that moment, so the
/// countdown to [deadlineAt] does not depend on the phone's clock.
class Checkout {
  static const String insufficientBalance = 'ERROR_INSUFFICIENT_BALANCE';
  static const String paymentFailedCode = 'ERROR_PAYMENT_FAILED';

  final String checkoutId;
  final CheckoutStatus status;
  final DateTime deadlineAt;
  final DateTime serverTime;
  final int attemptsUsed;

  /// The payment of the latest attempt; null before the first payment.
  final String? paymentId;

  /// Why the latest payment failed: [paymentFailedCode] or [insufficientBalance]; null when none failed.
  final String? lastFailureReason;
  final CheckoutSummary summary;

  const Checkout({
    required this.checkoutId,
    required this.status,
    required this.deadlineAt,
    required this.serverTime,
    required this.attemptsUsed,
    required this.paymentId,
    required this.lastFailureReason,
    required this.summary,
  });

  List<CheckoutLine> get orderedLines => [
        for (final line in summary.lines)
          if (line.outcome == CheckoutLineOutcome.ordered) line,
      ];

  /// Items the buyer paid for but that could not be completed; their money went back.
  List<CheckoutLine> get refundedLines => [
        for (final line in summary.lines)
          if (line.outcome == CheckoutLineOutcome.refunded) line,
      ];

  /// Pay at Pickup items that could not be ordered; nothing was paid and they are still in the cart.
  List<CheckoutLine> get droppedLines => [
        for (final line in summary.lines)
          if (line.outcome == CheckoutLineOutcome.dropped) line,
      ];

  /// Every line is Pay at Pickup: nothing is paid online, so the buyer confirms instead of paying.
  bool get isPickupOnly => summary.lines.isNotEmpty && summary.lines.every((line) => !line.payNow);

  /// At least one line is paid to the seller at pickup, not through escrow.
  bool get hasPayAtPickup => summary.lines.any((line) => !line.payNow);

  /// Paid, but the server is still making the orders of some lines.
  bool get ordersPending =>
      status.isPaid && summary.lines.any((line) => line.outcome == CheckoutLineOutcome.pending);

  factory Checkout.fromJson(Map<String, dynamic> json) => Checkout(
        checkoutId: json['checkoutId'] as String,
        status: CheckoutStatus.fromApi(json['status'] as String?),
        deadlineAt: DateTime.parse(json['deadlineAt'] as String),
        serverTime: DateTime.parse(json['serverTime'] as String),
        attemptsUsed: (json['attemptsUsed'] as num?)?.toInt() ?? 0,
        paymentId: json['paymentId'] as String?,
        lastFailureReason: json['lastFailureReason'] as String?,
        summary: CheckoutSummary.fromJson(json['summary'] as Map<String, dynamic>),
      );
}

num _money(Object? value) => value == null ? 0 : num.parse(value.toString());
