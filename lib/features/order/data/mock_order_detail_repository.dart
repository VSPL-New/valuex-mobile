import '../domain/entities/order_detail.dart';
import '../domain/entities/tracking.dart';
import '../domain/repositories/order_detail_repository.dart';

/// Sample orders for demos and QA with `SELLER_ORDERS=mock` (US-023, US-070): the buyer's in every
/// status, and some sold ones; the status filter works on them.
class MockOrderDetailRepository implements OrderDetailRepository {
  final DateTime Function() _now;

  MockOrderDetailRepository({DateTime Function()? now}) : _now = now ?? DateTime.now;

  static const String _delivered = 'mock-order-delivered';

  @override
  Future<OrderDetail> detail(String orderId) async {
    final now = _now();
    final delivered = orderId == _delivered;
    final created = now.subtract(const Duration(days: 2));
    final pickedUp = now.subtract(const Duration(hours: 26));
    return OrderDetail(
      orderId: orderId,
      orderNumber: 'VX-261127-000123',
      createdAt: created,
      buyerStatus: delivered ? BuyerOrderStatus.delivered : BuyerOrderStatus.inTransit,
      item: const OrderItemSummary(
        listingId: 'mock-listing',
        title: 'iPhone 13 128GB Midnight',
        price: 42999,
        condition: 'LIKE_NEW',
      ),
      counterparty: const OrderParty(id: 'mock-seller', displayName: 'Ravi Kumar', verified: true),
      progress: [
        OrderProgressStep(step: OrderStep.ordered, state: OrderStepState.done, at: created),
        OrderProgressStep(
            step: OrderStep.shipped, state: OrderStepState.done, at: pickedUp, location: 'Pune'),
        OrderProgressStep(
          step: OrderStep.inTransit,
          state: delivered ? OrderStepState.done : OrderStepState.current,
          at: now.subtract(const Duration(hours: 14)),
          location: 'Pune Hub',
        ),
        OrderProgressStep(
          step: OrderStep.delivered,
          state: delivered ? OrderStepState.done : OrderStepState.todo,
          at: delivered ? now.subtract(const Duration(hours: 2)) : null,
        ),
      ],
      eta: DateTime(now.year, now.month, now.day + 1),
      timeline: [
        OrderTimelineEntry(status: BuyerOrderStatus.awaitingPickup, at: created),
        OrderTimelineEntry(status: BuyerOrderStatus.pickedUp, at: pickedUp),
      ],
      shipment: const OrderShipment(courierName: 'Delhivery Surface', awb: '1234567890'),
      address: const OrderAddress(
        name: 'Asha Patil',
        phone: '98XXXX3210',
        lines: ['12 MG Road', 'Pune, Maharashtra - 411001'],
      ),
      payment: OrderPayment(itemPrice: 42999, shipping: 0, fees: 0, total: 42999, paidAt: created),
      actions: [
        OrderActions.track,
        if (delivered) TrackingCodes.confirmReceipt,
        OrderActions.contactSeller,
      ],
    );
  }

  @override
  Future<OrderSummaryPage> orders({
    OrderListRole role = OrderListRole.buyer,
    OrderHistoryFilter filter = OrderHistoryFilter.all,
    int page = 0,
  }) async {
    final now = _now();
    final all = role == OrderListRole.seller ? _sold(now) : _bought(now);
    return OrderSummaryPage(
      page: page,
      hasMore: false,
      orders: [
        for (final order in all)
          if (_matches(filter, order.buyerStatus)) order,
      ],
    );
  }

  static bool _matches(OrderHistoryFilter filter, BuyerOrderStatus? status) => switch (filter) {
        OrderHistoryFilter.all => true,
        OrderHistoryFilter.completed => status == BuyerOrderStatus.completed,
        OrderHistoryFilter.cancelled => status == BuyerOrderStatus.cancelled,
        OrderHistoryFilter.returned => status == BuyerOrderStatus.returned,
        OrderHistoryFilter.active => status != BuyerOrderStatus.completed &&
            status != BuyerOrderStatus.cancelled &&
            status != BuyerOrderStatus.returned,
      };

  List<OrderSummary> _bought(DateTime now) => [
        OrderSummary(
          orderId: 'mock-order-transit',
          orderNumber: 'VX-261127-000123',
          createdAt: now.subtract(const Duration(days: 2)),
          title: 'iPhone 13 128GB Midnight',
          counterpartyName: 'Ravi Kumar',
          buyerStatus: BuyerOrderStatus.inTransit,
          total: 42999,
          actions: const [OrderActions.track],
        ),
        OrderSummary(
          orderId: _delivered,
          orderNumber: 'VX-261120-000087',
          createdAt: now.subtract(const Duration(days: 6)),
          title: 'Sony WH-1000XM4',
          counterpartyName: 'Neha Shah',
          buyerStatus: BuyerOrderStatus.delivered,
          total: 14500,
          actions: const [OrderActions.track, TrackingCodes.confirmReceipt],
        ),
        OrderSummary(
          orderId: 'mock-order-completed',
          orderNumber: 'VX-261101-000044',
          createdAt: now.subtract(const Duration(days: 25)),
          title: 'Kindle Paperwhite',
          counterpartyName: 'Neha Shah',
          buyerStatus: BuyerOrderStatus.completed,
          total: 6800,
          actions: const [OrderActions.rateSeller],
        ),
        OrderSummary(
          orderId: 'mock-order-cancelled',
          orderNumber: 'VX-261026-000031',
          createdAt: now.subtract(const Duration(days: 30)),
          title: 'Yamaha F310 Guitar',
          counterpartyName: 'Ravi Kumar',
          buyerStatus: BuyerOrderStatus.cancelled,
          total: 8200,
        ),
        OrderSummary(
          orderId: 'mock-order-returned',
          orderNumber: 'VX-261015-000019',
          createdAt: now.subtract(const Duration(days: 45)),
          title: 'Mi Band 6',
          counterpartyName: 'Ravi Kumar',
          buyerStatus: BuyerOrderStatus.returned,
          total: 1900,
        ),
      ];

  List<OrderSummary> _sold(DateTime now) => [
        OrderSummary(
          orderId: 'mock-sold-transit',
          orderNumber: 'VX-261128-000130',
          createdAt: now.subtract(const Duration(days: 1)),
          title: 'Logitech MX Master 3',
          counterpartyName: 'Asha Patil',
          buyerStatus: BuyerOrderStatus.inTransit,
          total: 5400,
        ),
        OrderSummary(
          orderId: 'mock-sold-completed',
          orderNumber: 'VX-261105-000052',
          createdAt: now.subtract(const Duration(days: 20)),
          title: 'Samsung 24 inch monitor',
          counterpartyName: 'Vikram Rao',
          buyerStatus: BuyerOrderStatus.completed,
          total: 7200,
        ),
        OrderSummary(
          orderId: 'mock-sold-cancelled',
          orderNumber: 'VX-261020-000025',
          createdAt: now.subtract(const Duration(days: 40)),
          title: 'Wooden study table',
          counterpartyName: 'Asha Patil',
          buyerStatus: BuyerOrderStatus.cancelled,
          total: 3100,
        ),
      ];
}
