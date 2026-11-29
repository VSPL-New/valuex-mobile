import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/core/theme/app_theme.dart';
import 'package:valuex_mobile/features/order/domain/entities/incoming_order.dart';
import 'package:valuex_mobile/features/order/domain/entities/pickup.dart';
import 'package:valuex_mobile/features/order/domain/repositories/seller_order_repository.dart';
import 'package:valuex_mobile/features/order/presentation/pickup/pickup_schedule_sheet.dart';
import 'package:valuex_mobile/features/order/presentation/pickup/schedule_pickup_screen.dart';
import 'package:valuex_mobile/features/order/presentation/providers/pickup_providers.dart';
import 'package:valuex_mobile/features/order/presentation/providers/seller_order_providers.dart';
import 'package:valuex_mobile/l10n/app_localizations.dart';

class _MockRepository extends Mock implements SellerOrderRepository {}

final _order = IncomingOrder(
  id: 'o1',
  orderNumber: 'VX-1',
  bucket: FulfilmentBucket.packing,
  orderState: 'SELLER_PROOF_UPLOADED',
  placedAt: DateTime(2026, 11, 28),
  amount: 55000,
  title: 'iPhone 15 Pro Max',
);

final _today = DateTime(2026, 11, 29);
final _tomorrow = DateTime(2026, 11, 30);

const _slots = [
  PickupSlotOption(code: PickupSlotCode.morning, from: '10:00', to: '13:00'),
  PickupSlotOption(code: PickupSlotCode.afternoon, from: '13:00', to: '16:00'),
  PickupSlotOption(code: PickupSlotCode.evening, from: '16:00', to: '19:00'),
];

const _home = PickupAddressOption(
    id: 'home',
    label: 'Home',
    line1: '204, Anand Nagar, Andheri East',
    city: 'Mumbai',
    state: 'Maharashtra',
    pincode: '400069',
    preselected: true,
    consentRequired: false);
const _shop = PickupAddressOption(
    id: 'shop',
    label: 'Shop',
    line1: '12 Linking Road',
    city: 'Mumbai',
    state: 'Maharashtra',
    pincode: '400050');

const _booked = PickupSchedule(
  state: 'PICKUP_SCHEDULED',
  slot: PickupSlotOption(code: PickupSlotCode.morning, from: '10:00', to: '13:00'),
  courierName: 'Delhivery',
  awb: 'AWB9',
);

PickupOptions _options({PickupMode mode = PickupMode.schedule}) => PickupOptions(
      order: _order,
      mode: mode,
      dates: [
        PickupDateOption(date: _today, openSlots: const [PickupSlotCode.evening]),
        PickupDateOption(date: _tomorrow, openSlots: PickupSlotCode.values),
      ],
      slots: _slots,
      addresses: mode == PickupMode.schedule ? const [_home, _shop] : const [],
      courierName: 'Delhivery',
      scheduleBy: DateTime(2026, 11, 30, 9),
      reschedulesLeft: 1,
      current: mode == PickupMode.reschedule
          ? PickupSchedule(
              state: 'PICKUP_SCHEDULED',
              date: _tomorrow,
              address: _home.address,
              courierName: 'Delhivery',
              awb: 'AWB9',
              reschedulesLeft: 1)
          : null,
    );

void main() {
  late _MockRepository repository;

  setUpAll(() {
    registerFallbackValue(PickupSlotCode.morning);
    registerFallbackValue(DateTime(2026));
  });

  setUp(() {
    repository = _MockRepository();
    when(() => repository.pickupOptions('o1')).thenAnswer((_) async => _options());
    when(() => repository.schedulePickup('o1',
        date: any(named: 'date'),
        slot: any(named: 'slot'),
        addressId: any(named: 'addressId'),
        consent: any(named: 'consent'))).thenAnswer((_) async => _order);
    when(() =>
            repository.reschedulePickup('o1', date: any(named: 'date'), slot: any(named: 'slot')))
        .thenAnswer((_) async => _order);
    when(() => repository.pickupSchedule('o1')).thenAnswer((_) async => _booked);
  });

  Future<void> pump(WidgetTester tester,
      {Locale locale = const Locale('en'), double textScale = 1, double height = 6000}) async {
    tester.view.physicalSize = Size(1080, height);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/start',
      routes: [
        GoRoute(
          path: '/start',
          builder: (context, state) => Scaffold(
            body: Builder(
              builder: (context) => Column(children: [
                TextButton(
                  onPressed: () async {
                    final done = await context.push<bool>(RouteNames.sellerOrderPickup('o1'));
                    if (context.mounted) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text('returned $done')));
                    }
                  },
                  child: const Text('open'),
                ),
                TextButton(
                  onPressed: () async {
                    final reschedule = await showPickupScheduleSheet(context, 'o1');
                    if (context.mounted) {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(SnackBar(content: Text('sheet $reschedule')));
                    }
                  },
                  child: const Text('schedule sheet'),
                ),
              ]),
            ),
          ),
        ),
        GoRoute(
          path: RouteNames.sellerOrderPickupPattern,
          builder: (context, state) =>
              SchedulePickupScreen(orderId: state.pathParameters['orderId']!),
        ),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        sellerOrderRepositoryProvider.overrideWithValue(repository),
        pickupPollIntervalProvider.overrideWithValue(Duration.zero),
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
  }

  Future<void> open(WidgetTester tester) async {
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> chooseTomorrowMorning(WidgetTester tester) async {
    await tester.tap(find.bySemanticsLabel(RegExp('November 30')));
    await tester.pumpAndSettle();
    await tester.tap(find.bySemanticsLabel(RegExp('^Morning')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('I will be available at this address during this slot'));
    await tester.pumpAndSettle();
  }

  Finder confirmButton() => find.text('Confirm Pickup');

  bool confirmEnabled(WidgetTester tester) =>
      tester
          .widget<InkWell>(find.ancestor(of: confirmButton(), matching: find.byType(InkWell)).first)
          .onTap !=
      null;

  testWidgets('shows the Make layout and books the pickup, then returns true', (tester) async {
    await pump(tester);
    await open(tester);

    expect(find.text('Schedule Pickup'), findsOneWidget);
    expect(find.text('Choose a convenient time for pickup'), findsOneWidget);
    expect(find.text('204, Anand Nagar, Andheri East'), findsOneWidget);
    expect(find.text('Mumbai, Maharashtra — 400069'), findsOneWidget);
    expect(find.text('Select Date'), findsOneWidget);
    expect(find.text('Select Time Slot'), findsOneWidget);
    expect(find.text('Closed'), findsNWidgets(2));
    expect(find.text('Delhivery'), findsOneWidget);
    expect(find.text('Tracked • Insured • Door-to-door'), findsOneWidget);
    expect(find.textContaining('Schedule by'), findsOneWidget);
    expect(find.text('I agree to share my name, phone number and this address with the courier'),
        findsNothing);

    await chooseTomorrowMorning(tester);
    await tester.tap(confirmButton());
    await tester.pumpAndSettle();

    verify(() => repository.schedulePickup('o1',
        date: _tomorrow,
        slot: PickupSlotCode.morning,
        addressId: 'home',
        consent: false)).called(1);
    expect(find.text('Pickup Scheduled!'), findsOneWidget);
    expect(find.text('Delhivery will collect your item'), findsOneWidget);
    expect(find.text('Tracking number AWB9'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('returned true'), findsOneWidget);
  });

  testWidgets('another address chosen in the sheet needs the courier consent', (tester) async {
    await pump(tester);
    await open(tester);

    await tester.tap(find.text('Change'));
    await tester.pumpAndSettle();
    expect(find.text('Choose pickup address'), findsOneWidget);
    expect(find.text('Add a new address'), findsOneWidget);
    await tester.tap(find.text('Shop'));
    await tester.pumpAndSettle();
    await chooseTomorrowMorning(tester);

    expect(find.text('12 Linking Road'), findsOneWidget);
    expect(confirmEnabled(tester), isFalse);
    await tester
        .tap(find.text('I agree to share my name, phone number and this address with the courier'));
    await tester.pumpAndSettle();
    expect(confirmEnabled(tester), isTrue);
  });

  testWidgets('a refusal is said in the story text and the seller stays on the page',
      (tester) async {
    when(() => repository.schedulePickup('o1',
            date: any(named: 'date'),
            slot: any(named: 'slot'),
            addressId: any(named: 'addressId'),
            consent: any(named: 'consent')))
        .thenThrow(const ApiError(
            type: ApiErrorType.business,
            message: 'No pickup service',
            code: 'ERROR_NO_LOGISTICS_AVAILABLE'));
    await pump(tester);
    await open(tester);
    await chooseTomorrowMorning(tester);

    await tester.tap(confirmButton());
    await tester.pumpAndSettle();

    expect(find.text('No pickup service in your area. Contact support'), findsOneWidget);
    expect(find.text('Select Date'), findsOneWidget);
  });

  testWidgets('a pickup that moved on elsewhere goes back with false', (tester) async {
    when(() => repository.schedulePickup('o1',
            date: any(named: 'date'),
            slot: any(named: 'slot'),
            addressId: any(named: 'addressId'),
            consent: any(named: 'consent')))
        .thenThrow(const ApiError(
            type: ApiErrorType.business, message: 'moved', code: 'ERROR_ORDER_ACTION_NOT_ALLOWED'));
    await pump(tester);
    await open(tester);
    await chooseTomorrowMorning(tester);

    await tester.tap(confirmButton());
    await tester.pumpAndSettle();

    expect(find.text('This order has already moved to the next step. Refreshing'), findsOneWidget);
    ScaffoldMessenger.of(tester.element(find.text('open'))).hideCurrentSnackBar();
    await tester.pumpAndSettle();
    expect(find.text('returned false'), findsOneWidget);
  });

  testWidgets('a failed booking shows why, and Try again goes back to the choices', (tester) async {
    when(() => repository.pickupSchedule('o1')).thenAnswer((_) async => const PickupSchedule(
        state: 'SHIPPING_REQUIRED', bookingError: 'ERROR_SHIPMENT_CREATION_FAILED'));
    await pump(tester);
    await open(tester);
    await chooseTomorrowMorning(tester);

    await tester.tap(confirmButton());
    await tester.pumpAndSettle();
    expect(find.text("We couldn't book the pickup"), findsOneWidget);
    expect(find.text('We could not arrange the shipment. Please try again'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await tester.pumpAndSettle();
    expect(find.text('Select Date'), findsOneWidget);
  });

  testWidgets('a booking still running after a minute promises a notification', (tester) async {
    when(() => repository.pickupSchedule('o1'))
        .thenAnswer((_) async => const PickupSchedule(state: 'SHIPPING_PARTNER_SELECTION'));
    await pump(tester);
    await open(tester);
    await chooseTomorrowMorning(tester);

    await tester.tap(confirmButton());
    await tester.pumpAndSettle();

    expect(find.text("We'll notify you when the pickup is booked"), findsOneWidget);
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('returned true'), findsOneWidget);
  });

  testWidgets('rescheduling keeps the booked address and shows the reschedules left',
      (tester) async {
    when(() => repository.pickupOptions('o1'))
        .thenAnswer((_) async => _options(mode: PickupMode.reschedule));
    await pump(tester);
    await open(tester);

    expect(find.text('Reschedule Pickup'), findsOneWidget);
    expect(find.text('Change'), findsNothing);
    expect(find.text('204, Anand Nagar, Andheri East'), findsOneWidget);
    expect(find.text('1 reschedule left'), findsOneWidget);
    await chooseTomorrowMorning(tester);
    await tester.tap(confirmButton());
    await tester.pumpAndSettle();

    verify(() => repository.reschedulePickup('o1', date: _tomorrow, slot: PickupSlotCode.morning))
        .called(1);
    expect(find.text('Pickup Scheduled!'), findsOneWidget);
  });

  testWidgets('before packing says the photos are missing, and Retry loads again', (tester) async {
    when(() => repository.pickupOptions('o1')).thenThrow(const ApiError(
        type: ApiErrorType.validation, message: 'Pack first', code: 'ERROR_IMAGE_REQUIRED'));
    await pump(tester);
    await open(tester);

    expect(find.text('Please upload package images before scheduling pickup'), findsOneWidget);
    when(() => repository.pickupOptions('o1')).thenAnswer((_) async => _options());
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('Select Date'), findsOneWidget);
  });

  testWidgets('reads in Hindi at twice the text size without overflowing', (tester) async {
    await pump(tester, locale: const Locale('hi'), textScale: 2, height: 2400);
    await open(tester);

    expect(find.text('पिकअप तय करें'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('View Schedule', () {
    testWidgets('shows the pickup, copies the label link and offers Reschedule', (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(SystemChannels.platform,
          (call) async {
        if (call.method == 'Clipboard.setData') {
          copied = (call.arguments as Map)['text'] as String?;
        }
        return null;
      });
      addTearDown(() => tester.binding.defaultBinaryMessenger
          .setMockMethodCallHandler(SystemChannels.platform, null));
      when(() => repository.pickupSchedule('o1')).thenAnswer((_) async => PickupSchedule(
            state: 'PICKUP_SCHEDULED',
            date: _tomorrow,
            slot: _slots.first,
            address: _home.address,
            courierName: 'Delhivery',
            awb: 'AWB9',
            labelUrl: 'https://labels/1.pdf',
            reschedulesLeft: 2,
          ));
      await pump(tester);

      await tester.tap(find.text('schedule sheet'));
      await tester.pumpAndSettle();
      expect(find.text('Pickup schedule'), findsOneWidget);
      expect(find.text('AWB9'), findsOneWidget);
      expect(find.text("Contact support for the courier's contact details"), findsOneWidget);
      expect(find.text('2 reschedules left'), findsOneWidget);
      await tester.tap(find.text('Download label'));
      await tester.pumpAndSettle();
      expect(copied, 'https://labels/1.pdf');

      await tester.tap(find.text('Reschedule'));
      await tester.pumpAndSettle();
      ScaffoldMessenger.of(tester.element(find.text('open'))).hideCurrentSnackBar();
      await tester.pumpAndSettle();
      expect(find.text('sheet true'), findsOneWidget);
    });

    testWidgets('shows a pickup being arranged and a refused new date', (tester) async {
      when(() => repository.pickupSchedule('o1')).thenAnswer((_) async => PickupSchedule(
            state: 'PICKUP_RESCHEDULED',
            date: _tomorrow,
            requestedDate: DateTime(2026, 12, 2),
            bookingError: 'ERROR_INVALID_TIMESLOT',
          ));
      await pump(tester);

      await tester.tap(find.text('schedule sheet'));
      await tester.pumpAndSettle();

      expect(find.text('Selected time slot unavailable'), findsOneWidget);
      expect(find.textContaining('New date requested'), findsOneWidget);
      expect(find.text('Reschedule'), findsNothing);
    });

    testWidgets('says it could not load, and Retry loads again', (tester) async {
      when(() => repository.pickupSchedule('o1'))
          .thenThrow(const ApiError(type: ApiErrorType.network, message: 'offline'));
      await pump(tester);

      await tester.tap(find.text('schedule sheet'));
      await tester.pumpAndSettle();
      expect(find.text('Unable to load the pickup schedule. Tap Retry'), findsOneWidget);

      when(() => repository.pickupSchedule('o1'))
          .thenAnswer((_) async => const PickupSchedule(state: 'SHIPPING_PARTNER_SELECTION'));
      await tester.tap(find.text('Retry'));
      await tester.pumpAndSettle();
      expect(find.text('Arranging your pickup…'), findsOneWidget);
    });
  });
}
