import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/features/notifications/domain/app_notification.dart';
import 'package:valuex_mobile/features/notifications/domain/notification_deep_links.dart';
import 'package:valuex_mobile/features/notifications/presentation/notification_text.dart';
import 'package:valuex_mobile/l10n/app_localizations_en.dart';
import 'package:valuex_mobile/l10n/app_localizations_hi.dart';

final _en = AppLocalizationsEn();
final _hi = AppLocalizationsHi();

AppNotification _n({Map<String, dynamic> params = const {}}) => AppNotification(
      id: 'n-1',
      eventType: 'RECEIPT_PROOF_REQUESTED',
      title: 'Server title',
      body: 'Server body',
      deepLink: '/orders/o1/receipt',
      params: params,
      priority: NotificationPriority.medium,
      read: false,
      createdAt: DateTime(2026, 11, 30),
    );

void main() {
  group('the buyer\'s delivery message (US-030)', () {
    test('asks to check and confirm within the days given, in both languages', () {
      final message = _n(params: {'orderId': 'o1', 'days': 7});

      expect(notificationTitle(_en, message), 'Your item is delivered');
      expect(notificationBody(_en, message), 'Check it and confirm within 7 days');
      expect(notificationTitle(_hi, message), 'आपका सामान डिलीवर हो गया है');
      expect(notificationBody(_hi, message), 'इसे जाँचें और 7 दिनों में पुष्टि करें');
    });

    test('shows the server text when the days are missing', () {
      expect(notificationBody(_en, _n(params: {'days': 'seven'})), 'Server body');
    });

    test('sits in the Orders tab and opens Confirm Delivery for the order', () {
      expect(notificationCategoryOf('RECEIPT_PROOF_REQUESTED'), NotificationCategory.orders);
      expect(notificationTargetFor('/orders/o1/receipt')?.route, RouteNames.orderReceipt('o1'));
      expect(notificationTargetFor('/orders/o1/receipt/')?.route, RouteNames.orderReceipt('o1'));
      expect(notificationTargetFor('/orders/o1/receipt/extra'), isNull);
    });
  });
}
