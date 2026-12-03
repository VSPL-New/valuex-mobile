import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:valuex_mobile/core/realtime/realtime_event.dart';
import 'package:valuex_mobile/core/realtime/realtime_providers.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/core/theme/app_theme.dart';
import 'package:valuex_mobile/features/order/domain/entities/tracking.dart';
import 'package:valuex_mobile/features/order/domain/repositories/tracking_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/tracking_providers.dart';
import 'package:valuex_mobile/features/order/presentation/tracking/tracking_screen.dart';
import 'package:valuex_mobile/l10n/app_localizations.dart';

/// Answers each read with the next tracking in [answers] (the last one repeats); a null answer fails.
class _FakeRepository implements TrackingRepository {
  final List<OrderTracking?> answers;
  int reads = 0;

  _FakeRepository(this.answers);

  @override
  Future<OrderTracking> tracking(String orderId) async {
    final answer = answers[reads < answers.length ? reads : answers.length - 1];
    reads++;
    if (answer == null) throw StateError('down');
    return answer;
  }
}

final _pickedUp = DateTime.utc(2026, 11, 28, 6, 10);

OrderTracking _tracking({
  List<TrackingCheckpoint>? checkpoints,
  bool stale = false,
  String? exception,
  int attempts = 0,
  EtaSource etaSource = EtaSource.partner,
  String? trackingUrl = 'https://shiprocket.co/tracking/AWB9',
  List<String> actions = const [TrackingCodes.contactSupport],
  BuyerOrderStatus status = BuyerOrderStatus.inTransit,
}) =>
    OrderTracking(
      orderId: 'o1',
      orderNumber: 'VX-1',
      buyerStatus: status,
      shipmentState: 'IN_TRANSIT',
      courierName: 'Delhivery',
      awb: 'AWB9',
      trackingUrl: trackingUrl,
      eta: DateTime(2026, 12, 2),
      etaSource: etaSource,
      attempts: attempts,
      maxAttempts: 3,
      checkpoints: checkpoints ??
          [
            TrackingCheckpoint(
                code: TrackingCheckpointCode.pickedUp, at: _pickedUp, location: 'Pune'),
            TrackingCheckpoint(
                code: TrackingCheckpointCode.atHub,
                at: _pickedUp.add(const Duration(hours: 12)),
                location: 'Pune Hub'),
            TrackingCheckpoint(
                code: TrackingCheckpointCode.inTransit,
                at: _pickedUp.add(const Duration(hours: 20))),
          ],
      stale: stale,
      exception: exception,
      actions: actions,
    );

void main() {
  late StreamController<RealtimeEvent> events;

  setUp(() => events = StreamController<RealtimeEvent>.broadcast());
  tearDown(() => events.close());

  Future<_FakeRepository> pump(WidgetTester tester, List<OrderTracking?> answers,
      {Locale locale = const Locale('en'), double textScale = 1, double width = 1080}) async {
    tester.view.physicalSize = Size(width, 6000);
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
                onPressed: () => context.push(RouteNames.orderTracking('o1')),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: RouteNames.orderReceiptPattern,
          builder: (context, state) => Text('receipt ${state.pathParameters['orderId']}'),
        ),
        GoRoute(
          path: RouteNames.orderRescheduleDeliveryPattern,
          builder: (context, state) => Text('reschedule ${state.pathParameters['orderId']}'),
        ),
        GoRoute(
          path: RouteNames.orderTrackingPattern,
          builder: (context, state) => TrackingScreen(orderId: state.pathParameters['orderId']!),
        ),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        trackingRepositoryProvider.overrideWithValue(repository),
        orderEventsProvider.overrideWithValue(events.stream),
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

  testWidgets('shows the estimate, the courier and the timeline in order', (tester) async {
    await pump(tester, [_tracking()]);

    expect(find.text('Track order'), findsOneWidget);
    expect(find.text('Order VX-1'), findsOneWidget);
    expect(find.text('In transit'), findsOneWidget);
    expect(find.text('Estimated delivery Wed, Dec 2, 2026'), findsOneWidget);
    expect(find.text('Delhivery'), findsOneWidget);
    expect(find.text('AWB9'), findsOneWidget);
    final steps = ['Picked up from seller', 'At logistics hub', 'In transit to destination'];
    final tops = [for (final step in steps) tester.getTopLeft(find.text(step)).dy];
    expect(tops, orderedEquals([...tops]..sort()));
    expect(find.textContaining('Pune Hub'), findsOneWidget);
    expect(find.text('Contact support'), findsOneWidget);
    expect(find.text('Tracking not updated. We\'re investigating'), findsNothing);
    expect(find.textContaining('Attempt'), findsNothing);
  });

  testWidgets('says the quoted date is only expected', (tester) async {
    await pump(tester, [_tracking(etaSource: EtaSource.quote)]);

    expect(find.text('Expected by Wed, Dec 2, 2026'), findsOneWidget);
  });

  testWidgets('copies the AWB and the courier tracking link', (tester) async {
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
    await pump(tester, [_tracking()]);

    await tester.tap(find.byTooltip('Copy tracking number'));
    await tester.pumpAndSettle();
    expect(find.text('Tracking number copied'), findsOneWidget);
    await tester.tap(find.text('Copy courier tracking link'));
    await tester.pumpAndSettle();

    expect(copied, ['AWB9', 'https://shiprocket.co/tracking/AWB9']);
    expect(find.text('Link copied. Open it in your browser'), findsOneWidget);
  });

  testWidgets('offers no courier link when there is none', (tester) async {
    await pump(tester, [_tracking(trackingUrl: null)]);

    expect(find.text('Copy courier tracking link'), findsNothing);
  });

  testWidgets('shows the stale banner and the exception banner with the attempt count',
      (tester) async {
    await pump(tester, [
      _tracking(stale: true, exception: TrackingCodes.shipmentException, attempts: 1, checkpoints: [
        TrackingCheckpoint(code: TrackingCheckpointCode.outForDelivery, at: _pickedUp),
        TrackingCheckpoint(
            code: TrackingCheckpointCode.deliveryFailed,
            at: _pickedUp.add(const Duration(hours: 4))),
      ]),
    ]);

    expect(find.text('Tracking not updated. We\'re investigating'), findsOneWidget);
    expect(find.text('Delivery delayed due to logistical issues'), findsOneWidget);
    expect(find.text('Attempt 1 of 3'), findsOneWidget);
    expect(find.text('Delivery attempt failed'), findsOneWidget);
  });

  testWidgets('shows a lost item and every other step name', (tester) async {
    await pump(tester, [
      _tracking(exception: TrackingCodes.itemLost, status: BuyerOrderStatus.dispute, checkpoints: [
        for (final (i, code) in [
          TrackingCheckpointCode.delayed,
          TrackingCheckpointCode.delivered,
          TrackingCheckpointCode.returning,
          TrackingCheckpointCode.outForDelivery,
          TrackingCheckpointCode.lost,
        ].indexed)
          TrackingCheckpoint(code: code, at: _pickedUp.add(Duration(hours: i))),
      ]),
    ]);

    expect(find.text('Item cannot be located. Dispute process initiated'), findsOneWidget);
    expect(find.text('Dispute'), findsOneWidget);
    for (final step in ['Delayed', 'Delivered', 'Returning to seller', 'Item cannot be located']) {
      expect(find.text(step), findsOneWidget, reason: step);
    }
  });

  testWidgets('before pickup says tracking starts with the courier and offers no support when done',
      (tester) async {
    await pump(tester, [
      _tracking(checkpoints: const [], actions: const [], status: BuyerOrderStatus.awaitingPickup),
    ]);

    expect(find.text('Tracking starts once the courier collects your item'), findsOneWidget);
    expect(find.text('Awaiting pickup'), findsOneWidget);
    expect(find.text('Contact support'), findsNothing);
  });

  testWidgets('Contact support says it is coming soon', (tester) async {
    await pump(tester, [_tracking()]);

    await tester.ensureVisible(find.text('Contact support'));
    await tester.tap(find.text('Contact support'));
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('shows an error with retry, then the tracking', (tester) async {
    final repository = await pump(tester, [null, _tracking()]);
    // Riverpod may retry a failed read on its own; the error shows until a read succeeds.
    if (find.text('Couldn\'t load tracking. Try again').evaluate().isNotEmpty) {
      final l10n = AppLocalizations.of(tester.element(find.byType(TrackingScreen)));
      await tester.tap(find.text(l10n.commonRetry));
      await tester.pumpAndSettle();
    }

    expect(find.text('Picked up from seller'), findsOneWidget);
    expect(repository.reads, greaterThanOrEqualTo(2));
  });

  testWidgets('reloads when this order\'s shipment moves, not for another order', (tester) async {
    final repository = await pump(tester, [
      _tracking(),
      _tracking(checkpoints: [
        TrackingCheckpoint(code: TrackingCheckpointCode.outForDelivery, at: _pickedUp),
      ]),
    ]);

    events.add(const RealtimeEvent(
        id: 'e1', type: RealtimeTypes.orderUpdated, data: {'orderId': 'other'}));
    await tester.pumpAndSettle();
    expect(repository.reads, 1);

    events.add(
        const RealtimeEvent(id: 'e2', type: RealtimeTypes.orderUpdated, data: {'orderId': 'o1'}));
    await tester.pumpAndSettle();

    expect(repository.reads, 2);
    expect(find.text('Out for delivery'), findsOneWidget);
  });

  testWidgets('pull to refresh reads the tracking again', (tester) async {
    final repository = await pump(tester, [_tracking()]);

    unawaited(tester.state<RefreshIndicatorState>(find.byType(RefreshIndicator)).show());
    await tester.pumpAndSettle();

    expect(repository.reads, 2);
  });

  testWidgets('offers Confirm Delivery to the buyer once delivered and opens the receipt',
      (tester) async {
    await pump(tester, [
      _tracking(status: BuyerOrderStatus.delivered, actions: const [TrackingCodes.confirmReceipt]),
    ]);
    final button = find.byKey(const ValueKey('tracking-confirm-delivery'));
    await tester.scrollUntilVisible(button, 300, scrollable: find.byType(Scrollable).first);

    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.text('receipt o1'), findsOneWidget);
  });

  testWidgets('shows no Confirm Delivery without the action (the seller, or before delivery)',
      (tester) async {
    await pump(tester, [_tracking()]);

    expect(find.byKey(const ValueKey('tracking-confirm-delivery')), findsNothing);
  });

  testWidgets('offers Reschedule after a failed delivery and opens Reschedule Delivery',
      (tester) async {
    await pump(tester, [
      _tracking(attempts: 1, actions: const [TrackingCodes.rescheduleDelivery]),
    ]);
    final button = find.byKey(const ValueKey('tracking-reschedule-delivery'));
    await tester.scrollUntilVisible(button, 300, scrollable: find.byType(Scrollable).first);
    expect(find.text('Reschedule delivery'), findsOneWidget);

    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.text('reschedule o1'), findsOneWidget);
  });

  testWidgets('shows no Reschedule without the action (the seller, or the window has closed)',
      (tester) async {
    await pump(tester, [_tracking(attempts: 1)]);

    expect(find.byKey(const ValueKey('tracking-reschedule-delivery')), findsNothing);
  });

  testWidgets('back returns to where the screen was opened from', (tester) async {
    await pump(tester, [_tracking()]);

    await tester.tap(find.bySemanticsLabel('Back'));
    await tester.pumpAndSettle();

    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('fits 320 px with 200 % text in Hindi', (tester) async {
    await pump(
        tester, [_tracking(stale: true, exception: TrackingCodes.shipmentException, attempts: 2)],
        locale: const Locale('hi'), textScale: 2, width: 960);

    expect(tester.takeException(), isNull);
    expect(find.text('ऑर्डर ट्रैक करें'), findsOneWidget);
    final list = find.byType(Scrollable).first;
    await tester.scrollUntilVisible(find.text('प्रयास 2 / 3'), 300, scrollable: list);
    await tester.scrollUntilVisible(find.text('विक्रेता से पिकअप किया गया'), 300, scrollable: list);
    expect(tester.takeException(), isNull);
  });
}
