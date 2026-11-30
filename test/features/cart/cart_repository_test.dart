import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_client.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/cart/data/cart_repository.dart';
import 'package:valuex_mobile/features/cart/domain/cart.dart';
import 'package:valuex_mobile/features/cart/domain/delivery.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_secure_storage.dart';
import 'cart_fixtures.dart';

final _config = AppConfig.parse(
  env: 'dev',
  apiBaseUrl: 'http://localhost:8080/api/v1',
  aadhaarFlow: 'sandbox',
);

void main() {
  late FakeHttpAdapter adapter;
  late CartRepository repository;

  void answer(ResponseBody Function(RequestOptions options) reply) {
    adapter = FakeHttpAdapter((options) async => reply(options));
    repository = CartRepository(ApiClient(FakeSecureStorage(), _config, adapter: adapter));
  }

  group('the cart as the server sends it', () {
    test('reads groups, lines, prices, times and the total of what can be bought', () {
      final data = cartOf([
        groupJson('s1', 'Asha', [
          lineJson('i1', agreedPrice: 800, currentPrice: '900.00'),
          lineJson('i2', agreedPrice: '200.50', status: 'EXPIRED', problem: 'ERROR_CART_EXPIRED'),
        ]),
        groupJson('s2', null, [lineJson('i3', agreedPrice: '100.00', status: 'PENDING')]),
      ]);

      expect(data.cartId, 'c1');
      expect(data.itemCount, 3);
      expect(data.validCount, 1);
      expect(data.isEmpty, isFalse);
      expect(data.groups.map((g) => g.sellerName), ['Asha', null]);
      final line = data.groups.first.items.first;
      expect(line.agreedPrice, 800);
      expect(line.currentPrice, 900);
      expect(line.status, CartLineStatus.accepted);
      expect(line.agreementValidUntil, isNotNull);
      expect(data.groups.first.items.last.problem, 'ERROR_CART_EXPIRED');
      expect(data.payableTotal, 800);
    });

    test(
        'only a line that can be bought, has a delivery choice and is paid now is ready for checkout',
        () {
      final data = cartOf([
        groupJson('s1', 'Asha', [
          lineJson('ready', delivery: deliveryJson(mode: 'DELIVERY', cost: 60)),
          lineJson('pickup-now', delivery: deliveryJson(mode: 'SELF_PICKUP', payment: 'PAY_NOW')),
          lineJson('pickup-later',
              delivery: deliveryJson(mode: 'SELF_PICKUP', payment: 'PAY_AT_PICKUP')),
          lineJson('no-choice'),
          lineJson('pending', status: 'PENDING', delivery: deliveryJson(mode: 'DELIVERY')),
        ]),
      ]);

      final lines = {for (final line in data.groups.first.items) line.itemId: line};
      expect(data.checkoutLines.map((l) => l.itemId), ['ready', 'pickup-now']);
      expect(lines['pickup-later']!.needsPayNow, isTrue);
      expect(lines['pickup-later']!.readyForCheckout, isFalse);
      expect(lines['no-choice']!.needsPayNow, isFalse);
      expect(lines['pending']!.readyForCheckout, isFalse);
      expect(lines['pending']!.needsPayNow, isFalse);
    });

    test('an empty cart has no id and no groups', () {
      final data = cartOf([]);

      expect(data.cartId, isNull);
      expect(data.isEmpty, isTrue);
      expect(data.payableTotal, 0);
    });

    test('maps every status and treats an unknown one as expired', () {
      expect(CartLineStatus.fromApi('ACCEPTED'), CartLineStatus.accepted);
      expect(CartLineStatus.fromApi('PENDING'), CartLineStatus.pending);
      expect(CartLineStatus.fromApi('UNAVAILABLE'), CartLineStatus.unavailable);
      expect(CartLineStatus.fromApi('EXPIRED'), CartLineStatus.expired);
      expect(CartLineStatus.fromApi('SOMETHING'), CartLineStatus.expired);
      expect(CartLineStatus.fromApi(null), CartLineStatus.expired);
      expect(CartLineStatus.accepted.payable, isTrue);
      expect(CartLineStatus.pending.payable, isFalse);
    });

    test('a line without a listing has no title, price or agreement end', () {
      final line = CartLine.fromJson({
        ...lineJson('i1', title: null, currentPrice: null),
        'agreementValidUntil': null,
      });

      expect(line.title, isNull);
      expect(line.currentPrice, isNull);
      expect(line.agreementValidUntil, isNull);
    });

    test('the summary reads both numbers', () {
      final summary = CartSummary.fromJson({'itemCount': 4, 'validCount': 3});

      expect(summary.itemCount, 4);
      expect(summary.validCount, 3);
    });
  });

  group('repository', () {
    test('reads the cart from GET /cart', () async {
      answer((_) => FakeHttpAdapter.ok({
            'cartId': 'c1',
            'serverTime': cartServerTime.toIso8601String(),
            'itemCount': 0,
            'validCount': 0,
            'groups': <Object>[],
          }));

      final data = await repository.get();

      expect(adapter.requests.single.path, '/cart');
      expect(adapter.requests.single.method, 'GET');
      expect(data.isEmpty, isTrue);
    });

    test('reads the summary from GET /cart/summary', () async {
      answer((_) => FakeHttpAdapter.ok({'itemCount': 2, 'validCount': 1}));

      final summary = await repository.summary();

      expect(adapter.requests.single.path, '/cart/summary');
      expect(summary.itemCount, 2);
    });

    test('adds with only the listing id and tells a new line (201) from an existing one (200)',
        () async {
      var status = 201;
      answer((_) => FakeHttpAdapter.json(status, {'success': true, 'data': lineJson('i1')}));

      final first = await repository.add('l1');
      status = 200;
      final again = await repository.add('l1');

      expect(adapter.requests.first.path, '/cart/items');
      expect(adapter.requests.first.method, 'POST');
      expect(adapter.requests.first.data, {'listingId': 'l1'});
      expect(first.created, isTrue);
      expect(again.created, isFalse);
      expect(first.line.itemId, 'i1');
    });

    test('removes with DELETE /cart/items/{id} and treats 204 as done', () async {
      answer((_) => ResponseBody.fromString('', 204));

      await repository.remove('i1');

      expect(adapter.requests.single.path, '/cart/items/i1');
      expect(adapter.requests.single.method, 'DELETE');
    });

    group('delivery (US-020)', () {
      test('asks what a line allows, with and without an address', () async {
        answer((_) => FakeHttpAdapter.ok(optionsJson(cost: '60.00', eta: '2026-11-25')));

        final withAddress = await repository.deliveryOptions('i1', addressId: 'a1');
        await repository.deliveryOptions('i1');

        expect(adapter.requests.first.path, '/cart/items/i1/delivery-options');
        expect(adapter.requests.first.method, 'GET');
        expect(adapter.requests.first.queryParameters, {'addressId': 'a1'});
        expect(adapter.requests.last.queryParameters, isEmpty);
        expect(withAddress.delivery.cost, 60);
      });

      test('saves a delivery choice with the cost shown and never a price', () async {
        answer((_) => FakeHttpAdapter.ok(lineJson(
              'i1',
              delivery:
                  deliveryJson(mode: 'DELIVERY', addressId: 'a1', cost: 60, eta: '2026-11-25'),
            )));

        final line = await repository.chooseDelivery(
          'i1',
          mode: DeliveryMode.delivery,
          addressId: 'a1',
          expectedShippingCost: 60,
          termsAccepted: true,
        );

        final request = adapter.requests.single;
        expect(request.path, '/cart/items/i1/delivery');
        expect(request.method, 'PUT');
        expect(request.data, {
          'mode': 'DELIVERY',
          'addressId': 'a1',
          'expectedShippingCost': 60,
          'termsAccepted': true,
        });
        expect((request.data as Map).keys, isNot(contains('price')));
        expect(line.delivery.mode, DeliveryMode.delivery);
      });

      test('saves a self-pickup choice with its payment option and no address', () async {
        answer((_) => FakeHttpAdapter.ok(lineJson(
              'i1',
              delivery: deliveryJson(mode: 'SELF_PICKUP', payment: 'PAY_NOW'),
            )));

        await repository.chooseDelivery(
          'i1',
          mode: DeliveryMode.selfPickup,
          paymentOption: PaymentOption.payNow,
          termsAccepted: true,
        );

        expect(adapter.requests.single.data, {
          'mode': 'SELF_PICKUP',
          'paymentOption': 'PAY_NOW',
          'termsAccepted': true,
        });
      });

      test('sends the courier the buyer picked, and none when there is no list', () async {
        answer((_) => FakeHttpAdapter.ok(lineJson(
              'i1',
              delivery: deliveryJson(
                mode: 'DELIVERY',
                addressId: 'a1',
                cost: 75,
                eta: '2026-11-25',
                courierId: '103',
                courierName: 'Xpressbees',
              ),
            )));

        final line = await repository.chooseDelivery(
          'i1',
          mode: DeliveryMode.delivery,
          addressId: 'a1',
          expectedShippingCost: 75,
          courierId: '103',
          termsAccepted: true,
        );

        expect(adapter.requests.single.data, {
          'mode': 'DELIVERY',
          'addressId': 'a1',
          'expectedShippingCost': 75,
          'courierId': '103',
          'termsAccepted': true,
        });
        expect(line.delivery.courierId, '103');
        expect(line.delivery.courierName, 'Xpressbees');
      });

      test('surfaces a courier that is no longer available', () async {
        answer((_) => FakeHttpAdapter.error(
              409,
              'ERROR_COURIER_NOT_AVAILABLE',
              'This courier is no longer available',
            ));

        await expectLater(
          repository.chooseDelivery('i1',
              mode: DeliveryMode.delivery, addressId: 'a1', courierId: '103', termsAccepted: true),
          throwsA(isA<ApiError>().having((e) => e.code, 'code', 'ERROR_COURIER_NOT_AVAILABLE')),
        );
      });

      test('surfaces a changed shipping cost with the new figure', () async {
        answer((_) => FakeHttpAdapter.error(
              409,
              'ERROR_SHIPPING_CHANGED',
              'Shipping cost has changed. Please review',
              details: {'shippingCost': '90.00'},
            ));

        await expectLater(
          repository.chooseDelivery('i1',
              mode: DeliveryMode.delivery, addressId: 'a1', termsAccepted: true),
          throwsA(isA<ApiError>()
              .having((e) => e.code, 'code', 'ERROR_SHIPPING_CHANGED')
              .having((e) => e.details['shippingCost'], 'cost', '90.00')),
        );
      });
    });

    test('surfaces the server code and details of a refusal', () async {
      answer((_) => FakeHttpAdapter.error(
          409, 'ERROR_MAX_CART_ITEMS', 'Cart limit reached (3 items)',
          details: {'limit': '3'}));

      await expectLater(
        repository.add('l1'),
        throwsA(isA<ApiError>()
            .having((e) => e.code, 'code', 'ERROR_MAX_CART_ITEMS')
            .having((e) => e.details['limit'], 'limit', '3')),
      );
    });
  });
}
