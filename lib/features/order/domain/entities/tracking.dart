/// A step of the shipment's timeline (US-029, Sprint 6 LLD G.2). The app shows its own text.
enum TrackingCheckpointCode {
  pickedUp('PICKED_UP'),
  atHub('AT_HUB'),
  inTransit('IN_TRANSIT'),
  delayed('DELAYED'),
  outForDelivery('OUT_FOR_DELIVERY'),
  deliveryFailed('DELIVERY_FAILED'),
  delivered('DELIVERED'),
  returning('RETURNING'),
  lost('LOST');

  final String wire;

  const TrackingCheckpointCode(this.wire);

  /// Null for a code this app does not know yet; such a step is not shown.
  static TrackingCheckpointCode? fromWire(Object? value) =>
      values.where((code) => code.wire == value).firstOrNull;
}

/// What the buyer is told about the order (Sprint 5 LLD H.1).
enum BuyerOrderStatus {
  awaitingPickup('AWAITING_PICKUP'),
  pendingPickupPayment('PENDING_PICKUP_PAYMENT'),
  pickedUp('PICKED_UP'),
  inTransit('IN_TRANSIT'),
  outForDelivery('OUT_FOR_DELIVERY'),
  delivered('DELIVERED'),
  completed('COMPLETED'),
  cancelled('CANCELLED'),
  returned('RETURN'),
  dispute('DISPUTE');

  final String wire;

  const BuyerOrderStatus(this.wire);

  static BuyerOrderStatus? fromWire(Object? value) =>
      values.where((status) => status.wire == value).firstOrNull;
}

/// Where the delivery estimate came from: the courier, or the date quoted at checkout.
enum EtaSource { partner, quote }

/// Codes of the tracking flags (Sprint 6 LLD 0.4).
abstract final class TrackingCodes {
  static const String trackingDelayed = 'WARNING_TRACKING_DELAYED';
  static const String shipmentException = 'ERROR_SHIPMENT_EXCEPTION';
  static const String itemLost = 'ERROR_ITEM_LOST';
  static const String contactSupport = 'CONTACT_SUPPORT';

  /// The buyer may check and confirm the delivered item (US-030).
  static const String confirmReceipt = 'CONFIRM_RECEIPT';

  /// The buyer may choose a new date for the failed delivery (US-032).
  static const String rescheduleDelivery = 'RESCHEDULE_DELIVERY';
}

class TrackingCheckpoint {
  final TrackingCheckpointCode code;
  final DateTime at;

  /// Where the courier scanned the item, when it said.
  final String? location;

  const TrackingCheckpoint({required this.code, required this.at, this.location});
}

/// The shipment as the buyer and the seller follow it.
class OrderTracking {
  final String orderId;
  final String orderNumber;
  final BuyerOrderStatus? buyerStatus;
  final String shipmentState;
  final String? courierName;
  final String? awb;
  final String? trackingUrl;
  final DateTime? eta;
  final EtaSource? etaSource;
  final int attempts;
  final int maxAttempts;

  /// Oldest first; empty before the courier collects the item.
  final List<TrackingCheckpoint> checkpoints;

  /// No courier scan for a day while the item is on its way.
  final bool stale;

  /// `ERROR_SHIPMENT_EXCEPTION` or `ERROR_ITEM_LOST`, else null.
  final String? exception;
  final List<String> actions;

  const OrderTracking({
    required this.orderId,
    this.orderNumber = '',
    this.buyerStatus,
    this.shipmentState = '',
    this.courierName,
    this.awb,
    this.trackingUrl,
    this.eta,
    this.etaSource,
    this.attempts = 0,
    this.maxAttempts = 0,
    this.checkpoints = const [],
    this.stale = false,
    this.exception,
    this.actions = const [],
  });

  bool get canContactSupport => actions.contains(TrackingCodes.contactSupport);

  /// Only the buyer, after delivery and before confirmation, gets Confirm Delivery (US-030).
  bool get canConfirmReceipt => actions.contains(TrackingCodes.confirmReceipt);

  /// Only the buyer, while a failed delivery can still be rescheduled, gets Reschedule (US-032).
  bool get canRescheduleDelivery => actions.contains(TrackingCodes.rescheduleDelivery);

  /// A delivery attempt failed, so the attempt count is shown.
  bool get showAttempts => attempts > 0;
}
