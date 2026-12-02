import '../entities/delivery_reschedule.dart';
import '../entities/tracking.dart';

/// The buyer's reschedule of a failed delivery (US-032, Sprint 6 LLD H.3).
abstract class DeliveryRescheduleRepository {
  Future<DeliveryRescheduleOptions> options(String orderId);

  /// Asks the courier to try again; answers with the tracking and its new estimate.
  Future<OrderTracking> reschedule(
    String orderId,
    DeliveryRescheduleRequest request,
  );
}
