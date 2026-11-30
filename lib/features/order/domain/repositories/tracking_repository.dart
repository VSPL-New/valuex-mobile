import '../entities/tracking.dart';

/// Shipment tracking of an order for its buyer or seller (US-029, Sprint 6 LLD G.2).
abstract class TrackingRepository {
  Future<OrderTracking> tracking(String orderId);
}
