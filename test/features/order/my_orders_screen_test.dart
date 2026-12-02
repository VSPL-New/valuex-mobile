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
      counterpartyName: 'Ravi',
      buyerStatus: status,
      total: 1080,
      actions: actions,
    );

void main() {
  late _MockRepository repository;

  setUp(() => repository = _MockRepository());

  Future<void> pump(WidgetTester tester,
      {OrderListRole role = OrderListRole.buyer, Locale? locale, Size? size}) async {
    tester.view.physicalSize = size ?? const Size(1080, 2400);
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
        GoRoute(path: RouteNames.myOrders, builder: (context, state) => MyOrdersScreen(role: role)),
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
        locale: locale,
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

  /// The chips scroll sideways on a narrow phone, so the one wanted may need to be brought in.
  Future<void> choose(WidgetTester tester, String label) async {
    final chip = find.widgetWithText(ChoiceChip, label);
    await tester.ensureVisible(chip);
    await tester.pumpAndSettle();
    await tester.tap(chip);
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

  testWidgets('shows the five status chips with All selected', (tester) async {
    serve([_summary('a')]);
    await pump(tester);

    for (final label in ['All', 'Active', 'Completed', 'Cancelled', 'Returned']) {
      expect(find.widgetWithText(ChoiceChip, label), findsOneWidget);
    }
    expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'All')).selected, isTrue);
    expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Active')).selected, isFalse);
  });

  testWidgets('a chip shows only the orders of that status, and says when there are none',
      (tester) async {
    serve([_summary('a'), _summary('c', status: BuyerOrderStatus.completed)]);
    when(() => repository.orders(filter: OrderHistoryFilter.completed, page: 0)).thenAnswer(
        (_) async => OrderSummaryPage(
            orders: [_summary('c', status: BuyerOrderStatus.completed)], page: 0, hasMore: false));
    when(() => repository.orders(filter: OrderHistoryFilter.returned, page: 0))
        .thenAnswer((_) async => const OrderSummaryPage(orders: [], page: 0, hasMore: false));
    await pump(tester);

    await choose(tester, 'Completed');
    await tester.pumpAndSettle();
    expect(find.text('Item c'), findsOneWidget);
    expect(find.text('Item a'), findsNothing);
    expect(
        tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Completed')).selected, isTrue);

    await choose(tester, 'Returned');
    await tester.pumpAndSettle();
    expect(find.text('No returned orders'), findsOneWidget);
    expect(find.text("You haven't placed any orders yet"), findsNothing);

    await choose(tester, 'All');
    await tester.pumpAndSettle();
    expect(find.text('Item a'), findsOneWidget);
  });

  testWidgets('choosing the chip that is already selected reads nothing again', (tester) async {
    serve([_summary('a')]);
    await pump(tester);

    await choose(tester, 'All');
    await tester.pumpAndSettle();

    verify(() => repository.orders(page: 0)).called(1);
  });

  testWidgets('a failed chip shows the error with retry for that chip', (tester) async {
    serve([_summary('a')]);
    var calls = 0;
    when(() => repository.orders(filter: OrderHistoryFilter.cancelled, page: 0))
        .thenAnswer((_) async {
      if (calls++ == 0) throw const ApiError(type: ApiErrorType.network, message: 'offline');
      return OrderSummaryPage(
          orders: [_summary('x', status: BuyerOrderStatus.cancelled)], page: 0, hasMore: false);
    });
    await pump(tester);

    await choose(tester, 'Cancelled');
    await tester.pumpAndSettle();
    expect(find.text('Unable to load orders. Refresh'), findsOneWidget);
    expect(find.text('Item a'), findsNothing);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Item x'), findsOneWidget);
  });

  testWidgets('Sold Orders shows the buyer, no card buttons and its own empty text',
      (tester) async {
    when(() => repository.orders(role: OrderListRole.seller, page: 0)).thenAnswer((_) async =>
        OrderSummaryPage(orders: [_summary('s1', actions: const [])], page: 0, hasMore: false));
    when(() => repository.orders(
            role: OrderListRole.seller, filter: OrderHistoryFilter.returned, page: 0))
        .thenAnswer((_) async => const OrderSummaryPage(orders: [], page: 0, hasMore: false));
    await pump(tester, role: OrderListRole.seller);

    expect(find.text('Sold Orders'), findsOneWidget);
    expect(find.text('Bought by Ravi'), findsOneWidget);
    expect(find.text('Sold by Ravi'), findsNothing);
    expect(find.text('Track order'), findsNothing);
    expect(find.text('My Orders'), findsNothing);

    await choose(tester, 'Returned');
    await tester.pumpAndSettle();
    expect(find.text('No returned orders'), findsOneWidget);
  });

  testWidgets('Sold Orders says when nothing was sold yet', (tester) async {
    when(() => repository.orders(role: OrderListRole.seller, page: 0))
        .thenAnswer((_) async => const OrderSummaryPage(orders: [], page: 0, hasMore: false));
    await pump(tester, role: OrderListRole.seller);

    expect(find.text("You haven't sold anything yet"), findsOneWidget);
  });

  testWidgets('in Hindi at 200% text on a 320 px phone the chips and cards do not overflow',
      (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    serve([_summary('a'), _summary('b', status: BuyerOrderStatus.delivered)]);
    when(() => repository.orders(filter: OrderHistoryFilter.returned, page: 0))
        .thenAnswer((_) async => const OrderSummaryPage(orders: [], page: 0, hasMore: false));
    await pump(tester, locale: const Locale('hi'), size: const Size(960, 1920));

    expect(tester.takeException(), isNull);
    expect(find.text('सभी'), findsOneWidget);
    await choose(tester, 'वापस किए गए');
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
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

    expect(find.text('Unable to load orders. Refresh'), findsOneWidget);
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

    await tester.scrollUntilVisible(find.text('Item last'), 400,
        scrollable: find.descendant(of: find.byType(ListView), matching: find.byType(Scrollable)));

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
