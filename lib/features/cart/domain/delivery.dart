/// How the buyer receives a cart line (US-020).
enum DeliveryMode {
  delivery('DELIVERY'),
  selfPickup('SELF_PICKUP');

  final String api;

  const DeliveryMode(this.api);

  static DeliveryMode? fromApi(String? value) {
    for (final mode in values) {
      if (mode.api == value) return mode;
    }
    return null;
  }
}

/// How the buyer pays for a self-pickup line.
enum PaymentOption {
  payNow('PAY_NOW'),
  payAtPickup('PAY_AT_PICKUP');

  final String api;

  const PaymentOption(this.api);

  static PaymentOption? fromApi(String? value) {
    for (final option in values) {
      if (option.api == value) return option;
    }
    return null;
  }
}

/// What the buyer chose for one cart line; every field is null until a choice is saved.
class CartDelivery {
  static const String shippingExceedsPrice = 'SHIPPING_EXCEEDS_PRICE';

  final DeliveryMode? mode;
  final String? addressId;
  final num? shippingCost;
  final DateTime? shippingEta;
  final PaymentOption? paymentOption;

  /// [shippingExceedsPrice] when delivery costs more than the item.
  final String? warning;

  /// The courier the buyer picked from the partner's list (US-122); null for self-pickup and when the
  /// server has no courier list (the stand-in provider).
  final String? courierId;
  final String? courierName;

  const CartDelivery({
    this.mode,
    this.addressId,
    this.shippingCost,
    this.shippingEta,
    this.paymentOption,
    this.warning,
    this.courierId,
    this.courierName,
  });

  static const CartDelivery none = CartDelivery();

  bool get chosen => mode != null;

  factory CartDelivery.fromJson(Object? json) {
    if (json is! Map<String, dynamic>) return none;
    final cost = json['shippingCost'];
    final eta = json['shippingEta'];
    return CartDelivery(
      mode: DeliveryMode.fromApi(json['mode'] as String?),
      addressId: json['addressId'] as String?,
      shippingCost: cost == null ? null : num.parse(cost.toString()),
      shippingEta: eta == null ? null : DateTime.parse(eta as String),
      paymentOption: PaymentOption.fromApi(json['paymentOption'] as String?),
      warning: json['warning'] as String?,
      courierId: json['courierId'] as String?,
      courierName: json['courierName'] as String?,
    );
  }
}

/// One courier the buyer may pick (US-122): its id, name, the cost with the platform's markup, the
/// estimated day of delivery and whether it is the cheapest or the fastest of the list.
class CourierQuote {
  final String? courierId;
  final String name;
  final num cost;
  final DateTime? etaDate;
  final bool cheapest;
  final bool fastest;

  const CourierQuote({
    required this.courierId,
    required this.name,
    required this.cost,
    this.etaDate,
    this.cheapest = false,
    this.fastest = false,
  });

  factory CourierQuote.fromJson(Map<String, dynamic> json) {
    final eta = json['etaDate'];
    return CourierQuote(
      courierId: json['courierId'] as String?,
      name: json['name'] as String? ?? '',
      cost: num.parse(json['cost'].toString()),
      etaDate: eta == null ? null : DateTime.parse(eta as String),
      cheapest: json['cheapest'] as bool? ?? false,
      fastest: json['fastest'] as bool? ?? false,
    );
  }
}

/// The order of the courier list on the delivery screen.
enum CourierSort { price, speed }

/// Home delivery as a line allows it. [cost], [etaDate] and [courierName] are set only when the app
/// asked about an address, with the cheapest courier's values; [couriers] lists every courier the buyer
/// may pick, cheapest first; [reason] is the server's code when [available] is false.
class DeliveryOffer {
  static const String notAvailable = 'ERROR_DELIVERY_NOT_AVAILABLE';
  static const String pinNotServiceable = 'ERROR_PIN_NOT_SERVICEABLE';

  final bool available;
  final String? reason;
  final num? cost;
  final DateTime? etaDate;
  final String? courierName;
  final String? warning;
  final List<CourierQuote> couriers;

  const DeliveryOffer({
    required this.available,
    this.reason,
    this.cost,
    this.etaDate,
    this.courierName,
    this.warning,
    this.couriers = const [],
  });

  bool get exceedsPrice => warning == CartDelivery.shippingExceedsPrice;

  /// The couriers in the order asked for: by price, or by estimated day then price.
  List<CourierQuote> sorted(CourierSort sort) {
    final list = [...couriers];
    list.sort((a, b) {
      if (sort == CourierSort.speed) {
        final byDate = _compareDates(a.etaDate, b.etaDate);
        if (byDate != 0) return byDate;
      }
      return a.cost.compareTo(b.cost);
    });
    return list;
  }

  static int _compareDates(DateTime? a, DateTime? b) {
    if (a == null && b == null) return 0;
    if (a == null) return 1;
    if (b == null) return -1;
    return a.compareTo(b);
  }

  factory DeliveryOffer.fromJson(Map<String, dynamic> json) {
    final cost = json['cost'];
    final eta = json['etaDate'];
    return DeliveryOffer(
      available: json['available'] as bool? ?? false,
      reason: json['reason'] as String?,
      cost: cost == null ? null : num.parse(cost.toString()),
      etaDate: eta == null ? null : DateTime.parse(eta as String),
      courierName: json['courierName'] as String?,
      warning: json['warning'] as String?,
      couriers: [
        for (final courier in json['couriers'] as List<dynamic>? ?? const [])
          CourierQuote.fromJson(courier as Map<String, dynamic>),
      ],
    );
  }
}

/// Where to collect an item: the street line (or area), city, state and pincode; any may be null.
class PickupPlace {
  final String? line1;
  final String? city;
  final String? state;
  final String? pincode;

  const PickupPlace({this.line1, this.city, this.state, this.pincode});

  /// The place on one line, leaving out what is not known.
  String get text => [
        for (final part in [
          line1,
          city,
          [state, pincode].whereType<String>().join(' ')
        ])
          if (part != null && part.trim().isNotEmpty) part.trim(),
      ].join(', ');

  factory PickupPlace.fromJson(Map<String, dynamic> json) => PickupPlace(
        line1: json['line1'] as String?,
        city: json['city'] as String?,
        state: json['state'] as String?,
        pincode: json['pincode'] as String?,
      );
}

/// Whether the buyer may pay the seller directly when collecting (US-022): [available] only when the
/// seller allows it; [reason] is the server's code when not; [warning] is `WARNING_NO_PLATFORM_PROTECTION`.
class PayAtPickupOffer {
  final bool available;
  final String? reason;
  final String? warning;

  const PayAtPickupOffer({required this.available, this.reason, this.warning});

  /// An offer that says nothing: Pay at Pickup is not offered.
  static const PayAtPickupOffer none = PayAtPickupOffer(available: false);

  factory PayAtPickupOffer.fromJson(Object? json) {
    if (json is! Map<String, dynamic>) return none;
    return PayAtPickupOffer(
      available: json['available'] as bool? ?? false,
      reason: json['reason'] as String?,
      warning: json['warning'] as String?,
    );
  }
}

/// Collecting from the seller: the place and who the seller is, and whether Pay at Pickup is allowed.
class SelfPickupOffer {
  final bool available;
  final String? reason;
  final PickupPlace? place;
  final String? sellerName;
  final PayAtPickupOffer payAtPickup;

  const SelfPickupOffer({
    required this.available,
    this.reason,
    this.place,
    this.sellerName,
    this.payAtPickup = PayAtPickupOffer.none,
  });

  factory SelfPickupOffer.fromJson(Map<String, dynamic> json) {
    final place = json['pickupAddress'];
    return SelfPickupOffer(
      available: json['available'] as bool? ?? false,
      reason: json['reason'] as String?,
      place: place is Map<String, dynamic> ? PickupPlace.fromJson(place) : null,
      sellerName: json['sellerDisplayName'] as String?,
      payAtPickup: PayAtPickupOffer.fromJson(json['payAtPickup']),
    );
  }
}

/// What a cart line allows for receiving the item, as the server answered.
class DeliveryOptions {
  final String itemId;
  final DeliveryOffer delivery;
  final SelfPickupOffer selfPickup;

  const DeliveryOptions({required this.itemId, required this.delivery, required this.selfPickup});

  factory DeliveryOptions.fromJson(Map<String, dynamic> json) => DeliveryOptions(
        itemId: json['itemId'] as String,
        delivery: DeliveryOffer.fromJson(json['delivery'] as Map<String, dynamic>),
        selfPickup: SelfPickupOffer.fromJson(json['selfPickup'] as Map<String, dynamic>),
      );
}
