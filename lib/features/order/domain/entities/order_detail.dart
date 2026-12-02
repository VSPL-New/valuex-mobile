import 'tracking.dart';

/// Who is looking at the order (US-023).
enum OrderViewer { buyer, seller }

/// The Make progress steps; self-pickup has its own four (plan G3).
enum OrderStep {
  ordered('ORDERED'),
  shipped('SHIPPED'),
  inTransit('IN_TRANSIT'),
  delivered('DELIVERED'),
  readyForPickup('READY_FOR_PICKUP'),
  collected('COLLECTED'),
  completed('COMPLETED');

  final String wire;

  const OrderStep(this.wire);

  static OrderStep? fromWire(Object? value) =>
      values.where((step) => step.wire == value).firstOrNull;
}

/// Where a progress step stands.
enum OrderStepState { done, current, todo }

class OrderProgressStep {
  final OrderStep step;
  final OrderStepState state;

  /// When the step was reached; null while to do.
  final DateTime? at;

  /// Where the courier scanned the item, if known.
  final String? location;

  const OrderProgressStep({required this.step, required this.state, this.at, this.location});
}

class OrderTimelineEntry {
  final BuyerOrderStatus status;
  final DateTime at;

  const OrderTimelineEntry({required this.status, required this.at});
}

class OrderItemSummary {
  final String listingId;
  final String title;
  final String? imageUrl;
  final double price;

  /// The listing's condition code (for example `LIKE_NEW`), or null (plan G7).
  final String? condition;

  const OrderItemSummary({
    required this.listingId,
    required this.title,
    this.imageUrl,
    required this.price,
    this.condition,
  });
}

class OrderParty {
  final String id;
  final String? displayName;

  /// Aadhaar verified (plan G5).
  final bool verified;

  const OrderParty({required this.id, this.displayName, this.verified = false});
}

class OrderShipment {
  final String? courierName;
  final String? awb;
  final String? trackingUrl;

  const OrderShipment({this.courierName, this.awb, this.trackingUrl});
}

class OrderAddress {
  final String? name;

  /// Masked by the server.
  final String? phone;
  final List<String> lines;

  const OrderAddress({this.name, this.phone, this.lines = const []});
}

class OrderPayment {
  final double itemPrice;
  final double shipping;
  final double fees;
  final double total;

  /// Null for Pay at Pickup (plan G9).
  final DateTime? paidAt;

  const OrderPayment({
    required this.itemPrice,
    required this.shipping,
    required this.fees,
    required this.total,
    this.paidAt,
  });
}

class OrderPhoto {
  final String url;

  const OrderPhoto(this.url);
}

/// Codes of the order details actions (Sprint 5 LLD H.1).
abstract final class OrderActions {
  static const String track = 'TRACK';
  static const String contactSeller = 'CONTACT_SELLER';
  static const String rateSeller = 'RATE_SELLER';
}

/// One order as its buyer or seller sees it (US-023, `GET /orders/{id}`).
class OrderDetail {
  final String orderId;
  final String orderNumber;
  final DateTime? createdAt;
  final OrderViewer viewer;
  final BuyerOrderStatus? buyerStatus;
  final bool selfPickup;
  final bool escrowProtected;
  final OrderItemSummary? item;
  final OrderParty? counterparty;
  final List<OrderProgressStep> progress;
  final DateTime? eta;
  final List<OrderTimelineEntry> timeline;
  final OrderShipment? shipment;
  final OrderAddress? address;
  final OrderPayment? payment;
  final List<OrderPhoto> sellerProofs;
  final List<OrderPhoto> buyerProofs;
  final bool stale;
  final String? exception;
  final List<String> actions;

  const OrderDetail({
    required this.orderId,
    this.orderNumber = '',
    this.createdAt,
    this.viewer = OrderViewer.buyer,
    this.buyerStatus,
    this.selfPickup = false,
    this.escrowProtected = true,
    this.item,
    this.counterparty,
    this.progress = const [],
    this.eta,
    this.timeline = const [],
    this.shipment,
    this.address,
    this.payment,
    this.sellerProofs = const [],
    this.buyerProofs = const [],
    this.stale = false,
    this.exception,
    this.actions = const [],
  });

  bool get isBuyer => viewer == OrderViewer.buyer;
  bool get canTrack => actions.contains(OrderActions.track);
  bool get canConfirmReceipt => actions.contains(TrackingCodes.confirmReceipt);
  bool get canRateSeller => actions.contains(OrderActions.rateSeller);
  bool get canContactSeller => actions.contains(OrderActions.contactSeller);
  bool get canContactSupport => actions.contains(TrackingCodes.contactSupport);
}

/// Whose orders a list shows: the buyer's purchases or the orders on the seller's items (US-070).
enum OrderListRole { buyer, seller }

/// The status chips of the order history (US-070); [all] sends no filter.
enum OrderHistoryFilter {
  all,
  active,
  completed,
  cancelled,
  returned;

  /// The API's `filter` value, or null for every order.
  String? get wire => this == all ? null : name.toUpperCase();
}

/// One card of My Orders (US-023 plan G1). [counterpartyName] is the seller for the buyer's list and
/// the buyer for the seller's (US-070).
class OrderSummary {
  final String orderId;
  final String orderNumber;
  final DateTime? createdAt;
  final String? imageUrl;
  final String? title;
  final String? counterpartyName;
  final BuyerOrderStatus? buyerStatus;
  final double total;
  final List<String> actions;

  const OrderSummary({
    required this.orderId,
    this.orderNumber = '',
    this.createdAt,
    this.imageUrl,
    this.title,
    this.counterpartyName,
    this.buyerStatus,
    this.total = 0,
    this.actions = const [],
  });

  bool get canTrack => actions.contains(OrderActions.track);
  bool get canConfirmReceipt => actions.contains(TrackingCodes.confirmReceipt);
  bool get canRateSeller => actions.contains(OrderActions.rateSeller);
}

/// A page of My Orders.
class OrderSummaryPage {
  final List<OrderSummary> orders;
  final int page;
  final bool hasMore;

  const OrderSummaryPage({required this.orders, required this.page, required this.hasMore});
}
