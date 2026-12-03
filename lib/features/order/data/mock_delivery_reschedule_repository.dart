import '../domain/entities/delivery_reschedule.dart';
import '../domain/entities/pickup.dart';
import '../domain/entities/tracking.dart';
import '../domain/repositories/delivery_reschedule_repository.dart';

/// A failed first attempt, for demos and QA with `SELLER_ORDERS=mock` (US-032): the buyer was not
/// at home, 20 hours are left to choose, and the courier accepts any offered date.
class MockDeliveryRescheduleRepository implements DeliveryRescheduleRepository {
  final DateTime Function() _now;

  MockDeliveryRescheduleRepository({DateTime Function()? now}) : _now = now ?? DateTime.now;

  @override
  Future<DeliveryRescheduleOptions> options(String orderId) async {
    final now = _now();
    final today = DateTime(now.year, now.month, now.day);
    return DeliveryRescheduleOptions(
      orderId: orderId,
      orderNumber: 'VX-261127-000123',
      attempts: 1,
      respondBy: now.add(const Duration(hours: 20)),
      reason: DeliveryFailureReason.buyerUnavailable,
      dates: [
        for (var day = 1; day <= 7; day++) today.add(Duration(days: day)),
      ],
      slots: const [
        PickupSlotOption(
          code: PickupSlotCode.morning,
          from: '10:00',
          to: '13:00',
        ),
        PickupSlotOption(
          code: PickupSlotCode.afternoon,
          from: '13:00',
          to: '16:00',
        ),
        PickupSlotOption(
          code: PickupSlotCode.evening,
          from: '16:00',
          to: '19:00',
        ),
      ],
      address: const RescheduleAddress(
        line1: '12 MG Road',
        line2: 'Flat 2',
        city: 'Pune',
        state: 'Maharashtra',
        pincode: '411001',
      ),
      maskedPhone: '98XXXX3210',
    );
  }

  @override
  Future<OrderTracking> reschedule(
    String orderId,
    DeliveryRescheduleRequest request,
  ) async =>
      OrderTracking(
        orderId: orderId,
        orderNumber: 'VX-261127-000123',
        buyerStatus: BuyerOrderStatus.outForDelivery,
        shipmentState: 'DELIVERY_RESCHEDULED',
        courierName: 'Delhivery Surface',
        awb: '1234567890',
        eta: request.date,
        etaSource: EtaSource.partner,
        attempts: 1,
        maxAttempts: 3,
        actions: const [TrackingCodes.contactSupport],
      );
}
