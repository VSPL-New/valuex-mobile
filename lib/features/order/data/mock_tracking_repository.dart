import '../domain/entities/tracking.dart';
import '../domain/repositories/tracking_repository.dart';

/// A shipment on its way, for demos and QA with `SELLER_ORDERS=mock` (US-029): picked up yesterday,
/// through a hub, in transit now, due the day after tomorrow.
class MockTrackingRepository implements TrackingRepository {
  final DateTime Function() _now;

  MockTrackingRepository({DateTime Function()? now}) : _now = now ?? DateTime.now;

  @override
  Future<OrderTracking> tracking(String orderId) async {
    final now = _now();
    return OrderTracking(
      orderId: orderId,
      orderNumber: 'VX-261127-000123',
      buyerStatus: BuyerOrderStatus.inTransit,
      shipmentState: 'IN_TRANSIT',
      courierName: 'Delhivery Surface',
      awb: '1234567890',
      eta: DateTime(now.year, now.month, now.day + 2),
      etaSource: EtaSource.partner,
      maxAttempts: 3,
      checkpoints: [
        TrackingCheckpoint(
            code: TrackingCheckpointCode.pickedUp,
            at: now.subtract(const Duration(hours: 26)),
            location: 'Pune'),
        TrackingCheckpoint(
            code: TrackingCheckpointCode.atHub,
            at: now.subtract(const Duration(hours: 14)),
            location: 'Pune Hub'),
        TrackingCheckpoint(
            code: TrackingCheckpointCode.inTransit, at: now.subtract(const Duration(hours: 6))),
      ],
      actions: const [TrackingCodes.contactSupport],
    );
  }
}
