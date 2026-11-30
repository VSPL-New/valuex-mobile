import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_client.dart';
import 'package:valuex_mobile/features/order/data/mock_tracking_repository.dart';
import 'package:valuex_mobile/features/order/data/tracking_repository_impl.dart';
import 'package:valuex_mobile/features/order/domain/entities/tracking.dart';
import 'package:valuex_mobile/features/order/presentation/providers/tracking_providers.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_secure_storage.dart';

const _tracking = {
  'orderId': 'o1',
  'orderNumber': 'VX-261127-000123',
  'deliveryMode': 'DELIVERY',
  'buyerStatus': 'IN_TRANSIT',
  'shipmentState': 'IN_TRANSIT',
  'courier': {
    'name': 'Delhivery Surface',
    'awb': '1234567890',
    'trackingUrl': 'https://t/1234567890'
  },
  'eta': '2026-12-02',
  'etaSource': 'PARTNER',
  'attempt': {'count': 1, 'max': 3},
  'checkpoints': [
    {'code': 'PICKED_UP', 'at': '2026-11-28T06:10:00Z', 'location': 'Pune'},
    {'code': 'AT_HUB', 'at': '2026-11-28T18:40:00Z', 'location': 'Pune Hub'},
    {'code': 'TELEPORTED', 'at': '2026-11-28T19:00:00Z'},
    {'code': 'IN_TRANSIT', 'at': 'not a time'},
    'not a step',
  ],
  'flags': {'stale': true, 'warning': 'WARNING_TRACKING_DELAYED', 'exception': 'ERROR_ITEM_LOST'},
  'actions': ['CONTACT_SUPPORT', 7],
};

AppConfig _config({String sellerOrders = 'backend'}) => AppConfig.parse(
    env: 'dev',
    apiBaseUrl: 'http://localhost/api/v1',
    aadhaarFlow: 'sandbox',
    sellerOrders: sellerOrders);

void main() {
  late ApiClient client;

  setUp(() {
    client = ApiClient(
      FakeSecureStorage(accessToken: 'access', refreshToken: 'refresh'),
      _config(),
      adapter: FakeHttpAdapter((request) async => switch (request.path) {
            '/orders/o1/tracking' => FakeHttpAdapter.ok(_tracking),
            '/orders/o2/tracking' => FakeHttpAdapter.ok({'orderId': 'o2', 'etaSource': 'QUOTE'}),
            _ => FakeHttpAdapter.error(404, 'ERROR_ORDER_NOT_FOUND', 'This order was not found'),
          }),
    );
    addTearDown(client.dispose);
  });

  test('reads the tracking, leaving out steps it does not understand', () async {
    final tracking = await TrackingRepositoryImpl(client).tracking('o1');

    expect(tracking.orderNumber, 'VX-261127-000123');
    expect(tracking.buyerStatus, BuyerOrderStatus.inTransit);
    expect(tracking.shipmentState, 'IN_TRANSIT');
    expect(tracking.courierName, 'Delhivery Surface');
    expect(tracking.awb, '1234567890');
    expect(tracking.trackingUrl, 'https://t/1234567890');
    expect(tracking.eta, DateTime(2026, 12, 2));
    expect(tracking.etaSource, EtaSource.partner);
    expect(tracking.attempts, 1);
    expect(tracking.maxAttempts, 3);
    expect(tracking.showAttempts, isTrue);
    expect(tracking.checkpoints.map((c) => c.code),
        [TrackingCheckpointCode.pickedUp, TrackingCheckpointCode.atHub]);
    expect(tracking.checkpoints.last.location, 'Pune Hub');
    expect(tracking.stale, isTrue);
    expect(tracking.exception, TrackingCodes.itemLost);
    expect(tracking.actions, [TrackingCodes.contactSupport]);
    expect(tracking.canContactSupport, isTrue);
  });

  test('reads a tracking with nothing but its order and a quoted estimate', () async {
    final tracking = await TrackingRepositoryImpl(client).tracking('o2');

    expect(tracking.etaSource, EtaSource.quote);
    expect(tracking.eta, isNull);
    expect(tracking.buyerStatus, isNull);
    expect(tracking.checkpoints, isEmpty);
    expect(tracking.canContactSupport, isFalse);
    expect(tracking.showAttempts, isFalse);
  });

  test('the sample shipment is on its way with three steps', () async {
    final tracking =
        await MockTrackingRepository(now: () => DateTime(2026, 11, 30, 12)).tracking('x');

    expect(tracking.orderId, 'x');
    expect(tracking.eta, DateTime(2026, 12, 2));
    expect(tracking.checkpoints, hasLength(3));
  });

  test('the app uses the sample shipment only when seller orders are mocked', () {
    final mocked = ProviderContainer(
        overrides: [appConfigProvider.overrideWithValue(_config(sellerOrders: 'mock'))]);
    final real = ProviderContainer(overrides: [
      appConfigProvider.overrideWithValue(_config()),
      apiClientProvider.overrideWithValue(client),
    ]);
    addTearDown(mocked.dispose);
    addTearDown(real.dispose);

    expect(mocked.read(trackingRepositoryProvider), isA<MockTrackingRepository>());
    expect(real.read(trackingRepositoryProvider), isA<TrackingRepositoryImpl>());
  });

  test('every code the backend sends maps both ways', () {
    for (final code in TrackingCheckpointCode.values) {
      expect(TrackingCheckpointCode.fromWire(code.wire), code);
    }
    for (final status in BuyerOrderStatus.values) {
      expect(BuyerOrderStatus.fromWire(status.wire), status);
    }
    expect(BuyerOrderStatus.fromWire('NEW'), isNull);
  });
}
