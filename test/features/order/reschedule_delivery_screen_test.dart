import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/core/theme/app_theme.dart';
import 'package:valuex_mobile/core/widgets/square_back_button.dart';
import 'package:valuex_mobile/features/order/domain/entities/delivery_reschedule.dart';
import 'package:valuex_mobile/features/order/domain/entities/pickup.dart';
import 'package:valuex_mobile/features/order/domain/entities/tracking.dart';
import 'package:valuex_mobile/features/order/domain/repositories/delivery_reschedule_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/delivery_reschedule_providers.dart';
import 'package:valuex_mobile/features/order/presentation/reschedule/reschedule_delivery_screen.dart';
import 'package:valuex_mobile/l10n/app_localizations.dart';

const _slots = [
  PickupSlotOption(code: PickupSlotCode.morning, from: '10:00', to: '13:00'),
  PickupSlotOption(code: PickupSlotCode.afternoon, from: '13:00', to: '16:00'),
  PickupSlotOption(code: PickupSlotCode.evening, from: '16:00', to: '19:00'),
];

DeliveryRescheduleOptions _options({
  int attempts = 1,
  bool finalAttempt = false,
  DeliveryFailureReason reason = DeliveryFailureReason.buyerUnavailable,
}) =>
    DeliveryRescheduleOptions(
      orderId: 'o1',
      orderNumber: 'VX-1',
      attempts: attempts,
      maxAttempts: 3,
      finalAttempt: finalAttempt,
      respondBy: DateTime(2026, 12, 2, 16, 30),
      reason: reason,
      dates: [for (var day = 2; day <= 8; day++) DateTime(2026, 12, day)],
      slots: _slots,
      address: const RescheduleAddress(
          line1: '12 MG Road', line2: 'Flat 2', city: 'Pune', state: 'MH', pincode: '411001'),
      maskedPhone: '98XXXX3210',
    );

ApiError _error(String code, {ApiErrorType type = ApiErrorType.business}) =>
    ApiError(type: type, message: code, code: code);

class _FakeRepository implements DeliveryRescheduleRepository {
  DeliveryRescheduleOptions? options_;
  ApiError? loadError;
  ApiError? submitError;
  final List<DeliveryRescheduleRequest> requests = [];

  _FakeRepository(this.options_);

  @override
  Future<DeliveryRescheduleOptions> options(String orderId) async {
    if (loadError != null) throw loadError!;
    return options_!;
  }

  @override
  Future<OrderTracking> reschedule(String orderId, DeliveryRescheduleRequest request) async {
    requests.add(request);
    if (submitError != null) throw submitError!;
    return OrderTracking(orderId: orderId, eta: request.date, etaSource: EtaSource.partner);
  }
}

void main() {
  Future<_FakeRepository> pump(
    WidgetTester tester,
    _FakeRepository repository, {
    Locale locale = const Locale('en'),
    double textScale = 1,
    double width = 1080,
  }) async {
    tester.view.physicalSize = Size(width, 7000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: RouteNames.orderRescheduleDelivery('o1'),
      routes: [
        GoRoute(
          path: RouteNames.orderRescheduleDeliveryPattern,
          builder: (context, state) =>
              RescheduleDeliveryScreen(orderId: state.pathParameters['orderId']!),
        ),
        GoRoute(
          path: RouteNames.orderTrackingPattern,
          builder: (context, state) => Text('tracking ${state.pathParameters['orderId']}'),
        ),
        GoRoute(path: RouteNames.home, builder: (context, state) => const Text('home')),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [deliveryRescheduleRepositoryProvider.overrideWithValue(repository)],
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
    return repository;
  }

  Finder confirm() => find.byKey(const ValueKey('reschedule-confirm'));

  Future<void> choose(WidgetTester tester, {String day = '3', String slot = 'Evening'}) async {
    await tester.tap(find.text(day).first);
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text(slot));
    await tester.tap(find.text(slot));
    await tester.pumpAndSettle();
  }

  Future<void> submit(WidgetTester tester) async {
    await tester.ensureVisible(confirm());
    await tester.tap(confirm());
    await tester.pumpAndSettle();
  }

  bool confirmEnabled(WidgetTester tester) =>
      tester
          .widget<InkWell>(find.descendant(of: confirm(), matching: find.byType(InkWell)))
          .onTap !=
      null;

  testWidgets('shows the reason, the attempt progress, the deadline and the 7 offered days',
      (tester) async {
    final semantics = tester.ensureSemantics();
    await pump(tester, _FakeRepository(_options()));

    expect(find.text('Reschedule delivery'), findsOneWidget);
    expect(find.text('Order VX-1'), findsOneWidget);
    expect(find.text("The courier couldn't reach you"), findsOneWidget);
    expect(find.text('Attempt 1 of 3'), findsOneWidget);
    final progress = tester.widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator));
    expect(progress.value, closeTo(1 / 3, 0.001));
    expect(tester.getSemantics(find.byType(LinearProgressIndicator)),
        containsSemantics(label: 'Attempt 1 of 3'));
    semantics.dispose();
    expect(find.textContaining('Choose a new date by 2 Dec, 4:30 PM'), findsOneWidget);
    expect(find.text('This is your last delivery attempt'), findsNothing);
    for (var day = 2; day <= 8; day++) {
      expect(find.text('$day'), findsWidgets);
    }
    expect(find.text('9'), findsNothing);
    expect(find.text('Morning'), findsOneWidget);
    expect(find.text('The courier will try to come at this time'), findsOneWidget);
    expect(find.text('12 MG Road, Pune, 411001'), findsOneWidget);
  });

  testWidgets('warns when the next attempt is the last', (tester) async {
    await pump(tester, _FakeRepository(_options(attempts: 2, finalAttempt: true)));

    expect(find.text('Attempt 2 of 3'), findsOneWidget);
    expect(find.text('This is your last delivery attempt'), findsOneWidget);
  });

  testWidgets('puts the address first when the courier could not find it', (tester) async {
    await pump(tester, _FakeRepository(_options(reason: DeliveryFailureReason.addressIssue)));

    expect(find.text("The courier couldn't find your address"), findsOneWidget);
    expect(tester.getTopLeft(find.text('Delivery address')).dy,
        lessThan(tester.getTopLeft(find.text('Choose a date')).dy));
  });

  testWidgets('names a refusal and any other reason', (tester) async {
    await pump(tester, _FakeRepository(_options(reason: DeliveryFailureReason.refused)));
    expect(find.text('The delivery was refused'), findsOneWidget);
    expect(tester.getTopLeft(find.text('Choose a date')).dy,
        lessThan(tester.getTopLeft(find.text('Delivery address')).dy));
  });

  testWidgets('says the attempt failed when the courier gave no known reason', (tester) async {
    await pump(tester, _FakeRepository(_options(reason: DeliveryFailureReason.other)));
    expect(find.text('The delivery attempt failed'), findsOneWidget);
  });

  testWidgets('needs a date and a slot, then shows the new estimate and opens tracking',
      (tester) async {
    final repository = await pump(tester, _FakeRepository(_options()));
    expect(confirmEnabled(tester), isFalse);

    await choose(tester);
    expect(confirmEnabled(tester), isTrue);
    await tester.enterText(find.byKey(const ValueKey('reschedule-landmark')), 'Temple');
    await submit(tester);

    final request = repository.requests.single;
    expect(request.date, DateTime(2026, 12, 3));
    expect(request.slot, PickupSlotCode.evening);
    expect(request.landmark, 'Temple');
    expect(request.phone, isNull);
    expect(find.text('Delivery rescheduled'), findsOneWidget);
    expect(find.text('Expected on Thu, Dec 3, 2026'), findsOneWidget);

    await tester.tap(find.text('Track order'));
    await tester.pumpAndSettle();
    expect(find.text('tracking o1'), findsOneWidget);
  });

  testWidgets('refuses a phone that is not a 10-digit mobile number', (tester) async {
    final repository = await pump(tester, _FakeRepository(_options()));
    await choose(tester);

    await tester.enterText(find.byKey(const ValueKey('reschedule-phone')), '12345');
    await submit(tester);

    expect(find.text('Enter a 10-digit mobile number'), findsOneWidget);
    expect(repository.requests, isEmpty);

    await tester.enterText(find.byKey(const ValueKey('reschedule-phone')), '9123456780');
    await submit(tester);
    expect(repository.requests.single.phone, '9123456780');
  });

  testWidgets('says the time is unavailable when the courier refuses it, and stays',
      (tester) async {
    final repository = _FakeRepository(_options())
      ..submitError = _error(RescheduleErrors.invalidTime, type: ApiErrorType.validation);
    await pump(tester, repository);
    await choose(tester);

    await submit(tester);

    expect(find.text('Selected time unavailable'), findsOneWidget);
    expect(find.text('Choose a date'), findsOneWidget);
  });

  testWidgets('asks to try again when the courier cannot be reached', (tester) async {
    final repository = _FakeRepository(_options())
      ..submitError = _error(RescheduleErrors.logisticsUnavailable, type: ApiErrorType.server);
    await pump(tester, repository);
    await choose(tester);

    await submit(tester);

    expect(find.text("We couldn't reach the courier. Try again"), findsOneWidget);
  });

  testWidgets('says the courier will try again by itself once the window has closed',
      (tester) async {
    final repository = _FakeRepository(_options())..loadError = _error(RescheduleErrors.notAllowed);
    await pump(tester, repository);

    expect(find.text('The time to choose has passed. The courier will try again automatically'),
        findsOneWidget);
    expect(find.text('Choose a date'), findsNothing);
    await tester.tap(find.text('Track order'));
    await tester.pumpAndSettle();
    expect(find.text('tracking o1'), findsOneWidget);
  });

  testWidgets('shows the return and refund when the window closed while choosing', (tester) async {
    final repository = _FakeRepository(_options())
      ..submitError = _error(RescheduleErrors.maxAttemptsReached);
    await pump(tester, repository);
    await choose(tester);

    await submit(tester);

    expect(find.text('Item returned to seller. Refund initiated'), findsOneWidget);
    expect(find.byType(SnackBar), findsNothing);
  });

  testWidgets('shows a load error with retry, and not found for another order', (tester) async {
    final repository = _FakeRepository(_options())
      ..loadError = _error('ERROR_NETWORK', type: ApiErrorType.network);
    await pump(tester, repository);
    expect(find.text("Couldn't load the delivery options. Try again"), findsOneWidget);

    repository.loadError = null;
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Choose a date'), findsOneWidget);
  });

  testWidgets('says the order was not found', (tester) async {
    await pump(tester, _FakeRepository(null)..loadError = _error(RescheduleErrors.notFound));

    expect(find.text('This order was not found'), findsOneWidget);
  });

  testWidgets('back goes home when the screen was opened from a notification', (tester) async {
    await pump(tester, _FakeRepository(_options()));

    await tester.tap(find.byType(SquareBackButton));
    await tester.pumpAndSettle();

    expect(find.text('home'), findsOneWidget);
  });

  testWidgets('fits 320 px with 200 % text in Hindi', (tester) async {
    await pump(tester, _FakeRepository(_options(finalAttempt: true)),
        locale: const Locale('hi'), textScale: 2, width: 960);

    expect(tester.takeException(), isNull);
    expect(find.text('डिलीवरी का समय बदलें'), findsOneWidget);
    expect(find.text('यह डिलीवरी का आपका आखिरी प्रयास है'), findsOneWidget);
  });
}
