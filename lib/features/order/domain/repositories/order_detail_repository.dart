import '../entities/order_detail.dart';

/// The buyer's My Orders and the order details for its buyer or seller (US-023).
abstract class OrderDetailRepository {
  static const int pageSize = 20;

  Future<OrderDetail> detail(String orderId);

  Future<OrderSummaryPage> orders({int page = 0, int size = pageSize});
}
