import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/features/notifications/domain/app_notification.dart';
import 'package:valuex_mobile/features/notifications/presentation/notification_text.dart';
import 'package:valuex_mobile/l10n/app_localizations_en.dart';
import 'package:valuex_mobile/l10n/app_localizations_hi.dart';

final _en = AppLocalizationsEn();
final _hi = AppLocalizationsHi();

AppNotification _n(String eventType, {Map<String, dynamic> params = const {}}) => AppNotification(
      id: 'n-$eventType',
      eventType: eventType,
      title: 'Server title',
      body: 'Server body',
      deepLink: null,
      params: params,
      priority: NotificationPriority.medium,
      read: false,
      createdAt: DateTime(2026, 11, 30),
    );

void main() {
  test('the buyer\'s order confirmation names the order number in both languages', () {
    final placed = _n('ORDER_PLACED', params: {
      'orderId': 'o1',
      'orderNumber': 'VX-100',
      'itemTitle': 'Hero phone',
    });

    expect(notificationTitle(_en, placed), 'Order placed');
    expect(notificationBody(_en, placed), 'Your order VX-100 is confirmed');
    expect(notificationTitle(_hi, placed), _hi.notifOrderPlacedTitle);
    expect(notificationTitle(_hi, placed), isNot('Order placed'));
    expect(notificationBody(_hi, placed), contains('VX-100'));
  });

  test('the order confirmation falls back to the server text without an order number', () {
    expect(notificationBody(_en, _n('ORDER_PLACED')), 'Server body');
  });

  test('the seller is told who bought which item', () {
    final order = _n('NEW_ORDER', params: {
      'orderId': 'o1',
      'orderNumber': 'VX-100',
      'itemTitle': 'Hero phone',
      'buyerName': 'Ravi',
    });

    expect(notificationTitle(_en, order), 'New order');
    expect(notificationBody(_en, order), 'Ravi bought Hero phone');
    expect(notificationBody(_hi, order), allOf(contains('Ravi'), contains('Hero phone')));
    expect(notificationTitle(_hi, order), isNot('New order'));
  });

  test('the new order falls back to the server text when the buyer or item is missing', () {
    expect(notificationBody(_en, _n('NEW_ORDER', params: {'buyerName': 'Ravi'})), 'Server body');
    expect(
        notificationBody(_en, _n('NEW_ORDER', params: {'itemTitle': 'Hero phone'})), 'Server body');
  });

  test('a failed, timed out or refunded payment says the cart is saved or the money is back', () {
    final failed = _n('PAYMENT_FAILED', params: {'checkoutId': 'c1'});
    final expired = _n('CHECKOUT_EXPIRED', params: {'checkoutId': 'c1'});
    final refunded =
        _n('ORDER_LINE_REFUNDED', params: {'checkoutId': 'c1', 'itemTitle': 'Hero phone'});

    expect(notificationTitle(_en, failed), 'Payment unsuccessful');
    expect(notificationBody(_en, failed), 'Your cart is still saved');
    expect(notificationTitle(_en, expired), 'Payment timed out');
    expect(notificationBody(_en, expired), 'Your cart is still saved');
    expect(notificationTitle(_en, refunded), 'Item refunded');
    expect(notificationBody(_en, refunded), 'We could not complete one of your items, refunded');
    for (final notification in [failed, expired, refunded]) {
      expect(notificationTitle(_hi, notification), isNot(notificationTitle(_en, notification)));
      expect(notificationBody(_hi, notification), isNot(notificationBody(_en, notification)));
    }
  });

  test('a payment that arrived late and was refunded says so, in both languages', () {
    final refunded = _n('PAYMENT_REFUNDED', params: {'checkoutId': 'c1'});

    expect(notificationTitle(_en, refunded), 'Payment refunded');
    expect(notificationBody(_en, refunded),
        'Your payment arrived after the checkout expired and has been refunded');
    expect(notificationTitle(_hi, refunded), isNot('Payment refunded'));
    expect(notificationBody(_hi, refunded), isNot(notificationBody(_en, refunded)));
    expect(refunded.category, NotificationCategory.orders);
  });

  test('a failed payment for lack of funds says so, any other reason keeps the usual text', () {
    final funds = _n('PAYMENT_FAILED', params: {'code': 'ERROR_INSUFFICIENT_BALANCE'});
    final general = _n('PAYMENT_FAILED', params: {'code': 'ERROR_PAYMENT_FAILED'});

    expect(notificationBody(_en, funds),
        'Payment failed due to insufficient funds. Your cart is still saved');
    expect(notificationBody(_hi, funds), isNot(notificationBody(_en, funds)));
    expect(notificationBody(_en, general), 'Your cart is still saved');
    expect(notificationBody(_en, _n('PAYMENT_FAILED')), 'Your cart is still saved');
  });

  test('the checkout messages are listed under the Orders tab', () {
    for (final type in [
      'ORDER_PLACED',
      'NEW_ORDER',
      'PAYMENT_FAILED',
      'CHECKOUT_EXPIRED',
      'ORDER_LINE_REFUNDED',
      'ORDER_LINE_DROPPED',
      'ORDER_PICKUP_CANCELLED',
    ]) {
      expect(_n(type).category, NotificationCategory.orders, reason: type);
    }
  });

  group('Pay at Pickup (US-022)', () {
    test('the buyer is told to pay the seller when collecting, not protected by escrow', () {
      final placed =
          _n('ORDER_PLACED', params: {'orderNumber': 'VX-200', 'paymentOption': 'PAY_AT_PICKUP'});

      expect(notificationBody(_en, placed), contains('VX-200'));
      expect(notificationBody(_en, placed), contains('Pay the seller when you collect it'));
      expect(notificationBody(_en, placed), contains('not protected by escrow'));
      expect(notificationBody(_hi, placed),
          allOf(contains('VX-200'), isNot(notificationBody(_en, placed))));
      expect(notificationTitle(_en, placed), 'Order placed');
    });

    test('the seller is told the buyer will collect and pay at pickup', () {
      final order = _n('NEW_ORDER', params: {
        'itemTitle': 'Hero phone',
        'buyerName': 'Ravi',
        'paymentOption': 'PAY_AT_PICKUP',
      });

      expect(notificationBody(_en, order), 'Ravi will collect Hero phone and pay you at pickup');
      expect(notificationBody(_hi, order), allOf(contains('Ravi'), contains('Hero phone')));
    });

    test('an item that could not be ordered says it is still in the cart', () {
      final dropped =
          _n('ORDER_LINE_DROPPED', params: {'checkoutId': 'c1', 'itemTitle': 'Hero phone'});

      expect(notificationTitle(_en, dropped), 'Order not placed');
      expect(notificationBody(_en, dropped),
          'We could not place your order for Hero phone. It is still in your cart');
      expect(notificationTitle(_hi, dropped), isNot('Order not placed'));
      expect(notificationBody(_hi, dropped), contains('Hero phone'));
      expect(notificationBody(_en, _n('ORDER_LINE_DROPPED')), 'Server body');
    });

    test('an uncollected order that was cancelled says so for both people', () {
      final cancelled = _n('ORDER_PICKUP_CANCELLED', params: {'orderNumber': 'VX-200'});

      expect(notificationTitle(_en, cancelled), 'Order cancelled');
      expect(notificationBody(_en, cancelled),
          'Order VX-200 was cancelled because the item was not collected in time');
      expect(notificationBody(_hi, cancelled), contains('VX-200'));
      expect(notificationBody(_en, _n('ORDER_PICKUP_CANCELLED')), 'Server body');
    });
  });
}
