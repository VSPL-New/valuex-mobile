import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/core/theme/app_theme.dart';
import 'package:valuex_mobile/features/order/domain/entities/order_detail.dart';
import 'package:valuex_mobile/features/order/domain/entities/tracking.dart';
import 'package:valuex_mobile/features/order/domain/repositories/order_detail_repository.dart';
import 'package:valuex_mobile/features/order/presentation/my_orders/my_orders_screen.dart';
import 'package:valuex_mobile/features/order/presentation/providers/order_detail_providers.dart';
import 'package:valuex_mobile/l10n/app_localizations.dart';

class _MockRepository extends Mock implements OrderDetailRepository {}

OrderSummary _summary(String id,
        {BuyerOrderStatus status = BuyerOrderStatus.inTransit,
        List<String> actions = const [OrderActions.track]}) =>
    OrderSummary(
      orderId: id,
      orderNumber: 'VX-$id',
      createdAt: DateTime(2026, 11, 28),
      title: 'Item $id',
      sellerName: 'Ravi',
      buyerStatus: status,
      total: 1080,
      actions: actions,
    );

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(1080, 2400);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/start',
      routes: [
        GoRoute(
          path: '/start',
          builder: (context, state) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => context.push(RouteNames.myOrders),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        GoRoute(path: RouteNames.myOrders, builder: (context, state) => const MyOrdersScreen()),
        GoRoute(
          path: RouteNames.orderDetailsPattern,
          builder: (context, state) => Text('details ${state.pathParameters['orderId']}'),
        ),
        GoRoute(
          path: RouteNames.orderTrackingPattern,
          builder: (context, state) => Text('tracking ${state.pathParameters['orderId']}'),
        ),
        GoRoute(
          path: RouteNames.orderReceiptPattern,
          builder: (context, state) => Text('receipt ${state.pathParameters['orderId']}'),
        ),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [orderDetailRepositoryProvider.overrideWithValue(repository)],
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  void serve(List<OrderSummary> orders, {bool hasMore = false}) {
    when(() => repository.orders(page: 0))
        .thenAnswer((_) async => OrderSummaryPage(orders: orders, page: 0, hasMore: hasMore));
  }

  testWidgets('lists the orders with their status, seller, date and buttons', (tester) async {
    serve([
      _summary('a'),
      _summary('b',
          status: BuyerOrderStatus.delivered,
          actions: const [OrderActions.track, TrackingCodes.confirmReceipt]),
      _summary('c', status: BuyerOrderStatus.completed, actions: const [OrderActions.rateSeller]),
    ]);
    await pump(tester);

    expect(find.text('My Orders'), findsOneWidget);
    expect(find.text('Order VX-a'), findsOneWidget);
    expect(find.text('In transit'), findsOneWidget);
    expect(find.text('Item a'), findsOneWidget);
    expect(find.text('Sold by Ravi'), findsNWidgets(3));
    expect(find.text('Ordered 28 Nov 2026'), findsNWidgets(3));
    expect(find.text('Track order'), findsNWidgets(2));
    expect(find.text('Confirm Delivery'), findsOneWidget);
    expect(find.text('Rate seller'), findsOneWidget);
  });

  testWidgets('a card opens the order details and its buttons open their screens', (tester) async {
    serve([
      _summary('b',
          status: BuyerOrderStatus.delivered,
          actions: const [OrderActions.track, TrackingCodes.confirmReceipt]),
      _summary('c', status: BuyerOrderStatus.completed, actions: const [OrderActions.rateSeller]),
    ]);
    await pump(tester);

    await tester.tap(find.text('Item b'));
    await tester.pumpAndSettle();
    expect(find.text('details b'), findsOneWidget);
    GoRouter.of(tester.element(find.text('details b'))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Track order'));
    await tester.pumpAndSettle();
    expect(find.text('tracking b'), findsOneWidget);
    GoRouter.of(tester.element(find.text('tracking b'))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirm Delivery'));
    await tester.pumpAndSettle();
    expect(find.text('receipt b'), findsOneWidget);
    GoRouter.of(tester.element(find.text('receipt b'))).pop();
    await tester.pumpAndSettle();

    await tester.tap(find.text('Rate seller'));
    await tester.pumpAndSettle();
    expect(find.text('This is coming soon'), findsOneWidget);
    // the list was read again after each screen
    verify(() => repository.orders(page: 0)).called(4);
  });

  testWidgets('says when there are no orders yet', (tester) async {
    serve(const []);
    await pump(tester);

    expect(find.text("You haven't placed any orders yet"), findsOneWidget);
  });

  testWidgets('shows an error with retry, then the orders', (tester) async {
    var calls = 0;
    when(() => repository.orders(page: 0)).thenAnswer((_) async {
      if (calls++ == 0) throw const ApiError(type: ApiErrorType.network, message: 'offline');
      return OrderSummaryPage(orders: [_summary('a')], page: 0, hasMore: false);
    });
    await pump(tester);

    expect(find.text('Could not load your orders'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Item a'), findsOneWidget);
  });

  testWidgets('loads the next page as the buyer scrolls, and keeps it on a failure',
      (tester) async {
    serve([for (var i = 0; i < 8; i++) _summary('p$i')], hasMore: true);
    when(() => repository.orders(page: 1)).thenAnswer(
        (_) async => OrderSummaryPage(orders: [_summary('last')], page: 1, hasMore: false));
    await pump(tester);

    await tester.scrollUntilVisible(find.text('Item last'), 400);

    verify(() => repository.orders(page: 1)).called(1);
  });

  testWidgets('a failed next page keeps the loaded orders', (tester) async {
    serve([for (var i = 0; i < 8; i++) _summary('p$i')], hasMore: true);
    when(() => repository.orders(page: 1))
        .thenThrow(const ApiError(type: ApiErrorType.network, message: 'offline'));
    await pump(tester);

    await tester.drag(find.byType(ListView), const Offset(0, -3000));
    await tester.pumpAndSettle();

    expect(find.text('Item p7'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('back returns to where the list was opened from', (tester) async {
    serve(const []);
    await pump(tester);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();

    expect(find.text('open'), findsOneWidget);
  });
}
