class RouteNames {
  RouteNames._();

  static const String splash = '/';
  static const String onboarding = '/onboarding';
  static const String createAccount = '/create-account';
  static const String signIn = '/sign-in';
  static const String signInVerify = '/sign-in/verify';
  static const String googleMobile = '/google/mobile';
  static const String googleVerify = '/google/verify';
  static const String signupMobile = '/signup/mobile';
  static const String signupMobileVerify = '/signup/mobile/verify';
  static const String signupEmail = '/signup/email';
  static const String signupEmailVerify = '/signup/email/verify';
  static const String signupAadhaar = '/signup/aadhaar';
  static const String devAadhaarOtp = '/dev/aadhaar-otp';
  static const String signupProfile = '/signup/profile';
  static const String terms = '/terms';
  static const String accountBlocked = '/account-blocked';
  static const String home = '/home';
  static const String profile = '/profile';
  static const String profileDetails = '/profile/details';
  static const String myListings = '/profile/listings';
  static const String accountSecurity = '/profile/security';
  static const String language = '/profile/language';
  static const String changeMobile = '/profile/security/mobile';
  static const String changeEmail = '/profile/security/email';
  static const String categories = '/home/categories';
  static const String search = '/search';
  static const String searchCategories = '/search/categories';
  static const String savedSearches = '/search/saved';

  /// Search with a photo (US-039), from the camera on Home and Search.
  static const String photoSearch = '/photo-search';

  /// Where the photo search paywall leads until the plans screen is built (US-038).
  static const String premiumPlans = '/premium-plans';

  /// One saved search's results: what the daily alert and a tap on a saved search open.
  static String savedSearch(String id) =>
      Uri(path: savedSearches, queryParameters: {'id': id}).toString();
  static const String savedItems = '/saved-items';

  /// Offers received and sent (US-076).
  static const String offers = '/offers';

  /// The seller's Incoming Orders (US-112): opened from Profile and from a new-order push.
  static const String sellerOrders = '/seller/orders';

  /// Sold Orders (US-070): the seller's order history, opened from Profile > Selling.
  static const String soldOrders = '$sellerOrders/history';

  /// Pack & Upload Proof for one order (US-026), opened from Incoming Orders.
  static String sellerOrderPacking(String orderId) => '$sellerOrders/$orderId/packing';
  static const String sellerOrderPackingPattern = '$sellerOrders/:orderId/packing';

  /// Schedule Pickup and Reschedule Pickup (US-027); the server says which.
  static String sellerOrderPickup(String orderId) => '$sellerOrders/$orderId/pickup';
  static const String sellerOrderPickupPattern = '$sellerOrders/:orderId/pickup';

  /// Shipment tracking (US-029) for the buyer and the seller: opened from a tracking
  /// notification and from a shipped order's details button.
  static const String ordersBase = '/orders';

  /// My Orders (US-023): the buyer's orders, opened from the Profile hub.
  static const String myOrders = ordersBase;

  /// The order details (US-023) for the buyer and the seller: opened from My Orders, the order
  /// confirmation, Incoming Orders and the order notifications.
  static String orderDetails(String orderId) => '$ordersBase/$orderId';
  static const String orderDetailsPattern = '$ordersBase/:orderId';

  static String orderTracking(String orderId) => '$ordersBase/$orderId/tracking';
  static const String orderTrackingPattern = '$ordersBase/:orderId/tracking';

  /// Confirm Delivery (US-030): the buyer's receipt photos, opened from the delivery notification
  /// and from tracking once delivered.
  static String orderReceipt(String orderId) => '$ordersBase/$orderId/receipt';
  static const String orderReceiptPattern = '$ordersBase/:orderId/receipt';

  /// Reschedule Delivery (US-032): a new date after a failed delivery attempt, opened from the
  /// failed-delivery notification and from tracking.
  static String orderRescheduleDelivery(String orderId) =>
      '$ordersBase/$orderId/reschedule-delivery';
  static const String orderRescheduleDeliveryPattern = '$ordersBase/:orderId/reschedule-delivery';

  /// The buyer's cart (US-019).
  static const String cart = '/cart';

  /// Choosing how a cart line is received (US-020).
  static const String cartItemsBase = '/cart/items';
  static String cartDelivery(String itemId) => '$cartItemsBase/$itemId/delivery';
  static const String cartDeliveryPattern = '$cartItemsBase/:itemId/delivery';

  /// Checkout (US-021). `/checkout/new` reviews the chosen cart lines (their ids in `items`, comma
  /// separated) and starts the checkout; `/checkout/<id>` shows one that is started, to pay.
  static const String checkoutBase = '/checkout';
  static const String checkoutNewId = 'new';
  static String checkoutNew(Iterable<String> itemIds) => itemIds.isEmpty
      ? '$checkoutBase/$checkoutNewId'
      : Uri(
          path: '$checkoutBase/$checkoutNewId',
          queryParameters: {'items': itemIds.join(',')},
        ).toString();
  static String checkout(String checkoutId) => '$checkoutBase/$checkoutId';
  static const String checkoutPattern = '$checkoutBase/:checkoutId';
  static String checkoutConfirmation(String checkoutId) => '$checkoutBase/$checkoutId/confirmation';
  static const String checkoutConfirmationPattern = '$checkoutBase/:checkoutId/confirmation';
  static const String blockedUsers = '/profile/blocked-users';
  static const String myAddresses = '/profile/addresses';

  /// The Chats tab and one conversation (US-013).
  static const String chats = '/chats';
  static const String chatThreadBase = '/chats';
  static String chatThread(String threadId) => '$chatThreadBase/$threadId';
  static const String chatThreadPattern = '$chatThreadBase/:threadId';

  /// One price negotiation (US-017).
  static const String negotiationBase = '/negotiations';
  static String negotiation(String negotiationId) => '$negotiationBase/$negotiationId';
  static const String negotiationPattern = '$negotiationBase/:negotiationId';

  /// One voice or video call (US-014, US-015): the ringing, in-call and ended screens in one route.
  static const String callBase = '/call';
  static String call(String callId) => '$callBase/$callId';
  static const String callPattern = '$callBase/:callId';
  static const String listingViewBase = '/listing';
  static String listingView(String listingId) => '$listingViewBase/$listingId';
  static const String listingViewPattern = '$listingViewBase/:listingId';
  static const String sellerProfileBase = '/seller';
  static String sellerProfile(String sellerId) => '$sellerProfileBase/$sellerId';
  static const String sellerProfilePattern = '$sellerProfileBase/:sellerId';
  static const String notifications = '/notifications';
  static const String sell = '/sell';
  static const String sellDetails = '/sell/details';
  static const String sellPlan = '/sell/plan';
  static const String sellReview = '/sell/review';
  static const String sellSubmitted = '/sell/submitted';
}
