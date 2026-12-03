import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/features/notifications/domain/app_notification.dart';
import 'package:valuex_mobile/features/notifications/domain/notification_deep_links.dart';
import 'package:valuex_mobile/features/notifications/presentation/notification_presentation.dart';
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
      deepLink: '/orders/o1/reschedule-delivery',
      params: params,
      priority: NotificationPriority.high,
      read: false,
      createdAt: DateTime(2026, 12, 1),
    );

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en');
    await initializeDateFormatting('hi');
  });

  group('a failed delivery and what follows (US-032)', () {
    final respondBy = DateTime(2026, 12, 2, 16, 30);

    test('the failed attempt gives the deadline, in both languages', () {
      final message = _n('DELIVERY_FAILED', params: {'respondBy': respondBy.toIso8601String()});

      expect(notificationTitle(_en, message), 'Delivery attempt failed');
      expect(
          notificationBody(_en, message), 'Delivery attempt failed. Reschedule by 2 Dec, 4:30 PM');
      expect(notificationTitle(_hi, message), 'डिलीवरी का प्रयास विफल रहा');
      expect(notificationBody(_hi, message), startsWith('डिलीवरी का प्रयास विफल रहा।'));
    });

    test('the failed attempt warns when the next one is the last', () {
      final message = _n('DELIVERY_FAILED',
          params: {'respondBy': respondBy.toIso8601String(), 'finalAttempt': true});

      expect(notificationBody(_en, message), endsWith('. This is your last delivery attempt'));
    });

    test('without a deadline the server text shows', () {
      expect(notificationBody(_en, _n('DELIVERY_FAILED')), 'Server body');
    });

    test('the return has a buyer text and a seller text', () {
      final buyer = _n('DELIVERY_RETURNING', params: {'role': 'BUYER'});
      final seller = _n('DELIVERY_RETURNING', params: {'role': 'SELLER'});

      expect(notificationTitle(_en, buyer), 'Item returned to seller');
      expect(notificationBody(_en, buyer), 'Item returned to seller. Refund initiated');
      expect(notificationTitle(_en, seller), 'Your item is coming back');
      expect(
          notificationBody(_hi, seller), 'कूरियर सामान डिलीवर नहीं कर सका और उसे आपको लौटा रहा है');
    });

    test('the item back with the seller and the refund have their texts', () {
      expect(notificationTitle(_en, _n('RETURN_DELIVERED')), 'Your item is back with you');
      expect(notificationBody(_en, _n('RETURN_DELIVERED')), 'The courier has returned your item');
      final refund = _n('REFUND_INITIATED', params: {'amount': '1580.00'});
      expect(notificationTitle(_en, refund), 'Refund initiated');
      expect(notificationBody(_en, refund),
          'Refund of ₹1580.00 initiated. Expect it in 5 to 7 business days');
      expect(notificationBody(_en, _n('REFUND_INITIATED')), 'Server body');
    });

    test('the messages sit in the Orders tab with their own icons', () {
      expect(_n('DELIVERY_FAILED').category, NotificationCategory.orders);
      expect(_n('RETURN_DELIVERED').category, NotificationCategory.orders);
      expect(_n('REFUND_INITIATED').category, NotificationCategory.orders);
      expect(notificationIcon(_n('DELIVERY_FAILED')), Icons.event_repeat);
      expect(notificationIcon(_n('DELIVERY_RETURNING')), Icons.assignment_return_outlined);
      expect(notificationIcon(_n('RETURN_DELIVERED')), Icons.assignment_return_outlined);
      expect(notificationIcon(_n('REFUND_INITIATED')), Icons.currency_rupee);
    });

    test('the failed attempt opens Reschedule Delivery for that order', () {
      final target = notificationTargetFor('/orders/o1/reschedule-delivery');

      expect(target?.route, RouteNames.orderRescheduleDelivery('o1'));
      expect(target?.isTab, isFalse);
      expect(notificationTargetFor('/orders//reschedule-delivery'), isNull);
    });
  });
}
