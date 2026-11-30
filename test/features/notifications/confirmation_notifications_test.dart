import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/features/notifications/domain/app_notification.dart';
import 'package:valuex_mobile/features/notifications/domain/notification_deep_links.dart';
import 'package:valuex_mobile/features/notifications/presentation/notification_text.dart';
import 'package:valuex_mobile/l10n/app_localizations_en.dart';
import 'package:valuex_mobile/l10n/app_localizations_hi.dart';

final _en = AppLocalizationsEn();
final _hi = AppLocalizationsHi();

AppNotification _n(String type, {Map<String, dynamic> params = const {}}) => AppNotification(
      id: 'n-1',
      eventType: type,
      title: 'Server title',
      body: 'Server body',
      deepLink: '/orders/o1/receipt',
      params: params,
      priority: NotificationPriority.medium,
      read: false,
      createdAt: DateTime(2026, 11, 30),
    );

void main() {
  group('order completion messages (US-031)', () {
    test('tells the seller who confirmed which order, in both languages', () {
      final message = _n('ORDER_CONFIRMED', params: {'buyer': 'Rahul', 'orderNumber': 'VX-1'});

      expect(notificationTitle(_en, message), 'Item received');
      expect(notificationBody(_en, message), 'Rahul confirmed receipt of VX-1');
      expect(notificationTitle(_hi, message), 'सामान मिल गया');
      expect(notificationBody(_hi, message), 'Rahul ने VX-1 मिलने की पुष्टि की');
      expect(
          notificationBody(_en, _n('ORDER_CONFIRMED', params: {'buyer': 'Rahul'})), 'Server body');
    });

    test('tells both parties the payment was auto-released', () {
      final message = _n('ORDER_AUTO_CONFIRMED');

      expect(notificationTitle(_en, message), 'Order completed');
      expect(notificationBody(_en, message), 'Payment auto-released due to no response');
      expect(notificationTitle(_hi, message), 'ऑर्डर पूरा हुआ');
      expect(notificationBody(_hi, message), 'कोई जवाब न मिलने पर भुगतान अपने आप जारी कर दिया गया');
    });

    test('reminds the buyer of the hours left, or shows the server text without them', () {
      final message = _n('RECEIPT_CONFIRM_REMINDER', params: {'hours': 48});

      expect(notificationTitle(_en, message), 'Confirm your item');
      expect(notificationBody(_en, message), '48 hours left to confirm or report a problem');
      expect(notificationBody(_hi, message), 'पुष्टि करने या समस्या बताने के लिए 48 घंटे बचे हैं');
      expect(notificationBody(_en, _n('RECEIPT_CONFIRM_REMINDER', params: {'hours': 'two'})),
          'Server body');
    });

    test('sit in the Orders tab and open Confirm Delivery or Incoming Orders', () {
      for (final type in ['ORDER_CONFIRMED', 'ORDER_AUTO_CONFIRMED', 'RECEIPT_CONFIRM_REMINDER']) {
        expect(notificationCategoryOf(type), NotificationCategory.orders, reason: type);
      }
      expect(notificationTargetFor('/orders/o1/receipt')?.route, RouteNames.orderReceipt('o1'));
      expect(notificationTargetFor('/seller/orders')?.route, RouteNames.sellerOrders);
    });
  });
}
