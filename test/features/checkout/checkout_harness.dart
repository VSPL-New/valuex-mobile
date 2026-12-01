import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/realtime/realtime_providers.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/core/theme/app_theme.dart';
import 'package:valuex_mobile/features/cart/data/cart_repository.dart';
import 'package:valuex_mobile/features/checkout/data/checkout_repository.dart';
import 'package:valuex_mobile/features/checkout/domain/checkout.dart';
import 'package:valuex_mobile/features/checkout/presentation/checkout_screen.dart';
import 'package:valuex_mobile/features/checkout/presentation/order_confirmation_screen.dart';
import 'package:valuex_mobile/features/checkout/presentation/providers/checkout_notifier.dart';
import 'package:valuex_mobile/features/payment/data/payment_repository.dart';
import 'package:valuex_mobile/features/payment/presentation/payment_flow.dart';
import 'package:valuex_mobile/l10n/app_localizations.dart';

import '../../core/realtime/realtime_fakes.dart';
import '../cart/cart_fixtures.dart';
import 'checkout_fixtures.dart';

/// The checkout screens inside a router with stand-ins for the screens they open, and every backend
/// call replaced by a mock the test drives.
class CheckoutHarness {
  final cart = MockCartRepository();
  final checkouts = MockCheckoutRepository();
  final payments = MockPaymentRepository();
  final flow = FakePaymentFlow();

  /// A cart of one Asha K item (id i1, 1000) with delivery to an address at 60 shipping.
  void cartHolds(List<Map<String, dynamic>> groups) =>
      when(() => cart.get()).thenAnswer((_) async => cartOf(groups));

  void cartHoldsReadyLine() => cartHolds([
        groupJson('s1', 'Asha K', [
          lineJson('i1', agreedPrice: 1000, delivery: _delivery()),
        ]),
      ]);

  static Map<String, dynamic> _delivery() =>
      deliveryJson(mode: 'DELIVERY', addressId: 'a1', cost: '60.00', eta: '2026-12-05');

  When<Future<Checkout>> whenStarted() => when(() => checkouts.start(
        itemIds: any(named: 'itemIds'),
        termsAccepted: any(named: 'termsAccepted'),
        clientRequestId: any(named: 'clientRequestId'),
      ));

  void serverHolds(Checkout checkout) =>
      when(() => checkouts.get(checkout.checkoutId)).thenAnswer((_) async => checkout);

  Future<void> open(
    WidgetTester tester, {
    String location = '/checkout/new?items=i1',
    Locale locale = const Locale('en'),
    double textScale = 1,
    Size size = const Size(390, 844),
  }) async {
    tester.view.physicalSize = size * 2;
    tester.view.devicePixelRatio = 2;
    addTearDown(tester.view.reset);
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final router = GoRouter(
      initialLocation: location,
      routes: [
        GoRoute(
          path: RouteNames.checkoutPattern,
          builder: (context, state) => CheckoutScreen.fromRoute(
            checkoutId: state.pathParameters['checkoutId']!,
            items: state.uri.queryParameters['items'],
          ),
        ),
        GoRoute(
          path: RouteNames.checkoutConfirmationPattern,
          builder: (context, state) =>
              OrderConfirmationScreen(checkoutId: state.pathParameters['checkoutId']!),
        ),
        GoRoute(
          path: RouteNames.cart,
          builder: (context, state) => const Scaffold(body: Text('cart screen')),
        ),
        GoRoute(
          path: RouteNames.cartDeliveryPattern,
          builder: (context, state) =>
              Scaffold(body: Text('delivery screen ${state.pathParameters['itemId']}')),
        ),
        GoRoute(
          path: RouteNames.orderTrackingPattern,
          builder: (context, state) =>
              Scaffold(body: Text('tracking screen ${state.pathParameters['orderId']}')),
        ),
        GoRoute(
          path: RouteNames.orderDetailsPattern,
          builder: (context, state) =>
              Scaffold(body: Text('order details ${state.pathParameters['orderId']}')),
        ),
        GoRoute(
          path: RouteNames.home,
          builder: (context, state) => const Scaffold(body: Text('home screen')),
        ),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        cartRepositoryProvider.overrideWithValue(cart),
        checkoutRepositoryProvider.overrideWithValue(checkouts),
        paymentRepositoryProvider.overrideWithValue(payments),
        paymentFlowProvider.overrideWithValue(flow),
        checkoutPollIntervalProvider.overrideWithValue(Duration.zero),
        realtimeClientProvider.overrideWithValue(FakeRealtimeClient()),
      ],
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    ));
    await settle(tester);
  }

  /// Pumps frames until zero-delay polling and page transitions are done. `pumpAndSettle` cannot be used
  /// because the countdown keeps asking for frames.
  static Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }
}

/// Ticks the terms and taps Continue.
Future<void> acceptAndContinue(
  WidgetTester tester, {
  String label = 'Continue to payment',
}) async {
  await tester.tap(find.byType(Checkbox));
  await tester.pump();
  await tester.tap(find.text(label));
  await CheckoutHarness.settle(tester);
}
