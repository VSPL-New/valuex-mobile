import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/auth/domain/entities/registration_step.dart';
import '../../features/auth/presentation/providers/session_state.dart';
import 'route_names.dart';

const Set<RegistrationStep> _profileSteps = {
  RegistrationStep.mobile,
  RegistrationStep.email,
  RegistrationStep.aadhaar,
  RegistrationStep.signup,
  RegistrationStep.home,
};

/// Registration routes and the account steps allowed to show them.
const Map<String, Set<RegistrationStep>> _gatedRoutes = {
  RouteNames.signIn: {RegistrationStep.mobile},
  RouteNames.signInVerify: {RegistrationStep.mobile},
  RouteNames.googleMobile: {RegistrationStep.mobile},
  RouteNames.googleVerify: {RegistrationStep.mobile},
  RouteNames.signupMobile: {RegistrationStep.mobile},
  RouteNames.signupMobileVerify: {RegistrationStep.mobile},
  RouteNames.signupEmail: {RegistrationStep.email},
  RouteNames.signupEmailVerify: {RegistrationStep.email},
  RouteNames.signupAadhaar: {RegistrationStep.aadhaar},
  RouteNames.devAadhaarOtp: {RegistrationStep.aadhaar},
  RouteNames.signupProfile: {RegistrationStep.signup},
  RouteNames.terms: {RegistrationStep.signup},
  RouteNames.accountBlocked: {RegistrationStep.blocked},
  RouteNames.home: {RegistrationStep.home},
  RouteNames.profile: _profileSteps,
  RouteNames.profileDetails: _profileSteps,
  RouteNames.myListings: _profileSteps,
  RouteNames.accountSecurity: _profileSteps,
  RouteNames.language: _profileSteps,
  RouteNames.changeMobile: _profileSteps,
  RouteNames.changeEmail: _profileSteps,
  RouteNames.notifications: _profileSteps,
  RouteNames.categories: {RegistrationStep.home},
  RouteNames.search: {RegistrationStep.home},
  RouteNames.searchCategories: {RegistrationStep.home},
  RouteNames.savedSearches: {RegistrationStep.home},
  RouteNames.photoSearch: {RegistrationStep.home},
  RouteNames.premiumPlans: {RegistrationStep.home},
  RouteNames.savedItems: {RegistrationStep.home},
  RouteNames.offers: {RegistrationStep.home},
  RouteNames.sellerOrders: {RegistrationStep.home},
  RouteNames.cart: {RegistrationStep.home},
  RouteNames.cartItemsBase: {RegistrationStep.home},
  RouteNames.checkoutBase: {RegistrationStep.home},
  RouteNames.chats: {RegistrationStep.home},
  RouteNames.sell: {RegistrationStep.home},
  RouteNames.sellDetails: {RegistrationStep.home},
  RouteNames.sellPlan: {RegistrationStep.home},
  RouteNames.listingViewBase: {RegistrationStep.home},
  RouteNames.sellerProfileBase: {RegistrationStep.home},
  RouteNames.negotiationBase: {RegistrationStep.home},
  RouteNames.callBase: {RegistrationStep.home},
};

const Set<String> _signedInOnlyRoutes = {
  RouteNames.sell,
  RouteNames.sellDetails,
  RouteNames.sellPlan,
  RouteNames.profile,
  RouteNames.profileDetails,
  RouteNames.myListings,
  RouteNames.accountSecurity,
  RouteNames.language,
  RouteNames.changeMobile,
  RouteNames.changeEmail,
  RouteNames.notifications,
  RouteNames.search,
  RouteNames.savedSearches,
  RouteNames.photoSearch,
  RouteNames.premiumPlans,
  RouteNames.savedItems,
  RouteNames.offers,
  RouteNames.sellerOrders,
  RouteNames.cart,
  RouteNames.cartItemsBase,
  RouteNames.checkoutBase,
  RouteNames.chats,
  RouteNames.listingViewBase,
  RouteNames.sellerProfileBase,
  RouteNames.negotiationBase,
  RouteNames.callBase,
};

const Set<String> _aadhaarRoutes = {RouteNames.signupAadhaar, RouteNames.devAadhaarOtp};

/// Routes with an id in the path are guarded as their base route.
String _gatedBase(String location) {
  // Incoming Orders sits under the seller profile base but is its own page (US-112), and so is
  // packing one of its orders (US-026) and scheduling its pickup (US-027).
  if (location == RouteNames.sellerOrders || location.startsWith('${RouteNames.sellerOrders}/')) {
    return RouteNames.sellerOrders;
  }
  for (final base in [
    RouteNames.myListings,
    RouteNames.listingViewBase,
    RouteNames.sellerProfileBase,
    RouteNames.chatThreadBase,
    RouteNames.cartItemsBase,
    RouteNames.checkoutBase,
    RouteNames.negotiationBase,
    RouteNames.callBase,
  ]) {
    if (location.startsWith('$base/')) return base;
  }
  return location;
}

String routeForStep(RegistrationStep step) {
  return switch (step) {
    RegistrationStep.mobile => RouteNames.signupMobile,
    RegistrationStep.email => RouteNames.signupEmail,
    RegistrationStep.aadhaar => RouteNames.signupAadhaar,
    RegistrationStep.signup => RouteNames.signupProfile,
    RegistrationStep.home => RouteNames.home,
    RegistrationStep.blocked => RouteNames.accountBlocked,
  };
}

/// First screen after the splash for a resolved session.
String startRouteFor(SessionState state) {
  return switch (state) {
    Unauthenticated() => RouteNames.onboarding,
    Authenticated(:final step) => routeForStep(step),
  };
}

/// GoRouter redirect: nobody sees a registration step the server status does not allow.
String? redirectFor({
  required AsyncValue<SessionState> session,
  required String location,
  bool aadhaarSandbox = true,
  String? afterAadhaar,
}) {
  final state = session.value;
  if (state == null) {
    return location == RouteNames.splash ? null : RouteNames.splash;
  }

  // The OTP screen exists only for the sandbox provider; production uses the third-party flow.
  if (location == RouteNames.devAadhaarOtp && !aadhaarSandbox) return RouteNames.signupAadhaar;

  final gated = _gatedBase(location);
  final allowedSteps = _gatedRoutes[gated];
  if (allowedSteps == null) return null;

  switch (state) {
    case Unauthenticated():
      if (_signedInOnlyRoutes.contains(gated)) return RouteNames.signIn;
      // Signed-out users can enter the registration start and browse as guests.
      final open = allowedSteps.contains(RegistrationStep.mobile) ||
          allowedSteps.contains(RegistrationStep.home);
      return open ? null : RouteNames.createAccount;
    case Authenticated(:final step, :final aadhaarVerified):
      if (allowedSteps.contains(step)) return null;
      // Verified in the middle of another journey: go back to it instead of Home.
      if (step == RegistrationStep.home && aadhaarVerified && _aadhaarRoutes.contains(location)) {
        return afterAadhaar ?? RouteNames.home;
      }
      // Active users who skipped Aadhaar may open it later.
      final aadhaarLater =
          step == RegistrationStep.home && !aadhaarVerified && _aadhaarRoutes.contains(location);
      return aadhaarLater ? null : routeForStep(step);
  }
}
