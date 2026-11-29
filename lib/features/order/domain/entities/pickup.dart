import 'incoming_order.dart';

/// The three pickup slots (US-027, LLD E.2 and plan G3), in India time.
enum PickupSlotCode {
  morning('MORNING'),
  afternoon('AFTERNOON'),
  evening('EVENING');

  final String wire;

  const PickupSlotCode(this.wire);

  static PickupSlotCode? fromWire(Object? value) =>
      values.where((slot) => slot.wire == value).firstOrNull;
}

/// A slot with its start and end, as "HH:mm".
class PickupSlotOption {
  final PickupSlotCode code;
  final String from;
  final String to;

  const PickupSlotOption({required this.code, required this.from, required this.to});
}

/// A date the seller may choose, with the slots still open on it (today's close as the day goes
/// on).
class PickupDateOption {
  final DateTime date;
  final List<PickupSlotCode> openSlots;

  const PickupDateOption({required this.date, required this.openSlots});
}

/// One of the seller's saved addresses on Schedule Pickup.
class PickupAddressOption {
  final String id;
  final String? label;
  final String line1;
  final String? line2;
  final String city;
  final String state;
  final String pincode;
  final bool isDefault;

  /// False when a courier could not use it (no street, city, state or valid pincode).
  final bool complete;
  final bool preselected;

  /// True until the seller agrees to share this address with the courier (LLD E.2, G6).
  final bool consentRequired;

  const PickupAddressOption({
    required this.id,
    this.label,
    required this.line1,
    this.line2,
    required this.city,
    required this.state,
    required this.pincode,
    this.isDefault = false,
    this.complete = true,
    this.preselected = false,
    this.consentRequired = true,
  });

  PickupAddress get address =>
      PickupAddress(line1: line1, line2: line2, city: city, state: state, pincode: pincode);
}

/// Whether Schedule Pickup books the first pickup or asks for a new date on a booked one.
enum PickupMode { schedule, reschedule }

/// The pickup as the seller sees it on View Schedule (LLD E.3).
class PickupSchedule {
  /// The shipment state, for example `SHIPPING_PARTNER_SELECTION` while the courier is booked.
  final String state;
  final DateTime? date;
  final PickupSlotOption? slot;
  final PickupAddress? address;
  final String? courierName;
  final String? awb;
  final String? pickupToken;
  final String? labelUrl;
  final int reschedulesLeft;

  /// Why the last booking or reschedule failed.
  final String? bookingError;

  /// A rescheduled date the courier has not accepted yet.
  final DateTime? requestedDate;
  final PickupSlotOption? requestedSlot;

  const PickupSchedule({
    required this.state,
    this.date,
    this.slot,
    this.address,
    this.courierName,
    this.awb,
    this.pickupToken,
    this.labelUrl,
    this.reschedulesLeft = 0,
    this.bookingError,
    this.requestedDate,
    this.requestedSlot,
  });

  /// The courier is still being booked, or a new date is waiting for the courier.
  bool get isArranging => state == 'SHIPPING_PARTNER_SELECTION' || state == 'PICKUP_RESCHEDULED';

  /// The courier accepted the pickup.
  bool get isBooked =>
      state == 'PICKUP_SCHEDULED' || state == 'PICKUP_ASSIGNED' || state == 'PICKUP_FAILED';

  /// The booking failed and the seller must schedule again.
  bool get bookingFailed => state == 'SHIPPING_REQUIRED' && bookingError != null;
}

/// What Schedule Pickup offers (LLD E.3).
class PickupOptions {
  final IncomingOrder order;
  final PickupMode mode;
  final List<PickupDateOption> dates;
  final List<PickupSlotOption> slots;

  /// The seller's addresses; empty when rescheduling (the booked address stays).
  final List<PickupAddressOption> addresses;

  /// The courier the buyer chose (plan G5).
  final String? courierName;

  /// The pickup should be scheduled by then.
  final DateTime? scheduleBy;
  final int reschedulesLeft;

  /// The booked pickup, when rescheduling.
  final PickupSchedule? current;

  const PickupOptions({
    required this.order,
    this.mode = PickupMode.schedule,
    this.dates = const [],
    this.slots = const [],
    this.addresses = const [],
    this.courierName,
    this.scheduleBy,
    this.reschedulesLeft = 0,
    this.current,
  });

  PickupSlotOption? slot(PickupSlotCode code) =>
      slots.where((slot) => slot.code == code).firstOrNull;
}
