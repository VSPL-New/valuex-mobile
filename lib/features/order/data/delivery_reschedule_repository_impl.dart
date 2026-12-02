import 'package:intl/intl.dart';

import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../domain/entities/delivery_reschedule.dart';
import '../domain/entities/pickup.dart';
import '../domain/entities/tracking.dart';
import '../domain/repositories/delivery_reschedule_repository.dart';
import 'tracking_repository_impl.dart';

/// Calls `GET` and `POST /orders/{orderId}/delivery-reschedule` (US-032, LLD H.3).
class DeliveryRescheduleRepositoryImpl implements DeliveryRescheduleRepository {
  static final DateFormat _day = DateFormat('yyyy-MM-dd');

  final ApiClient _client;

  DeliveryRescheduleRepositoryImpl(this._client);

  @override
  Future<DeliveryRescheduleOptions> options(String orderId) => _client.get(
        ApiConstants.orderDeliveryReschedule(orderId),
        parse: (data) => parseRescheduleOptions(data as Map<String, dynamic>),
      );

  @override
  Future<OrderTracking> reschedule(
    String orderId,
    DeliveryRescheduleRequest request,
  ) =>
      _client.post(
        ApiConstants.orderDeliveryReschedule(orderId),
        data: {
          'date': _day.format(request.date),
          'slot': request.slot.wire,
          if (request.phone != null) 'phone': request.phone,
          if (request.addressLine2 != null) 'addressLine2': request.addressLine2,
          if (request.landmark != null) 'landmark': request.landmark,
        },
        parse: (data) => parseOrderTracking(data as Map<String, dynamic>),
      );
}

DeliveryRescheduleOptions parseRescheduleOptions(Map<String, dynamic> json) {
  final attempt = _map(json['attempt']);
  final address = _map(json['address']);
  return DeliveryRescheduleOptions(
    orderId: json['orderId'] as String? ?? '',
    orderNumber: json['orderNumber'] as String? ?? '',
    attempts: (attempt?['count'] as num?)?.toInt() ?? 0,
    maxAttempts: (attempt?['max'] as num?)?.toInt() ?? 3,
    finalAttempt: json['finalAttempt'] == true,
    respondBy: DateTime.tryParse(json['respondBy'] as String? ?? '')?.toLocal(),
    reason: DeliveryFailureReason.fromWire(json['reason']),
    dates: [
      for (final raw in json['dates'] as List<dynamic>? ?? const [])
        if (DateTime.tryParse(raw is String ? raw : '') case final date?) date,
    ],
    slots: [
      for (final raw in json['slots'] as List<dynamic>? ?? const [])
        if (_slot(_map(raw)) case final slot?) slot,
    ],
    address: address == null
        ? null
        : RescheduleAddress(
            line1: address['line1'] as String? ?? '',
            line2: address['line2'] as String?,
            city: address['city'] as String? ?? '',
            state: address['state'] as String? ?? '',
            pincode: address['pincode'] as String? ?? '',
          ),
    maskedPhone: json['phone'] as String?,
  );
}

Map<String, dynamic>? _map(Object? value) => value is Map<String, dynamic> ? value : null;

PickupSlotOption? _slot(Map<String, dynamic>? json) {
  final code = PickupSlotCode.fromWire(json?['code']);
  if (json == null || code == null) return null;
  return PickupSlotOption(
    code: code,
    from: _time(json['from']),
    to: _time(json['to']),
  );
}

/// "10:00:00" or "10:00" as "10:00".
String _time(Object? value) {
  final text = value as String? ?? '';
  return text.length >= 5 ? text.substring(0, 5) : text;
}
