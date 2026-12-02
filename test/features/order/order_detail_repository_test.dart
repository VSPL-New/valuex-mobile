import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_client.dart';
import 'package:valuex_mobile/features/order/data/mock_order_detail_repository.dart';
import 'package:valuex_mobile/features/order/data/order_detail_repository_impl.dart';
import 'package:valuex_mobile/features/order/domain/entities/order_detail.dart';
import 'package:valuex_mobile/features/order/domain/entities/tracking.dart';
import 'package:valuex_mobile/features/order/presentation/providers/order_detail_providers.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_secure_storage.dart';

const _detail = {
  'orderId': 'o1',
  'orderNumber': 'VX-1',
  'createdAt': '2026-11-28T05:00:00Z',
  'viewer': 'BUYER',
  'buyerStatus': 'IN_TRANSIT',
  'deliveryMode': 'DELIVERY',
  'paymentOption': 'PAY_NOW',
  'escrowProtected': true,
  'item': {
    'listingId': 'l1',
    'title': 'iPhone 13',
    'imageUrl': 'https://img/1',
    'price': 42999.5,
    'condition': 'LIKE_NEW'
  },
  'counterparty': {'id': 's1', 'displayName': 'Ravi', 'verified': true},
  'progress': [
    {'step': 'ORDERED', 'state': 'DONE', 'at': '2026-11-28T05:00:00Z'},
    {'step': 'SHIPPED', 'state': 'DONE', 'at': '2026-11-28T09:00:00Z', 'location': 'Pune'},
    {'step': 'IN_TRANSIT', 'state': 'CURRENT', 'at': '2026-11-29T09:00:00Z'},
    {'step': 'DELIVERED', 'state': 'TODO'},
    {'step': 'TELEPORTED', 'state': 'DONE'},
    'not a step',
  ],
  'eta': '2026-12-02',
  'timeline': [
    {'status': 'AWAITING_PICKUP', 'at': '2026-11-28T05:00:00Z'},
    {'status': 'PICKED_UP', 'at': '2026-11-28T09:00:00Z'},
    {'status': 'LOST_IN_SPACE', 'at': '2026-11-28T10:00:00Z'},
    {'status': 'IN_TRANSIT'},
  ],
  'shipment': {'courierName': 'Delhivery', 'awb': 'AWB9', 'trackingUrl': 'https://t/AWB9'},
  'address': {
    'name': 'Asha',
    'phone': '98XXXX3210',
    'line1': '12 MG Road',
    'line2': '',
    'city': 'Pune',
    'state': 'Maharashtra',
    'pincode': '411001',
  },
  'payment': {
    'itemPrice': 1000,
    'shipping': 60,
    'fees': 20,
    'total': 1080,
    'paidAt': '2026-11-28T05:00:00Z'
  },
  'sellerProofs': [
    {'kind': 'ITEM_CONDITION', 'url': 'https://m/1'},
    {'kind': 'PACKAGE_SEALED'},
  ],
  'buyerProofs': [],
  'flags': {
    'stale': true,
    'warning': 'WARNING_TRACKING_DELAYED',
    'exception': 'ERROR_SHIPMENT_EXCEPTION'
  },
  'actions': ['TRACK', 'CONTACT_SELLER', 'CONTACT_SUPPORT', 3],
};

AppConfig _config({String sellerOrders = 'backend'}) => AppConfig.parse(
    env: 'dev',
    apiBaseUrl: 'http://localhost/api/v1',
    aadhaarFlow: 'sandbox',
    sellerOrders: sellerOrders);

void main() {
  late ApiClient client;
  final queries = <Map<String, dynamic>>[];

  setUp(() {
    queries.clear();
    client = ApiClient(
      FakeSecureStorage(accessToken: 'access', refreshToken: 'refresh'),
      _config(),
      adapter: FakeHttpAdapter((request) async {
        switch (request.path) {
          case '/orders/o1':
            return FakeHttpAdapter.ok(_detail);
          case '/orders/o2':
            return FakeHttpAdapter.ok({
              'orderId': 'o2',
              'viewer': 'SELLER',
              'deliveryMode': 'SELF_PICKUP',
              'escrowProtected': false,
              'address': {'city': 'Pune'},
            });
          case '/orders':
            queries.add(request.queryParameters);
            return FakeHttpAdapter.json(200, {
              'success': true,
              'data': [
                {
                  'orderId': 'o1',
                  'orderNumber': 'VX-1',
                  'createdAt': '2026-11-28T05:00:00Z',
                  'imageUrl': 'https://img/1',
                  'title': 'iPhone 13',
                  'counterpartyName': 'Ravi',
                  'buyerStatus': 'DELIVERED',
                  'totalAmount': 1080,
                  'actions': ['TRACK', 'CONFIRM_RECEIPT'],
                },
                {'orderId': 'o2'},
              ],
              'metadata': {'page': 0, 'size': 20, 'totalElements': 21, 'totalPages': 2},
            });
          default:
            return FakeHttpAdapter.error(404, 'ERROR_ORDER_NOT_FOUND', 'This order was not found');
        }
      }),
    );
    addTearDown(client.dispose);
  });

  test('reads every block of the order, leaving out what it does not understand', () async {
    final order = await OrderDetailRepositoryImpl(client).detail('o1');

    expect(order.orderNumber, 'VX-1');
    expect(order.createdAt, DateTime.utc(2026, 11, 28, 5));
    expect(order.isBuyer, isTrue);
    expect(order.buyerStatus, BuyerOrderStatus.inTransit);
    expect(order.selfPickup, isFalse);
    expect(order.escrowProtected, isTrue);
    expect(order.item?.title, 'iPhone 13');
    expect(order.item?.price, 42999.5);
    expect(order.item?.condition, 'LIKE_NEW');
    expect(order.counterparty?.displayName, 'Ravi');
    expect(order.counterparty?.verified, isTrue);
    expect(order.progress.map((step) => step.step),
        [OrderStep.ordered, OrderStep.shipped, OrderStep.inTransit, OrderStep.delivered]);
    expect(order.progress.map((step) => step.state), [
      OrderStepState.done,
      OrderStepState.done,
      OrderStepState.current,
      OrderStepState.todo,
    ]);
    expect(order.progress[1].location, 'Pune');
    expect(order.progress[3].at, isNull);
    expect(order.eta, DateTime(2026, 12, 2));
    expect(order.timeline.map((entry) => entry.status),
        [BuyerOrderStatus.awaitingPickup, BuyerOrderStatus.pickedUp]);
    expect(order.shipment?.awb, 'AWB9');
    expect(order.address?.name, 'Asha');
    expect(order.address?.phone, '98XXXX3210');
    expect(order.address?.lines, ['12 MG Road', 'Pune, Maharashtra - 411001']);
    expect(order.payment?.total, 1080);
    expect(order.payment?.fees, 20);
    expect(order.payment?.paidAt, DateTime.utc(2026, 11, 28, 5));
    expect(order.sellerProofs.map((photo) => photo.url), ['https://m/1']);
    expect(order.buyerProofs, isEmpty);
    expect(order.stale, isTrue);
    expect(order.exception, TrackingCodes.shipmentException);
    expect(order.actions, ['TRACK', 'CONTACT_SELLER', 'CONTACT_SUPPORT']);
    expect(order.canTrack, isTrue);
    expect(order.canContactSeller, isTrue);
    expect(order.canContactSupport, isTrue);
    expect(order.canConfirmReceipt, isFalse);
    expect(order.canRateSeller, isFalse);
  });

  test('reads a bare self-pickup order for the seller', () async {
    final order = await OrderDetailRepositoryImpl(client).detail('o2');

    expect(order.viewer, OrderViewer.seller);
    expect(order.selfPickup, isTrue);
    expect(order.escrowProtected, isFalse);
    expect(order.item, isNull);
    expect(order.counterparty, isNull);
    expect(order.payment, isNull);
    expect(order.shipment, isNull);
    expect(order.address?.lines, ['Pune']);
    expect(order.progress, isEmpty);
    expect(order.stale, isFalse);
  });

  test('reads a page of My Orders', () async {
    final page = await OrderDetailRepositoryImpl(client).orders(page: 0);

    expect(queries.single, {'page': 0});
    expect(page.hasMore, isTrue);
    expect(page.page, 0);
    final first = page.orders.first;
    expect(first.title, 'iPhone 13');
    expect(first.counterpartyName, 'Ravi');
    expect(first.buyerStatus, BuyerOrderStatus.delivered);
    expect(first.total, 1080);
    expect(first.createdAt, DateTime.utc(2026, 11, 28, 5));
    expect(first.canTrack, isTrue);
    expect(first.canConfirmReceipt, isTrue);
    expect(first.canRateSeller, isFalse);
    final bare = page.orders.last;
    expect(bare.title, isNull);
    expect(bare.total, 0);
    expect(bare.actions, isEmpty);
  });

  test('asks for a status and for the seller\'s orders only when they are chosen', () async {
    final repository = OrderDetailRepositoryImpl(client);

    await repository.orders(filter: OrderHistoryFilter.returned, page: 2);
    await repository.orders(role: OrderListRole.seller, filter: OrderHistoryFilter.all);
    await repository.orders(role: OrderListRole.seller, filter: OrderHistoryFilter.completed);

    expect(queries, [
      {'page': 2, 'filter': 'RETURNED'},
      {'page': 0, 'role': 'SELLER'},
      {'page': 0, 'filter': 'COMPLETED', 'role': 'SELLER'},
    ]);
  });

  test('the chips send their API values, and All sends none', () {
    expect(OrderHistoryFilter.values.map((filter) => filter.wire),
        [null, 'ACTIVE', 'COMPLETED', 'CANCELLED', 'RETURNED']);
  });

  test('the sample orders are one on its way and one delivered, and more in every status',
      () async {
    final repository = MockOrderDetailRepository(now: () => DateTime(2026, 11, 30, 12));
    final page = await repository.orders();
    final transit = await repository.detail(page.orders.first.orderId);
    final delivered = await repository.detail(page.orders[1].orderId);

    expect(page.orders, hasLength(5));
    expect(page.hasMore, isFalse);
    expect(transit.buyerStatus, BuyerOrderStatus.inTransit);
    expect(transit.canConfirmReceipt, isFalse);
    expect(delivered.buyerStatus, BuyerOrderStatus.delivered);
    expect(delivered.canConfirmReceipt, isTrue);
    expect(delivered.progress.last.state, OrderStepState.done);
  });

  test('the sample orders follow the status chips and have a sold list', () async {
    final repository = MockOrderDetailRepository(now: () => DateTime(2026, 11, 30, 12));
    Future<List<BuyerOrderStatus?>> statuses(OrderListRole role, OrderHistoryFilter filter) async =>
        [
          for (final order in (await repository.orders(role: role, filter: filter)).orders)
            order.buyerStatus,
        ];

    expect(await statuses(OrderListRole.buyer, OrderHistoryFilter.active), [
      BuyerOrderStatus.inTransit,
      BuyerOrderStatus.delivered,
    ]);
    expect(await statuses(OrderListRole.buyer, OrderHistoryFilter.completed),
        [BuyerOrderStatus.completed]);
    expect(await statuses(OrderListRole.buyer, OrderHistoryFilter.cancelled),
        [BuyerOrderStatus.cancelled]);
    expect(await statuses(OrderListRole.buyer, OrderHistoryFilter.returned),
        [BuyerOrderStatus.returned]);
    expect(await statuses(OrderListRole.seller, OrderHistoryFilter.all), hasLength(3));
    expect(await statuses(OrderListRole.seller, OrderHistoryFilter.returned), isEmpty);
    final sold = (await repository.orders(role: OrderListRole.seller)).orders.first;
    expect(sold.counterpartyName, 'Asha Patil');
    expect(sold.actions, isEmpty);
  });

  test('the app uses the sample orders only when seller orders are mocked', () {
    final mocked = ProviderContainer(
        overrides: [appConfigProvider.overrideWithValue(_config(sellerOrders: 'mock'))]);
    final real = ProviderContainer(overrides: [
      appConfigProvider.overrideWithValue(_config()),
      apiClientProvider.overrideWithValue(client),
    ]);
    addTearDown(mocked.dispose);
    addTearDown(real.dispose);

    expect(mocked.read(orderDetailRepositoryProvider), isA<MockOrderDetailRepository>());
    expect(real.read(orderDetailRepositoryProvider), isA<OrderDetailRepositoryImpl>());
  });

  test('every step code maps both ways', () {
    for (final step in OrderStep.values) {
      expect(OrderStep.fromWire(step.wire), step);
    }
    expect(OrderStep.fromWire('SHIPPING'), isNull);
  });
}
