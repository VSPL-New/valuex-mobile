import 'package:intl/intl.dart';
import '../../../core/utils/formatters.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/app_notification.dart';

/// The title in the user's language for the listing messages (US-115); every other message, and a
/// listing message whose values are missing, shows the server's English text.
String notificationTitle(AppLocalizations l10n, AppNotification notification) {
  return switch (notification.eventType) {
    'LISTING_UNDER_REVIEW' => l10n.notifListingUnderReviewTitle,
    'LISTING_PUBLISHED' => l10n.notifListingPublishedTitle,
    'LISTING_REVISION_REQUIRED' => l10n.notifListingRevisionTitle,
    'LISTING_REJECTED_FINAL' => l10n.notifListingRejectedTitle,
    'LISTING_REFUND_DUE' => l10n.notifListingRefundTitle,
    'LISTING_PAYMENT_FAILED' => l10n.notifListingPaymentFailedTitle,
    'LISTING_EXPIRED' => l10n.notifListingExpiredTitle,
    'LISTING_REMOVED_BY_ADMIN' => l10n.notifListingRemovedTitle,
    'SAVED_SEARCH_MATCHES' => l10n.notifSavedSearchTitle,
    'SAVED_LISTING_UNAVAILABLE' => l10n.notifSavedListingTitle,
    'PICKUP_SCHEDULED' => l10n.notifPickupScheduledTitle,
    'PICKUP_SCHEDULE_REMINDER' => l10n.notifPickupReminderTitle,
    'PICKUP_ESCALATED' => l10n.notifPickupDelayedTitle,
    'PICKUP_FAILED' => l10n.notifPickupFailedTitle,
    'PICKED_UP' => l10n.notifPickedUpTitle,
    'ORDER_STATUS_CHANGED' => l10n.notifOrderUpdateTitle,
    'SHIPMENT_DELAYED' => l10n.notifShipmentDelayedTitle,
    'SHIPMENT_LOST' => l10n.notifShipmentLostTitle,
    'ORDER_PLACED' => l10n.notifOrderPlacedTitle,
    'NEW_ORDER' => l10n.notifNewOrderTitle,
    'PAYMENT_FAILED' => l10n.notifPaymentFailedTitle,
    'PAYMENT_REFUNDED' => l10n.notifPaymentRefundedTitle,
    'CHECKOUT_EXPIRED' => l10n.notifCheckoutExpiredTitle,
    'ORDER_LINE_REFUNDED' => l10n.notifOrderRefundedTitle,
    'ORDER_LINE_DROPPED' => l10n.notifOrderDroppedTitle,
    'ORDER_PICKUP_CANCELLED' => l10n.notifPickupCancelledTitle,
    'RECEIPT_PROOF_REQUESTED' => l10n.notifReceiptRequestedTitle,
    'ORDER_CONFIRMED' => l10n.notifOrderConfirmedTitle,
    'ORDER_AUTO_CONFIRMED' => l10n.notifOrderAutoConfirmedTitle,
    'RECEIPT_CONFIRM_REMINDER' => l10n.notifReceiptReminderTitle,
    'DELIVERY_FAILED' => l10n.notifDeliveryFailedTitle,
    'DELIVERY_RETURNING' => notification.params['role'] == 'SELLER'
        ? l10n.notifDeliveryReturningSellerTitle
        : l10n.notifDeliveryReturningTitle,
    'RETURN_DELIVERED' => l10n.notifReturnDeliveredTitle,
    'REFUND_INITIATED' => l10n.notifRefundInitiatedTitle,
    _ => _offerTitle(l10n, notification) ?? notification.title,
  };
}

/// "N new items match "name": title; title and more." from the digest's values; null when the
/// count or name are missing, so the server's English text shows instead.
String? _savedSearchBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final count = params['count'] is num ? (params['count'] as num).toInt() : null;
  final name = _text(params['name']);
  if (count == null || count < 1 || name == null) return null;
  final titles = [
    for (final title in params['titles'] as List<dynamic>? ?? const [])
      if (_text(title) != null) title as String,
  ];
  final head = l10n.notifSavedSearchBody(count, name);
  if (titles.isEmpty) return '$head.';
  final more = count > titles.length ? ' ${l10n.notifSavedSearchAndMore}' : '';
  return '$head: ${titles.join('; ')}$more.';
}

/// "\"title\" has been sold." and the like, from the reason and title; null when either is missing, so
/// the server's English text shows instead.
String? _savedListingBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final title = _text(params['title']);
  if (title == null) return null;
  return switch (_text(params['reason'])) {
    'SOLD' => l10n.notifSavedListingSold(title),
    'EXPIRED' => l10n.notifSavedListingExpired(title),
    'REMOVED' || 'DELETED' => l10n.notifSavedListingRemoved(title),
    'SELLER_SUSPENDED' => l10n.notifSavedListingUnavailable(title),
    _ => null,
  };
}

String notificationBody(AppLocalizations l10n, AppNotification notification) {
  final params = notification.params;
  final title = _text(params['title']);
  final reason = _text(params['reason']);
  final amount = _text(params['amount']);
  final attempt = params['attempt'] is num ? (params['attempt'] as num).toInt() : null;
  final localized = switch (notification.eventType) {
    'LISTING_UNDER_REVIEW' => l10n.notifListingUnderReviewBody,
    'LISTING_PUBLISHED' => title == null ? null : l10n.notifListingPublishedBody(title),
    'LISTING_REVISION_REQUIRED' => title == null || reason == null
        ? null
        : attempt == null
            ? l10n.notifListingRevisionEditBody(title, reason)
            : l10n.notifListingRevisionBody(title, reason, attempt),
    'LISTING_REJECTED_FINAL' => title == null
        ? null
        : amount == null
            ? l10n.notifListingRejectedBody(title)
            : l10n.notifListingRejectedRefundBody(title, amount),
    'LISTING_REFUND_DUE' => amount == null ? null : l10n.notifListingRefundBody(amount),
    'LISTING_PAYMENT_FAILED' => l10n.notifListingPaymentFailedBody,
    'LISTING_EXPIRED' => title == null ? null : l10n.notifListingExpiredBody(title),
    'LISTING_REMOVED_BY_ADMIN' => title == null ? null : l10n.notifListingRemovedBody(title),
    'SAVED_SEARCH_MATCHES' => _savedSearchBody(l10n, params),
    'SAVED_LISTING_UNAVAILABLE' => _savedListingBody(l10n, params),
    'PICKUP_SCHEDULED' => _pickupScheduledBody(l10n, params),
    'PICKUP_SCHEDULE_REMINDER' => l10n.notifPickupReminderBody,
    'PICKUP_ESCALATED' => l10n.notifPickupDelayedBody,
    'PICKUP_FAILED' => _pickupFailedBody(l10n, params),
    'PICKED_UP' => _pickedUpBody(l10n, params),
    'ORDER_STATUS_CHANGED' => _orderStatusBody(l10n, params),
    'SHIPMENT_DELAYED' => l10n.trackingExceptionBanner,
    'SHIPMENT_LOST' => l10n.trackingLostBanner,
    'ORDER_PLACED' => _orderPlacedBody(l10n, params),
    'NEW_ORDER' => _newOrderBody(l10n, params),
    'PAYMENT_FAILED' => _text(params['code']) == 'ERROR_INSUFFICIENT_BALANCE'
        ? l10n.notifPaymentFailedFundsBody
        : l10n.notifPaymentFailedBody,
    'PAYMENT_REFUNDED' => l10n.notifPaymentRefundedBody,
    'CHECKOUT_EXPIRED' => l10n.notifCheckoutExpiredBody,
    'ORDER_LINE_REFUNDED' => l10n.notifOrderRefundedBody,
    'ORDER_LINE_DROPPED' => _text(params['itemTitle']) == null
        ? null
        : l10n.notifOrderDroppedBody(_text(params['itemTitle'])!),
    'ORDER_PICKUP_CANCELLED' => _text(params['orderNumber']) == null
        ? null
        : l10n.notifPickupCancelledBody(_text(params['orderNumber'])!),
    'RECEIPT_PROOF_REQUESTED' => _receiptRequestedBody(l10n, params),
    'ORDER_CONFIRMED' => _orderConfirmedBody(l10n, params),
    'ORDER_AUTO_CONFIRMED' => l10n.notifOrderAutoConfirmedBody,
    'RECEIPT_CONFIRM_REMINDER' => params['hours'] is num
        ? l10n.notifReceiptReminderBody((params['hours'] as num).toInt())
        : null,
    'DELIVERY_FAILED' => _deliveryFailedBody(l10n, params),
    'DELIVERY_RETURNING' => params['role'] == 'SELLER'
        ? l10n.notifDeliveryReturningSellerBody
        : l10n.notifDeliveryReturningBody,
    'RETURN_DELIVERED' => l10n.notifReturnDeliveredBody,
    'REFUND_INITIATED' => _text(params['amount']) == null
        ? null
        : l10n.notifRefundInitiatedBody(_text(params['amount'])!),
    _ => null,
  };
  return localized ?? _offerBody(l10n, notification) ?? notification.body;
}

/// "Ravi bought Hero phone", or for Pay at Pickup (US-022) "Ravi will collect Hero phone and pay you
/// at pickup", from the buyer's name and the item; null when one is missing, so the server's English
/// text shows instead.
String? _newOrderBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final buyer = _text(params['buyerName']);
  final item = _text(params['itemTitle']);
  if (buyer == null || item == null) return null;
  return _text(params['paymentOption']) == 'PAY_AT_PICKUP'
      ? l10n.notifNewOrderPickupBody(buyer, item)
      : l10n.notifNewOrderBody(buyer, item);
}

/// "Your order VX-1 is confirmed", with the Pay at Pickup reminder when the buyer pays the seller
/// directly; null without the order number, so the server's English text shows instead.
String? _orderPlacedBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final number = _text(params['orderNumber']);
  if (number == null) return null;
  return _text(params['paymentOption']) == 'PAY_AT_PICKUP'
      ? l10n.notifOrderPlacedPickupBody(number)
      : l10n.notifOrderPlacedBody(number);
}

/// The pickup failed (US-028): rescheduled with its new date, escalated, or the item did not
/// match; null for an outcome this app does not know, so the server's English text shows instead.
String? _pickupFailedBody(AppLocalizations l10n, Map<String, dynamic> params) {
  switch (_text(params['outcome'])) {
    case 'RESCHEDULED':
      final date = DateTime.tryParse(_text(params['date']) ?? '');
      final left =
          params['reschedulesLeft'] is num ? (params['reschedulesLeft'] as num).toInt() : 0;
      return [
        l10n.notifPickupFailedRescheduledBody,
        if (date != null)
          l10n.notifPickupFailedNewDate(DateFormat.MMMEd(l10n.localeName).format(date)),
        if (left > 0) l10n.notifPickupFailedChooseAnother,
      ].join('. ');
    case 'ESCALATED':
      return l10n.notifPickupFailedEscalatedBody;
    case 'MISMATCH':
      return l10n.notifPickupFailedMismatchBody;
    default:
      return null;
  }
}

/// The seller's pickup receipt (US-028): courier, AWB, order number and time; null when a value
/// is missing, so the server's English text shows instead.
String? _pickedUpBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final courier = _text(params['courier']);
  final orderNumber = _text(params['orderNumber']);
  final at = DateTime.tryParse(_text(params['pickedUpAt']) ?? '');
  if (courier == null || orderNumber == null || at == null) return null;
  final time = DateFormat('d MMM, h:mm a', l10n.localeName).format(at.toLocal());
  final awb = _text(params['awb']);
  return awb == null
      ? l10n.notifPickedUpNoAwbBody(courier, orderNumber, time)
      : l10n.notifPickedUpBody(courier, awb, orderNumber, time);
}

/// The buyer's shipping step (US-029) or order status (US-023); null for a status this app does not
/// tell.
String? _orderStatusBody(AppLocalizations l10n, Map<String, dynamic> params) {
  return switch (_text(params['status'])) {
    'PICKED_UP' => l10n.notifOrderPickedUpBody,
    'IN_TRANSIT' => l10n.notifOrderInTransitBody,
    'OUT_FOR_DELIVERY' => l10n.notifOrderOutForDeliveryBody,
    'DELIVERED' => l10n.notifOrderDeliveredBody,
    'PICKUP_SCHEDULED' => l10n.notifOrderAwaitingPickupBody,
    'CANCELLED' => l10n.notifOrderCancelledBody,
    'RETURN_TO_SELLER' => l10n.notifOrderReturnedBody,
    _ => null,
  };
}

String? _text(Object? value) => value is String && value.isNotEmpty ? value : null;

/// "Delivery attempt failed. Reschedule by 2 Dec, 4:30 PM", with the last-attempt warning when the
/// next attempt is the last (US-032); null without the deadline, so the server's English text shows
/// instead.
String? _deliveryFailedBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final respondBy = DateTime.tryParse(_text(params['respondBy']) ?? '')?.toLocal();
  if (respondBy == null) return null;
  return [
    l10n.notifDeliveryFailedBody(DateFormat('d MMM, h:mm a', l10n.localeName).format(respondBy)),
    if (params['finalAttempt'] == true) l10n.rescheduleFinalAttempt,
  ].join('. ');
}

/// "Check it and confirm within 7 days" (US-030); null without the days, so the server's English
/// text shows instead.
String? _receiptRequestedBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final days = params['days'] is num ? (params['days'] as num).toInt() : null;
  return days == null ? null : l10n.notifReceiptRequestedBody(days);
}

/// "Ravi confirmed receipt of VX-1" for the seller (US-031); null when the buyer or the order
/// number is missing, so the server's English text shows instead.
String? _orderConfirmedBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final buyer = _text(params['buyer']);
  final orderNumber = _text(params['orderNumber']);
  return buyer == null || orderNumber == null
      ? null
      : l10n.notifOrderConfirmedBody(buyer, orderNumber);
}

/// "Delhivery will collect Hero phone on Tue, 1 Dec" from the courier, item and date (US-027); null
/// when one is missing, so the server's English text shows instead.
String? _pickupScheduledBody(AppLocalizations l10n, Map<String, dynamic> params) {
  final courier = _text(params['courier']);
  final item = _text(params['item']);
  final date = DateTime.tryParse(_text(params['date']) ?? '');
  if (courier == null || item == null || date == null) return null;
  return l10n.notifPickupScheduledBody(
      courier, item, DateFormat.MMMEd(l10n.localeName).format(date));
}

/// The item title and the amount of an offer message, from the server's values; null for the message
/// of another kind, or when a value is missing, so the server's English text shows instead (US-017).
String? _offerTitle(AppLocalizations l10n, AppNotification notification) {
  final title = _text(notification.params['listingTitle']);
  if (title == null) return null;
  return switch (notification.eventType) {
    'OFFER_RECEIVED' => l10n.notifOfferReceivedTitle(title),
    'OFFER_COUNTERED' => l10n.notifOfferCounteredTitle(title),
    'OFFER_ACCEPTED' => l10n.notifOfferAcceptedTitle(title),
    'OFFER_REJECTED' => l10n.notifOfferRejectedTitle(title),
    'OFFER_WITHDRAWN' => l10n.notifOfferWithdrawnTitle(title),
    'OFFER_SUPERSEDED' => l10n.notifOfferSupersededTitle(title),
    'NEGOTIATION_CANCELLED' => l10n.notifNegotiationCancelledTitle(title),
    'BUY_NOW_PRICE_CHANGED' => l10n.notifBuyNowPriceChangedTitle(title),
    _ => null,
  };
}

String? _offerBody(AppLocalizations l10n, AppNotification notification) {
  final raw = notification.params['amount'];
  final value = raw is String ? num.tryParse(raw) : null;
  final amount = value == null ? null : Formatters.money(value);
  return switch (notification.eventType) {
    'OFFER_RECEIVED' => amount == null ? null : l10n.notifOfferReceivedBody(amount),
    'OFFER_COUNTERED' => amount == null ? null : l10n.notifOfferCounteredBody(amount),
    'OFFER_ACCEPTED' => amount == null ? null : l10n.notifOfferAcceptedBody(amount),
    'OFFER_REJECTED' => amount == null ? null : l10n.notifOfferRejectedBody(amount),
    'OFFER_WITHDRAWN' => l10n.notifOfferWithdrawnBody,
    'OFFER_SUPERSEDED' => l10n.notifOfferSupersededBody,
    'NEGOTIATION_CANCELLED' => l10n.notifNegotiationCancelledBody,
    'BUY_NOW_PRICE_CHANGED' => l10n.notifBuyNowPriceChangedBody,
    _ => null,
  };
}
