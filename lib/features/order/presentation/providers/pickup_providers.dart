import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_error.dart';
import '../../domain/entities/pickup.dart';
import '../../domain/repositories/seller_order_repository.dart';
import 'seller_order_providers.dart';

/// Error codes Schedule Pickup turns into its own messages (Sprint 6 LLD 0.4).
abstract final class PickupErrors {
  static const String invalidTimeslot = 'ERROR_INVALID_TIMESLOT';
  static const String noLogistics = 'ERROR_NO_LOGISTICS_AVAILABLE';
  static const String invalidAddress = 'ERROR_INVALID_ADDRESS';
  static const String maxReschedules = 'ERROR_MAX_PICKUP_RESCHEDULES';
  static const String imageRequired = 'ERROR_IMAGE_REQUIRED';
  static const String actionNotAllowed = 'ERROR_ORDER_ACTION_NOT_ALLOWED';
  static const String validation = 'ERROR_VALIDATION';
}

/// How long to wait between two looks at the booking after confirming (LLD E.6: every 5 seconds
/// for up to a minute). Tests set it to zero.
final pickupPollIntervalProvider = Provider<Duration>((ref) => const Duration(seconds: 5));

/// Where Schedule Pickup is after the seller confirmed.
enum PickupPhase {
  /// Choosing the date, slot and address.
  choosing,

  /// The request is being sent.
  submitting,

  /// Accepted; the courier is being booked.
  arranging,

  /// The courier accepted the pickup.
  booked,

  /// The courier could not be booked (or the new date was refused); the seller can try again.
  failed,

  /// Still being booked after a minute; the seller is told it will be notified.
  stillArranging,
}

class PickupState {
  final PickupOptions? options;
  final bool isLoading;
  final Object? error;
  final DateTime? date;
  final PickupSlotCode? slot;
  final String? addressId;
  final bool available;
  final bool consent;
  final PickupPhase phase;

  /// The pickup after confirming: booked, failed or still arranging.
  final PickupSchedule? schedule;

  const PickupState({
    this.options,
    this.isLoading = true,
    this.error,
    this.date,
    this.slot,
    this.addressId,
    this.available = false,
    this.consent = false,
    this.phase = PickupPhase.choosing,
    this.schedule,
  });

  bool get rescheduling => options?.mode == PickupMode.reschedule;

  PickupAddressOption? get address =>
      options?.addresses.where((a) => a.id == addressId).firstOrNull;

  /// The slots still open on the chosen date.
  List<PickupSlotCode> get openSlots =>
      options?.dates.where((d) => _sameDay(d.date, date)).firstOrNull?.openSlots ?? const [];

  /// The chosen address was never shared with the courier, so the seller must agree first.
  bool get consentNeeded => !rescheduling && (address?.consentRequired ?? false);

  bool get canConfirm =>
      options != null &&
      phase == PickupPhase.choosing &&
      date != null &&
      slot != null &&
      openSlots.contains(slot) &&
      (rescheduling || (address?.complete ?? false)) &&
      available &&
      (!consentNeeded || consent);

  PickupState copyWith({
    PickupOptions? options,
    bool? isLoading,
    Object? error,
    bool clearError = false,
    DateTime? date,
    PickupSlotCode? slot,
    bool clearSlot = false,
    String? addressId,
    bool? available,
    bool? consent,
    PickupPhase? phase,
    PickupSchedule? schedule,
  }) {
    return PickupState(
      options: options ?? this.options,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      date: date ?? this.date,
      slot: clearSlot ? null : (slot ?? this.slot),
      addressId: addressId ?? this.addressId,
      available: available ?? this.available,
      consent: consent ?? this.consent,
      phase: phase ?? this.phase,
      schedule: schedule ?? this.schedule,
    );
  }

  static bool _sameDay(DateTime a, DateTime? b) =>
      b != null && a.year == b.year && a.month == b.month && a.day == b.day;
}

/// Schedule Pickup (US-027, Sprint 6 LLD E.6) for one order, first scheduling or rescheduling.
/// After confirming, the courier is booked in the background: the controller looks at the
/// booking every few seconds for up to a minute and then shows the result.
class PickupController extends Notifier<PickupState> {
  static const int maxPolls = 12;

  final String orderId;

  PickupController(this.orderId);

  SellerOrderRepository get _repository => ref.read(sellerOrderRepositoryProvider);

  @override
  PickupState build() => const PickupState();

  /// Loads the options; [selectAddressId] picks an address just added. A date and slot already
  /// chosen stay while they are still open.
  Future<void> load({String? selectAddressId}) async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final options = await _repository.pickupOptions(orderId);
      if (!ref.mounted) return;
      final dates = options.dates;
      final keptDate = dates.where((d) => PickupState._sameDay(d.date, state.date)).firstOrNull;
      final date = keptDate?.date ?? dates.firstOrNull?.date;
      final open = dates.where((d) => PickupState._sameDay(d.date, date)).firstOrNull?.openSlots;
      final addressId = selectAddressId ??
          options.addresses.where((a) => a.id == state.addressId).firstOrNull?.id ??
          options.addresses.where((a) => a.preselected).firstOrNull?.id;
      state = PickupState(
        options: options,
        isLoading: false,
        date: date,
        slot: open != null && open.contains(state.slot) ? state.slot : null,
        addressId: addressId,
        available: state.available,
        consent: selectAddressId == null && addressId == state.addressId && state.consent,
      );
    } on ApiError catch (error) {
      if (ref.mounted) state = state.copyWith(isLoading: false, error: error);
    }
  }

  void selectDate(DateTime date) {
    final open = state.options?.dates
            .where((d) => PickupState._sameDay(d.date, date))
            .firstOrNull
            ?.openSlots ??
        const <PickupSlotCode>[];
    state = state.copyWith(date: date, clearSlot: !open.contains(state.slot));
  }

  void selectSlot(PickupSlotCode slot) => state = state.copyWith(slot: slot);

  void selectAddress(String addressId) =>
      state = state.copyWith(addressId: addressId, consent: false);

  void setAvailable(bool available) => state = state.copyWith(available: available);

  void setConsent(bool consent) => state = state.copyWith(consent: consent);

  /// Sends the choice, then follows the booking. Returns why it was refused, or null; after a
  /// refusal the seller is back to choosing (with fresh options when the slot was refused).
  Future<ApiError?> confirm() async {
    if (!state.canConfirm) return null;
    final options = state.options!;
    state = state.copyWith(phase: PickupPhase.submitting);
    try {
      if (options.mode == PickupMode.reschedule) {
        await _repository.reschedulePickup(orderId, date: state.date!, slot: state.slot!);
      } else {
        await _repository.schedulePickup(orderId,
            date: state.date!,
            slot: state.slot!,
            addressId: state.addressId!,
            consent: state.consent);
      }
    } on ApiError catch (error) {
      if (!ref.mounted) return error;
      state = state.copyWith(phase: PickupPhase.choosing);
      if (error.code == PickupErrors.invalidTimeslot) await load();
      return error;
    }
    if (!ref.mounted) return null;
    state = state.copyWith(phase: PickupPhase.arranging);
    await _follow(rescheduling: options.mode == PickupMode.reschedule);
    return null;
  }

  /// Back to choosing after a failed booking, with fresh options.
  Future<void> tryAgain() async {
    state = state.copyWith(phase: PickupPhase.choosing);
    await load();
  }

  Future<void> _follow({required bool rescheduling}) async {
    final interval = ref.read(pickupPollIntervalProvider);
    for (var look = 0; look < maxPolls; look++) {
      if (look > 0 || interval > Duration.zero) await Future<void>.delayed(interval);
      if (!ref.mounted) return;
      final PickupSchedule schedule;
      try {
        schedule = await _repository.pickupSchedule(orderId);
      } on ApiError {
        continue;
      }
      if (!ref.mounted) return;
      final phase = _phaseOf(schedule, rescheduling: rescheduling);
      if (phase != PickupPhase.arranging) {
        state = state.copyWith(phase: phase, schedule: schedule);
        return;
      }
    }
    if (ref.mounted) state = state.copyWith(phase: PickupPhase.stillArranging);
  }

  /// A reschedule the courier refused leaves the booked pickup in place with the error.
  static PickupPhase _phaseOf(PickupSchedule schedule, {required bool rescheduling}) {
    if (schedule.isArranging) return PickupPhase.arranging;
    if (schedule.bookingFailed) return PickupPhase.failed;
    if (schedule.isBooked) {
      return rescheduling && schedule.bookingError != null
          ? PickupPhase.failed
          : PickupPhase.booked;
    }
    return PickupPhase.failed;
  }
}

final pickupControllerProvider = NotifierProvider.autoDispose
    .family<PickupController, PickupState, String>(PickupController.new);

/// View Schedule (US-027): the pickup of one order.
final pickupScheduleProvider = FutureProvider.autoDispose.family<PickupSchedule, String>(
    (ref, orderId) => ref.watch(sellerOrderRepositoryProvider).pickupSchedule(orderId));
