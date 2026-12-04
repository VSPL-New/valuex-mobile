import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../config/app_config.dart';
import '../../features/splash/presentation/splash_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/address/presentation/my_addresses_screen.dart';
import '../../features/auth/presentation/providers/session_controller.dart';
import '../../features/auth/presentation/screens/aadhaar_dev_otp_screen.dart';
import '../../features/auth/presentation/screens/aadhaar_screen.dart';
import '../../features/auth/presentation/screens/account_blocked_screen.dart';
import '../../features/auth/presentation/screens/create_account_screen.dart';
import '../../features/auth/presentation/screens/google_mobile_screen.dart';
import '../../features/auth/presentation/screens/google_otp_screen.dart';
import '../../features/auth/presentation/screens/sign_in_mobile_screen.dart';
import '../../features/auth/presentation/screens/sign_in_otp_screen.dart';
import '../../features/auth/presentation/screens/signup_email_screen.dart';
import '../../features/auth/presentation/screens/signup_mobile_screen.dart';
import '../../features/auth/presentation/screens/signup_profile_screen.dart';
import '../../features/auth/presentation/screens/terms_screen.dart';
import '../../features/auth/presentation/screens/verify_email_otp_screen.dart';
import '../../features/auth/presentation/screens/verify_mobile_otp_screen.dart';
import '../../features/home/presentation/category_selection_screen.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/account_security/domain/account_security.dart';
import '../../features/account_security/presentation/account_security_screen.dart';
import '../../features/account_security/presentation/change_contact_screen.dart';
import '../../features/notifications/presentation/notifications_screen.dart';
import '../../features/listing/domain/plan_selection.dart';
import '../../features/listing/presentation/create_listing_screen.dart';
import '../../features/listing/presentation/item_details_screen.dart';
import '../../features/listing/presentation/listing_plan_screen.dart';
import '../../features/listing/presentation/listing_submitted_screen.dart';
import '../../features/listing/presentation/my_listings_screen.dart';
import '../../features/listing/presentation/review_listing_screen.dart';
import '../../features/listing/presentation/providers/item_details_controller.dart';
import '../../features/listing_view/presentation/listing_view_screen.dart';
import '../../features/listing_view/presentation/seller_profile_screen.dart';
import '../../features/profile/presentation/profile_details_screen.dart';
import '../../features/communication_safety/presentation/blocked_users_screen.dart';
import '../../features/calls/presentation/call_screen.dart';
import '../../features/chat/presentation/chat_list_screen.dart';
import '../../features/chat/presentation/chat_thread_screen.dart';
import '../../features/negotiation/presentation/negotiation_screen.dart';
import '../../features/negotiation/presentation/offers_screen.dart';
import '../../features/cart/presentation/cart_screen.dart';
import '../../features/cart/presentation/delivery_screen.dart';
import '../../features/checkout/presentation/checkout_screen.dart';
import '../../features/checkout/presentation/order_confirmation_screen.dart';
import '../../features/order/domain/entities/order_detail.dart';
import '../../features/order/presentation/packing/pack_and_upload_proof_screen.dart';
import '../../features/order/presentation/pickup/schedule_pickup_screen.dart';
import '../../features/order/presentation/details/order_details_screen.dart';
import '../../features/order/presentation/my_orders/my_orders_screen.dart';
import '../../features/order/presentation/receipt/receipt_screen.dart';
import '../../features/order/presentation/reschedule/reschedule_delivery_screen.dart';
import '../../features/order/presentation/tracking/tracking_screen.dart';
import '../../features/order/presentation/seller_incoming_orders_screen.dart';
import '../../features/photo_search/presentation/photo_search_screen.dart';
import '../../features/photo_search/presentation/premium_plans_screen.dart';
import '../../features/saved_listings/presentation/saved_items_screen.dart';
import '../../features/saved_searches/presentation/saved_search_results_screen.dart';
import '../../features/saved_searches/presentation/saved_searches_screen.dart';
import '../../features/search/presentation/category_browse_screen.dart';
import '../../features/search/presentation/search_routes.dart';
import '../../features/search/presentation/search_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/settings/presentation/language_screen.dart';
import 'route_guard.dart';
import 'post_aadhaar_route.dart';
import 'route_names.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final sessionChanged = ValueNotifier<int>(0);
  ref.listen(sessionControllerProvider, (previous, next) => sessionChanged.value++);
  ref.onDispose(sessionChanged.dispose);

  return GoRouter(
    initialLocation: '/',
    refreshListenable: sessionChanged,
    redirect: (context, state) => redirectFor(
      session: ref.read(sessionControllerProvider),
      location: state.matchedLocation,
      aadhaarSandbox: ref.read(appConfigProvider).useAadhaarSandbox,
      afterAadhaar: ref.read(postAadhaarRouteProvider),
    ),
    routes: [
      GoRoute(
        path: RouteNames.profile,
        name: 'profile',
        builder: (context, state) => const ProfileScreen(),
        routes: [
          GoRoute(
            path: 'details',
            name: 'profileDetails',
            builder: (context, state) => const ProfileDetailsScreen(),
          ),
          GoRoute(
            path: 'listings',
            name: 'myListings',
            builder: (context, state) => const MyListingsScreen(),
          ),
          GoRoute(
            path: 'language',
            name: 'language',
            builder: (context, state) => const LanguageScreen(),
          ),
          GoRoute(
            path: 'security',
            name: 'accountSecurity',
            builder: (context, state) => const AccountSecurityScreen(),
            routes: [
              GoRoute(
                path: 'mobile',
                name: 'changeMobile',
                builder: (context, state) => const ChangeContactScreen(kind: ContactKind.mobile),
              ),
              GoRoute(
                path: 'email',
                name: 'changeEmail',
                builder: (context, state) => const ChangeContactScreen(kind: ContactKind.email),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: RouteNames.listingViewPattern,
        name: 'listingView',
        builder: (context, state) =>
            ListingViewScreen(listingId: state.pathParameters['listingId']!),
      ),
      GoRoute(
        path: RouteNames.cart,
        name: 'cart',
        builder: (context, state) => const CartScreen(),
      ),
      GoRoute(
        path: RouteNames.cartDeliveryPattern,
        name: 'cartDelivery',
        builder: (context, state) => DeliveryScreen(itemId: state.pathParameters['itemId']!),
      ),
      GoRoute(
        path: RouteNames.checkoutPattern,
        name: 'checkout',
        builder: (context, state) => CheckoutScreen.fromRoute(
          checkoutId: state.pathParameters['checkoutId']!,
          items: state.uri.queryParameters['items'],
        ),
      ),
      GoRoute(
        path: RouteNames.checkoutConfirmationPattern,
        name: 'checkoutConfirmation',
        builder: (context, state) =>
            OrderConfirmationScreen(checkoutId: state.pathParameters['checkoutId']!),
      ),
      GoRoute(
        path: RouteNames.negotiationPattern,
        name: 'negotiation',
        builder: (context, state) =>
            NegotiationScreen(negotiationId: state.pathParameters['negotiationId']!),
      ),
      GoRoute(
        path: RouteNames.callPattern,
        name: 'call',
        builder: (context, state) => CallScreen(callId: state.pathParameters['callId']!),
      ),
      // Before the seller profile pattern: `/seller/orders` would otherwise open a profile with the
      // id "orders" (seller ids are UUIDs, so no profile is hidden by this).
      GoRoute(
        path: RouteNames.sellerOrders,
        name: 'sellerOrders',
        builder: (context, state) => const SellerIncomingOrdersScreen(),
      ),
      GoRoute(
        path: RouteNames.soldOrders,
        name: 'soldOrders',
        builder: (context, state) => const MyOrdersScreen(role: OrderListRole.seller),
      ),
      GoRoute(
        path: RouteNames.sellerOrderPickupPattern,
        name: 'sellerOrderPickup',
        builder: (context, state) =>
            SchedulePickupScreen(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: RouteNames.myOrders,
        name: 'myOrders',
        builder: (context, state) => const MyOrdersScreen(),
      ),
      GoRoute(
        path: RouteNames.orderDetailsPattern,
        name: 'orderDetails',
        builder: (context, state) => OrderDetailsScreen(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: RouteNames.orderTrackingPattern,
        name: 'orderTracking',
        builder: (context, state) => TrackingScreen(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: RouteNames.orderReceiptPattern,
        name: 'orderReceipt',
        builder: (context, state) => ReceiptScreen(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: RouteNames.orderRescheduleDeliveryPattern,
        name: 'orderRescheduleDelivery',
        builder: (context, state) =>
            RescheduleDeliveryScreen(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: RouteNames.sellerOrderPackingPattern,
        name: 'sellerOrderPacking',
        builder: (context, state) =>
            PackAndUploadProofScreen(orderId: state.pathParameters['orderId']!),
      ),
      GoRoute(
        path: RouteNames.sellerProfilePattern,
        name: 'sellerProfile',
        builder: (context, state) =>
            SellerProfileScreen(sellerId: state.pathParameters['sellerId']!),
      ),
      GoRoute(
        path: RouteNames.chats,
        name: 'chats',
        builder: (context, state) => const ChatListScreen(),
        routes: [
          GoRoute(
            path: ':threadId',
            name: 'chatThread',
            builder: (context, state) =>
                ChatThreadScreen(threadId: state.pathParameters['threadId']!),
          ),
        ],
      ),
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: RouteNames.onboarding,
        name: 'onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: RouteNames.createAccount,
        name: 'createAccount',
        builder: (context, state) => const CreateAccountScreen(),
      ),
      GoRoute(
        path: RouteNames.signIn,
        name: 'signIn',
        builder: (context, state) => const SignInMobileScreen(),
      ),
      GoRoute(
        path: RouteNames.signInVerify,
        name: 'signInVerify',
        builder: (context, state) => const SignInOtpScreen(),
      ),
      GoRoute(
        path: RouteNames.googleMobile,
        name: 'googleMobile',
        builder: (context, state) => const GoogleMobileScreen(),
      ),
      GoRoute(
        path: RouteNames.googleVerify,
        name: 'googleVerify',
        builder: (context, state) => const GoogleOtpScreen(),
      ),
      GoRoute(
        path: RouteNames.signupMobile,
        name: 'signupMobile',
        // Sign In passes the typed number as `extra` when the account does not exist yet.
        builder: (context, state) => SignupMobileScreen(initialMobile: state.extra as String?),
      ),
      GoRoute(
        path: RouteNames.signupMobileVerify,
        name: 'signupMobileVerify',
        builder: (context, state) => const VerifyMobileOtpScreen(),
      ),
      GoRoute(
        path: RouteNames.signupEmail,
        name: 'signupEmail',
        builder: (context, state) => const SignupEmailScreen(),
      ),
      GoRoute(
        path: RouteNames.signupEmailVerify,
        name: 'signupEmailVerify',
        builder: (context, state) => const VerifyEmailOtpScreen(),
      ),
      GoRoute(
        path: RouteNames.signupAadhaar,
        name: 'signupAadhaar',
        builder: (context, state) => const AadhaarScreen(),
      ),
      GoRoute(
        path: RouteNames.devAadhaarOtp,
        name: 'devAadhaarOtp',
        builder: (context, state) => const AadhaarDevOtpScreen(),
      ),
      GoRoute(
        path: RouteNames.signupProfile,
        name: 'signupProfile',
        builder: (context, state) => const SignupProfileScreen(),
      ),
      GoRoute(
        path: RouteNames.terms,
        name: 'terms',
        builder: (context, state) => const TermsScreen(),
      ),
      GoRoute(
        path: RouteNames.accountBlocked,
        name: 'accountBlocked',
        builder: (context, state) => const AccountBlockedScreen(),
      ),
      GoRoute(
        path: RouteNames.home,
        name: 'home',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: RouteNames.categories,
        name: 'categories',
        builder: (context, state) => const CategorySelectionScreen(),
      ),
      GoRoute(
        path: RouteNames.search,
        name: 'search',
        // The text or category to open with is in the query string (see `searchLocation`).
        builder: (context, state) => SearchScreen(
          initial: searchCriteriaFromParams(state.uri.queryParameters),
          autofocus: state.uri.queryParameters['focus'] == 'true',
        ),
      ),
      GoRoute(
        path: RouteNames.photoSearch,
        name: 'photoSearch',
        builder: (context, state) => const PhotoSearchScreen(),
      ),
      GoRoute(
        path: RouteNames.premiumPlans,
        name: 'premiumPlans',
        builder: (context, state) => const PremiumPlansScreen(),
      ),
      GoRoute(
        path: RouteNames.searchCategories,
        name: 'searchCategories',
        builder: (context, state) {
          final params = state.uri.queryParameters;
          return CategoryBrowseScreen(
            parentCode: params['parent'],
            parentName: params['name'],
            parentLevel: int.tryParse(params['level'] ?? ''),
            realEstate: params['realEstate'] == 'true',
          );
        },
      ),
      GoRoute(
        path: RouteNames.savedSearches,
        name: 'savedSearches',
        // With an id (an alert or a tap on a card) it opens that search's results; without, the list.
        builder: (context, state) {
          final id = state.uri.queryParameters['id'];
          return id == null || id.isEmpty
              ? const SavedSearchesScreen()
              : SavedSearchResultsScreen(savedSearchId: id);
        },
      ),
      GoRoute(
        path: RouteNames.offers,
        name: 'offers',
        builder: (context, state) => const OffersScreen(),
      ),
      GoRoute(
        path: RouteNames.savedItems,
        name: 'savedItems',
        builder: (context, state) => const SavedItemsScreen(),
      ),
      GoRoute(
        path: RouteNames.blockedUsers,
        name: 'blockedUsers',
        builder: (context, state) => const BlockedUsersScreen(),
      ),
      GoRoute(
        path: RouteNames.myAddresses,
        name: 'myAddresses',
        builder: (context, state) => const MyAddressesScreen(),
      ),
      GoRoute(
        path: RouteNames.notifications,
        name: 'notifications',
        builder: (context, state) => const NotificationsScreen(),
      ),
      GoRoute(
        path: RouteNames.sell,
        name: 'sell',
        builder: (context, state) => const CreateListingScreen(),
      ),
      GoRoute(
        path: RouteNames.sellDetails,
        name: 'sellDetails',
        // The photo step passes the draft (and any AI suggestion) as `extra`.
        redirect: (context, state) => state.extra is ItemDetailsArgs ? null : RouteNames.sell,
        builder: (context, state) => ItemDetailsScreen(args: state.extra! as ItemDetailsArgs),
      ),
      GoRoute(
        path: RouteNames.sellPlan,
        name: 'sellPlan',
        // Item Details passes the draft id and a summary of it as `extra`.
        redirect: (context, state) => state.extra is PlanArgs ? null : RouteNames.sell,
        builder: (context, state) => ListingPlanScreen(args: state.extra! as PlanArgs),
      ),
      GoRoute(
        path: RouteNames.sellReview,
        name: 'sellReview',
        redirect: (context, state) => state.extra is ReviewArgs ? null : RouteNames.sell,
        builder: (context, state) => ReviewListingScreen(args: state.extra! as ReviewArgs),
      ),
      GoRoute(
        path: RouteNames.sellSubmitted,
        name: 'sellSubmitted',
        // The review page passes the id of the submitted listing as `extra`.
        redirect: (context, state) => state.extra is String ? null : RouteNames.sell,
        builder: (context, state) => ListingSubmittedScreen(listingId: state.extra! as String),
      ),
    ],
  );
});
