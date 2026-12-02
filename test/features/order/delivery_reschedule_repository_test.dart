import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_client.dart';
import 'package:valuex_mobile/features/order/data/delivery_reschedule_repository_impl.dart';
import 'package:valuex_mobile/features/order/data/mock_delivery_reschedule_repository.dart';
import 'package:valuex_mobile/features/order/domain/entities/delivery_reschedule.dart';
import 'package:valuex_mobile/features/order/domain/entities/pickup.dart';
import 'package:valuex_mobile/features/order/presentation/providers/delivery_reschedule_providers.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_secure_storage.dart';

const _options = {
  'orderId': 'o1',
  'orderNumber': 'VX-1',
  'attempt': {'count': 2, 'max': 3},
  'finalAttempt': true,
  'respondBy': '2026-12-02T06:00:00Z',
  'reason': 'ADDRESS_ISSUE',
  'dates': ['2026-12-02', '2026-12-03', 'not a date', 7],
  'slots': [
    {'code': 'MORNING', 'from': '10:00:00', 'to': '13:00:00'},
    {'code': 'NIGHT', 'from': '22:00', 'to': '23:00'},
    'not a slot',
  ],
  'address': {
    'line1': '12 MG Road',
    'line2': 'Flat 2',
    'landmark': null,
    'city': 'Pune',
    'state': 'Maharashtra',
    'pincode': '411001',
  },
  'phone': '98XXXX3210',
};

const _tracking = {
  'orderId': 'o1',
  'orderNumber': 'VX-1',
  'shipmentState': 'DELIVERY_RESCHEDULED',
  'eta': '2026-12-03',
  'etaSource': 'PARTNER',
  'attempt': {'count': 2, 'max': 3},
};

AppConfig _config({String sellerOrders = 'backend'}) => AppConfig.parse(
    env: 'dev',
    apiBaseUrl: 'http://localhost/api/v1',
    aadhaarFlow: 'sandbox',
    sellerOrders: sellerOrders);

void main() {
  late ApiClient client;
  late List<RequestOptions> sent;

  setUp(() {
    sent = [];
    client = ApiClient(
      FakeSecureStorage(accessToken: 'access', refreshToken: 'refresh'),
      _config(),
      adapter: FakeHttpAdapter((request) async {
        sent.add(request);
        return switch ((request.method, request.path)) {
          ('GET', '/orders/o1/delivery-reschedule') => FakeHttpAdapter.ok(_options),
          ('GET', '/orders/o2/delivery-reschedule') => FakeHttpAdapter.ok({'orderId': 'o2'}),
          ('POST', '/orders/o1/delivery-reschedule') => FakeHttpAdapter.ok(_tracking),
          _ => FakeHttpAdapter.error(409, 'ERROR_ORDER_ACTION_NOT_ALLOWED', 'Closed'),
        };
      }),
    );
    addTearDown(client.dispose);
  });

  test('reads the options, leaving out dates and slots it does not understand', () async {
    final options = await DeliveryRescheduleRepositoryImpl(client).options('o1');

    expect(options.orderNumber, 'VX-1');
    expect(options.attempts, 2);
    expect(options.maxAttempts, 3);
    expect(options.finalAttempt, isTrue);
    expect(options.respondBy, DateTime.utc(2026, 12, 2, 6).toLocal());
    expect(options.reason, DeliveryFailureReason.addressIssue);
    expect(options.addressFirst, isTrue);
    expect(options.dates, [DateTime(2026, 12, 2), DateTime(2026, 12, 3)]);
    expect(options.slots.single.code, PickupSlotCode.morning);
    expect(options.slots.single.from, '10:00');
    expect(options.slots.single.to, '13:00');
    expect(options.address?.line2, 'Flat 2');
    expect(options.address?.pincode, '411001');
    expect(options.maskedPhone, '98XXXX3210');
  });

  test('falls back to safe values for a sparse answer', () async {
    final options = await DeliveryRescheduleRepositoryImpl(client).options('o2');

    expect(options.attempts, 0);
    expect(options.maxAttempts, 3);
    expect(options.finalAttempt, isFalse);
    expect(options.respondBy, isNull);
    expect(options.reason, DeliveryFailureReason.other);
    expect(options.addressFirst, isFalse);
    expect(options.dates, isEmpty);
    expect(options.address, isNull);
  });

  test('knows every reason and treats an unknown one as other', () {
    for (final reason in DeliveryFailureReason.values) {
      expect(DeliveryFailureReason.fromWire(reason.wire), reason);
    }
    expect(DeliveryFailureReason.fromWire('WEATHER'), DeliveryFailureReason.other);
  });

  test('sends the date, the slot and only the corrections given', () async {
    final tracking = await DeliveryRescheduleRepositoryImpl(client).reschedule(
      'o1',
      DeliveryRescheduleRequest(
          date: DateTime(2026, 12, 3), slot: PickupSlotCode.evening, landmark: 'Temple'),
    );

    expect(sent.last.data, {'date': '2026-12-03', 'slot': 'EVENING', 'landmark': 'Temple'});
    expect(tracking.shipmentState, 'DELIVERY_RESCHEDULED');
    expect(tracking.eta, DateTime(2026, 12, 3));
  });

  test('sends every correction when all are given', () async {
    await DeliveryRescheduleRepositoryImpl(client).reschedule(
      'o1',
      DeliveryRescheduleRequest(
        date: DateTime(2026, 12, 3),
        slot: PickupSlotCode.morning,
        phone: '9123456780',
        addressLine2: 'Flat 9',
        landmark: 'Temple',
      ),
    );

    expect(sent.last.data, {
      'date': '2026-12-03',
      'slot': 'MORNING',
      'phone': '9123456780',
      'addressLine2': 'Flat 9',
      'landmark': 'Temple',
    });
  });

  test('the sample failed delivery offers 7 days and accepts any date', () async {
    final repository = MockDeliveryRescheduleRepository(now: () => DateTime(2026, 12, 1, 10));

    final options = await repository.options('o9');
    final tracking = await repository.reschedule(
      'o9',
      DeliveryRescheduleRequest(date: options.dates.last, slot: PickupSlotCode.afternoon),
    );

    expect(options.dates, hasLength(7));
    expect(options.dates.first, DateTime(2026, 12, 2));
    expect(options.slots, hasLength(3));
    expect(options.reason, DeliveryFailureReason.buyerUnavailable);
    expect(tracking.eta, DateTime(2026, 12, 8));
  });

  test('uses the sample repository when seller orders are mocked', () {
    final container = ProviderContainer(
        overrides: [appConfigProvider.overrideWithValue(_config(sellerOrders: 'mock'))]);
    addTearDown(container.dispose);

    expect(container.read(deliveryRescheduleRepositoryProvider),
        isA<MockDeliveryRescheduleRepository>());
  });

  test('uses the backend otherwise', () {
    final container = ProviderContainer(overrides: [
      appConfigProvider.overrideWithValue(_config()),
      apiClientProvider.overrideWithValue(client),
    ]);
    addTearDown(container.dispose);

    expect(container.read(deliveryRescheduleRepositoryProvider),
        isA<DeliveryRescheduleRepositoryImpl>());
  });
}
