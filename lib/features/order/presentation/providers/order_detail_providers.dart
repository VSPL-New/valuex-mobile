import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/config/app_config.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_error.dart';
import '../../../../core/realtime/realtime_event.dart';
import '../../../../core/realtime/realtime_providers.dart';
import '../../data/mock_order_detail_repository.dart';
import '../../data/order_detail_repository_impl.dart';
import '../../domain/entities/order_detail.dart';
import '../../domain/repositories/order_detail_repository.dart';

/// The backend, or sample orders when the app runs with `SELLER_ORDERS=mock`.
final orderDetailRepositoryProvider = Provider<OrderDetailRepository>((ref) {
  if (ref.watch(appConfigProvider).useMockSellerOrders) return MockOrderDetailRepository();
  return OrderDetailRepositoryImpl(ref.watch(apiClientProvider));
});

/// The order details, read again when the order or its shipment moves (`order.updated`) and after
/// the live connection comes back (US-023, LLD H.2).
final orderDetailProvider = FutureProvider.autoDispose.family<OrderDetail, String>((ref, orderId) {
  final moved = ref
      .watch(orderEventsProvider)
      .where(
          (event) => event.type == RealtimeTypes.orderUpdated && event.data['orderId'] == orderId)
      .listen((_) => ref.invalidateSelf());
  ref.onDispose(() => unawaited(moved.cancel()));
  ref.listen<int>(realtimeResyncProvider, (previous, next) => ref.invalidateSelf());
  return ref.watch(orderDetailRepositoryProvider).detail(orderId);
});

class MyOrdersState {
  final List<OrderSummary> orders;

  /// The status chip that is selected; [OrderHistoryFilter.all] shows every order.
  final OrderHistoryFilter filter;

  /// The first page is loading (also during a refresh).
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final int nextPage;

  /// Why the list could not be loaded; when [orders] is not empty the last loaded list stays.
  final Object? error;

  const MyOrdersState({
    this.orders = const [],
    this.filter = OrderHistoryFilter.all,
    this.isLoading = true,
    this.isLoadingMore = false,
    this.hasMore = false,
    this.nextPage = 0,
    this.error,
  });

  MyOrdersState copyWith({
    List<OrderSummary>? orders,
    OrderHistoryFilter? filter,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    int? nextPage,
    Object? error,
    bool clearError = false,
  }) {
    return MyOrdersState(
      orders: orders ?? this.orders,
      filter: filter ?? this.filter,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      nextPage: nextPage ?? this.nextPage,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// The buyer's My Orders or the seller's Sold Orders, newest first, a page at a time, narrowed by
/// the selected status chip (US-023 plan G1, US-070).
class MyOrdersController extends Notifier<MyOrdersState> {
  final OrderListRole role;
  int _request = 0;

  MyOrdersController(this.role);

  OrderDetailRepository get _repository => ref.read(orderDetailRepositoryProvider);

  @override
  MyOrdersState build() => const MyOrdersState();

  /// Shows the orders of another status chip, from the first page; the old list goes at once so
  /// orders of the previous chip are never shown under the new one.
  Future<void> setFilter(OrderHistoryFilter filter) async {
    if (filter == state.filter) return;
    state = state.copyWith(filter: filter, orders: const [], hasMore: false, nextPage: 0);
    await load();
  }

  /// Loads the first page; a failed refresh keeps the last loaded list with the error.
  Future<void> load() async {
    final request = ++_request;
    state = state.copyWith(isLoading: true, isLoadingMore: false, clearError: true);
    try {
      final page = await _repository.orders(role: role, filter: state.filter);
      if (!ref.mounted || request != _request) return;
      state = state.copyWith(
        orders: page.orders,
        isLoading: false,
        hasMore: page.hasMore,
        nextPage: page.page + 1,
      );
    } on ApiError catch (error) {
      if (!ref.mounted || request != _request) return;
      state = state.copyWith(isLoading: false, error: error);
    }
  }

  /// Adds the next page below; a failure keeps what is shown.
  Future<void> loadMore() async {
    if (state.isLoading || state.isLoadingMore || !state.hasMore) return;
    final request = _request;
    state = state.copyWith(isLoadingMore: true);
    try {
      final page = await _repository.orders(role: role, filter: state.filter, page: state.nextPage);
      if (!ref.mounted || request != _request) return;
      state = state.copyWith(
        orders: [...state.orders, ...page.orders],
        isLoadingMore: false,
        hasMore: page.hasMore,
        nextPage: page.page + 1,
      );
    } on ApiError {
      if (ref.mounted && request == _request) state = state.copyWith(isLoadingMore: false);
    }
  }
}

final myOrdersProvider = NotifierProvider.autoDispose
    .family<MyOrdersController, MyOrdersState, OrderListRole>(MyOrdersController.new);
