import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_client.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/listing/data/listing_repository.dart';
import 'package:valuex_mobile/features/order/data/mock_seller_order_repository.dart';
import 'package:valuex_mobile/features/order/data/seller_order_repository_impl.dart';
import 'package:valuex_mobile/features/order/domain/entities/incoming_order.dart';
import 'package:valuex_mobile/features/order/domain/entities/packing.dart';
import 'package:valuex_mobile/features/order/domain/entities/pickup.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_secure_storage.dart';

class _MockListingRepository extends Mock implements ListingRepository {}

const _card = {
  'orderId': 'order-1',
  'orderNumber': 'VX-261128-000123',
  'bucket': 'PACKING',
  'orderState': 'SELLER_PROOF_UPLOADED',
  'placedAt': '2026-11-28T08:05:00Z',
  'amount': '55000.00',
  'item': {'listingId': 'listing-1', 'title': 'iPhone 15 Pro Max'},
  'tags': ['ARRANGING_PICKUP'],
  'actions': <String>[],
};

const _slots = [
  {'code': 'MORNING', 'from': '10:00:00', 'to': '13:00:00'},
  {'code': 'AFTERNOON', 'from': '13:00', 'to': '16:00'},
  {'code': 'EVENING', 'from': '16:00', 'to': '19:00'},
  {'code': 'NIGHT', 'from': '19:00', 'to': '22:00'},
];

const _options = {
  'order': _card,
  'mode': 'SCHEDULE',
  'dates': [
    {
      'date': '2026-11-29',
      'slots': ['AFTERNOON', 'EVENING', 'NIGHT'],
    },
    {
      'date': '2026-11-30',
      'slots': ['MORNING', 'AFTERNOON', 'EVENING'],
    },
    {'date': 'not a date'},
    'not a date option',
  ],
  'slots': _slots,
  'addresses': [
    {
      'id': 'a1',
      'label': 'Home',
      'line1': '12 MG Road',
      'city': 'Pune',
      'state': 'Maharashtra',
      'pincode': '411001',
      'defaultAddress': true,
      'complete': true,
      'preselected': true,
      'consentRequired': false,
    },
    {
      'id': 'a2',
      'line1': '1 Lane',
      'city': '',
      'state': 'Maharashtra',
      'pincode': '411002',
      'complete': false
    },
  ],
  'courierName': 'Delhivery',
  'scheduleBy': '2026-11-30T09:00:00Z',
  'reschedulesLeft': 2,
};

const _schedule = {
  'orderId': 'order-1',
  'state': 'PICKUP_RESCHEDULED',
  'date': '2026-11-30',
  'slot': {'code': 'MORNING', 'from': '10:00:00', 'to': '13:00:00'},
  'address': {'line1': '12 MG Road', 'city': 'Pune', 'state': 'Maharashtra', 'pincode': '411001'},
  'courier': {'name': 'Delhivery', 'awb': 'AWB9'},
  'pickupToken': 'TOKEN',
  'labelUrl': 'https://labels/1.pdf',
  'reschedulesLeft': 1,
  'requestedDate': '2026-12-02',
  'requestedSlot': {'code': 'EVENING', 'from': '16:00:00', 'to': '19:00:00'},
};

void main() {
  group('backend repository', () {
    late FakeHttpAdapter adapter;
    late SellerOrderRepositoryImpl repository;

    setUp(() {
      adapter = FakeHttpAdapter((request) async => switch (request.path) {
            '/seller/orders/order-1/pickup/options' => FakeHttpAdapter.ok(_options),
            '/seller/orders/order-2/pickup/options' => FakeHttpAdapter.ok({
                'order': _card,
                'mode': 'RESCHEDULE',
                'current': _schedule,
              }),
            '/seller/orders/order-1/pickup' when request.method == 'GET' =>
              FakeHttpAdapter.ok(_schedule),
            '/seller/orders/order-2/pickup' when request.method == 'GET' =>
              FakeHttpAdapter.ok({'state': 'SHIPPING_REQUIRED', 'bookingError': 'ERROR_X'}),
            '/seller/orders/order-1/pickup' =>
              FakeHttpAdapter.json(202, {'success': true, 'data': _card}),
            '/seller/orders/order-1/pickup/reschedule' =>
              FakeHttpAdapter.json(202, {'success': true, 'data': _card}),
            _ => FakeHttpAdapter.error(409, 'ERROR_NO_LOGISTICS_AVAILABLE',
                'No pickup service in your area. Contact support'),
          });
      final client = ApiClient(
        FakeSecureStorage(accessToken: 'access', refreshToken: 'refresh'),
        AppConfig.parse(env: 'dev', apiBaseUrl: 'http://localhost/api/v1', aadhaarFlow: 'sandbox'),
        adapter: adapter,
      );
      addTearDown(client.dispose);
      repository = SellerOrderRepositoryImpl(client, _MockListingRepository());
    });

    test('reads the options, leaving out slots and dates it does not understand', () async {
      final options = await repository.pickupOptions('order-1');

      expect(options.mode, PickupMode.schedule);
      expect(options.order.tags, [OrderTag.arrangingPickup]);
      expect(options.dates.map((d) => d.date), [DateTime(2026, 11, 29), DateTime(2026, 11, 30)]);
      expect(options.dates.first.openSlots, [PickupSlotCode.afternoon, PickupSlotCode.evening]);
      expect(options.slots.map((s) => s.code), PickupSlotCode.values);
      expect(options.slots.first.from, '10:00');
      expect(options.slot(PickupSlotCode.evening)!.to, '19:00');
      expect(options.addresses.first.preselected, isTrue);
      expect(options.addresses.first.consentRequired, isFalse);
      expect(options.addresses.first.address.lines, ['12 MG Road', 'Pune, Maharashtra 411001']);
      expect(options.addresses.last.complete, isFalse);
      expect(options.addresses.last.consentRequired, isTrue);
      expect(options.courierName, 'Delhivery');
      expect(options.scheduleBy, DateTime.utc(2026, 11, 30, 9).toLocal());
      expect(options.reschedulesLeft, 2);
      expect(options.current, isNull);
    });

    test('reads a reschedule with the booked pickup and no addresses', () async {
      final options = await repository.pickupOptions('order-2');

      expect(options.mode, PickupMode.reschedule);
      expect(options.addresses, isEmpty);
      expect(options.dates, isEmpty);
      expect(options.current!.awb, 'AWB9');
    });

    test('reads the schedule with a requested date waiting for the courier', () async {
      final schedule = await repository.pickupSchedule('order-1');

      expect(schedule.state, 'PICKUP_RESCHEDULED');
      expect(schedule.isArranging, isTrue);
      expect(schedule.isBooked, isFalse);
      expect(schedule.date, DateTime(2026, 11, 30));
      expect(schedule.slot!.code, PickupSlotCode.morning);
      expect(schedule.address!.pincode, '411001');
      expect(schedule.courierName, 'Delhivery');
      expect(schedule.awb, 'AWB9');
      expect(schedule.pickupToken, 'TOKEN');
      expect(schedule.labelUrl, 'https://labels/1.pdf');
      expect(schedule.reschedulesLeft, 1);
      expect(schedule.requestedDate, DateTime(2026, 12, 2));
      expect(schedule.requestedSlot!.code, PickupSlotCode.evening);
    });

    test('reads a failed booking with nothing else known', () async {
      final schedule = await repository.pickupSchedule('order-2');

      expect(schedule.bookingFailed, isTrue);
      expect(schedule.slot, isNull);
      expect(schedule.address, isNull);
      expect(schedule.courierName, isNull);
      expect(schedule.reschedulesLeft, 0);
    });

    test('sends the schedule with the date, slot, address, availability and consent', () async {
      final order = await repository.schedulePickup('order-1',
          date: DateTime(2026, 12, 1, 15, 30),
          slot: PickupSlotCode.afternoon,
          addressId: 'a1',
          consent: true);

      expect(order.tags, [OrderTag.arrangingPickup]);
      final request = adapter.requests.single;
      expect(request.method, 'POST');
      expect(request.data, {
        'date': '2026-12-01',
        'slot': 'AFTERNOON',
        'addressId': 'a1',
        'available': true,
        'consent': true,
      });
    });

    test('sends a reschedule with only the date, slot and availability', () async {
      await repository.reschedulePickup('order-1',
          date: DateTime(2026, 1, 5), slot: PickupSlotCode.evening);

      expect(adapter.requests.single.data,
          {'date': '2026-01-05', 'slot': 'EVENING', 'available': true});
    });

    test('passes the refusal code on', () async {
      await expectLater(
        repository.schedulePickup('order-3',
            date: DateTime(2026, 12, 1),
            slot: PickupSlotCode.morning,
            addressId: 'a1',
            consent: true),
        throwsA(isA<ApiError>().having((e) => e.code, 'code', 'ERROR_NO_LOGISTICS_AVAILABLE')),
      );
    });
  });

  group('sample-data repository', () {
    final now = DateTime(2026, 11, 29, 10);
    late MockSellerOrderRepository repository;

    setUp(() => repository = MockSellerOrderRepository(now: () => now));

    test('the scheduled sample order has a booked pickup to view and reschedule', () async {
      final schedule = await repository.pickupSchedule('mock-0999');
      final options = await repository.pickupOptions('mock-0999');

      expect(schedule.isBooked, isTrue);
      expect(schedule.date, DateTime(2026, 12, 1));
      expect(options.mode, PickupMode.reschedule);
      expect(options.current, isNotNull);
      expect(options.addresses, isEmpty);
    });

    test('today offers only the slots starting more than two hours away', () async {
      await repository.startPacking('mock-1001');
      await expectLater(repository.pickupOptions('mock-1001'),
          throwsA(isA<ApiError>().having((e) => e.code, 'code', 'ERROR_IMAGE_REQUIRED')));
      final schedule = await repository.pickupSchedule('mock-1001');
      expect(schedule.state, 'SHIPPING_REQUIRED');

      final options = await repository.pickupOptions('mock-0999');
      expect(options.dates.first.date, DateTime(2026, 11, 29));
      expect(options.dates.first.openSlots, [PickupSlotCode.afternoon, PickupSlotCode.evening]);
      expect(options.dates, hasLength(8));
    });

    test('scheduling books at once and moves the order to Scheduled; reschedules run out',
        () async {
      final order = await repository.schedulePickup('mock-1000',
          date: DateTime(2026, 11, 30),
          slot: PickupSlotCode.morning,
          addressId: 'nope',
          consent: true);
      expect(order.bucket, FulfilmentBucket.scheduled);
      expect(order.actions, [SellerOrderAction.viewSchedule, SellerOrderAction.reschedulePickup]);
      expect((await repository.pickupSchedule('mock-1000')).address!.city, 'Mumbai');

      await repository.reschedulePickup('mock-1000',
          date: DateTime(2026, 12, 1), slot: PickupSlotCode.evening);
      final last = await repository.reschedulePickup('mock-1000',
          date: DateTime(2026, 12, 2), slot: PickupSlotCode.evening);

      expect(last.actions, [SellerOrderAction.viewSchedule]);
      expect((await repository.pickupSchedule('mock-1000')).date, DateTime(2026, 12, 2));
      await expectLater(
        repository.reschedulePickup('mock-1000',
            date: DateTime(2026, 12, 3), slot: PickupSlotCode.morning),
        throwsA(isA<ApiError>().having((e) => e.code, 'code', 'ERROR_MAX_PICKUP_RESCHEDULES')),
      );
    });

    test('a packed sample order offers the sample addresses', () async {
      await repository.completePackingForTest('mock-1000');
      final options = await repository.pickupOptions('mock-1000');

      expect(options.mode, PickupMode.schedule);
      expect(options.addresses, hasLength(2));
      expect(options.addresses.first.preselected, isTrue);
      expect(options.scheduleBy, isNotNull);
    });
  });
}

extension on MockSellerOrderRepository {
  /// Packs a sample order the way the packing screen does.
  Future<void> completePackingForTest(String orderId) async {
    for (var i = 0; i < 2; i++) {
      await attachProof(orderId, 'm$i', ProofKind.itemCondition);
    }
    await attachProof(orderId, 'p', ProofKind.packageSealed);
    await completePacking(
        orderId, const PackageSize(weightKg: 1.2, lengthCm: 30, breadthCm: 20, heightCm: 10));
  }
}
