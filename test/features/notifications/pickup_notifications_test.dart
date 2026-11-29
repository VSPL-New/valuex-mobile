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
      deepLink: '/seller/orders',
      params: params,
      priority: NotificationPriority.medium,
      read: false,
      createdAt: DateTime(2026, 11, 29),
    );

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en');
    await initializeDateFormatting('hi');
  });

  test('the booked pickup names the courier, the item and the day in the seller\'s language', () {
    final booked = _n('PICKUP_SCHEDULED', params: {
      'courier': 'Delhivery',
      'item': 'Hero phone',
      'date': '2026-12-01',
      'awb': 'AWB9'
    });

    expect(notificationTitle(_en, booked), 'Pickup booked');
    expect(notificationBody(_en, booked), 'Delhivery will collect Hero phone on Tue, Dec 1');
    expect(notificationTitle(_hi, booked), 'पिकअप बुक हो गया');
    expect(notificationBody(_hi, booked), contains('Hero phone'));
  });

  test('the booked pickup falls back to the server text when a value is missing', () {
    final partial = _n('PICKUP_SCHEDULED', params: {'courier': 'Delhivery'});

    expect(notificationBody(_en, partial), 'Server body');
  });

  test('the reminder and the delay have their own text, icon, tab and destination', () {
    final reminder = _n('PICKUP_SCHEDULE_REMINDER');
    final delayed = _n('PICKUP_ESCALATED');

    expect(notificationTitle(_en, reminder), 'Schedule your pickup');
    expect(notificationBody(_hi, reminder),
        'सामान पैक करें और अभी पिकअप तय करें ताकि ऑर्डर में देरी न हो');
    expect(notificationTitle(_en, delayed), 'Pickup delayed');
    expect(notificationBody(_en, delayed), "Pickup delayed. We'll notify you when rescheduled");
    expect(notificationIcon(delayed), Icons.local_shipping_outlined);
    expect(delayed.category, NotificationCategory.orders);
    expect(notificationTargetFor(delayed.deepLink)!.route, RouteNames.sellerOrders);
  });
}
