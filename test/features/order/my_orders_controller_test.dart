import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/features/order/domain/entities/order_detail.dart';
import 'package:valuex_mobile/features/order/domain/entities/tracking.dart';
import 'package:valuex_mobile/features/order/domain/repositories/order_detail_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/order_detail_providers.dart';

class _MockRepository extends Mock implements OrderDetailRepository {}

OrderSummary _order(String id, {BuyerOrderStatus status = BuyerOrderStatus.inTransit}) =>
    OrderSummary(orderId: id, buyerStatus: status);

OrderSummaryPage _page(List<OrderSummary> orders, {int page = 0, bool hasMore = false}) =>
    OrderSummaryPage(orders: orders, page: page, hasMore: hasMore);

void main() {
  late _MockRepository repository;
  late ProviderContainer container;

  MyOrdersController controller(OrderListRole role) {
    container.listen(myOrdersProvider(role), (previous, next) {});
    return container.read(myOrdersProvider(role).notifier);
  }

  setUp(() {
    repository = _MockRepository();
    container =
        ProviderContainer(overrides: [orderDetailRepositoryProvider.overrideWithValue(repository)]);
    addTearDown(container.dispose);
  });

  test('a chip reloads from the first page, and the old list goes at once', () async {
    when(() => repository.orders(page: 0)).thenAnswer((_) async => _page([_order('a')]));
    when(() => repository.orders(filter: OrderHistoryFilter.completed, page: 0))
        .thenAnswer((_) async => _page([_order('c', status: BuyerOrderStatus.completed)]));
    final orders = controller(OrderListRole.buyer);
    await orders.load();

    final change = orders.setFilter(OrderHistoryFilter.completed);

    expect(container.read(myOrdersProvider(OrderListRole.buyer)).orders, isEmpty);
    await change;
    final state = container.read(myOrdersProvider(OrderListRole.buyer));
    expect(state.filter, OrderHistoryFilter.completed);
    expect(state.orders.map((order) => order.orderId), ['c']);
  });

  test('the chip that is already selected reads nothing again', () async {
    when(() => repository.orders(page: 0)).thenAnswer((_) async => _page([_order('a')]));
    final orders = controller(OrderListRole.buyer);
    await orders.load();

    await orders.setFilter(OrderHistoryFilter.all);

    verify(() => repository.orders(page: 0)).called(1);
  });

  test('an answer for the chip that was left is ignored', () async {
    final slow = Completer<OrderSummaryPage>();
    when(() => repository.orders(page: 0)).thenAnswer((_) => slow.future);
    when(() => repository.orders(filter: OrderHistoryFilter.cancelled, page: 0))
        .thenAnswer((_) async => _page([_order('x', status: BuyerOrderStatus.cancelled)]));
    final orders = controller(OrderListRole.buyer);
    final first = orders.load();

    await orders.setFilter(OrderHistoryFilter.cancelled);
    slow.complete(_page([_order('late')]));
    await first;

    final state = container.read(myOrdersProvider(OrderListRole.buyer));
    expect(state.orders.map((order) => order.orderId), ['x']);
    expect(state.isLoading, isFalse);
  });

  test('the next page keeps the chip, and the seller list keeps its role', () async {
    when(() => repository.orders(
        role: OrderListRole.seller,
        filter: OrderHistoryFilter.completed,
        page: 0)).thenAnswer((_) async => _page([_order('s1')], hasMore: true));
    when(() => repository.orders(
        role: OrderListRole.seller,
        filter: OrderHistoryFilter.completed,
        page: 1)).thenAnswer((_) async => _page([_order('s2')], page: 1));
    final orders = controller(OrderListRole.seller);
    await orders.setFilter(OrderHistoryFilter.completed);

    await orders.loadMore();

    final state = container.read(myOrdersProvider(OrderListRole.seller));
    expect(state.orders.map((order) => order.orderId), ['s1', 's2']);
    expect(state.hasMore, isFalse);
  });
}
