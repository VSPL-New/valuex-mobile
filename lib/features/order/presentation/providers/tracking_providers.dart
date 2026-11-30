import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/realtime/realtime_event.dart';
import '../../../../core/realtime/realtime_providers.dart';
import '../../data/mock_tracking_repository.dart';
import '../../data/tracking_repository_impl.dart';
import '../../domain/entities/tracking.dart';
import '../../domain/repositories/tracking_repository.dart';

/// The backend, or a sample shipment when the app runs with `SELLER_ORDERS=mock`.
final trackingRepositoryProvider = Provider<TrackingRepository>((ref) {
  if (ref.watch(appConfigProvider).useMockSellerOrders) return MockTrackingRepository();
  return TrackingRepositoryImpl(ref.watch(apiClientProvider));
});

/// The order's tracking, read again when its shipment moves (`order.updated`) and after the live
/// connection comes back (US-029, LLD G.6).
final orderTrackingProvider =
    FutureProvider.autoDispose.family<OrderTracking, String>((ref, orderId) {
  final moved = ref
      .watch(orderEventsProvider)
      .where(
          (event) => event.type == RealtimeTypes.orderUpdated && event.data['orderId'] == orderId)
      .listen((_) => ref.invalidateSelf());
  ref.onDispose(() => unawaited(moved.cancel()));
  ref.listen<int>(realtimeResyncProvider, (previous, next) => ref.invalidateSelf());
  return ref.watch(trackingRepositoryProvider).tracking(orderId);
});
