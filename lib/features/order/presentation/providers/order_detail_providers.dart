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

  /// The first page is loading (also during a refresh).
  final bool isLoading;
  final bool isLoadingMore;
  final bool hasMore;
  final int nextPage;

  /// Why the list could not be loaded; when [orders] is not empty the last loaded list stays.
  final Object? error;

  const MyOrdersState({
    this.orders = const [],
    this.isLoading = true,
    this.isLoadingMore = false,
    this.hasMore = false,
    this.nextPage = 0,
    this.error,
  });

  MyOrdersState copyWith({
    List<OrderSummary>? orders,
    bool? isLoading,
    bool? isLoadingMore,
    bool? hasMore,
    int? nextPage,
    Object? error,
    bool clearError = false,
  }) {
    return MyOrdersState(
      orders: orders ?? this.orders,
      isLoading: isLoading ?? this.isLoading,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      nextPage: nextPage ?? this.nextPage,
      error: clearError ? null : (error ?? this.error),
    );
  }
}

/// The buyer's My Orders, newest first, a page at a time (US-023 plan G1).
class MyOrdersController extends Notifier<MyOrdersState> {
  int _request = 0;

  OrderDetailRepository get _repository => ref.read(orderDetailRepositoryProvider);

  @override
  MyOrdersState build() => const MyOrdersState();

  /// Loads the first page; a failed refresh keeps the last loaded list with the error.
  Future<void> load() async {
    final request = ++_request;
    state = state.copyWith(isLoading: true, isLoadingMore: false, clearError: true);
    try {
      final page = await _repository.orders();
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
      final page = await _repository.orders(page: state.nextPage);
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

final myOrdersProvider =
    NotifierProvider.autoDispose<MyOrdersController, MyOrdersState>(MyOrdersController.new);
