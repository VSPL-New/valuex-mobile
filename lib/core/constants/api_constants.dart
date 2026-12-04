class ApiConstants {
  ApiConstants._();

  static const String registerInitiate = '/auth/register/initiate';
  static const String registerVerifyMobile = '/auth/register/verify-mobile';
  static const String registerComplete = '/auth/register/complete';
  static const String loginInitiate = '/auth/login/initiate';
  static const String loginVerifyMobile = '/auth/login/verify-mobile';
  static const String googleSignIn = '/auth/social/google';
  static const String googleInitiateMobile = '/auth/social/google/initiate-mobile';
  static const String googleVerifyMobile = '/auth/social/google/verify-mobile';
  static const String skipAadhaar = '/auth/register/skip-aadhaar';
  static const String emailSendOtp = '/auth/email/send-otp';
  static const String emailVerifyOtp = '/auth/email/verify-otp';
  static const String aadhaarInitiate = '/auth/aadhaar/initiate';
  static const String aadhaarVerify = '/auth/aadhaar/verify';
  static const String refreshToken = '/auth/refresh';
  static const String logout = '/auth/logout';
  static const String currentUser = '/users/me';
  static const String profileMenuSummary = '/users/me/menu-summary';
  static const String accountSecurity = '/users/me/account-security';
  static const String mobileChangeInitiate = '/users/me/mobile/change/initiate';
  static const String mobileChangeVerify = '/users/me/mobile/change/verify';
  static const String emailChangeInitiate = '/users/me/email/change/initiate';
  static const String emailChangeVerify = '/users/me/email/change/verify';
  static const String sessions = '/users/me/sessions';
  static const String revokeOtherSessions = '/users/me/sessions/revoke-others';
  static const String addressVerify = '/addresses/verify';
  static const String savedAddresses = '/users/me/addresses';
  static String savedAddress(String id) => '/users/me/addresses/$id';
  static String savedAddressDefault(String id) => '/users/me/addresses/$id/default';
  static const String homeFeatured = '/home/featured';
  static const String homePromos = '/home/promos';
  static const String notifications = '/notifications';
  static const String notificationsReadAll = '/notifications/read-all';

  static String notificationRead(String id) => '/notifications/$id/read';

  // Seller Incoming Orders (US-112)
  static const String sellerOrders = '/seller/orders';
  static const String sellerOrdersSummary = '/seller/orders/summary';
  static String sellerOrderStartPacking(String orderId) => '/seller/orders/$orderId/start-packing';
  static String sellerOrderHandedOver(String orderId) => '/seller/orders/$orderId/mark-handed-over';

  // Seller packing (US-026)
  static String sellerOrderPacking(String orderId) => '/seller/orders/$orderId/packing';
  static String sellerOrderPackingProofs(String orderId) =>
      '/seller/orders/$orderId/packing/proofs';
  static String sellerOrderPackingProof(String orderId, String proofId) =>
      '/seller/orders/$orderId/packing/proofs/$proofId';
  static String sellerOrderPackingComplete(String orderId) =>
      '/seller/orders/$orderId/packing/complete';

  // Seller pickup scheduling (US-027)
  static String sellerOrderPickup(String orderId) => '/seller/orders/$orderId/pickup';
  static String sellerOrderPickupOptions(String orderId) =>
      '/seller/orders/$orderId/pickup/options';
  static String sellerOrderPickupReschedule(String orderId) =>
      '/seller/orders/$orderId/pickup/reschedule';

  // My Orders and the order details for the buyer and the seller (US-023)
  static const String orders = '/orders';
  static String orderDetail(String orderId) => '/orders/$orderId';

  // Shipment tracking for the buyer and the seller (US-029)
  static String orderTracking(String orderId) => '/orders/$orderId/tracking';

  // The buyer's new date after a failed delivery attempt (US-032)
  static String orderDeliveryReschedule(String orderId) => '/orders/$orderId/delivery-reschedule';

  // The buyer's receipt photos after delivery (US-030)
  static String orderReceipt(String orderId) => '/orders/$orderId/receipt';
  static String orderReceiptProofs(String orderId) => '/orders/$orderId/receipt/proofs';
  static String orderReceiptProof(String orderId, String proofId) =>
      '/orders/$orderId/receipt/proofs/$proofId';
  // The buyer's one-time confirmation that completes the order (US-031)
  static String orderConfirmReceipt(String orderId) => '/orders/$orderId/confirm-receipt';

  static const String listings = '/listings';
  static const String myListings = '/listings/mine';
  static const String sellerPlans = '/plans/seller';
  static const String mediaUploads = '/media/uploads';

  static String listing(String listingId) => '/listings/$listingId';
  static String listingAiSuggestions(String listingId) => '/listings/$listingId/ai-suggestions';
  static String listingAiFeedback(String listingId, String suggestionId) =>
      '/listings/$listingId/ai-suggestions/$suggestionId/feedback';
  static String mediaComplete(String mediaId) => '/media/$mediaId/complete';
  static String mediaAccess(String mediaId) => '/media/$mediaId/access';
  static String listingImages(String listingId) => '/listings/$listingId/images';
  static String listingSubmit(String listingId) => '/listings/$listingId/submit';
  static String listingClose(String listingId) => '/listings/$listingId/close';
  static String listingTrustSafetyReview(String listingId) =>
      '/listings/$listingId/trust-safety-review';
  static String listingPlanSelection(String listingId) => '/listings/$listingId/plan-selection';
  static String listingCategory(String listingId) => '/listings/$listingId/category';
  static String listingRestrictedCheck(String listingId) => '/listings/$listingId/restricted-check';
  static String listingComplianceAcceptance(String listingId, String checkId) =>
      '/listings/$listingId/restricted-check/$checkId/compliance-acceptance';
  static String listingRestrictedAppeal(String listingId, String checkId) =>
      '/listings/$listingId/restricted-check/$checkId/appeal';
  static String listingPublic(String listingId) => '/listings/$listingId/public';
  static String sellerListings(String sellerId) => '/sellers/$sellerId/listings';
  static String sellerReviews(String sellerId) => '/sellers/$sellerId/reviews';
  static const String searchListings = '/search/listings';
  static const String searchSuggestions = '/search/suggestions';
  static const String savedSearches = '/search/saved';

  static String savedSearch(String id) => '/search/saved/$id';
  static const String savedListings = '/saved-listings';
  static String savedListing(String listingId) => '/saved-listings/$listingId';

  // Block and report (US-132)
  static String userBlock(String userId) => '/users/$userId/block';
  static const String blockedUsers = '/users/me/blocks';
  static const String reports = '/reports';

  // Chat (US-069, US-013)
  static const String chats = '/chats';
  static const String chatsUnreadCount = '/chats/unread-count';
  static String chat(String threadId) => '/chats/$threadId';
  static String chatMessages(String threadId) => '/chats/$threadId/messages';
  static String chatDelivered(String threadId) => '/chats/$threadId/delivered';
  static String chatRead(String threadId) => '/chats/$threadId/read';

  // Calls (US-014, US-015)
  static const String callsVoice = '/calls/voice';
  static const String callsVideo = '/calls/video';
  static const String calls = '/calls';
  static String call(String callId) => '/calls/$callId';
  static String callAction(String callId, String action) => '/calls/$callId/$action';

  // Price negotiation (US-017)
  static String listingOffers(String listingId) => '/listings/$listingId/offers';
  static String negotiation(String negotiationId) => '/negotiations/$negotiationId';
  static String negotiationCancel(String negotiationId) => '/negotiations/$negotiationId/cancel';
  static String offerAccept(String offerId) => '/offers/$offerId/accept';
  static String offerReject(String offerId) => '/offers/$offerId/reject';
  static String offerCounter(String offerId) => '/offers/$offerId/counter';

  // Direct Buy Now (US-068)
  static String listingBuyNow(String listingId) => '/listings/$listingId/buy-now';
  static String priceAgreement(String agreementId) => '/price-agreements/$agreementId';

  // Cart (US-019)
  static const String cart = '/cart';
  static const String cartItems = '/cart/items';
  static const String cartSummary = '/cart/summary';
  static String cartItem(String itemId) => '/cart/items/$itemId';
  static String cartItemDeliveryOptions(String itemId) => '/cart/items/$itemId/delivery-options';
  static String cartItemDelivery(String itemId) => '/cart/items/$itemId/delivery';

  // Checkout and payment (US-021)
  static const String checkouts = '/checkouts';
  static String checkout(String checkoutId) => '/checkouts/$checkoutId';
  static String checkoutPayment(String checkoutId) => '/checkouts/$checkoutId/payment';
  static String checkoutCancel(String checkoutId) => '/checkouts/$checkoutId/cancel';
  static String checkoutConfirm(String checkoutId) => '/checkouts/$checkoutId/confirm';

  // Seller offers (US-076)
  static const String negotiations = '/negotiations';
  static const String offersReceived = '/offers/received';
  static const String offersReceivedSummary = '/offers/received/summary';

  // Photo search (US-039 to US-041)
  static const String photoSearch = '/search/photo';
  static const String photoSearchQuota = '/search/photo/quota';
  static String photoSearchResults(String searchId) => '/search/photo/$searchId';
  static String photoSearchChips(String searchId) => '/search/photo/$searchId/chips';

  // Realtime (US-130)
  static const String realtimeTickets = '/realtime/tickets';
  static const String devicePushToken = '/devices/push-token';
  static const String categoryChildren = '/categories/children';
  static const String categorySearch = '/categories/search';
  static String categoryListingSchema(String code) => '/categories/$code/listing-schema';
  static String listingImage(String listingId, String imageId) =>
      '/listings/$listingId/images/$imageId';
  static String payment(String paymentId) => '/payments/$paymentId';
  static String paymentCheckoutResult(String paymentId) => '/payments/$paymentId/checkout-result';

  /// Dev only: exists on a backend running the dummy payment gateway.
  static String paymentSimulate(String paymentId) => '/dev/payments/$paymentId/simulate';

  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  /// The server allows about 10 seconds for reading a search photo, plus the upload (US-039).
  static const Duration photoSearchTimeout = Duration(seconds: 45);

  /// Allow the server's 45-second AI gateway limit plus transport overhead.
  static const Duration aiSuggestionTimeout = Duration(seconds: 50);
}
