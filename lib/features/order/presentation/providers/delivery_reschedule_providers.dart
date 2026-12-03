import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_error.dart';
import '../../data/delivery_reschedule_repository_impl.dart';
import '../../data/mock_delivery_reschedule_repository.dart';
import '../../domain/entities/delivery_reschedule.dart';
import '../../domain/entities/pickup.dart';
import '../../domain/entities/tracking.dart';
import '../../domain/repositories/delivery_reschedule_repository.dart';

/// The backend, or a sample failed delivery when the app runs with `SELLER_ORDERS=mock`.
final deliveryRescheduleRepositoryProvider = Provider<DeliveryRescheduleRepository>((ref) {
  if (ref.watch(appConfigProvider).useMockSellerOrders) return MockDeliveryRescheduleRepository();
  return DeliveryRescheduleRepositoryImpl(ref.watch(apiClientProvider));
});

class DeliveryRescheduleState {
  final DeliveryRescheduleOptions? options;
  final bool isLoading;

  /// Why the options could not be read; a closed window or a returned item is shown as its own
  /// message, not as an error.
  final Object? error;
  final DateTime? date;
  final PickupSlotCode? slot;
  final bool isSubmitting;

  /// The courier accepted the new date: the screen shows the new estimate.
  final OrderTracking? rescheduled;

  const DeliveryRescheduleState({
    this.options,
    this.isLoading = true,
    this.error,
    this.date,
    this.slot,
    this.isSubmitting = false,
    this.rescheduled,
  });

  bool get canSubmit => options != null && date != null && slot != null && !isSubmitting;

  DeliveryRescheduleState copyWith({
    DeliveryRescheduleOptions? options,
    bool? isLoading,
    Object? error,
    bool clearError = false,
    DateTime? date,
    PickupSlotCode? slot,
    bool? isSubmitting,
    OrderTracking? rescheduled,
  }) {
    return DeliveryRescheduleState(
      options: options ?? this.options,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      date: date ?? this.date,
      slot: slot ?? this.slot,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      rescheduled: rescheduled ?? this.rescheduled,
    );
  }
}

/// Reschedule Delivery (US-032, Sprint 6 LLD H.7) for one order: the buyer picks one of the offered
/// days and a slot, may correct the phone, address line 2 and landmark, and confirms. Nothing is
/// chosen for the buyer.
class DeliveryRescheduleController extends Notifier<DeliveryRescheduleState> {
  final String orderId;

  DeliveryRescheduleController(this.orderId);

  DeliveryRescheduleRepository get _repository => ref.read(deliveryRescheduleRepositoryProvider);

  @override
  DeliveryRescheduleState build() => const DeliveryRescheduleState();

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final options = await _repository.options(orderId);
      if (!ref.mounted) return;
      state = state.copyWith(options: options, isLoading: false);
    } on ApiError catch (error) {
      if (ref.mounted) state = state.copyWith(isLoading: false, error: error);
    }
  }

  void selectDate(DateTime date) => state = state.copyWith(date: date);

  void selectSlot(PickupSlotCode slot) => state = state.copyWith(slot: slot);

  /// Sends the choice. Returns why it was not taken, or null. Blank corrections are left out, so
  /// the order's own address and phone stay. A refusal that ends the reschedule (the window closed,
  /// or the item is going back) is kept as the screen's state.
  Future<ApiError?> submit({
    String? phone,
    String? addressLine2,
    String? landmark,
  }) async {
    final date = state.date;
    final slot = state.slot;
    if (!state.canSubmit || date == null || slot == null) return null;
    state = state.copyWith(isSubmitting: true);
    try {
      final tracking = await _repository.reschedule(
        orderId,
        DeliveryRescheduleRequest(
          date: date,
          slot: slot,
          phone: _blankToNull(phone),
          addressLine2: _blankToNull(addressLine2),
          landmark: _blankToNull(landmark),
        ),
      );
      if (!ref.mounted) return null;
      state = state.copyWith(isSubmitting: false, rescheduled: tracking);
      return null;
    } on ApiError catch (error) {
      if (!ref.mounted) return error;
      final ended = error.code == RescheduleErrors.notAllowed ||
          error.code == RescheduleErrors.maxAttemptsReached;
      state = state.copyWith(isSubmitting: false, error: ended ? error : null);
      return error;
    }
  }

  static String? _blankToNull(String? value) {
    final text = value?.trim();
    return text == null || text.isEmpty ? null : text;
  }
}

final deliveryRescheduleControllerProvider = NotifierProvider.autoDispose
    .family<DeliveryRescheduleController, DeliveryRescheduleState, String>(
  DeliveryRescheduleController.new,
);
