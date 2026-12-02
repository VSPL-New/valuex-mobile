import '../entities/order_detail.dart';

/// The order history lists and the order details for its buyer or seller (US-023, US-070).
abstract class OrderDetailRepository {
  Future<OrderDetail> detail(String orderId);

  /// One page of the caller's [role] orders; the page size is the server's setting.
  Future<OrderSummaryPage> orders({
    OrderListRole role = OrderListRole.buyer,
    OrderHistoryFilter filter = OrderHistoryFilter.all,
    int page = 0,
  });
}
