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
      deepLink: '/orders/o1/tracking',
      params: params,
      priority: NotificationPriority.medium,
      read: false,
      createdAt: DateTime(2026, 11, 30),
    );

void main() {
  setUpAll(() async {
    await initializeDateFormatting('en');
    await initializeDateFormatting('hi');
  });

  group('the buyer\'s tracking messages (US-029)', () {
    test('each shipping step has its own text in both languages', () {
      final steps = {
        'PICKED_UP': ('Your item has been picked up', 'आपका सामान पिकअप हो गया है'),
        'IN_TRANSIT': ('Your item is on its way', 'आपका सामान रास्ते में है'),
        'OUT_FOR_DELIVERY': (
          'Your item is out for delivery',
          'आपका सामान डिलीवरी के लिए निकल चुका है'
        ),
        'DELIVERED': ('Your item has been delivered', 'आपका सामान डिलीवर हो गया है'),
        // US-023
        'PICKUP_SCHEDULED': (
          'Your order is awaiting pickup by the courier',
          'आपका ऑर्डर कूरियर के पिकअप का इंतज़ार कर रहा है'
        ),
        'CANCELLED': ('Your order was cancelled', 'आपका ऑर्डर रद्द कर दिया गया'),
        'RETURN_TO_SELLER': (
          'Your item is being returned to the seller',
          'आपका सामान विक्रेता को वापस भेजा जा रहा है'
        ),
      };
      for (final MapEntry(key: status, value: (en, hi)) in steps.entries) {
        final message = _n('ORDER_STATUS_CHANGED', params: {'status': status});
        expect(notificationTitle(_en, message), 'Order update');
        expect(notificationBody(_en, message), en);
        expect(notificationBody(_hi, message), hi);
      }
    });

    test('a status this app does not tell shows the server text', () {
      expect(notificationBody(_en, _n('ORDER_STATUS_CHANGED', params: {'status': 'COMPLETED'})),
          'Server body');
    });

    test('a delay and a loss have the story texts', () {
      final delayed = _n('SHIPMENT_DELAYED');
      final lost = _n('SHIPMENT_LOST');

      expect(notificationTitle(_en, delayed), 'Delivery delayed');
      expect(notificationBody(_en, delayed), 'Delivery delayed due to logistical issues');
      expect(notificationTitle(_hi, lost), 'सामान का पता नहीं चल रहा');
      expect(notificationBody(_en, lost), 'Item cannot be located. Dispute process initiated');
    });

    test('the messages sit in the Orders tab with a delivery icon and open the order\'s tracking',
        () {
      for (final type in [
        'ORDER_STATUS_CHANGED',
        'SHIPMENT_DELAYED',
        'SHIPMENT_LOST',
        'PICKED_UP'
      ]) {
        expect(notificationCategoryOf(type), NotificationCategory.orders, reason: type);
      }
      expect(notificationIcon(_n('SHIPMENT_DELAYED')), Icons.local_shipping_outlined);
      expect(notificationIcon(_n('SHIPMENT_LOST')), Icons.report_problem_outlined);
      expect(notificationTargetFor('/orders/o1/tracking')?.route, RouteNames.orderTracking('o1'));
      expect(notificationTargetFor('/orders/o1/tracking/')?.route, RouteNames.orderTracking('o1'));
      expect(notificationTargetFor('/orders/o1')?.route, RouteNames.orderDetails('o1'));
      expect(notificationTargetFor('/orders/o1/other'), isNull);
      expect(notificationTargetFor('/orders//tracking'), isNull);
    });
  });

  group('the seller\'s pickup results in Hindi too (US-028 hand-off)', () {
    test('a rescheduled pickup gives the new day and offers another', () {
      final failed = _n('PICKUP_FAILED', params: {
        'outcome': 'RESCHEDULED',
        'date': '2026-11-21',
        'reschedulesLeft': 1,
      });

      expect(notificationTitle(_en, failed), 'Pickup failed');
      expect(
          notificationBody(_en, failed),
          'Seller not available. Rescheduling pickup. New pickup on Sat, Nov 21. '
          'Tap Reschedule to choose another date');
      expect(notificationTitle(_hi, failed), 'पिकअप विफल');
      expect(notificationBody(_hi, failed), startsWith('विक्रेता उपलब्ध नहीं थे'));
      expect(notificationIcon(failed), Icons.local_shipping_outlined);
    });

    test('the last reschedule offers no other date, and a missing date is left out', () {
      final failed = _n('PICKUP_FAILED', params: {'outcome': 'RESCHEDULED', 'reschedulesLeft': 0});

      expect(notificationBody(_en, failed), 'Seller not available. Rescheduling pickup');
    });

    test('an escalation and a mismatch have their own texts; an unknown outcome the server text',
        () {
      expect(notificationBody(_en, _n('PICKUP_FAILED', params: {'outcome': 'ESCALATED'})),
          'Pickup failed again. Pickup can be rescheduled only twice. Contact support');
      expect(notificationBody(_hi, _n('PICKUP_FAILED', params: {'outcome': 'MISMATCH'})),
          'सामान ऑर्डर से मेल नहीं खाता। सहायता टीम को भेजा जा रहा है');
      expect(
          notificationBody(_en, _n('PICKUP_FAILED', params: {'outcome': 'OTHER'})), 'Server body');
    });

    test('the receipt names the courier, AWB, order and time, with or without the AWB', () {
      final params = {
        'courier': 'Delhivery',
        'orderNumber': 'VX-1',
        'awb': 'AWB9',
        'pickedUpAt': '2026-11-20T09:00:00Z',
      };
      final receipt = _n('PICKED_UP', params: params);
      final withoutAwb = _n('PICKED_UP', params: {...params}..remove('awb'));

      expect(notificationTitle(_en, receipt), 'Item picked up');
      expect(notificationBody(_en, receipt),
          startsWith('Picked up by Delhivery, AWB AWB9. Order VX-1, '));
      expect(notificationBody(_en, withoutAwb), startsWith('Picked up by Delhivery. Order VX-1, '));
      expect(notificationBody(_hi, receipt), startsWith('Delhivery ने पिकअप किया, AWB AWB9'));
      expect(
          notificationBody(_en, _n('PICKED_UP', params: {'courier': 'Delhivery'})), 'Server body');
    });
  });
}
