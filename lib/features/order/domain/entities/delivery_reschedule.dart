import 'pickup.dart';

/// Why the courier could not deliver (US-032, Sprint 6 LLD H.2).
enum DeliveryFailureReason {
  buyerUnavailable('BUYER_UNAVAILABLE'),
  addressIssue('ADDRESS_ISSUE'),
  refused('REFUSED'),
  other('OTHER');

  final String wire;

  const DeliveryFailureReason(this.wire);

  /// [other] for a reason this app does not know yet.
  static DeliveryFailureReason fromWire(Object? value) =>
      values.where((reason) => reason.wire == value).firstOrNull ?? other;
}

/// Codes of the reschedule refusals (Sprint 6 LLD 0.4).
abstract final class RescheduleErrors {
  static const String maxAttemptsReached = 'ERROR_MAX_ATTEMPTS_REACHED';
  static const String invalidTime = 'ERROR_INVALID_RESCHEDULE_TIME';
  static const String notAllowed = 'ERROR_ORDER_ACTION_NOT_ALLOWED';
  static const String logisticsUnavailable = 'ERROR_LOGISTICS_UNAVAILABLE';
  static const String notFound = 'ERROR_ORDER_NOT_FOUND';
}

/// The delivery address; only line 2 and the landmark may change.
class RescheduleAddress {
  final String line1;
  final String? line2;
  final String city;
  final String state;
  final String pincode;

  const RescheduleAddress({
    required this.line1,
    this.line2,
    this.city = '',
    this.state = '',
    this.pincode = '',
  });
}

/// What the Reschedule Delivery screen offers after a failed attempt (US-032, LLD H.3).
class DeliveryRescheduleOptions {
  final String orderId;
  final String orderNumber;
  final int attempts;
  final int maxAttempts;

  /// The next attempt is the last one (`WARNING_FINAL_ATTEMPT`).
  final bool finalAttempt;

  /// The buyer may choose until then; afterwards the courier tries again on its own.
  final DateTime? respondBy;
  final DeliveryFailureReason reason;

  /// Tomorrow to 7 days ahead.
  final List<DateTime> dates;
  final List<PickupSlotOption> slots;
  final RescheduleAddress? address;

  /// The buyer's phone, masked.
  final String? maskedPhone;

  const DeliveryRescheduleOptions({
    required this.orderId,
    this.orderNumber = '',
    this.attempts = 0,
    this.maxAttempts = 3,
    this.finalAttempt = false,
    this.respondBy,
    this.reason = DeliveryFailureReason.other,
    this.dates = const [],
    this.slots = const [],
    this.address,
    this.maskedPhone,
  });

  /// The courier could not find the address: the address fields come first (LLD H.6).
  bool get addressFirst => reason == DeliveryFailureReason.addressIssue;
}

/// The buyer's choice. Phone, address line 2 and landmark are null when unchanged.
class DeliveryRescheduleRequest {
  final DateTime date;
  final PickupSlotCode slot;
  final String? phone;
  final String? addressLine2;
  final String? landmark;

  const DeliveryRescheduleRequest({
    required this.date,
    required this.slot,
    this.phone,
    this.addressLine2,
    this.landmark,
  });
}
