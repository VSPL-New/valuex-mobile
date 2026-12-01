import '../domain/entities/order_detail.dart';
import '../domain/entities/tracking.dart';
import '../domain/repositories/order_detail_repository.dart';

/// Sample orders for demos and QA with `SELLER_ORDERS=mock` (US-023): one on its way, one delivered
/// and waiting for the buyer's confirmation.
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
  Future<OrderSummaryPage> orders({int page = 0, int size = OrderDetailRepository.pageSize}) async {
    final now = _now();
    return OrderSummaryPage(
      page: page,
      hasMore: false,
      orders: [
        OrderSummary(
          orderId: 'mock-order-transit',
          orderNumber: 'VX-261127-000123',
          createdAt: now.subtract(const Duration(days: 2)),
          title: 'iPhone 13 128GB Midnight',
          sellerName: 'Ravi Kumar',
          buyerStatus: BuyerOrderStatus.inTransit,
          total: 42999,
          actions: const [OrderActions.track],
        ),
        OrderSummary(
          orderId: _delivered,
          orderNumber: 'VX-261120-000087',
          createdAt: now.subtract(const Duration(days: 6)),
          title: 'Sony WH-1000XM4',
          sellerName: 'Neha Shah',
          buyerStatus: BuyerOrderStatus.delivered,
          total: 14500,
          actions: const [OrderActions.track, TrackingCodes.confirmReceipt],
        ),
      ],
    );
  }
}
