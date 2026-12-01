import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/features/cart/domain/cart.dart';
import 'package:valuex_mobile/features/cart/domain/delivery.dart';

import 'cart_fixtures.dart';

void main() {
  group('CartDelivery', () {
    test('a line the server sends without a choice has none', () {
      expect(CartLine.fromJson(lineJson('i1')).delivery.chosen, isFalse);
      expect(CartDelivery.fromJson(null).chosen, isFalse);
      expect(CartDelivery.fromJson(deliveryJson()).chosen, isFalse);
    });

    test('reads a delivery choice with its cost, date and warning', () {
      final delivery = CartLine.fromJson(
        lineJson(
          'i1',
          delivery: deliveryJson(
            mode: 'DELIVERY',
            addressId: 'a1',
            cost: 60,
            eta: '2026-11-25',
            warning: 'SHIPPING_EXCEEDS_PRICE',
          ),
        ),
      ).delivery;

      expect(delivery.chosen, isTrue);
      expect(delivery.mode, DeliveryMode.delivery);
      expect(delivery.addressId, 'a1');
      expect(delivery.shippingCost, 60);
      expect(delivery.shippingEta, DateTime(2026, 11, 25));
      expect(delivery.paymentOption, isNull);
      expect(delivery.warning, CartDelivery.shippingExceedsPrice);
    });

    test('reads a self-pickup choice with its payment option and no cost', () {
      final delivery = CartDelivery.fromJson(
        deliveryJson(mode: 'SELF_PICKUP', payment: 'PAY_AT_PICKUP'),
      );

      expect(delivery.mode, DeliveryMode.selfPickup);
      expect(delivery.paymentOption, PaymentOption.payAtPickup);
      expect(delivery.shippingCost, isNull);
      expect(delivery.addressId, isNull);
    });

    test('reads a cost sent as text', () {
      expect(CartDelivery.fromJson(deliveryJson(mode: 'DELIVERY', cost: '60.00')).shippingCost, 60);
    });

    test('knows the API words of both enums and ignores an unknown one', () {
      expect(DeliveryMode.delivery.api, 'DELIVERY');
      expect(DeliveryMode.selfPickup.api, 'SELF_PICKUP');
      expect(PaymentOption.payNow.api, 'PAY_NOW');
      expect(PaymentOption.payAtPickup.api, 'PAY_AT_PICKUP');
      expect(DeliveryMode.fromApi('TELEPORT'), isNull);
      expect(PaymentOption.fromApi(null), isNull);
    });
  });

  group('DeliveryOptions', () {
    test('reads both ways with the cost, date, courier and pickup place', () {
      final options = DeliveryOptions.fromJson(
        optionsJson(cost: '60.00', eta: '2026-11-25', warning: 'SHIPPING_EXCEEDS_PRICE'),
      );

      expect(options.itemId, 'i1');
      expect(options.delivery.available, isTrue);
      expect(options.delivery.cost, 60);
      expect(options.delivery.etaDate, DateTime(2026, 11, 25));
      expect(options.delivery.courierName, 'Standard delivery');
      expect(options.delivery.exceedsPrice, isTrue);
      expect(options.selfPickup.available, isTrue);
      expect(options.selfPickup.sellerName, 'Asha K');
      expect(options.selfPickup.place!.text, '4 FC Road, Pune, Maharashtra 411004');
    });

    test('says why a way is not possible', () {
      final options = DeliveryOptions.fromJson(optionsJson(delivery: false, pickup: false));

      expect(options.delivery.available, isFalse);
      expect(options.delivery.reason, 'ERROR_NO_DELIVERY_AVAILABLE');
      expect(options.delivery.exceedsPrice, isFalse);
      expect(options.selfPickup.available, isFalse);
      expect(options.selfPickup.reason, 'ERROR_NO_SELF_PICKUP');
      expect(options.selfPickup.place, isNull);
      expect(options.selfPickup.payAtPickup.available, isFalse);
    });

    test('Pay at Pickup is offered with its warning only when the seller allows it (US-022)', () {
      final allowed = DeliveryOptions.fromJson(optionsJson()).selfPickup.payAtPickup;
      final refused =
          DeliveryOptions.fromJson(optionsJson(payAtPickup: false)).selfPickup.payAtPickup;

      expect(allowed.available, isTrue);
      expect(allowed.warning, 'WARNING_NO_PLATFORM_PROTECTION');
      expect(allowed.reason, isNull);
      expect(refused.available, isFalse);
      expect(refused.reason, 'ERROR_SELLER_DISABLED_PAY_AT_PICKUP');
      expect(PayAtPickupOffer.fromJson(null).available, isFalse);
      expect(PayAtPickupOffer.fromJson(const <String, dynamic>{}).available, isFalse);
    });

    test('the pickup place leaves out what is not known', () {
      expect(const PickupPlace(city: 'Pune').text, 'Pune');
      expect(const PickupPlace(line1: 'Kharadi', city: 'Pune').text, 'Kharadi, Pune');
      expect(const PickupPlace(city: 'Pune', state: 'Maharashtra').text, 'Pune, Maharashtra');
      expect(const PickupPlace(line1: ' ', city: 'Pune', pincode: '411014').text, 'Pune, 411014');
      expect(const PickupPlace().text, isEmpty);
    });
  });

  group('couriers (US-122)', () {
    final couriers = [
      courierJson('101', 'Delhivery', '60.00', '2026-11-27'),
      courierJson('102', 'BlueDart', 90, '2026-11-25', fastest: true),
      courierJson('103', 'Xpressbees', '75.00', '2026-11-25'),
      courierJson('104', 'Ecom', 50, null, cheapest: true),
    ];

    List<String?> ids(List<CourierQuote> list) => [for (final c in list) c.courierId];

    test('a choice keeps the courier the buyer picked', () {
      final delivery = CartDelivery.fromJson(deliveryJson(
        mode: 'DELIVERY',
        addressId: 'a1',
        cost: 60,
        courierId: '101',
        courierName: 'Delhivery',
      ));

      expect(delivery.courierId, '101');
      expect(delivery.courierName, 'Delhivery');
      expect(CartDelivery.fromJson(deliveryJson(mode: 'DELIVERY')).courierId, isNull);
    });

    test('reads the courier list with its labels and dates', () {
      final offer = optionsOf(cost: '50.00', couriers: couriers).delivery;

      expect(offer.couriers, hasLength(4));
      final first = offer.couriers.first;
      expect(first.courierId, '101');
      expect(first.name, 'Delhivery');
      expect(first.cost, 60);
      expect(first.etaDate, DateTime(2026, 11, 27));
      expect(first.cheapest, isFalse);
      expect(offer.couriers[1].fastest, isTrue);
      expect(offer.couriers[3].cheapest, isTrue);
      expect(offer.couriers[3].etaDate, isNull);
    });

    test('an offer without a list has no couriers, and a courier without a name reads as empty',
        () {
      expect(optionsOf(cost: 60).delivery.couriers, isEmpty);
      expect(
        CourierQuote.fromJson({'courierId': null, 'cost': 40}),
        isA<CourierQuote>()
            .having((c) => c.name, 'name', '')
            .having((c) => c.courierId, 'id', isNull)
            .having((c) => c.cheapest, 'cheapest', isFalse)
            .having((c) => c.fastest, 'fastest', isFalse),
      );
    });

    test('sorts by price, cheapest first', () {
      final offer = optionsOf(cost: '50.00', couriers: couriers).delivery;

      expect(ids(offer.sorted(CourierSort.price)), ['104', '101', '103', '102']);
    });

    test('sorts by speed, earliest day first, then price, and a missing day last', () {
      final offer = optionsOf(cost: '50.00', couriers: couriers).delivery;

      expect(ids(offer.sorted(CourierSort.speed)), ['103', '102', '101', '104']);
    });

    test('sorting does not change the list the server sent', () {
      final offer = optionsOf(cost: '50.00', couriers: couriers).delivery;

      offer.sorted(CourierSort.speed);

      expect(ids(offer.couriers), ['101', '102', '103', '104']);
    });

    test('two couriers without a day keep price order when sorted by speed', () {
      final offer = optionsOf(cost: 40, couriers: [
        courierJson('1', 'A', 70, null),
        courierJson('2', 'B', 40, null),
      ]).delivery;

      expect(ids(offer.sorted(CourierSort.speed)), ['2', '1']);
    });

    test('knows the two reasons delivery is refused', () {
      final item = optionsOf(delivery: false, deliveryReason: DeliveryOffer.notAvailable);
      final pin = optionsOf(delivery: false, deliveryReason: DeliveryOffer.pinNotServiceable);

      expect(DeliveryOffer.notAvailable, 'ERROR_DELIVERY_NOT_AVAILABLE');
      expect(DeliveryOffer.pinNotServiceable, 'ERROR_PIN_NOT_SERVICEABLE');
      expect(item.delivery.reason, DeliveryOffer.notAvailable);
      expect(pin.delivery.reason, DeliveryOffer.pinNotServiceable);
    });
  });
}
