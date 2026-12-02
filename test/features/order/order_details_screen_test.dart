import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/core/realtime/realtime_event.dart';
import 'package:valuex_mobile/core/realtime/realtime_providers.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/core/theme/app_theme.dart';
import 'package:valuex_mobile/features/chat/data/chat_repository.dart';
import 'package:valuex_mobile/features/order/domain/entities/order_detail.dart';
import 'package:valuex_mobile/features/order/domain/entities/tracking.dart';
import 'package:valuex_mobile/features/order/domain/repositories/order_detail_repository.dart';
import 'package:valuex_mobile/features/order/presentation/details/order_details_screen.dart';
import 'package:valuex_mobile/features/order/presentation/details/order_details_text.dart';
import 'package:valuex_mobile/features/order/presentation/providers/order_detail_providers.dart';
import 'package:valuex_mobile/l10n/app_localizations.dart';
import 'package:valuex_mobile/l10n/app_localizations_en.dart';

import '../chat/chat_fixtures.dart';

/// Answers each read with the next order in [answers] (the last one repeats); a null answer fails.
class _FakeRepository implements OrderDetailRepository {
  final List<OrderDetail?> answers;
  int reads = 0;

  _FakeRepository(this.answers);

  @override
  Future<OrderDetail> detail(String orderId) async {
    final answer = answers[reads < answers.length ? reads : answers.length - 1];
    reads++;
    if (answer == null) throw StateError('down');
    return answer;
  }

  @override
  Future<OrderSummaryPage> orders({
    OrderListRole role = OrderListRole.buyer,
    OrderHistoryFilter filter = OrderHistoryFilter.all,
    int page = 0,
  }) =>
      throw UnimplementedError();
}

final _now = DateTime(2026, 12, 1, 10);
final _created = DateTime(2026, 11, 29, 9);

List<OrderProgressStep> _steps(int current, {bool pickup = false}) {
  final steps = pickup
      ? const [
          OrderStep.ordered,
          OrderStep.readyForPickup,
          OrderStep.collected,
          OrderStep.completed
        ]
      : const [OrderStep.ordered, OrderStep.shipped, OrderStep.inTransit, OrderStep.delivered];
  return [
    for (final (index, step) in steps.indexed)
      OrderProgressStep(
        step: step,
        state: index < current || index == steps.length - 1 && index == current
            ? OrderStepState.done
            : index == current
                ? OrderStepState.current
                : OrderStepState.todo,
        at: index <= current ? _created.add(Duration(hours: index)) : null,
        location: index == 1 ? 'Pune' : null,
      ),
  ];
}

OrderDetail _order({
  OrderViewer viewer = OrderViewer.buyer,
  BuyerOrderStatus status = BuyerOrderStatus.inTransit,
  bool selfPickup = false,
  bool escrow = true,
  int current = 2,
  DateTime? eta,
  List<String> actions = const [OrderActions.track, OrderActions.contactSeller],
  bool stale = false,
  String? exception,
  OrderPayment? payment,
  List<OrderPhoto> sellerProofs = const [],
  List<OrderPhoto> buyerProofs = const [],
  bool verified = true,
}) =>
    OrderDetail(
      orderId: 'o1',
      orderNumber: 'VX-1',
      createdAt: _created,
      viewer: viewer,
      buyerStatus: status,
      selfPickup: selfPickup,
      escrowProtected: escrow,
      item: const OrderItemSummary(
          listingId: 'l1', title: 'iPhone 13', price: 42999, condition: 'LIKE_NEW'),
      counterparty: OrderParty(
          id: 'p1', displayName: viewer == OrderViewer.buyer ? 'Ravi' : 'Asha', verified: verified),
      progress: _steps(current, pickup: selfPickup),
      eta: eta ?? DateTime(2026, 12, 2),
      timeline: [
        OrderTimelineEntry(status: BuyerOrderStatus.awaitingPickup, at: _created),
        OrderTimelineEntry(
            status: BuyerOrderStatus.pickedUp, at: _created.add(const Duration(hours: 1))),
      ],
      shipment: selfPickup ? null : const OrderShipment(courierName: 'Delhivery', awb: 'AWB9'),
      address: const OrderAddress(name: 'Asha', phone: '98XXXX3210', lines: ['12 MG Road']),
      payment: payment ??
          OrderPayment(itemPrice: 1000, shipping: 60, fees: 20, total: 1080, paidAt: _created),
      sellerProofs: sellerProofs,
      buyerProofs: buyerProofs,
      stale: stale,
      exception: exception,
      actions: actions,
    );

void main() {
  late StreamController<RealtimeEvent> events;
  late MockChatRepository chat;

  setUp(() {
    events = StreamController<RealtimeEvent>.broadcast();
    chat = MockChatRepository();
  });
  tearDown(() => events.close());

  Future<_FakeRepository> pump(WidgetTester tester, List<OrderDetail?> answers,
      {Locale locale = const Locale('en'), double textScale = 1, double width = 1080}) async {
    tester.view.physicalSize = Size(width, 8000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final repository = _FakeRepository(answers);
    final router = GoRouter(
      initialLocation: '/start',
      routes: [
        GoRoute(
          path: '/start',
          builder: (context, state) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => context.push(RouteNames.orderDetails('o1')),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: RouteNames.orderDetailsPattern,
          builder: (context, state) =>
              OrderDetailsScreen(orderId: state.pathParameters['orderId']!, now: () => _now),
        ),
        GoRoute(
          path: RouteNames.orderTrackingPattern,
          builder: (context, state) => Text('tracking ${state.pathParameters['orderId']}'),
        ),
        GoRoute(
          path: RouteNames.orderReceiptPattern,
          builder: (context, state) => Text('receipt ${state.pathParameters['orderId']}'),
        ),
        GoRoute(
          path: '${RouteNames.chatThreadBase}/:threadId',
          builder: (context, state) => Text('chat ${state.pathParameters['threadId']}'),
        ),
        GoRoute(path: RouteNames.home, builder: (context, state) => const Text('home')),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        orderDetailRepositoryProvider.overrideWithValue(repository),
        orderEventsProvider.overrideWithValue(events.stream),
        chatRepositoryProvider.overrideWithValue(chat),
      ],
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return repository;
  }

  testWidgets('shows the buyer the whole order as in Make', (tester) async {
    await pump(tester, [_order()]);

    expect(find.text('Order details'), findsOneWidget);
    expect(find.text('Order VX-1'), findsOneWidget);
    expect(find.text('In transit'), findsWidgets);
    expect(find.text('Arriving tomorrow'), findsOneWidget);
    for (final step in ['Ordered', 'Shipped', 'Delivered']) {
      expect(find.text(step), findsOneWidget);
    }
    expect(find.textContaining('Pune'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp('^In transit, Current step')), findsOneWidget);
    expect(find.text('Track live shipment'), findsOneWidget);
    expect(find.text('Delhivery · AWB AWB9'), findsOneWidget);
    expect(find.text('PRE-OWNED · LIKE NEW'), findsOneWidget);
    expect(find.text('iPhone 13'), findsOneWidget);
    expect(find.text('Qty 1 · Shipping included'), findsOneWidget);
    expect(find.text('Payment protected'), findsOneWidget);
    expect(find.text('IN ESCROW'), findsOneWidget);
    expect(find.text('Sold by'), findsOneWidget);
    expect(find.text('Ravi'), findsOneWidget);
    expect(find.bySemanticsLabel(RegExp(r'Ravi\nVerified')), findsOneWidget);
    expect(find.text('Chat'), findsOneWidget);
    expect(find.text('Delivery address'), findsOneWidget);
    expect(find.text('Asha · 98XXXX3210'), findsOneWidget);
    expect(find.text('Payment summary'), findsOneWidget);
    expect(find.text('Fees'), findsOneWidget);
    expect(find.text('Paid on 29 Nov 2026'), findsOneWidget);
    expect(find.text('Order timeline'), findsOneWidget);
    expect(find.text('Awaiting pickup'), findsOneWidget);
    expect(find.text('Report an issue'), findsOneWidget);
    expect(find.text('Get help'), findsOneWidget);
    expect(find.text('Confirm Delivery'), findsNothing);
    expect(find.text("Seller's packing photos"), findsNothing);
  });

  testWidgets('Track live shipment opens the tracking', (tester) async {
    await pump(tester, [_order()]);

    await tester.tap(find.text('Track live shipment'));
    await tester.pumpAndSettle();

    expect(find.text('tracking o1'), findsOneWidget);
  });

  testWidgets('copies the order number', (tester) async {
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform,
        (call) async {
      if (call.method == 'Clipboard.setData') {
        copied.add((call.arguments as Map)['text'] as String);
      }
      return null;
    });
    addTearDown(() => tester.binding.defaultBinaryMessenger
        .setMockMethodCallHandler(SystemChannels.platform, null));
    await pump(tester, [_order()]);

    await tester.tap(find.byKey(const ValueKey('order-copy-number')));
    await tester.pumpAndSettle();

    expect(copied, ['VX-1']);
    expect(find.text('Order number copied'), findsOneWidget);
  });

  testWidgets('Chat opens the conversation about the item, or says why not', (tester) async {
    when(() => chat.open('l1'))
        .thenAnswer((_) async => OpenedChat(thread: thread(id: 't9'), created: false));
    await pump(tester, [_order()]);

    await tester.tap(find.byKey(const ValueKey('order-chat')));
    await tester.pumpAndSettle();
    expect(find.text('chat t9'), findsOneWidget);

    when(() => chat.open('l1'))
        .thenThrow(const ApiError(type: ApiErrorType.network, message: 'offline'));
    GoRouter.of(tester.element(find.text('chat t9'))).pop();
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const ValueKey('order-chat')));
    await tester.pumpAndSettle();
    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('offers Confirm Delivery once delivered and opens the receipt', (tester) async {
    await pump(tester, [
      _order(
        status: BuyerOrderStatus.delivered,
        current: 3,
        actions: const [OrderActions.track, TrackingCodes.confirmReceipt],
        sellerProofs: const [OrderPhoto('https://m/1')],
      ),
    ]);

    expect(find.text('Arriving tomorrow'), findsNothing);
    expect(find.text("Seller's packing photos"), findsOneWidget);
    await tester.tap(find.text('Confirm Delivery'));
    await tester.pumpAndSettle();

    expect(find.text('receipt o1'), findsOneWidget);
  });

  testWidgets('a completed order offers Rate seller, which is coming soon', (tester) async {
    await pump(tester, [
      _order(
          status: BuyerOrderStatus.completed,
          current: 3,
          actions: const [OrderActions.rateSeller, OrderActions.contactSeller]),
    ]);

    expect(find.text('Track live shipment'), findsNothing);
    await tester.tap(find.text('Rate seller'));
    await tester.pumpAndSettle();

    expect(find.text('This is coming soon'), findsOneWidget);
  });

  testWidgets('a Pay at Pickup order is not protected and shows the pickup steps', (tester) async {
    await pump(tester, [
      _order(
        selfPickup: true,
        escrow: false,
        current: 1,
        status: BuyerOrderStatus.pendingPickupPayment,
        actions: const [OrderActions.contactSeller],
        payment: const OrderPayment(itemPrice: 1000, shipping: 0, fees: 0, total: 1000),
        verified: false,
      ),
    ]);

    expect(find.text('Not protected by escrow'), findsOneWidget);
    expect(find.text('Ready for pickup'), findsOneWidget);
    expect(find.text('Collected'), findsOneWidget);
    expect(find.text('Pickup address'), findsOneWidget);
    expect(find.text('Qty 1 · Self pickup'), findsOneWidget);
    expect(find.text('Free'), findsOneWidget);
    expect(find.text('Fees'), findsNothing);
    expect(find.text('Pay at pickup'), findsWidgets);
    expect(find.text('Arriving tomorrow'), findsNothing);
    expect(find.text('Track live shipment'), findsNothing);
    expect(find.byIcon(Icons.verified), findsNothing);
  });

  testWidgets('the seller sees the buyer and their photos, without Chat', (tester) async {
    await pump(tester, [
      _order(
        viewer: OrderViewer.seller,
        status: BuyerOrderStatus.completed,
        current: 3,
        actions: const [OrderActions.track],
        buyerProofs: const [OrderPhoto('https://m/9')],
        verified: false,
      ),
    ]);

    expect(find.text('Bought by'), findsOneWidget);
    expect(find.text("Buyer's photos on receipt"), findsOneWidget);
    expect(find.text('Chat'), findsNothing);
    expect(find.textContaining('held safely'), findsOneWidget);
  });

  testWidgets('shows the stale and exception banners with Contact support', (tester) async {
    await pump(tester, [
      _order(
        stale: true,
        exception: TrackingCodes.shipmentException,
        actions: const [OrderActions.track, TrackingCodes.contactSupport],
      ),
    ]);

    expect(find.text("Tracking not updated. We're investigating"), findsOneWidget);
    expect(find.text('Delivery delayed due to logistical issues'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('order-contact-support')));
    await tester.pumpAndSettle();
    expect(find.text('This is coming soon'), findsOneWidget);
  });

  testWidgets('invoice, Report an issue and Get help are coming soon', (tester) async {
    await pump(tester, [_order()]);

    for (final label in ['Download invoice', 'Report an issue', 'Get help']) {
      await tester.tap(find.text(label));
      await tester.pumpAndSettle();
      expect(find.text('This is coming soon'), findsOneWidget, reason: label);
      ScaffoldMessenger.of(tester.element(find.byType(ListView))).hideCurrentSnackBar();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('shows an error with retry, then the order', (tester) async {
    final repository = await pump(tester, [null, _order()]);

    expect(find.text('Could not load this order'), findsOneWidget);
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('iPhone 13'), findsOneWidget);
    expect(repository.reads, 2);
  });

  testWidgets('reloads when this order moves, not for another order', (tester) async {
    final repository =
        await pump(tester, [_order(), _order(status: BuyerOrderStatus.outForDelivery)]);

    events.add(
        const RealtimeEvent(id: 'e1', type: RealtimeTypes.orderUpdated, data: {'orderId': 'o9'}));
    await tester.pumpAndSettle();
    expect(repository.reads, 1);

    events.add(
        const RealtimeEvent(id: 'e2', type: RealtimeTypes.orderUpdated, data: {'orderId': 'o1'}));
    await tester.pumpAndSettle();
    expect(repository.reads, 2);
    expect(find.text('Out for delivery'), findsOneWidget);
  });

  testWidgets('pull to refresh reads the order again', (tester) async {
    final repository = await pump(tester, [_order()]);

    unawaited(tester.state<RefreshIndicatorState>(find.byType(RefreshIndicator)).show());
    await tester.pumpAndSettle();

    expect(repository.reads, 2);
  });

  testWidgets('back returns to where the screen was opened from', (tester) async {
    await pump(tester, [_order()]);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();

    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('fits 320 px with 200 % text in Hindi', (tester) async {
    await pump(
        tester,
        [
          _order(stale: true, actions: const [OrderActions.track, TrackingCodes.contactSupport])
        ],
        locale: const Locale('hi'),
        textScale: 2,
        width: 960);

    expect(tester.takeException(), isNull);
    expect(find.text('ऑर्डर का विवरण'), findsOneWidget);
  });

  test('says when the item arrives by date only', () {
    final l10n = AppLocalizationsEn();
    expect(arrivingText(l10n, 'en', DateTime(2026, 12, 1), _now), 'Arriving today');
    expect(arrivingText(l10n, 'en', DateTime(2026, 11, 30), _now), 'Arriving today');
    expect(arrivingText(l10n, 'en', DateTime(2026, 12, 2), _now), 'Arriving tomorrow');
    expect(arrivingText(l10n, 'en', DateTime(2026, 12, 5), _now), 'Arriving Dec 5');
  });

  test('names the condition, with Pre-owned unless new', () {
    final l10n = AppLocalizationsEn();
    expect(conditionLine(l10n, 'GOOD'), 'PRE-OWNED · GOOD');
    expect(conditionLine(l10n, 'NEW'), 'NEW');
    expect(conditionLine(l10n, 'MINT'), isNull);
    expect(conditionLine(l10n, null), isNull);
  });
}
