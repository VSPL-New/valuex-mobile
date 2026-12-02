import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../domain/entities/order_detail.dart';
import '../domain/entities/tracking.dart';
import '../domain/repositories/order_detail_repository.dart';

/// Calls `GET /orders` and `GET /orders/{orderId}` (US-023, US-070, Sprint 5 LLD H.1, I.1).
class OrderDetailRepositoryImpl implements OrderDetailRepository {
  final ApiClient _client;

  OrderDetailRepositoryImpl(this._client);

  @override
  Future<OrderDetail> detail(String orderId) => _client.get(
        ApiConstants.orderDetail(orderId),
        parse: (data) => parseOrderDetail(data as Map<String, dynamic>),
      );

  @override
  Future<OrderSummaryPage> orders({
    OrderListRole role = OrderListRole.buyer,
    OrderHistoryFilter filter = OrderHistoryFilter.all,
    int page = 0,
  }) async {
    final result = await _client.getPage(
      ApiConstants.orders,
      queryParameters: {
        'page': page,
        if (filter.wire case final wire?) 'filter': wire,
        if (role == OrderListRole.seller) 'role': 'SELLER',
      },
      parseItem: parseOrderSummary,
    );
    return OrderSummaryPage(orders: result.items, page: result.page, hasMore: result.hasMore);
  }
}

OrderDetail parseOrderDetail(Map<String, dynamic> json) {
  final flags = _map(json['flags']);
  return OrderDetail(
    orderId: json['orderId'] as String? ?? '',
    orderNumber: json['orderNumber'] as String? ?? '',
    createdAt: _date(json['createdAt']),
    viewer: json['viewer'] == 'SELLER' ? OrderViewer.seller : OrderViewer.buyer,
    buyerStatus: BuyerOrderStatus.fromWire(json['buyerStatus']),
    selfPickup: json['deliveryMode'] == 'SELF_PICKUP',
    escrowProtected: json['escrowProtected'] != false,
    item: _item(_map(json['item'])),
    counterparty: _party(_map(json['counterparty'])),
    progress: [
      for (final raw in _list(json['progress']))
        if (_step(_map(raw)) case final step?) step,
    ],
    eta: _date(json['eta']),
    timeline: [
      for (final raw in _list(json['timeline']))
        if (_entry(_map(raw)) case final entry?) entry,
    ],
    shipment: _shipment(_map(json['shipment'])),
    address: _address(_map(json['address'])),
    payment: _payment(_map(json['payment'])),
    sellerProofs: _photos(json['sellerProofs']),
    buyerProofs: _photos(json['buyerProofs']),
    stale: flags?['stale'] == true,
    exception: flags?['exception'] as String?,
    actions: _strings(json['actions']),
  );
}

OrderSummary parseOrderSummary(Map<String, dynamic> json) => OrderSummary(
      orderId: json['orderId'] as String? ?? '',
      orderNumber: json['orderNumber'] as String? ?? '',
      createdAt: _date(json['createdAt']),
      imageUrl: json['imageUrl'] as String?,
      title: json['title'] as String?,
      counterpartyName: json['counterpartyName'] as String?,
      buyerStatus: BuyerOrderStatus.fromWire(json['buyerStatus']),
      total: _amount(json['totalAmount']),
      actions: _strings(json['actions']),
    );

Map<String, dynamic>? _map(Object? value) => value is Map<String, dynamic> ? value : null;

List<dynamic> _list(Object? value) => value is List<dynamic> ? value : const [];

List<String> _strings(Object? value) => [
      for (final item in _list(value))
        if (item is String) item,
    ];

DateTime? _date(Object? value) => value is String ? DateTime.tryParse(value) : null;

double _amount(Object? value) => value is num ? value.toDouble() : 0;

OrderItemSummary? _item(Map<String, dynamic>? json) => json == null
    ? null
    : OrderItemSummary(
        listingId: json['listingId'] as String? ?? '',
        title: json['title'] as String? ?? '',
        imageUrl: json['imageUrl'] as String?,
        price: _amount(json['price']),
        condition: json['condition'] as String?,
      );

OrderParty? _party(Map<String, dynamic>? json) => json == null
    ? null
    : OrderParty(
        id: json['id'] as String? ?? '',
        displayName: json['displayName'] as String?,
        verified: json['verified'] == true,
      );

/// A step this app knows; anything else is skipped.
OrderProgressStep? _step(Map<String, dynamic>? json) {
  final step = OrderStep.fromWire(json?['step']);
  if (json == null || step == null) return null;
  return OrderProgressStep(
    step: step,
    state: switch (json['state']) {
      'DONE' => OrderStepState.done,
      'CURRENT' => OrderStepState.current,
      _ => OrderStepState.todo,
    },
    at: _date(json['at']),
    location: json['location'] as String?,
  );
}

OrderTimelineEntry? _entry(Map<String, dynamic>? json) {
  final status = BuyerOrderStatus.fromWire(json?['status']);
  final at = _date(json?['at']);
  if (status == null || at == null) return null;
  return OrderTimelineEntry(status: status, at: at);
}

OrderShipment? _shipment(Map<String, dynamic>? json) => json == null
    ? null
    : OrderShipment(
        courierName: json['courierName'] as String?,
        awb: json['awb'] as String?,
        trackingUrl: json['trackingUrl'] as String?,
      );

OrderAddress? _address(Map<String, dynamic>? json) {
  if (json == null) return null;
  final place = _join([
    _join([json['city'], json['state']], ', '),
    json['pincode']
  ], ' - ');
  return OrderAddress(
    name: json['name'] as String?,
    phone: json['phone'] as String?,
    lines: [
      for (final line in [json['line1'], json['line2'], place])
        if (line is String && line.isNotEmpty) line,
    ],
  );
}

String _join(List<Object?> parts, String separator) =>
    parts.whereType<String>().where((part) => part.isNotEmpty).join(separator);

OrderPayment? _payment(Map<String, dynamic>? json) => json == null
    ? null
    : OrderPayment(
        itemPrice: _amount(json['itemPrice']),
        shipping: _amount(json['shipping']),
        fees: _amount(json['fees']),
        total: _amount(json['total']),
        paidAt: _date(json['paidAt']),
      );

List<OrderPhoto> _photos(Object? value) => [
      for (final raw in _list(value))
        if (_map(raw)?['url'] case final String url) OrderPhoto(url),
    ];
