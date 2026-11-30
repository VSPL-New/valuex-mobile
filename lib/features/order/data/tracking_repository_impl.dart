import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../domain/entities/tracking.dart';
import '../domain/repositories/tracking_repository.dart';

/// Calls `GET /orders/{orderId}/tracking` (US-029, LLD G.2).
class TrackingRepositoryImpl implements TrackingRepository {
  final ApiClient _client;

  TrackingRepositoryImpl(this._client);

  @override
  Future<OrderTracking> tracking(String orderId) => _client.get(
        ApiConstants.orderTracking(orderId),
        parse: (data) => parseOrderTracking(data as Map<String, dynamic>),
      );
}

OrderTracking parseOrderTracking(Map<String, dynamic> json) {
  final courier = _map(json['courier']);
  final attempt = _map(json['attempt']);
  final flags = _map(json['flags']);
  return OrderTracking(
    orderId: json['orderId'] as String? ?? '',
    orderNumber: json['orderNumber'] as String? ?? '',
    buyerStatus: BuyerOrderStatus.fromWire(json['buyerStatus']),
    shipmentState: json['shipmentState'] as String? ?? '',
    courierName: courier?['name'] as String?,
    awb: courier?['awb'] as String?,
    trackingUrl: courier?['trackingUrl'] as String?,
    eta: DateTime.tryParse(json['eta'] as String? ?? ''),
    etaSource: switch (json['etaSource']) {
      'PARTNER' => EtaSource.partner,
      'QUOTE' => EtaSource.quote,
      _ => null,
    },
    attempts: (attempt?['count'] as num?)?.toInt() ?? 0,
    maxAttempts: (attempt?['max'] as num?)?.toInt() ?? 0,
    checkpoints: [
      for (final raw in json['checkpoints'] as List<dynamic>? ?? const [])
        if (_checkpoint(raw) case final checkpoint?) checkpoint,
    ],
    stale: flags?['stale'] == true,
    exception: flags?['exception'] as String?,
    actions: [
      for (final action in json['actions'] as List<dynamic>? ?? const [])
        if (action is String) action,
    ],
  );
}

Map<String, dynamic>? _map(Object? value) => value is Map<String, dynamic> ? value : null;

/// A step with a code this app knows and a readable time; anything else is skipped.
TrackingCheckpoint? _checkpoint(Object? raw) {
  final json = _map(raw);
  final code = TrackingCheckpointCode.fromWire(json?['code']);
  final at = DateTime.tryParse(json?['at'] as String? ?? '');
  if (json == null || code == null || at == null) return null;
  return TrackingCheckpoint(code: code, at: at, location: json['location'] as String?);
}
