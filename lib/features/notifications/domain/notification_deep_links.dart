import '../../../core/routing/route_names.dart';

/// Screens the backend's notification deep links open in the app.
class NotificationTarget {
  final String route;

  /// Main tabs are switched to; every other screen is pushed on top.
  final bool isTab;

  /// Set for the listing pages (Item Details, plan selection): they need the listing's data, which
  /// is loaded when the notification is tapped.
  final String? listingId;

  const NotificationTarget(this.route, {this.isTab = false, this.listingId});

  bool get needsListing => listingId != null;
}

const Map<String, NotificationTarget> _targets = {
  '/profile': NotificationTarget(RouteNames.profile, isTab: true),
  '/profile/account-security': NotificationTarget(RouteNames.accountSecurity),
  '/saved-items': NotificationTarget(RouteNames.savedItems),
  // A buyer paid for one of the seller's items (NEW_ORDER, US-112).
  '/seller/orders': NotificationTarget(RouteNames.sellerOrders),
};

/// Deep link paths that open a listing page, with the route they open.
const Map<String, String> _listingRoutes = {
  '/sell/details': RouteNames.sellDetails,
  '/sell/plan': RouteNames.sellPlan,
};

/// Null while the destination is not built yet (for example `/support`).
NotificationTarget? notificationTargetFor(String? deepLink) {
  if (deepLink == null) return null;
  final uri = Uri.tryParse(deepLink);
  if (uri == null) return null;
  final path = uri.path.length > 1 && uri.path.endsWith('/')
      ? uri.path.substring(0, uri.path.length - 1)
      : uri.path;
  if (path == RouteNames.savedSearches) {
    // The daily saved-search alert (US-066): opens that search's results.
    final id = uri.queryParameters['id'];
    return id == null || id.isEmpty ? null : NotificationTarget(RouteNames.savedSearch(id));
  }
  if (path.startsWith('${RouteNames.chatThreadBase}/') &&
      path.length > RouteNames.chatThreadBase.length + 1) {
    // A new message (US-013, US-131): opens that conversation.
    return NotificationTarget(path);
  }
  if (path.startsWith('${RouteNames.negotiationBase}/') &&
      path.length > RouteNames.negotiationBase.length + 1) {
    // An offer, counter or answer (US-017): opens that negotiation.
    return NotificationTarget(path);
  }
  final tracking = RegExp('^${RouteNames.ordersBase}/([^/]+)/tracking\$').firstMatch(path);
  if (tracking != null) {
    // The shipment moved, was delayed or lost (US-029): opens that order's tracking.
    return NotificationTarget(RouteNames.orderTracking(tracking.group(1)!));
  }
  final receipt = RegExp('^${RouteNames.ordersBase}/([^/]+)/receipt\$').firstMatch(path);
  if (receipt != null) {
    // The item was delivered (US-030): opens Confirm Delivery for that order.
    return NotificationTarget(RouteNames.orderReceipt(receipt.group(1)!));
  }
  final reschedule = RegExp(
    '^${RouteNames.ordersBase}/([^/]+)/reschedule-delivery\$',
  ).firstMatch(path);
  if (reschedule != null) {
    // A delivery attempt failed (US-032): opens Reschedule Delivery for that order.
    return NotificationTarget(
      RouteNames.orderRescheduleDelivery(reschedule.group(1)!),
    );
  }
  final order = RegExp('^${RouteNames.ordersBase}/([^/]+)\$').firstMatch(path);
  if (order != null) {
    // The order was placed, awaits pickup, was cancelled or returned (US-023): its details.
    return NotificationTarget(RouteNames.orderDetails(order.group(1)!));
  }
  if (path.startsWith('${RouteNames.callBase}/') && path.length > RouteNames.callBase.length + 1) {
    // A ringing call (US-014, US-015): opens the incoming call screen.
    return NotificationTarget(path);
  }
  const publicListingBase = '/listings/';
  if (path.startsWith(publicListingBase) && path.length > publicListingBase.length) {
    // A Buy Now reservation ended by a price change (US-068): opens that listing for the new price.
    return NotificationTarget(RouteNames.listingView(path.substring(publicListingBase.length)));
  }
  final listingRoute = _listingRoutes[path];
  if (listingRoute != null) {
    final listingId = uri.queryParameters['listingId'];
    return listingId == null || listingId.isEmpty
        ? null
        : NotificationTarget(listingRoute, listingId: listingId);
  }
  return _targets[path];
}
