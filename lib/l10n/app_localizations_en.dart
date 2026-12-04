// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appName => 'JustQlic';

  @override
  String get commonBack => 'Back';

  @override
  String get commonRetry => 'Retry';

  @override
  String get commonSkip => 'Skip';

  @override
  String get commonNext => 'Next';

  @override
  String onboardingPageOf(int current, int total) {
    return 'Page $current of $total';
  }

  @override
  String get splashInitializing => 'Initializing A1 Engine...';

  @override
  String get onboardingTitle1 => 'JustQlic Makes Selling Simple';

  @override
  String get onboardingSubtitle1 =>
      'Snap your item and let AI create the listing, suggest details, and help you sell faster.';

  @override
  String get onboardingTitle2 => 'JustQlic Helps You\nFind';

  @override
  String get onboardingSubtitle2 =>
      'Upload or snap a photo to instantly discover the same or similar products available to buy.';

  @override
  String get onboardingTitle3 => 'Real People, Safer & Smarter Deals';

  @override
  String get onboardingSubtitle3 =>
      'Verified users, ratings, and smart fraud protection help make every deal safer and more reliable.';

  @override
  String get onboardingTitle4 => 'Pay Safe, Sell Safe & Secure';

  @override
  String get onboardingSubtitle4 =>
      'Your payment stays protected while you complete the transaction\nwith confidence.';

  @override
  String get createAccountCreate => 'Create an Account';

  @override
  String get createAccountSignIn => 'Sign In';

  @override
  String get createAccountOrLoginWith => 'Or login with';

  @override
  String get createAccountContinueGoogle => 'Continue with Google';

  @override
  String get createAccountContinueGuest => 'Continue as Guest';

  @override
  String get signupMobileTitle => 'Create Account';

  @override
  String get signupMobileSubtitle => 'Join 10L+ users on JustQlic';

  @override
  String get signupMobileLabel => 'MOBILE NUMBER';

  @override
  String get signupMobileHint => 'We\'ll send an OTP to verify your number';

  @override
  String get signupMobileSendOtp => 'Send OTP';

  @override
  String get signupMobileInvalid => 'Enter a valid 10-digit mobile number';

  @override
  String get signupMobileOtpComingSoon => 'OTP verification is coming soon';

  @override
  String get errorUnableToConnect => 'Unable to connect — Retry';

  @override
  String get errorSomethingWentWrong => 'Something went wrong — Try Again';

  @override
  String get errorSessionExpired => 'Session expired — Login again';

  @override
  String get accountBlockedTitle => 'Account unavailable';

  @override
  String get accountBlockedMessage =>
      'This account cannot be used right now. Please contact support for help.';

  @override
  String get accountBlockedAction => 'Back to Sign In';

  @override
  String get authErrorMobileRegistered => 'This mobile number is already registered';

  @override
  String get authErrorEmailRegistered => 'This email is already linked to another account';

  @override
  String get authErrorInvalidOtp => 'Invalid or expired OTP';

  @override
  String get authErrorOtpExpired => 'OTP has expired. Please request a new one';

  @override
  String get authErrorOtpRateLimit => 'Too many OTP requests. Please try again in 10 minutes';

  @override
  String get authErrorOtpMaxAttempts => 'Too many failed attempts. Please request a new OTP';

  @override
  String get authErrorInvalidState => 'This step is not available right now';

  @override
  String get authErrorUserNotFound => 'We could not find your account. Please start again';

  @override
  String get authErrorValidation => 'Please check the details you entered';

  @override
  String get emailEntryTitle => 'Verify Email';

  @override
  String get emailEntrySubtitle => 'Add your email to keep your account secure';

  @override
  String get emailEntryLabel => 'EMAIL ADDRESS';

  @override
  String get emailEntryFieldHint => 'name@example.com';

  @override
  String get emailEntryHint => 'We\'ll send an OTP to verify your email';

  @override
  String get emailEntrySendOtp => 'Send OTP';

  @override
  String get emailEntryInvalid => 'Enter a valid email address';

  @override
  String get otpMobileTitle => 'Verify your number';

  @override
  String get otpEmailTitle => 'Verify your email';

  @override
  String otpSubtitle(String target) {
    return 'Enter the 6-digit code sent to $target';
  }

  @override
  String get otpFieldLabel => '6-digit one-time code';

  @override
  String get otpVerify => 'Verify';

  @override
  String get otpIncomplete => 'Enter the 6-digit code';

  @override
  String get otpResend => 'Resend code';

  @override
  String otpResendIn(int seconds) {
    return 'Resend code in ${seconds}s';
  }

  @override
  String otpExpiresIn(String time) {
    return 'Code expires in $time';
  }

  @override
  String get otpExpired => 'The code has expired. Request a new one.';

  @override
  String get otpResendLimit => 'Resend limit reached. Please try again later.';

  @override
  String get otpResent => 'A new code has been sent';

  @override
  String get otpChangeNumber => 'Change number';

  @override
  String get otpChangeEmail => 'Change email';

  @override
  String get aadhaarTitle => 'Verify Aadhaar';

  @override
  String get aadhaarSubtitle => 'Verify your identity with your Aadhaar number';

  @override
  String get aadhaarNote =>
      'You can ‘Skip for now’ but Aadhaar Verification is must before any transactions (Buy/Sell/Contact seller/buyer). So, before your first transaction, you must complete this one time Aadhaar Verification.';

  @override
  String get aadhaarNumberLabel => 'AADHAAR NUMBER';

  @override
  String get aadhaarNumberHint => '12-digit Aadhaar number';

  @override
  String get aadhaarShowNumber => 'Show Aadhaar number';

  @override
  String get aadhaarHideNumber => 'Hide Aadhaar number';

  @override
  String get aadhaarConsent =>
      'I consent to JustQlic using my Aadhaar number to verify my identity';

  @override
  String get aadhaarVerifyButton => 'Verify Aadhaar';

  @override
  String get aadhaarNumberInvalid => 'Enter your 12-digit Aadhaar number';

  @override
  String get aadhaarConsentRequired => 'Please accept to continue';

  @override
  String get aadhaarSkip => 'Skip for now';

  @override
  String get aadhaarNotNow => 'Not now';

  @override
  String get aadhaarComingSoon =>
      'Aadhaar verification is coming soon. You can skip for now and complete it before your first transaction.';

  @override
  String get aadhaarDevBanner =>
      'DEVELOPMENT ONLY — to be replaced with the third-party Aadhaar verification service provider';

  @override
  String get aadhaarOtpTitle => 'Enter Aadhaar OTP';

  @override
  String get aadhaarOtpSubtitle =>
      'Enter the 6-digit code sent to your Aadhaar-linked mobile number';

  @override
  String get aadhaarChangeNumber => 'Change Aadhaar number';

  @override
  String get authErrorAadhaarUsed => 'This Aadhaar is already linked to an account';

  @override
  String get authErrorAadhaarRecovery =>
      'This Aadhaar is linked to a closed account. Please contact support';

  @override
  String get authErrorAadhaarUnavailable =>
      'Verification service temporarily unavailable. Please try again';

  @override
  String get authErrorAadhaarSessionExpired =>
      'Aadhaar session expired. Please enter your Aadhaar number again';

  @override
  String get authErrorAadhaarFailed => 'Unable to verify Aadhaar. Please try again';

  @override
  String get commonClose => 'Close';

  @override
  String get signupProfileTitle => 'Create your profile';

  @override
  String get signupProfileSubtitle => 'Almost there! Tell me a bit about yourself';

  @override
  String get signupAvatarEdit => 'Change avatar';

  @override
  String get signupAvatarSheetTitle => 'Choose your avatar';

  @override
  String get avatarGroupMale => 'Male';

  @override
  String get avatarGroupFemale => 'Female';

  @override
  String get avatarGroupNeutral => 'Neutral';

  @override
  String avatarLabel(int number) {
    return 'Avatar $number';
  }

  @override
  String get signupNameLabel => 'NAME';

  @override
  String get signupNameHint => 'Your full name';

  @override
  String get signupGenderLabel => 'GENDER (OPTIONAL)';

  @override
  String get genderMale => 'Male';

  @override
  String get genderFemale => 'Female';

  @override
  String get genderOthers => 'Others';

  @override
  String get signupEmailLabel => 'EMAIL';

  @override
  String get signupPhoneLabel => 'PHONE';

  @override
  String get signupVerifiedReadOnly => 'Verified';

  @override
  String get signupStateLabel => 'STATE';

  @override
  String get signupStateHint => 'Select your state';

  @override
  String get signupStateSheetTitle => 'Select your state';

  @override
  String get signupTermsPrefix => 'I agree to the ';

  @override
  String get signupTermsLink => 'Terms and Conditions';

  @override
  String get signupTermsSuffix => ' and consent to the processing of my data';

  @override
  String get signupTermsHint => 'Open the Terms and Conditions first to turn this on';

  @override
  String get signupSubmit => 'Submit';

  @override
  String get signupHaveAccount => 'Already have an account?';

  @override
  String get signupSignIn => 'Sign In';

  @override
  String get signInTitle => 'Sign In';

  @override
  String get signInSubtitle => 'Welcome back! Please sign in to continue.';

  @override
  String get signInNoAccount => 'Don\'t have an account?';

  @override
  String get signInSignUp => 'Sign up';

  @override
  String get signInCreateAccount => 'Create an account';

  @override
  String get authErrorMobileNotRegistered =>
      'No account found with this mobile number. Please create an account';

  @override
  String get authErrorSignInIncomplete =>
      'This number isn\'t verified yet. Please create an account to finish setting it up';

  @override
  String get authErrorAccountSuspended => 'Your account is suspended. Please contact support';

  @override
  String get authErrorAccountRecovery => 'Your account requires recovery. Please contact support';

  @override
  String get signupErrorTerms => 'Accept the Terms and Conditions to continue';

  @override
  String get signupErrorName => 'Enter 3 to 50 letters';

  @override
  String get authErrorInvalidAddressState => 'Please choose a valid state';

  @override
  String get authErrorTermsNotAccepted => 'Please accept the terms and conditions to continue';

  @override
  String get authErrorConsentRequired => 'Consent for data processing is required';

  @override
  String get authErrorInvalidAvatar => 'Selected avatar is not available. Please choose another';

  @override
  String get termsTitle => 'Terms and Conditions';

  @override
  String get termsLastUpdated => 'Last updated: [date to be added]';

  @override
  String get termsPlaceholder => '[Legal text to be added]';

  @override
  String get termsSection1 => '1. Acceptance of terms';

  @override
  String get termsSection2 => '2. Your account';

  @override
  String get termsSection3 => '3. Using JustQlic';

  @override
  String get termsSection4 => '4. Listings and purchases';

  @override
  String get termsSection5 => '5. Payments and fees';

  @override
  String get termsSection6 => '6. Privacy and your data';

  @override
  String get termsSection7 => '7. Changes to these terms';

  @override
  String get termsSection8 => '8. Contact us';

  @override
  String get loading => 'Loading';

  @override
  String get navHome => 'Home';

  @override
  String get navSearch => 'Search';

  @override
  String get navSell => 'Sell';

  @override
  String get navChats => 'Chats';

  @override
  String get navProfile => 'Profile';

  @override
  String get homeSearchHint => 'Search here ...';

  @override
  String get homeSearchLabel => 'Search';

  @override
  String get homePhotoSearchLabel => 'Search with a photo';

  @override
  String homeCartLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Cart, $count items',
      one: 'Cart, 1 item',
      zero: 'Cart, empty',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Notifications, $count unread',
      one: 'Notifications, 1 unread',
      zero: 'Notifications',
    );
    return '$_temp0';
  }

  @override
  String homeLocationLabel(String place) {
    return 'Location: $place. Change';
  }

  @override
  String get homeLocating => 'Finding your location…';

  @override
  String get homeSetLocation => 'Set your location';

  @override
  String get homeSetLocationHint => 'Tap to choose';

  @override
  String get homePromoSection => '#SPECIAL FOR YOU';

  @override
  String get homeSeeAll => 'See All';

  @override
  String homeSeeAllCount(int count) {
    return 'See All ($count)';
  }

  @override
  String get homeBrowse => 'Browse';

  @override
  String get homeMore => 'More';

  @override
  String get homeFeaturedTitle => 'Featured Deals Near You';

  @override
  String get homeBoosted => 'BOOSTED';

  @override
  String get conditionNew => 'New';

  @override
  String get conditionLikeNew => 'Like New';

  @override
  String get conditionExcellent => 'Excellent';

  @override
  String get conditionGood => 'Good';

  @override
  String get conditionFair => 'Fair';

  @override
  String get conditionPoor => 'Poor';

  @override
  String homeRatingLabel(String rating) {
    return 'Rated $rating out of 5';
  }

  @override
  String get homeLoadFailed => 'Unable to load Home. Pull down or tap Retry';

  @override
  String get homeNoListings => 'No items near you yet. Try another location';

  @override
  String get homeCategoriesFailed => 'Unable to load categories. Try again';

  @override
  String get homeLocationPromptTitle => 'See items near you';

  @override
  String get homeLocationPromptBody =>
      'Use your current location or one of your saved locations to see items near you.';

  @override
  String get homeUseMyLocation => 'Use my current location';

  @override
  String get homeUseSavedLocation => 'Use my saved location';

  @override
  String get homeOpenSettings => 'Open settings';

  @override
  String get homeLocationDenied =>
      'Location access is off. Use a saved location to see items near you';

  @override
  String get homeLocationUnavailable =>
      'Unable to detect your location. Use a saved location instead';

  @override
  String get homeLocationServiceOff =>
      'Location is turned off on this device. Turn it on or use a saved location';

  @override
  String get homeLocationSheetTitle => 'Choose your location';

  @override
  String get homeSavedLocationTitle => 'Choose a saved location';

  @override
  String get homeSavedLocationEmpty =>
      'You have no saved locations yet. An address is saved when you buy or sell an item.';

  @override
  String get homeSavedLocationFailed => 'Unable to load your saved locations. Try again';

  @override
  String get homeSavedLocationUnnamed => 'Saved address';

  @override
  String get homeSavedLocationConfirm => 'Use this address';

  @override
  String get homeFeatureComingSoon => 'This is coming soon';

  @override
  String get homeSellAadhaarRequired => 'Please complete Aadhaar verification to proceed';

  @override
  String get categoriesTitle => 'All categories';

  @override
  String get googleMobileTitle => 'Add your mobile number';

  @override
  String googleMobileSubtitle(String email) {
    return 'You are signing in with $email. JustQlic uses your mobile number to identify your account.';
  }

  @override
  String get googleErrorFailed => 'Google sign-in failed. Please try again';

  @override
  String get googleErrorUnavailable => 'Google Sign-In is temporarily unavailable';

  @override
  String get googleErrorAlreadyLinked =>
      'This Google account is already linked to another JustQlic account';

  @override
  String get googleErrorSessionExpired =>
      'Google sign-in session expired. Please sign in with Google again';

  @override
  String get googleErrorIncompleteAccount =>
      'This number has an unfinished registration. Sign in with your mobile number to finish it';

  @override
  String get googleMockBanner =>
      'DEVELOPMENT ONLY — mock Google account. The real Google account chooser replaces this once client IDs are configured';

  @override
  String get googleMockTitle => 'Mock Google account';

  @override
  String get googleMockLabel => 'Account name';

  @override
  String get googleMockContinue => 'Continue';

  @override
  String get googleMockCancel => 'Cancel';

  @override
  String get profileDetailsTitle => 'Profile details';

  @override
  String get profileEdit => 'Edit profile';

  @override
  String get profileSave => 'Save changes';

  @override
  String get profileSaved => 'Profile updated';

  @override
  String get profileAvatar => 'Change avatar';

  @override
  String get profileName => 'Display name';

  @override
  String get profileMobile => 'Mobile number';

  @override
  String get profileEmail => 'Email';

  @override
  String get profileVerifiedName => 'Verified name';

  @override
  String get profileJoined => 'Joined';

  @override
  String get profileMissing => 'Not provided';

  @override
  String get profileDiscard => 'Discard changes?';

  @override
  String get profileDiscardAction => 'Discard';

  @override
  String get profileKeepEditing => 'Keep editing';

  @override
  String get profileGender => 'Gender';

  @override
  String get profileCatalogEmpty => 'No avatars are available. Please try again later';

  @override
  String get profileVerified => 'Verified';

  @override
  String get profileSectionBuying => 'Buying';

  @override
  String get profileSectionSelling => 'Selling';

  @override
  String get profileSectionAccount => 'Account';

  @override
  String get profileMyOrders => 'My Orders';

  @override
  String get profileSavedItems => 'Saved Items';

  @override
  String get profilePaymentHistory => 'Payment History';

  @override
  String get profileMyListings => 'My Listings';

  @override
  String get profilePayoutDetails => 'Payout Details';

  @override
  String get profileSellerAnalytics => 'Seller Analytics';

  @override
  String get profileNotifications => 'Notifications';

  @override
  String get profileLanguage => 'Language';

  @override
  String get profileDisputeCenter => 'Dispute Center';

  @override
  String get profileHelpSupport => 'Help & Support';

  @override
  String get profileSignOut => 'Sign Out';

  @override
  String get logoutConfirmMessage => 'Are you sure you want to log out?';

  @override
  String get logoutQueued =>
      'Logged out on this device. We will finish signing you out on our servers when you are back online';

  @override
  String get profileIncomingOrders => 'Incoming Orders';

  @override
  String profileFooter(String version) {
    return 'JustQlic v$version · ValueQuo Solutions Pvt. Ltd.';
  }

  @override
  String profileRatingLabel(String rating) {
    return 'Rating $rating out of 5';
  }

  @override
  String profileTransactions(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
    );
    return '$_temp0';
  }

  @override
  String profilePlanActive(String plan) {
    return '$plan — Active';
  }

  @override
  String get profileUpgrade => 'Upgrade to Premium →';

  @override
  String get profileStatListings => 'Listings';

  @override
  String get profileStatSold => 'Sold';

  @override
  String get profileStatReviews => 'Reviews';

  @override
  String profileMemberSince(String date) {
    return 'Joined $date';
  }

  @override
  String profileMenuBadgeLabel(String label, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new',
      one: '1 new',
    );
    return '$label, $_temp0';
  }

  @override
  String get profileAccountSecurity => 'Account Security';

  @override
  String get profileMyAddresses => 'My Addresses';

  @override
  String get securityTitle => 'Account Security';

  @override
  String get securitySectionSignIn => 'Sign-in details';

  @override
  String get securityMobileLabel => 'Mobile number';

  @override
  String get securityEmailLabel => 'Email';

  @override
  String get securityChange => 'Change';

  @override
  String get securityChangeMobileA11y => 'Change mobile number';

  @override
  String get securityChangeEmailA11y => 'Change email';

  @override
  String get securityAadhaarLabel => 'Aadhaar verification';

  @override
  String get securityAadhaarVerified => 'Verified';

  @override
  String get securityAadhaarPending => 'Not verified yet';

  @override
  String get securityAadhaarHint => 'Required before your first buy or sell';

  @override
  String get securityAadhaarVerifyNow => 'Verify now';

  @override
  String get securitySessionsTitle => 'Active sessions';

  @override
  String get securitySessionsHint => 'Devices signed in to your account';

  @override
  String get securityThisDevice => 'This device';

  @override
  String get securityUnknownDevice => 'Unknown device';

  @override
  String securityLastActive(String date) {
    return 'Last active $date';
  }

  @override
  String get securitySessionsLoadFailed => 'Unable to load your sessions';

  @override
  String get securityOnlyThisDevice => 'This is the only device signed in';

  @override
  String get securityLogoutOthers => 'Log out of all other devices';

  @override
  String get securityLogoutOthersTitle => 'Log out of other devices?';

  @override
  String get securityLogoutOthersMessage =>
      'Every other device will be signed out. This device stays signed in.';

  @override
  String get securityLogoutOthersConfirm => 'Log out';

  @override
  String securityLogoutOthersDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Logged out of $count other devices',
      one: 'Logged out of 1 other device',
    );
    return '$_temp0';
  }

  @override
  String get securityNoOtherSessions => 'No other active sessions found';

  @override
  String get securityDeleteAccount => 'Delete My Account';

  @override
  String get securityChangeMobileTitle => 'Change mobile number';

  @override
  String get securityChangeMobileSubtitle =>
      'Enter your new number. We will send a code to confirm it.';

  @override
  String get securityChangeEmailTitle => 'Change email';

  @override
  String get securityChangeEmailSubtitle =>
      'Enter your new email address. We will send a code to confirm it.';

  @override
  String get securityNewMobileLabel => 'New mobile number';

  @override
  String get securityNewEmailLabel => 'New email address';

  @override
  String get securitySendCode => 'Send code';

  @override
  String get securityMobileStaysActive =>
      'Your current number stays active until you confirm the new one.';

  @override
  String get securityEmailStaysActive =>
      'Your current email stays active until you confirm the new one.';

  @override
  String get securityConfirmMobileTitle => 'Confirm new number';

  @override
  String get securityConfirmEmailTitle => 'Confirm new email';

  @override
  String get securityMobileUpdated => 'Mobile number updated';

  @override
  String get securityEmailUpdated => 'Email updated';

  @override
  String get securitySameMobile => 'This is already your mobile number. Enter a different number.';

  @override
  String get securitySameEmail => 'This is already your email address. Enter a different address.';

  @override
  String get notificationsTitle => 'Notifications';

  @override
  String notificationsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread',
      one: '1 unread',
      zero: 'You\'re all caught up',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMarkAllRead => 'Mark all read';

  @override
  String get notificationsMarkAllFailed => 'Unable to mark all as read. Try again';

  @override
  String get notificationsTabAll => 'All';

  @override
  String get notificationsTabAccount => 'Account';

  @override
  String get notificationsTabOrders => 'Orders';

  @override
  String get notificationsTabMessages => 'Messages';

  @override
  String get notificationsTabListings => 'Listings';

  @override
  String get notificationsTabOthers => 'Others';

  @override
  String get notificationsEmptyTitle => 'No notifications yet';

  @override
  String get notificationsEmptyBody => 'Updates about your account will appear here';

  @override
  String get notificationsLoadMoreFailed => 'Unable to load more notifications';

  @override
  String get notificationUnread => 'Unread';

  @override
  String get notificationJustNow => 'Just now';

  @override
  String notificationMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String notificationHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String notificationDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get addressSearchLabel => 'Search your address';

  @override
  String get addressSearchHint => 'Type your street, area or landmark';

  @override
  String get addressSearchSearching => 'Searching…';

  @override
  String get addressSearchNoResults => 'No matching address found. Enter it below';

  @override
  String get addressSearchUnavailable => 'Address search is unavailable. Enter your address below';

  @override
  String get addressSearchPoweredBy => 'Powered by Google';

  @override
  String get addressLandmarkLabel => 'House or flat number, landmark (optional)';

  @override
  String get addressLandmarkHint => 'Flat 4, near the metro station';

  @override
  String get addressCheckChecking => 'Checking your address…';

  @override
  String get addressCheckVerified => 'Address verified';

  @override
  String get addressCheckNotVerified =>
      'We could not verify this address. Please check and try again';

  @override
  String get addressCheckMismatch => 'The pincode does not match the selected city or state';

  @override
  String get addressCheckInvalid => 'Please enter a complete address';

  @override
  String get addressCheckUnavailable =>
      'Address verification is unavailable right now. You can still continue';

  @override
  String get sellAddPhotosTitle => 'Add Photos';

  @override
  String get sellAddPhotosSubtitle => 'Clear photos sell faster (min 2, max 10)';

  @override
  String sellPhotoCount(int count) {
    return '$count/10 photos added';
  }

  @override
  String get sellAiTitle => 'Let AI do the work for you';

  @override
  String get sellAiBody =>
      'Take a few clear photos and our AI will identify the item, suggest a category, describe its condition and estimate the best selling price.';

  @override
  String get sellEmptyTitle => 'Take or upload photos';

  @override
  String get sellEmptyBody => 'AI will auto-fill item details from your photos';

  @override
  String get sellAddPhotos => 'Add Photos';

  @override
  String get sellAddPhotoTile => 'Add';

  @override
  String get sellTipsTitle => 'Photo tips for best results';

  @override
  String get sellTipLighting => 'Take clear, well-lit photos';

  @override
  String get sellTipAngles => 'Capture from multiple angles';

  @override
  String get sellTipDetails => 'Include close-ups of important details (e.g. edges, scratches)';

  @override
  String get sellTipAccessories => 'Include all accessories (if available)';

  @override
  String get sellSubmitToAi => 'Submit to AI';

  @override
  String get sellMainPhoto => 'MAIN';

  @override
  String sellPhotoLabel(int index) {
    return 'Photo $index';
  }

  @override
  String sellRemovePhoto(int index) {
    return 'Remove photo $index';
  }

  @override
  String sellRetryPhoto(int index) {
    return 'Retry photo $index';
  }

  @override
  String get sellPhotoUploading => 'Uploading';

  @override
  String get sellPhotoFailed => 'Failed';

  @override
  String get sellTakePhoto => 'Take photo';

  @override
  String get sellChooseFromGallery => 'Choose from gallery';

  @override
  String get sellErrorMaxPhotos => 'Maximum 10 photos allowed';

  @override
  String get sellErrorInvalidPhoto => 'Photo quality too low or invalid format';

  @override
  String get sellErrorPhotoTooLarge => 'Photo exceeds 10MB limit';

  @override
  String get sellErrorUploadFailed => 'Failed to upload photo. Check your connection';

  @override
  String get sellErrorCameraDenied => 'Camera access required to capture photos';

  @override
  String get sellErrorGalleryDenied => 'Photo library access required to choose photos';

  @override
  String get sellErrorNotActive => 'Only active accounts can create listings';

  @override
  String get sellMinPhotosHint => 'Add at least 2 photos to continue';

  @override
  String get sellErrorMinPhotos => 'At least 2 photos required';

  @override
  String get sellErrorNotEditable => 'This listing can no longer be edited';

  @override
  String get itemDetailsTitle => 'Item Details';

  @override
  String get itemDetailsSubtitleManual => 'Fill in the details';

  @override
  String get itemDetailsAiBanner => 'AI filled these from your photos. Review and edit as needed.';

  @override
  String get itemTitleLabel => 'Title';

  @override
  String get itemTitleHint => 'e.g. iPhone 13 128GB';

  @override
  String get itemCategoryLabel => 'Category';

  @override
  String get itemCategoryOthers => 'Others';

  @override
  String get itemConditionLabel => 'Condition';

  @override
  String get itemConditionNew => 'Brand New';

  @override
  String get itemConditionLikeNew => 'Like New';

  @override
  String get itemConditionGood => 'Good';

  @override
  String get itemConditionFair => 'Fair';

  @override
  String get itemConditionPoor => 'Poor';

  @override
  String get itemDescriptionLabel => 'Description';

  @override
  String get itemDescriptionHint => 'Age, how it was used, accessories included';

  @override
  String get itemLocationLabel => 'Location';

  @override
  String get itemLocationChange => 'Change location';

  @override
  String get itemPriceLabel => 'Price';

  @override
  String get itemPriceNote => 'Buyers can negotiate. You can accept, counter, or reject any offer.';

  @override
  String get itemChooseListingPlan => 'Choose Listing Plan';

  @override
  String get itemFillMissing => 'Fill in the required fields to continue';

  @override
  String get itemTitleRequired => 'Enter a title for your item';

  @override
  String get itemCategoryRequired => 'Choose a category';

  @override
  String get itemConditionRequired => 'Choose the condition of your item';

  @override
  String get itemDescriptionRequired => 'Describe your item';

  @override
  String get itemPriceInvalid => 'Enter a valid price';

  @override
  String get itemPriceRequiredForIntent => 'Enter the price for your option';

  @override
  String get itemCategoryChoose => 'Choose a category';

  @override
  String get itemCategoryChange => 'Change';

  @override
  String get itemCategoryPickerTitle => 'Choose category';

  @override
  String get itemCategorySearchHint => 'Search categories';

  @override
  String get itemCategorySearchMin => 'Type at least 2 letters to search';

  @override
  String get itemCategoryNoResults => 'No categories match';

  @override
  String get itemCategoryPopular => 'Popular';

  @override
  String get itemCategoryMore => 'More categories';

  @override
  String get itemCategoryAll => 'All categories';

  @override
  String get itemCategoryUnavailable => 'This category is not available. Choose another one.';

  @override
  String get itemSchemaFailed => 'Unable to load the details for this category. Try again';

  @override
  String get itemAboutTitle => 'About this item';

  @override
  String get itemMoreDetails => 'More details';

  @override
  String get itemMoreDetailsHint => 'Optional, but buyers like to know';

  @override
  String get itemConditionNotesLabel => 'Condition notes';

  @override
  String get itemConditionNotesHint =>
      'Scratches, repairs or missing parts. Write none if there are none.';

  @override
  String get itemConditionNotesRequired => 'Describe the condition, or write that there are none';

  @override
  String get itemNegotiableLabel => 'Price is negotiable';

  @override
  String get itemNegotiableRequired => 'Say whether the price can be negotiated';

  @override
  String get itemQuantityLabel => 'Quantity';

  @override
  String get itemQuantityInvalid => 'Enter a quantity from 1 to 1000';

  @override
  String get itemYes => 'Yes';

  @override
  String get itemNo => 'No';

  @override
  String get itemSelect => 'Select';

  @override
  String get itemSelectDate => 'Select date';

  @override
  String get itemSearch => 'Search';

  @override
  String get itemDone => 'Done';

  @override
  String get itemOtherValueHint => 'Or type your own';

  @override
  String get itemListHint => 'Separate with commas';

  @override
  String get itemDimLength => 'Length (cm)';

  @override
  String get itemDimWidth => 'Width (cm)';

  @override
  String get itemDimHeight => 'Height (cm)';

  @override
  String get itemAddDetail => 'Add detail';

  @override
  String get itemDetailName => 'Name';

  @override
  String get itemDetailValue => 'Value';

  @override
  String get itemRemoveDetail => 'Remove detail';

  @override
  String itemFieldRequired(String field) {
    return '$field is required';
  }

  @override
  String itemFieldInvalid(String field) {
    return 'Enter a valid $field';
  }

  @override
  String get itemAttributeError => 'Check the details you entered and try again';

  @override
  String get planDevBanner => 'Plan is under revision until US-119';

  @override
  String get planScreenSubtitle => 'Boost your visibility and sell faster';

  @override
  String planValidityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String planValidityMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String planValidityLabel(String validity) {
    return '$validity validity';
  }

  @override
  String get planSupportAiEmail => 'AI + Email support';

  @override
  String get planSupportAiEmailChat => 'AI + Email + Chat (Human) support';

  @override
  String get planSupportAiEmailChatCall => 'AI + Email + Chat + On-call support';

  @override
  String get planBadgePopular => 'POPULAR';

  @override
  String get planBadgeBestValue => 'BEST VALUE';

  @override
  String get planSelected => 'Selected';

  @override
  String get planFree => 'Free';

  @override
  String planOriginalPriceSemantics(String price) {
    return 'Original price $price';
  }

  @override
  String get planBreakdownTitle => 'Payment breakdown';

  @override
  String get planBreakdownOriginal => 'Original price';

  @override
  String planBreakdownDiscount(int percent) {
    return 'Discount ($percent% off)';
  }

  @override
  String get planBreakdownGstIncluded => 'GST included';

  @override
  String planBreakdownGstAdded(String rate) {
    return 'GST ($rate%)';
  }

  @override
  String get planBreakdownTotal => 'Total to pay';

  @override
  String get planInclusiveOfGst => 'Inclusive of GST';

  @override
  String get planFreeNote => 'No payment is needed for this plan.';

  @override
  String get planNoPlans => 'No plans are available right now.';

  @override
  String get planReviewListing => 'Review Listing';

  @override
  String get sellYourPhotos => 'Your photos';

  @override
  String get itemAiGenerated => 'AI generated';

  @override
  String get itemPleaseVerify => 'Please verify';

  @override
  String get sellAiAnalysing => 'Analysing your photos';

  @override
  String get sellAiUnavailable =>
      'AI Service is not available at this moment or your usage quota has exhausted, please do manual entry';

  @override
  String get sellAiNotRecognised =>
      'We could not recognise the item from your photos. Please fill in the details yourself.';

  @override
  String get restrictedComplianceTitle => 'Before you continue';

  @override
  String get restrictedBlockedTitle => 'This item cannot be listed';

  @override
  String get restrictedAgreeContinue => 'Agree & Continue';

  @override
  String get restrictedCancel => 'Cancel';

  @override
  String get restrictedGoBack => 'Go Back';

  @override
  String get restrictedAppeal => 'Appeal';

  @override
  String get restrictedAppealTitle => 'Appeal this decision';

  @override
  String get restrictedAppealHint => 'Tell us why this item is allowed';

  @override
  String get restrictedAppealSend => 'Send appeal';

  @override
  String get restrictedAppealSent => 'Appeal sent. We will review it.';

  @override
  String get restrictedErrorItem => 'This item cannot be listed. See prohibited items policy';

  @override
  String get restrictedErrorSuspended => 'Your account is suspended due to policy violations';

  @override
  String get restrictedErrorUnderReview =>
      'Listing flagged for review. You\'ll be notified within 24 hours';

  @override
  String get restrictedErrorAppealDone => 'You have already appealed this item';

  @override
  String get paymentTestTitle => 'Test payment';

  @override
  String get paymentTestNote => 'This is a test checkout. No money is charged.';

  @override
  String paymentTestAmount(String amount) {
    return 'Amount: $amount';
  }

  @override
  String get paymentTestPay => 'Pay';

  @override
  String get paymentTestFail => 'Fail';

  @override
  String get paymentTestCancel => 'Cancel';

  @override
  String get paymentConfirming => 'We\'re confirming your payment';

  @override
  String get paymentErrorGatewayUnavailable =>
      'Payments are not available at this moment, please try again later';

  @override
  String get paymentErrorFailed => 'Your payment did not go through. You have not been charged.';

  @override
  String get paymentErrorTimeout => 'We could not confirm your payment yet. We will keep checking.';

  @override
  String get reviewTitle => 'Review & Publish';

  @override
  String get reviewSubtitle => 'Check everything before you publish';

  @override
  String get reviewItemSection => 'Your item';

  @override
  String get reviewPlanSection => 'Your plan';

  @override
  String reviewValidity(int days) {
    return 'Valid for $days days';
  }

  @override
  String get reviewListedPrice => 'Listed price';

  @override
  String get reviewPaymentSection => 'Payment summary';

  @override
  String get reviewTrustTitle => 'Trust & Safety review';

  @override
  String get reviewTrustNote => 'Every listing is checked before going live.';

  @override
  String get reviewApprovalNote => 'Goes live after Trust & Safety approval';

  @override
  String reviewPay(String amount) {
    return 'Pay $amount & Publish';
  }

  @override
  String get reviewPublish => 'Publish';

  @override
  String get submittedTitle => 'Your listing is submitted';

  @override
  String get submittedReviewStatus => 'Under Trust & Safety review';

  @override
  String get submittedReviewTiming => 'This may take a few minutes.';

  @override
  String get submittedApprovalTitle => 'Approved? You are live.';

  @override
  String get submittedApprovalMessage => 'We publish your listing automatically.';

  @override
  String get submittedActionTitle => 'Anything needed from you?';

  @override
  String get submittedActionMessage => 'We will notify you if any action is required.';

  @override
  String get submittedPreview => 'Preview your listing';

  @override
  String get submittedHome => 'Back to Home';

  @override
  String get sellErrorIncomplete => 'Complete all required fields before choosing a plan';

  @override
  String get sellErrorMaxListings => 'You\'ve reached the maximum listing limit';

  @override
  String get planErrorNotAvailable => 'This plan is not available for your listing';

  @override
  String get notifListingUnderReviewTitle => 'Listing under review';

  @override
  String get notifListingUnderReviewBody =>
      'Payment received. Your listing is under review and will be checked within a few hours.';

  @override
  String get notifListingPublishedTitle => 'Your listing is live';

  @override
  String notifListingPublishedBody(String title) {
    return 'Your listing \"$title\" is now live. Buyers can find it.';
  }

  @override
  String get notifListingRevisionTitle => 'Your listing needs changes';

  @override
  String notifListingRevisionBody(String title, String reason, int attempt) {
    return 'Your listing \"$title\" needs changes: $reason. Update it and resubmit (review $attempt of 3). You will not be charged again.';
  }

  @override
  String notifListingRevisionEditBody(String title, String reason) {
    return 'Your listing \"$title\" needs changes: $reason. Update it and resubmit. You will not be charged again.';
  }

  @override
  String get notifListingRejectedTitle => 'Listing not approved';

  @override
  String notifListingRejectedBody(String title) {
    return 'Your listing \"$title\" was not approved after 3 reviews.';
  }

  @override
  String notifListingRejectedRefundBody(String title, String amount) {
    return 'Your listing \"$title\" was not approved after 3 reviews. Your plan fee of ₹$amount will be refunded.';
  }

  @override
  String get notifListingRefundTitle => 'Refund is being processed';

  @override
  String notifListingRefundBody(String amount) {
    return 'Your refund of ₹$amount for the listing plan is being processed.';
  }

  @override
  String get notifListingPaymentFailedTitle => 'Payment unsuccessful';

  @override
  String get notifListingPaymentFailedBody =>
      'Your payment was unsuccessful. Please try again or choose another plan.';

  @override
  String get notifListingExpiredTitle => 'Listing expired';

  @override
  String notifListingExpiredBody(String title) {
    return 'Your listing \"$title\" has expired. Renew it to make it visible again.';
  }

  @override
  String get notifListingRemovedTitle => 'Listing removed';

  @override
  String notifListingRemovedBody(String title) {
    return 'Your listing \"$title\" was removed by JustQlic. Contact support for details.';
  }

  @override
  String get notifListingNotFound => 'This listing is no longer available';

  @override
  String get notifListingNotActionable => 'This listing can no longer be changed here';

  @override
  String get itemResubmitForReview => 'Resubmit for review';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get myListingsTitle => 'My Listings';

  @override
  String myListingsTotal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count total listings',
      one: '1 total listing',
    );
    return '$_temp0';
  }

  @override
  String get myListingsSummaryActive => 'Active';

  @override
  String get myListingsSummarySold => 'Sold';

  @override
  String get myListingsSummaryViews => 'Total Views';

  @override
  String get myListingsFilterAll => 'All';

  @override
  String get myListingsFilterActive => 'Active';

  @override
  String get myListingsFilterSold => 'Sold';

  @override
  String myListingsPlan(String name) {
    return '$name plan';
  }

  @override
  String get myListingsBadgeActive => 'Active';

  @override
  String get myListingsBadgeSold => 'Sold';

  @override
  String get myListingsBadgeDraft => 'Draft';

  @override
  String get myListingsBadgeProcessing => 'Processing payment';

  @override
  String get myListingsBadgeUnderReview => 'Under review';

  @override
  String get myListingsBadgeNeedsChanges => 'Needs changes';

  @override
  String get myListingsBadgeExpired => 'Expired';

  @override
  String get myListingsBadgeRejected => 'Rejected';

  @override
  String get myListingsBadgeUnavailable => 'Unavailable';

  @override
  String get myListingsBadgeOrderPlaced => 'Order placed';

  @override
  String myListingsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count views',
      one: '1 view',
    );
    return '$_temp0';
  }

  @override
  String myListingsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count chats',
      one: '1 chat',
    );
    return '$_temp0';
  }

  @override
  String get myListingsUntitled => 'Untitled listing';

  @override
  String myListingsEdit(String title) {
    return 'Edit $title';
  }

  @override
  String myListingsDelete(String title) {
    return 'Delete $title';
  }

  @override
  String myListingsCardLabel(String title, String price, String status) {
    return '$title, $price, $status';
  }

  @override
  String get myListingsEmptyAll => 'You haven\'t listed anything yet';

  @override
  String get myListingsEmptyActive => 'You have no active listings';

  @override
  String get myListingsEmptySold => 'You haven\'t sold anything yet';

  @override
  String get myListingsListItem => 'List an item';

  @override
  String get myListingsLoadMore => 'Load more';

  @override
  String get myListingsDeleteTitle => 'Delete this listing?';

  @override
  String myListingsDeleteBody(String title) {
    return '\"$title\" will be removed from your listings. The plan fee is not refunded.';
  }

  @override
  String get myListingsDeleteConfirm => 'Delete';

  @override
  String get myListingsDeleted => 'Listing deleted';

  @override
  String get myListingsUndo => 'Undo';

  @override
  String get myListingsOutcomeSold => 'Sold';

  @override
  String get myListingsOutcomeRented => 'Rented';

  @override
  String get myListingsOutcomeLeased => 'Leased';

  @override
  String myListingsMarkClosed(String title, String outcome) {
    return 'Mark $title as $outcome';
  }

  @override
  String myListingsCloseTitle(String outcome) {
    return 'Mark this property as $outcome?';
  }

  @override
  String myListingsCloseBody(String title) {
    return '\"$title\" will be removed from search for good. This works for a deal made inside or outside JustQlic, and it cannot be undone.';
  }

  @override
  String myListingsCloseConfirm(String outcome) {
    return 'Mark as $outcome';
  }

  @override
  String myListingsClosed(String outcome) {
    return 'Property marked as $outcome';
  }

  @override
  String get myListingsSaleDetailsSoon => 'Sale details are coming soon';

  @override
  String get myListingsPreview => 'Preview';

  @override
  String myListingsPreviewLabel(String title) {
    return 'Preview $title';
  }

  @override
  String get previewTitle => 'Listing preview';

  @override
  String get previewSaveUnavailable => 'Save is unavailable in preview';

  @override
  String get previewStatusDraft => 'Not submitted yet. Only you can see this listing.';

  @override
  String get previewStatusProcessing =>
      'We\'re confirming your payment. Only you can see this listing.';

  @override
  String get previewStatusUnderReview =>
      'We\'re reviewing your listing. Only you can see it until it\'s approved.';

  @override
  String get previewStatusNeedsChanges => 'Changes are needed before this listing can go live.';

  @override
  String get previewStatusActive => 'Your listing is visible to buyers.';

  @override
  String get previewStatusSold => 'This item has been sold.';

  @override
  String get previewStatusExpired => 'Your listing plan has ended. Buyers can no longer see it.';

  @override
  String get previewStatusRejected => 'This listing was not approved.';

  @override
  String get previewStatusUnavailable => 'This listing is not available to buyers.';

  @override
  String get previewStatusOrderPlaced => 'A buyer has paid for this item and an order is placed.';

  @override
  String previewReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get previewOverview => 'Overview';

  @override
  String get previewDetails => 'Details';

  @override
  String get previewAbout => 'About this item';

  @override
  String get previewKeyDetails => 'Key details';

  @override
  String get previewItemDetails => 'Item details';

  @override
  String get previewNotProvided => 'Not provided';

  @override
  String get previewNoAdditionalDetails => 'No additional details';

  @override
  String get previewDetailsUnavailable =>
      'Some details can\'t be shown right now. Try again in a moment.';

  @override
  String get previewNegotiable => 'Negotiable';

  @override
  String get previewQuantity => 'Quantity';

  @override
  String get previewConditionNotes => 'Condition notes';

  @override
  String previewPlanBadge(String plan) {
    return '$plan plan';
  }

  @override
  String previewPhotoLabel(int index, int total) {
    return 'Photo $index of $total';
  }

  @override
  String get previewEnlargePhoto => 'Enlarge photo';

  @override
  String get previewNoPhoto => 'No photo';

  @override
  String get previewPhotoFailed => 'This photo could not be loaded';

  @override
  String get previewBuyerActionsUnavailable => 'Buyer actions are unavailable in preview';

  @override
  String get previewChat => 'Chat';

  @override
  String get previewCall => 'Call';

  @override
  String get previewVideo => 'Video';

  @override
  String get previewMakeOffer => 'Make an Offer';

  @override
  String get previewBuyNow => 'Buy Now';

  @override
  String get listingViewTitle => 'Listing details';

  @override
  String get listingViewNotAvailable => 'This listing is no longer available';

  @override
  String get listingViewSellerSuspended => 'This seller\'s listings are not available right now';

  @override
  String get listingViewSellerNotFound => 'This seller could not be found';

  @override
  String listingViewPosted(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Posted $days days ago',
      one: 'Posted 1 day ago',
      zero: 'Posted today',
    );
    return '$_temp0';
  }

  @override
  String listingViewStartingFrom(String price) {
    return 'Starting from $price';
  }

  @override
  String get listingViewIntentSale => 'For sale';

  @override
  String get listingViewIntentRent => 'For rent';

  @override
  String get listingViewIntentLease => 'For lease';

  @override
  String get listingViewDescription => 'Description';

  @override
  String get listingViewAskingPrice => 'Asking price';

  @override
  String get listingViewRefreshPhotos => 'Refresh photos';

  @override
  String listingViewShowPhoto(int index) {
    return 'Show photo $index';
  }

  @override
  String get listingViewSeller => 'Seller';

  @override
  String listingViewSellerJoined(String date) {
    return 'Joined $date';
  }

  @override
  String listingViewRating(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reviews',
      one: '1 review',
    );
    return 'Rated $rating out of 5, $_temp0';
  }

  @override
  String get listingViewNoRating => 'No ratings yet';

  @override
  String listingViewOtherListings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other listings',
      one: '1 other listing',
      zero: 'No other listings',
    );
    return '$_temp0';
  }

  @override
  String get listingViewViewSeller => 'View Profile';

  @override
  String get listingViewComingSoon => 'Coming soon';

  @override
  String get listingViewOwnListing => 'Your listing';

  @override
  String listingViewActionLabel(String action, String status) {
    return '$action, $status';
  }

  @override
  String get sellerProfileTitle => 'Seller profile';

  @override
  String get sellerProfileListings => 'Listings';

  @override
  String get sellerProfileReviews => 'Reviews';

  @override
  String get sellerProfileNoListings => 'This seller has no other listings';

  @override
  String get sellerProfileReviewsSoon => 'Seller reviews are coming soon';

  @override
  String get sellerProfileNoReviews => 'No reviews yet';

  @override
  String get sellerProfileLoadMore => 'Load more';

  @override
  String get sellErrorNotDeletable =>
      'This listing can\'t be deleted right now. Try again after the review is done';

  @override
  String get sellErrorNotClosable =>
      'This property can\'t be marked as sold, rented or leased right now';

  @override
  String get sellErrorNotProperty =>
      'Only a published property can be marked as sold, rented or leased';

  @override
  String get sellErrorCategoryLocked =>
      'The category can\'t be changed after your listing has gone live';

  @override
  String get sellErrorMainPhoto => 'The main photo can\'t be deleted';

  @override
  String get sellErrorActiveOrder => 'This listing has an active order and can\'t be deleted';

  @override
  String get itemEditTitle => 'Edit Listing';

  @override
  String get itemEditSubtitle => 'Your listing stays live unless a change needs a review';

  @override
  String get itemSaveChanges => 'Save changes';

  @override
  String get itemCategoryLocked =>
      'The category can\'t be changed after your listing has gone live';

  @override
  String get itemPhotosLabel => 'Photos';

  @override
  String get itemPhotosAdd => 'Add photos';

  @override
  String itemPhotosCount(int count) {
    return '$count of 10';
  }

  @override
  String get itemPhotosMinHint => 'A listing needs at least 2 photos';

  @override
  String get itemPhotosAddedNote => 'Added photos are checked before they go live';

  @override
  String get itemEditSaved => 'Changes saved';

  @override
  String get itemEditSentForReview =>
      'Sent for review. Your listing is hidden until it\'s approved';

  @override
  String get remoderationTitle => 'This change needs a review';

  @override
  String get remoderationBody => 'Your listing will be hidden until it\'s reviewed again.';

  @override
  String get remoderationPlanRuns => 'Your plan keeps running meanwhile.';

  @override
  String get remoderationReasonPrice => 'The price is more than 20% away from the approved price';

  @override
  String get remoderationReasonContent => 'The new text needs a look from our team';

  @override
  String get remoderationReasonPhotos => 'You added photos';

  @override
  String get remoderationConfirm => 'Save and send for review';

  @override
  String get remoderationCancel => 'Keep editing';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageSubtitle => 'Choose your preferred language';

  @override
  String get languageSave => 'Save Language Preference';

  @override
  String get languageNameEnglish => 'English';

  @override
  String get languageNameHindi => 'Hindi';

  @override
  String languageSelected(String name) {
    return '$name, selected';
  }

  @override
  String languageChipLabel(String name) {
    return 'Language, $name';
  }

  @override
  String get languageSheetTitle => 'Choose your language';

  @override
  String get searchTitle => 'Search items';

  @override
  String get searchFieldHint => 'Search for items';

  @override
  String get searchFieldLabel => 'Search for items';

  @override
  String get searchClearText => 'Clear search text';

  @override
  String get searchFilters => 'Filters';

  @override
  String searchFiltersApplied(int count) {
    return 'Filters, $count applied';
  }

  @override
  String get searchPopularCategories => 'Popular categories';

  @override
  String get searchBrowseAll => 'Browse all categories';

  @override
  String get searchStartHint => 'Type what you are looking for, or pick a category';

  @override
  String get searchCategoriesTitle => 'Browse categories';

  @override
  String get searchMoreCategories => 'More categories';

  @override
  String get searchViewAll => 'View all';

  @override
  String get searchCategoriesEmpty => 'No more categories';

  @override
  String get searchCategoriesPopular => 'Popular';

  @override
  String get searchCategoriesOthers => 'Others';

  @override
  String searchViewAllIn(String name) {
    return 'View all in $name';
  }

  @override
  String get searchCategoriesFailed => 'Unable to load categories. Try again';

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items found',
      one: '1 item found',
    );
    return '$_temp0';
  }

  @override
  String get searchNoResults => 'No items found. Try different keywords';

  @override
  String get searchNoResultsFilters => 'No items match your filters. Try fewer filters';

  @override
  String get searchClearFilters => 'Clear filters';

  @override
  String get searchLoadMoreFailed => 'Unable to load more items. Tap to try again';

  @override
  String get searchStartingFrom => 'Starting from';

  @override
  String get searchFeatured => 'Featured';

  @override
  String get searchErrorTooLong => 'Search text is too long';

  @override
  String get searchErrorPriceRange => 'Minimum price cannot be above maximum price';

  @override
  String get searchErrorInvalidFilters => 'Invalid filter combination';

  @override
  String get searchErrorIntentRequired => 'Choose Buy, Rent or Lease';

  @override
  String get searchErrorIntentNotSupported => 'This option is not available for this property type';

  @override
  String get searchErrorUnavailable => 'Search is not available right now. Try again';

  @override
  String get searchErrorRateLimit => 'Too many searches. Wait a moment and try again';

  @override
  String get searchErrorCategoryUnavailable => 'This category is not available';

  @override
  String get searchIntentTitle => 'Choose Buy, Rent or Lease';

  @override
  String get searchIntentPrompt => 'Choose Buy, Rent or Lease to see properties';

  @override
  String get searchIntentChoose => 'Choose';

  @override
  String get searchIntentBuy => 'Buy';

  @override
  String get searchIntentRent => 'Rent';

  @override
  String get searchIntentLease => 'Lease';

  @override
  String searchIntentChange(String intent) {
    return '$intent. Change';
  }

  @override
  String get searchSuggestionsLabel => 'Search suggestions';

  @override
  String searchSuggestionListingLabel(String text) {
    return 'Search for $text';
  }

  @override
  String searchSuggestionCategoryLabel(String name) {
    return 'Browse category $name';
  }

  @override
  String get searchSuggestionCategoryTag => 'in Category';

  @override
  String get filterTitle => 'Filters';

  @override
  String get filterReset => 'Reset';

  @override
  String get filterApply => 'Apply';

  @override
  String get filterClose => 'Close filters';

  @override
  String get filterSortTitle => 'Sort by';

  @override
  String get filterSortRelevance => 'Most relevant';

  @override
  String get filterSortNewest => 'Newest first';

  @override
  String get filterSortPriceAsc => 'Price: low to high';

  @override
  String get filterSortPriceDesc => 'Price: high to low';

  @override
  String get filterPriceTitle => 'Price (₹)';

  @override
  String get filterPriceMin => 'Minimum price';

  @override
  String get filterPriceMax => 'Maximum price';

  @override
  String get filterConditionTitle => 'Condition';

  @override
  String get filterLocationTitle => 'Location';

  @override
  String get filterCity => 'City';

  @override
  String get filterClearState => 'Clear state';

  @override
  String filterRangeMin(String label) {
    return '$label, minimum';
  }

  @override
  String filterRangeMax(String label) {
    return '$label, maximum';
  }

  @override
  String filterRangeAvailable(String min, String max) {
    return 'Available: $min to $max';
  }

  @override
  String get filterRangeError => 'Minimum cannot be above maximum';

  @override
  String filterBucketLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get voiceButtonLabel => 'Search by voice';

  @override
  String get voiceNoticeTitle => 'Voice search';

  @override
  String get voiceNoticeBody =>
      'Your phone\'s speech service turns your voice into text. Depending on your phone and language, it may send your voice to Apple or Google to do this. JustQlic does not record or keep your voice.';

  @override
  String get voiceContinue => 'Continue';

  @override
  String get voiceNotNow => 'Not now';

  @override
  String get voicePanelTitle => 'Voice search';

  @override
  String get voiceStarting => 'Getting ready to listen…';

  @override
  String get voiceListening => 'Listening…';

  @override
  String get voiceStop => 'Stop';

  @override
  String get voiceCancel => 'Cancel';

  @override
  String get voiceTryAgain => 'Try again';

  @override
  String get voiceOpenSettings => 'Open Settings';

  @override
  String get voiceSwitchLanguage => 'Switch language';

  @override
  String get voiceTypeInstead => 'Type instead';

  @override
  String get voiceEnglish => 'English';

  @override
  String get voiceHindi => 'हिन्दी';

  @override
  String get voicePermissionDenied =>
      'Microphone or speech permission was not granted. You can try again or type your search.';

  @override
  String get voicePermissionBlocked =>
      'Microphone or speech access is blocked. Allow it in your phone settings, or type your search.';

  @override
  String get voiceUnavailable =>
      'Speech recognition is not available on this phone. You can type your search instead.';

  @override
  String get voiceLanguageUnavailable =>
      'Speech recognition is not available in this language on this phone.';

  @override
  String get voiceNoSpeech => 'Didn\'t catch that. Try again or type your search.';

  @override
  String get voiceNetworkRequired =>
      'This language needs a network connection or an installed speech pack.';

  @override
  String get voiceBusy => 'The microphone is busy. Try again when it is available.';

  @override
  String get savedSearchesTitle => 'Saved searches';

  @override
  String get savedSearchesEmpty => 'No saved searches yet';

  @override
  String get savedSearchesEmptyHint =>
      'Search for something, then tap Save search to get a daily alert about new items.';

  @override
  String get savedSearchesLoadFailed => 'Unable to load your saved searches. Try again';

  @override
  String get savedSearchAlerts => 'Alerts';

  @override
  String savedSearchAlertsFor(String name) {
    return 'Alerts for $name';
  }

  @override
  String get savedSearchAlertsFailed => 'Unable to change alerts. Try again';

  @override
  String savedSearchDeleteLabel(String name) {
    return 'Delete saved search $name';
  }

  @override
  String get savedSearchDeleted => 'Saved search deleted';

  @override
  String get savedSearchUndo => 'Undo';

  @override
  String get savedSearchDeleteFailed => 'Unable to delete the saved search. It was put back';

  @override
  String get savedSearchInvalid => 'Search criteria no longer valid';

  @override
  String savedSearchOpenLabel(String name) {
    return 'Open saved search $name';
  }

  @override
  String get savedSearchSave => 'Save search';

  @override
  String get savedSearchSaved => 'Search saved. You will get a daily alert about new items';

  @override
  String get savedSearchAlreadySaved => 'Already saved';

  @override
  String savedSearchLimit(int count) {
    return 'Maximum $count saved searches allowed';
  }

  @override
  String get savedSearchLimitUnknown => 'You have reached the maximum number of saved searches';

  @override
  String get savedSearchSaveFailed => 'Unable to save this search. Try again';

  @override
  String get savedSearchNotFound => 'This saved search no longer exists';

  @override
  String get savedSearchViewAll => 'View saved searches';

  @override
  String savedSearchSummaryPrice(String min, String max) {
    return '₹$min – ₹$max';
  }

  @override
  String savedSearchSummaryPriceFrom(String min) {
    return 'From ₹$min';
  }

  @override
  String savedSearchSummaryPriceUpTo(String max) {
    return 'Up to ₹$max';
  }

  @override
  String savedSearchSummaryFilters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count filters',
      one: '1 filter',
    );
    return '$_temp0';
  }

  @override
  String get notifSavedSearchTitle => 'New matches for your saved search';

  @override
  String notifSavedSearchBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new items match \"$name\"',
      one: '1 new item matches \"$name\"',
    );
    return '$_temp0';
  }

  @override
  String get notifSavedSearchAndMore => 'and more';

  @override
  String get notifSavedListingTitle => 'A saved item is no longer available';

  @override
  String notifSavedListingSold(String title) {
    return '\"$title\" has been sold.';
  }

  @override
  String notifSavedListingExpired(String title) {
    return '\"$title\" has expired.';
  }

  @override
  String notifSavedListingRemoved(String title) {
    return '\"$title\" has been removed.';
  }

  @override
  String notifSavedListingUnavailable(String title) {
    return '\"$title\" is no longer available.';
  }

  @override
  String get savedItemsTitle => 'Saved items';

  @override
  String get savedItemsEmpty => 'No saved items yet';

  @override
  String get savedItemsEmptyHint => 'Tap the heart on a listing to keep it here.';

  @override
  String get savedItemsLoadFailed => 'Unable to load your saved items. Try again';

  @override
  String get savedItemsLoadMoreFailed => 'Unable to load more items. Try again';

  @override
  String get savedItemNoLongerAvailable => 'No longer available';

  @override
  String get savedItemUnderReview => 'Under review';

  @override
  String get savedItemRemove => 'Remove from saved';

  @override
  String get savedItemRemoveFailed => 'Unable to remove this item. Try again';

  @override
  String get savedItemSave => 'Save listing';

  @override
  String get savedItemSaveFailed => 'Unable to update your saved items. Try again';

  @override
  String savedItemLimit(int count) {
    return 'Maximum $count saved items reached. Remove some to add more';
  }

  @override
  String get savedItemLimitUnknown =>
      'You have reached the maximum number of saved items. Remove some to add more';

  @override
  String get savedItemUnavailableNow => 'This listing is no longer available';

  @override
  String get profileBlockedUsers => 'Blocked users';

  @override
  String get blockedUsersTitle => 'Blocked users';

  @override
  String get blockedUsersEmpty => 'You haven\'t blocked anyone';

  @override
  String get blockedUsersEmptyHint =>
      'People you block can\'t contact you, and you can\'t contact them.';

  @override
  String get blockedUsersLoadFailed => 'Unable to load your blocked users. Try again';

  @override
  String get blockedUsersLoadMoreFailed => 'Unable to load more users. Try again';

  @override
  String get blockedUserUnblock => 'Unblock';

  @override
  String blockedUserUnblockLabel(String name) {
    return 'Unblock $name';
  }

  @override
  String get blockedUserUnblocked => 'User unblocked';

  @override
  String get blockedUserUnblockFailed => 'Unable to unblock this user. Try again';

  @override
  String get userSafetyMenu => 'More options';

  @override
  String get blockUserAction => 'Block user';

  @override
  String get reportUserAction => 'Report user';

  @override
  String get blockUserTitle => 'Block this user?';

  @override
  String get blockUserMessage =>
      'They won\'t be able to message, call or make offers to you, and you won\'t be able to contact them. Existing orders and accepted prices stay as they are. You can unblock them any time from Profile > Blocked users.';

  @override
  String get blockUserConfirm => 'Block';

  @override
  String get blockUserDone => 'User blocked';

  @override
  String get blockUserFailed => 'Unable to block this user. Try again';

  @override
  String get reportSheetTitle => 'Report this user';

  @override
  String get reportSheetSubtitle =>
      'Tell us what happened. Your report is private and the user won\'t be told.';

  @override
  String get reportReasonSpam => 'Spam';

  @override
  String get reportReasonHarassment => 'Harassment';

  @override
  String get reportReasonScamOrFraud => 'Scam or fraud';

  @override
  String get reportReasonInappropriateContent => 'Inappropriate content';

  @override
  String get reportReasonOffensiveBehaviour => 'Offensive behaviour';

  @override
  String get reportReasonSharingContactDetails => 'Sharing contact details';

  @override
  String get reportReasonOther => 'Other';

  @override
  String get reportDetailsLabel => 'Add details (optional)';

  @override
  String get reportDetailsHint => 'What did they do?';

  @override
  String get reportSubmit => 'Submit report';

  @override
  String get reportDone => 'Thanks. We\'ve received your report';

  @override
  String get reportFailed => 'Unable to send your report. Try again';

  @override
  String get reportRateLimited => 'You\'ve reached today\'s report limit. Try again tomorrow';

  @override
  String get reportTargetMissing => 'We couldn\'t find what you tried to report';

  @override
  String get chatsTitle => 'Messages';

  @override
  String get chatsSearchHint => 'Search conversations...';

  @override
  String get chatsSearchLabel => 'Search conversations';

  @override
  String get chatsFilterAll => 'All';

  @override
  String get chatsFilterBuying => 'Buying';

  @override
  String get chatsFilterSelling => 'Selling';

  @override
  String get chatsEmpty => 'No conversations yet';

  @override
  String get chatsEmptyHint => 'Start from a listing.';

  @override
  String get chatsNoResults => 'No conversations match your search';

  @override
  String get chatsLoadFailed => 'Unable to load your conversations. Try again';

  @override
  String get chatsLoadMoreFailed => 'Unable to load more conversations. Try again';

  @override
  String get chatTagBuying => 'Buying';

  @override
  String get chatTagSelling => 'Selling';

  @override
  String get chatAgoNow => 'Just now';

  @override
  String chatAgoMinutes(int count) {
    return '${count}m ago';
  }

  @override
  String chatAgoHours(int count) {
    return '${count}h ago';
  }

  @override
  String chatAgoDays(int count) {
    return '${count}d ago';
  }

  @override
  String chatRowLabel(String name, String listing, String preview, String time) {
    return '$name, about $listing. $preview. $time';
  }

  @override
  String chatUnreadLabel(int count) {
    return '$count unread';
  }

  @override
  String get chatPreviewPhoto => 'Photo';

  @override
  String chatPreviewYou(String text) {
    return 'You: $text';
  }

  @override
  String get chatPreviewNone => 'No messages yet';

  @override
  String get chatThreadLoadFailed => 'Unable to load this conversation. Try again';

  @override
  String get chatThreadEmpty => 'Say hello to start the conversation';

  @override
  String get callTitleVoice => 'Voice call';

  @override
  String get callTitleVideo => 'Video call';

  @override
  String get callKindVoice => 'voice call';

  @override
  String get callKindVideo => 'video call';

  @override
  String get callCalling => 'Calling…';

  @override
  String get callIncomingVoice => 'Incoming voice call';

  @override
  String get callIncomingVideo => 'Incoming video call';

  @override
  String callAboutListing(String title) {
    return 'About $title';
  }

  @override
  String get callNotRecorded => 'This call is not recorded';

  @override
  String get callAccept => 'Accept';

  @override
  String get callDecline => 'Decline';

  @override
  String get callCancel => 'Cancel';

  @override
  String get callEnd => 'End call';

  @override
  String get callMute => 'Mute';

  @override
  String get callUnmute => 'Unmute';

  @override
  String get callSpeaker => 'Speaker';

  @override
  String get callEarpiece => 'Earpiece';

  @override
  String get callCameraOn => 'Turn camera on';

  @override
  String get callCameraOff => 'Turn camera off';

  @override
  String get callFlipCamera => 'Flip camera';

  @override
  String get callReport => 'Report';

  @override
  String get callConnecting => 'Connecting…';

  @override
  String get callReconnecting => 'Reconnecting…';

  @override
  String callWaitingFor(String name) {
    return 'Waiting for $name to join…';
  }

  @override
  String get callConnectionLost => 'The connection was lost. End the call and try again.';

  @override
  String get callQualityExcellent => 'Excellent connection';

  @override
  String get callQualityGood => 'Good connection';

  @override
  String get callQualityPoor => 'Weak connection';

  @override
  String get callQualityLost => 'No connection';

  @override
  String get callLowBandwidth => 'Your connection is weak.';

  @override
  String get callTurnOffVideo => 'Turn off video';

  @override
  String callTimeLeft(String time) {
    return 'This call ends in $time';
  }

  @override
  String callDuration(String time) {
    return 'Duration $time';
  }

  @override
  String get callYourCamera => 'Your camera';

  @override
  String get callEndedCompleted => 'Call ended';

  @override
  String callEndedNoAnswerOut(String name) {
    return '$name did not answer';
  }

  @override
  String callEndedMissed(String name) {
    return 'Missed call from $name';
  }

  @override
  String callEndedDeclined(String name) {
    return '$name declined the call';
  }

  @override
  String get callEndedCancelled => 'Call cancelled';

  @override
  String get callEndedDropped => 'The call ended because the connection was lost';

  @override
  String get callEndedMaxDuration => 'The call reached its time limit';

  @override
  String get callEndedBlocked => 'This call could not continue';

  @override
  String get callEndedFailed => 'The call could not be connected';

  @override
  String get callClose => 'Close';

  @override
  String get callErrorMicrophone => 'Microphone access is required for calls';

  @override
  String get callErrorCamera => 'Camera and microphone access are required for video calls';

  @override
  String get callOpenSettings => 'Open settings';

  @override
  String get callErrorLoad => 'We could not open this call. Please try again.';

  @override
  String get callErrorJoin => 'We could not connect the call. Please try again.';

  @override
  String get callErrorUnavailable => 'Calls are not available right now. Please try again later.';

  @override
  String get callErrorInProgress => 'You are already on a call';

  @override
  String get callErrorBusy => 'The seller is on another call. Please try again in a moment.';

  @override
  String callSummaryCompleted(String kind, String time) {
    return '$kind · $time';
  }

  @override
  String callSummaryMissed(String kind) {
    return 'Missed $kind';
  }

  @override
  String callSummaryNoAnswer(String kind) {
    return '$kind · No answer';
  }

  @override
  String callSummaryDeclined(String kind) {
    return '$kind · Declined';
  }

  @override
  String callSummaryFailed(String kind) {
    return '$kind · Not connected';
  }

  @override
  String callSummaryInProgress(String kind) {
    return '$kind · In progress';
  }

  @override
  String get chatCallAction => 'Call, coming soon';

  @override
  String get chatVideoAction => 'Video call, coming soon';

  @override
  String get chatBackLabel => 'Back to messages';

  @override
  String chatListingOpen(String title) {
    return 'Open listing $title';
  }

  @override
  String get chatListingUnavailable => 'No longer available';

  @override
  String get chatSafetyBanner =>
      'Keep chats and payments on JustQlic. Never share OTPs or bank details.';

  @override
  String get chatSafetyBannerDismiss => 'Dismiss safety tip';

  @override
  String get chatSafetyTip => 'For your safety, keep chats and payments on JustQlic.';

  @override
  String get chatMenuReportConversation => 'Report conversation';

  @override
  String get chatComposerHint => 'Type a message...';

  @override
  String get chatComposerLabel => 'Message';

  @override
  String get chatSend => 'Send message';

  @override
  String get chatAttach => 'Attach a photo';

  @override
  String get chatAttachCamera => 'Take a photo';

  @override
  String get chatAttachGallery => 'Choose from gallery';

  @override
  String chatCounter(int count, int max) {
    return '$count/$max';
  }

  @override
  String get chatStatusSending => 'Sending';

  @override
  String get chatStatusSent => 'Sent';

  @override
  String get chatStatusDelivered => 'Delivered';

  @override
  String get chatStatusRead => 'Read';

  @override
  String get chatStatusFailed => 'Not sent. Tap to retry';

  @override
  String get chatRetry => 'Retry';

  @override
  String get chatDiscard => 'Delete';

  @override
  String chatBubbleMine(String text, String time, String status) {
    return 'You: $text. $time. $status';
  }

  @override
  String chatBubbleTheirs(String name, String text, String time) {
    return '$name: $text. $time';
  }

  @override
  String chatPhotoMine(String time, String status) {
    return 'Photo from you. $time. $status';
  }

  @override
  String chatPhotoTheirs(String name, String time) {
    return 'Photo from $name. $time';
  }

  @override
  String get chatPhotoUnavailable => 'Photo unavailable';

  @override
  String get chatNewMessages => 'New messages';

  @override
  String get chatLoadOlder => 'Load earlier messages';

  @override
  String get chatLoadOlderFailed => 'Unable to load earlier messages. Try again';

  @override
  String get chatReadOnlyBlocked => 'You can\'t send messages in this conversation.';

  @override
  String get chatReadOnlyUnavailable =>
      'This person is currently unavailable, so you can\'t send messages.';

  @override
  String get chatReadOnlyListingRemoved =>
      'This listing was removed, so the conversation is closed.';

  @override
  String get chatPhotoDenied =>
      'Allow access to your camera or photos in Settings to share a picture';

  @override
  String chatErrorTooLong(int max) {
    return 'Message exceeds $max characters';
  }

  @override
  String get chatErrorEmpty => 'Write a message before sending';

  @override
  String get chatErrorRateLimited => 'You\'re sending messages too fast. Slow down a little';

  @override
  String get chatErrorBlocked => 'You can\'t contact this seller';

  @override
  String get chatErrorSellerUnavailable => 'Seller is currently unavailable';

  @override
  String chatErrorImageTooLarge(int max) {
    return 'Image exceeds $max MB';
  }

  @override
  String get chatErrorImageInvalid => 'This image can\'t be sent';

  @override
  String get chatErrorOverrideLimit => 'You\'ve used all your overrides for today';

  @override
  String get chatErrorAgreementOutdated =>
      'The agreement text has changed. Update the app and try again';

  @override
  String get chatErrorThreadClosed => 'This conversation is closed';

  @override
  String get chatErrorGeneric => 'Unable to send. Try again';

  @override
  String get chatFlaggedTitle => 'Message blocked';

  @override
  String get chatFlaggedAlert =>
      'We detected restricted terms in your message and blocked it. If you believe we\'ve made a wrong call, please click \'Deliver message\' else remove restricted terms and resubmit.';

  @override
  String get chatFlaggedEdit => 'Edit message';

  @override
  String get chatFlaggedDeliver => 'Deliver message';

  @override
  String get chatFlaggedTerm => 'restricted term';

  @override
  String get chatAgreementTitle => 'Before we deliver it';

  @override
  String get chatAgreementBody =>
      'I am confident that I\'m not violating JustQlic policies. If any violation found, I understand my account may be blocked permanently.';

  @override
  String get chatAgreementAgree => 'I agree and deliver';

  @override
  String get contactLoginRequired => 'Please login to contact seller';

  @override
  String get contactRateLimited => 'Too many contact attempts. Try again later';

  @override
  String get contactSellerUnavailable => 'Seller is currently unavailable';

  @override
  String get contactBlocked => 'You cannot contact this seller';

  @override
  String get contactOwnListing => 'This is your own listing';

  @override
  String get contactAccountNotActive => 'Complete your registration to contact sellers';

  @override
  String get contactOpenChat => 'Chat';

  @override
  String get chatCardUpdate => 'Conversation update';

  @override
  String chatListingCardLabel(String title) {
    return 'Listing: $title';
  }

  @override
  String get contactOpening => 'Opening chat';

  @override
  String get listingViewUnavailable => 'Unavailable';

  @override
  String get listingViewNotNegotiable => 'Not negotiable';

  @override
  String get listingViewIdentityRequired => 'Identity verification needed';

  @override
  String get realtimeReconnecting => 'Reconnecting…';

  @override
  String chatTyping(String name) {
    return '$name is typing…';
  }

  @override
  String get negotiationTitle => 'Offer';

  @override
  String get offerSheetTitle => 'Make an offer';

  @override
  String offerAskingPrice(String price) {
    return 'Asking price: $price';
  }

  @override
  String get offerAmountLabel => 'Your offer';

  @override
  String offerRangeHint(String max) {
    return 'You can offer up to $max';
  }

  @override
  String get offerAmountRequired => 'Enter your offer';

  @override
  String get offerAmountInvalid => 'Enter a valid amount, for example 850 or 850.50';

  @override
  String offerAmountOutOfRange(String max) {
    return 'Offer must be between ₹1 and $max';
  }

  @override
  String get offerSubmit => 'Send offer';

  @override
  String get offerChatWithSeller => 'Chat with seller';

  @override
  String get offerLowTitle => 'Much lower than the asking price';

  @override
  String get offerLowBody =>
      'Your offer is significantly lower than the asking price. Send it anyway?';

  @override
  String get offerLowConfirm => 'Send anyway';

  @override
  String get offerKeepEditing => 'Change offer';

  @override
  String get counterSheetTitle => 'Counter offer';

  @override
  String counterRangeHint(String min, String max) {
    return 'Enter between $min and $max';
  }

  @override
  String counterAmountOutOfRange(String min, String max) {
    return 'Counter offer must be between $min and $max';
  }

  @override
  String get counterSubmit => 'Send counter offer';

  @override
  String get negotiationAccept => 'Accept';

  @override
  String negotiationAcceptAmount(String amount) {
    return 'Accept $amount';
  }

  @override
  String get negotiationDecline => 'Decline';

  @override
  String get negotiationCounter => 'Counter';

  @override
  String get negotiationCancelOffer => 'Cancel offer';

  @override
  String get negotiationDeclineTitle => 'Decline this offer?';

  @override
  String get negotiationDeclineBody => 'The negotiation will end.';

  @override
  String get negotiationCancelTitle => 'Cancel your offer?';

  @override
  String get negotiationCancelBody =>
      'You can make a new offer later. An agreed price will be released.';

  @override
  String get negotiationKeep => 'Keep';

  @override
  String negotiationAsking(String price) {
    return 'Asking price: $price';
  }

  @override
  String negotiationRound(int round, int max) {
    return 'Round $round of $max';
  }

  @override
  String get negotiationStatusWaitingSeller => 'Waiting for the seller';

  @override
  String get negotiationStatusWaitingBuyer => 'Waiting for the buyer';

  @override
  String negotiationStatusSellerCountered(String amount) {
    return 'Seller countered $amount';
  }

  @override
  String negotiationStatusBuyerOffered(String amount) {
    return 'Buyer offered $amount';
  }

  @override
  String negotiationStatusAccepted(String amount) {
    return 'Accepted at $amount';
  }

  @override
  String get negotiationStatusDeclined => 'Declined';

  @override
  String get negotiationStatusExpired => 'Expired';

  @override
  String get negotiationStatusCancelled => 'Cancelled';

  @override
  String get negotiationStatusConverted => 'Order placed';

  @override
  String get negotiationStatusUnavailable => 'This item is no longer available';

  @override
  String negotiationExpiresIn(String duration) {
    return 'Expires in $duration';
  }

  @override
  String get negotiationExpiredChip => 'Expired';

  @override
  String negotiationLockBanner(String amount, String duration) {
    return 'Price locked at $amount. Ends in $duration';
  }

  @override
  String negotiationPropertyAgreed(String amount) {
    return 'Price agreed: $amount. The owner will close the deal.';
  }

  @override
  String negotiationDurationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String negotiationDurationMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String get negotiationDurationLessThanMinute => 'under a minute';

  @override
  String get negotiationOffersHeading => 'Offers';

  @override
  String negotiationOfferBy(String party, int round) {
    return '$party · round $round';
  }

  @override
  String get negotiationPartyYou => 'You';

  @override
  String get negotiationPartyBuyer => 'Buyer';

  @override
  String get negotiationPartySeller => 'Seller';

  @override
  String negotiationErrorInvalidOffer(String min, String max) {
    return 'Offer must be between ₹$min and ₹$max';
  }

  @override
  String negotiationErrorInvalidCounter(String min, String max) {
    return 'Counter offer must be between ₹$min and ₹$max';
  }

  @override
  String get negotiationErrorMax => 'Maximum negotiation attempts reached';

  @override
  String get negotiationErrorMaxSeller => 'Maximum negotiation rounds reached';

  @override
  String get negotiationErrorExpired => 'This negotiation has expired';

  @override
  String get negotiationErrorNotNegotiable => 'This listing does not take offers';

  @override
  String get negotiationErrorExists => 'You already have an open negotiation on this listing';

  @override
  String get negotiationErrorCooldown => 'You can make a new offer on this item later';

  @override
  String get negotiationErrorTooMany =>
      'You have too many open negotiations. Finish or cancel one first';

  @override
  String get negotiationErrorNotCurrent => 'This offer has changed. The latest is shown';

  @override
  String get negotiationErrorReserved => 'This item is reserved for another buyer right now';

  @override
  String get negotiationErrorUnavailable => 'This item is no longer available';

  @override
  String get negotiationErrorAlreadyAccepted => 'A price for this item has already been accepted';

  @override
  String get negotiationErrorAadhaar => 'Complete Aadhaar verification to make an offer';

  @override
  String get negotiationErrorRateLimited => 'Too many offers. Try again in a minute';

  @override
  String get listingViewReserved => 'Reserved right now';

  @override
  String get listingViewViewOffer => 'View offer';

  @override
  String offerCardOffered(String who, String amount) {
    return '$who offered $amount';
  }

  @override
  String offerCardCountered(String who, String amount) {
    return '$who countered with $amount';
  }

  @override
  String offerCardAccepted(String who, String amount) {
    return '$who accepted $amount';
  }

  @override
  String offerCardDeclined(String who, String amount) {
    return '$who declined $amount';
  }

  @override
  String get offerCardWithdrawn => 'The buyer withdrew the offer';

  @override
  String get offerCardEnded => 'Negotiation ended: the item is no longer available';

  @override
  String get offerCardView => 'View offer';

  @override
  String offerCardAddedToCart(String who, String amount) {
    return '$who added this to the cart at $amount';
  }

  @override
  String offerCardHeldUntil(String time) {
    return 'Price held until $time';
  }

  @override
  String get offerCardAddToCart => 'Add to cart';

  @override
  String get savedItemViewDetails => 'View details';

  @override
  String get offerCardWhoYou => 'You';

  @override
  String get offerCardWhoBuyer => 'The buyer';

  @override
  String get offerCardWhoSeller => 'The seller';

  @override
  String notifOfferReceivedTitle(String title) {
    return 'New offer on $title';
  }

  @override
  String notifOfferReceivedBody(String amount) {
    return 'A buyer offered $amount';
  }

  @override
  String notifOfferCounteredTitle(String title) {
    return 'Counter offer on $title';
  }

  @override
  String notifOfferCounteredBody(String amount) {
    return 'The other side countered with $amount';
  }

  @override
  String notifOfferAcceptedTitle(String title) {
    return 'Offer accepted for $title';
  }

  @override
  String notifOfferAcceptedBody(String amount) {
    return 'The price $amount is agreed';
  }

  @override
  String notifOfferRejectedTitle(String title) {
    return 'Offer declined for $title';
  }

  @override
  String notifOfferRejectedBody(String amount) {
    return 'The offer of $amount was declined';
  }

  @override
  String notifOfferWithdrawnTitle(String title) {
    return 'Offer withdrawn for $title';
  }

  @override
  String get notifOfferWithdrawnBody => 'The buyer withdrew the offer';

  @override
  String notifNegotiationCancelledTitle(String title) {
    return 'Negotiation ended for $title';
  }

  @override
  String get notifNegotiationCancelledBody => 'This item is no longer available';

  @override
  String notifOfferSupersededTitle(String title) {
    return 'Offer closed for $title';
  }

  @override
  String get notifOfferSupersededBody =>
      'The seller accepted another offer for this item. You can make a new offer if it becomes available again';

  @override
  String get offerCardSuperseded =>
      'The seller accepted another offer. You can make a new offer if it becomes available again';

  @override
  String get profileOffers => 'Offers';

  @override
  String get offersTitle => 'Offers';

  @override
  String get offersTabReceived => 'Received';

  @override
  String get offersTabSent => 'Sent';

  @override
  String get offersFilterPending => 'Pending';

  @override
  String get offersFilterAccepted => 'Accepted';

  @override
  String get offersFilterClosed => 'Closed';

  @override
  String get offersEmptyTitle => 'No offers here';

  @override
  String get offersEmptyReceivedHint => 'When buyers make offers on your items, they show up here.';

  @override
  String get offersEmptySentHint => 'Offers you make on items show up here.';

  @override
  String get offersLoadFailed => 'Could not load offers. Pull down to try again.';

  @override
  String get offersLoadMore => 'Load more';

  @override
  String get offersLoadMoreFailed => 'Could not load more offers';

  @override
  String offersExpiringSoon(int count) {
    return '$count expiring soon';
  }

  @override
  String offersOfferedOf(String offered, String asking) {
    return 'Offered $offered of $asking';
  }

  @override
  String get offersNoRatings => 'No ratings yet';

  @override
  String offersRating(String rating, int count) {
    return '$rating ★ ($count)';
  }

  @override
  String get offersNeedsYourAnswer => 'Needs your answer';

  @override
  String get offersWaitingBuyer => 'Waiting for the buyer';

  @override
  String get offersWaitingSeller => 'Waiting for the seller';

  @override
  String offersLockEndsIn(String duration) {
    return 'Price locked, $duration left';
  }

  @override
  String offersCardLabel(String name, String item, String offered, String asking, String ago) {
    return '$name, $item. Offered $offered of $asking. $ago';
  }

  @override
  String get negotiationAcceptTitle => 'Accept this offer?';

  @override
  String get negotiationAcceptConfirm => 'Accept';

  @override
  String get negotiationAcceptBodyGoods =>
      'The price is locked for the buyer and the other offers on this item will be declined.';

  @override
  String get negotiationAcceptBodyProperty =>
      'You agree on this price with the buyer. Other offers on this property stay open.';

  @override
  String get negotiationSellerAcceptedNote => 'The buyer has been told and can now go to checkout.';

  @override
  String get negotiationRoundCap => 'This is the last round. You can only accept or decline.';

  @override
  String get negotiationErrorOfferExpired => 'This offer has expired';

  @override
  String get counterSliderLabel => 'Counter amount';

  @override
  String get itemBuyNowLabel => 'Allow Buy Now';

  @override
  String get itemBuyNowHelp =>
      'Buyers can reserve this item at your asking price without making an offer.';

  @override
  String get itemPayAtPickupLabel => 'Allow Pay at Pickup';

  @override
  String get itemPayAtPickupHelp =>
      'Buyers who collect this item from you can pay you directly at pickup. This is not protected by escrow.';

  @override
  String get itemPurchaseOptionRequired => 'Turn on Buy Now or allow offers so buyers can purchase';

  @override
  String get listingViewBuyNowOff => 'Seller requires price negotiation for this item';

  @override
  String get buyNowErrorSold => 'This item is no longer available';

  @override
  String get buyNowErrorPriceChanged => 'Price has changed. Please review';

  @override
  String get buyNowErrorDisabled => 'Seller requires price negotiation for this item';

  @override
  String get buyNowErrorNotApplicable => 'Buy Now is not available for property';

  @override
  String get buyNowErrorCheckoutUnavailable =>
      'Buy Now is not available yet. Please try again later';

  @override
  String get buyNowErrorRateLimited => 'Too many Buy Now attempts. Try again later';

  @override
  String reservationTimeLeft(String time) {
    return '$time left';
  }

  @override
  String get reservationEnded => 'Reservation ended';

  @override
  String reservationSpoken(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes minutes left to complete your purchase',
      one: '1 minute left to complete your purchase',
      zero: 'Less than a minute left to complete your purchase',
    );
    return '$_temp0';
  }

  @override
  String reservationSpokenSeconds(int seconds) {
    return '$seconds seconds left to complete your purchase';
  }

  @override
  String notifBuyNowPriceChangedTitle(String title) {
    return 'Price changed for $title';
  }

  @override
  String get notifBuyNowPriceChangedBody => 'Please review the new price';

  @override
  String get previewBuyNowOn => 'Buy Now on';

  @override
  String get cartTitle => 'Cart';

  @override
  String cartItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
    );
    return '$_temp0';
  }

  @override
  String get cartEmptyTitle => 'Your cart is empty';

  @override
  String get cartEmptyBody =>
      'Add an item once the seller accepts your offer, or reserve it with Buy Now.';

  @override
  String get cartSellerFallback => 'Seller';

  @override
  String get cartStatusAccepted => 'Accepted';

  @override
  String get cartStatusPending => 'Pending';

  @override
  String get cartStatusExpired => 'Expired';

  @override
  String get cartStatusUnavailable => 'Unavailable';

  @override
  String cartAgreedPrice(String price) {
    return 'Agreed price $price';
  }

  @override
  String cartNowAsking(String price) {
    return 'Now asking $price';
  }

  @override
  String cartPriceValidFor(String duration) {
    return 'Price held for $duration';
  }

  @override
  String cartRemovesIn(String duration) {
    return 'Leaves your cart in $duration';
  }

  @override
  String get cartDeliveryChoose => 'Choose at checkout';

  @override
  String get cartRemove => 'Remove';

  @override
  String get cartRemoved => 'Removed from your cart';

  @override
  String get cartUndo => 'Undo';

  @override
  String get cartTotal => 'Total';

  @override
  String get cartProceed => 'Proceed to checkout';

  @override
  String get cartCheckoutSoon => 'Checkout is coming soon';

  @override
  String get cartLoadFailed => 'We couldn\'t load your cart';

  @override
  String get cartRefreshFailed => 'Couldn\'t refresh your cart. Showing what it held a moment ago';

  @override
  String get cartAdded => 'Added to your cart';

  @override
  String get cartViewCart => 'View cart';

  @override
  String get cartAddedAfterReserve => 'Reserved for you and added to your cart';

  @override
  String get cartProblemUnavailable => 'No longer available';

  @override
  String get cartProblemPriceChanged => 'Price changed. Please review';

  @override
  String get cartProblemExpired => 'Cart item expired. Please add again';

  @override
  String get cartProblemAcceptanceExpired => 'Price acceptance expired. Make a new offer';

  @override
  String cartLineLabel(String title, String price, String status, String seller) {
    return '$title, $price, $status, from $seller';
  }

  @override
  String cartErrorMax(String limit) {
    return 'Cart limit reached ($limit items)';
  }

  @override
  String get cartErrorMaxGeneric => 'Cart limit reached. Remove an item to add another';

  @override
  String get cartErrorNotAccepted =>
      'Your price hasn\'t been accepted yet. Make an offer or use Buy Now first';

  @override
  String get cartErrorOwnListing => 'You can\'t add your own item to the cart';

  @override
  String get cartErrorNotApplicable => 'This item can\'t be bought through the cart';

  @override
  String get cartErrorNotInCart => 'This item is not in your cart';

  @override
  String get cartErrorUnavailableYet => 'The cart is not available yet. Please try again later';

  @override
  String get pushPromptTitle => 'Hear about messages and offers';

  @override
  String get pushPromptBody =>
      'Turn on notifications to know when someone messages you or answers your offer, even when JustQlic is closed. We never show message text or amounts on your lock screen.';

  @override
  String get pushPromptAllow => 'Turn on notifications';

  @override
  String get pushPromptLater => 'Not now';

  @override
  String get pushOffTitle => 'Notifications are off on this phone';

  @override
  String get pushOffBody => 'Turn them on in Settings to hear about messages and offers.';

  @override
  String get pushOffAction => 'Open Settings';

  @override
  String get cartDeliveryScreenTitle => 'Delivery or pickup';

  @override
  String get cartDeliveryQuestion => 'How do you want to receive this?';

  @override
  String get cartDeliveryChooseButton => 'Choose delivery';

  @override
  String get cartDeliveryChangeButton => 'Change';

  @override
  String cartDeliverySummaryDelivery(String cost, String date) {
    return 'Delivery, $cost, by $date';
  }

  @override
  String get cartDeliverySummaryPickupNow => 'Self-pickup, pay now';

  @override
  String get cartDeliverySummaryPickupLater => 'Self-pickup, pay at pickup';

  @override
  String get cartDeliveryOptionDelivery => 'Delivery';

  @override
  String get cartDeliveryOptionPickup => 'Self-pickup';

  @override
  String get cartDeliveryAddressHeading => 'Delivery address';

  @override
  String get cartDeliveryDefaultTag => 'Default';

  @override
  String get cartDeliveryAddAddress => 'Add a new address';

  @override
  String get cartDeliveryNoAddress => 'Add an address to see the shipping cost and date';

  @override
  String cartDeliveryCost(String cost) {
    return 'Shipping $cost';
  }

  @override
  String cartDeliveryEta(String date) {
    return 'Arrives by $date';
  }

  @override
  String get cartDeliveryExceedsPrice => 'Shipping costs more than this item';

  @override
  String get cartDeliveryPricing => 'Working out the shipping cost…';

  @override
  String get cartDeliveryPriceFailed => 'We couldn\'t work out the shipping cost. Please try again';

  @override
  String get cartDeliveryUnavailableReason => 'Seller doesn\'t offer delivery to your location';

  @override
  String get cartPickupUnavailableReason => 'Self-pickup not available for this item';

  @override
  String get cartPickupHeading => 'Pickup location';

  @override
  String cartPickupSeller(String name) {
    return 'Seller: $name';
  }

  @override
  String get cartPickupAfterOrder =>
      'The full address and the seller\'s contact are shown after you place the order.';

  @override
  String get cartPayHeading => 'How will you pay?';

  @override
  String get cartPayNow => 'Pay Now';

  @override
  String get cartPayNowHint => 'Held safely in escrow until you confirm the item';

  @override
  String get cartPayAtPickup => 'Pay at Pickup';

  @override
  String get cartPayAtPickupHint => 'Pay the seller directly when you collect';

  @override
  String get cartPayAtPickupBanner => 'Pay at Pickup is not protected by escrow';

  @override
  String get cartTermsDelivery =>
      'I agree that this item will be delivered to the address I chose by JustQlic\'s delivery partner, and that my name, phone number and delivery address are shared with the courier for this. The shipping cost and date shown are estimates and may change if the address is wrong or incomplete. My payment stays in escrow until I confirm that I received the item.';

  @override
  String get cartTermsPickupNow =>
      'I agree to collect this item myself from the seller\'s pickup location. My payment stays in escrow and is released to the seller only after I confirm that I received the item.';

  @override
  String get cartTermsPickupLater =>
      'I agree to collect this item myself and to pay the seller directly at pickup. I understand that a payment made directly to the seller is not protected by escrow, and JustQlic cannot refund or recover it.';

  @override
  String get cartTermsAgree => 'I agree to the terms above';

  @override
  String get cartDeliverySave => 'Save';

  @override
  String get cartDeliverySaved => 'Delivery choice saved';

  @override
  String get cartDeliveryLoadFailed => 'We couldn\'t load the delivery options';

  @override
  String get cartErrorNoDelivery => 'Seller doesn\'t offer delivery to your location';

  @override
  String get cartErrorNoPickup => 'Self-pickup not available for this item';

  @override
  String get cartErrorPayAtPickupDisabled => 'Seller requires advance payment';

  @override
  String get cartErrorInvalidAddress => 'Please enter complete delivery address';

  @override
  String cartErrorShippingChanged(String cost) {
    return 'Shipping cost has changed to $cost. Please review';
  }

  @override
  String get cartErrorShippingChangedGeneric => 'Shipping cost has changed. Please review';

  @override
  String get cartDeliveryCouriersHeading => 'Choose a courier';

  @override
  String get cartDeliverySortPrice => 'Cheapest first';

  @override
  String get cartDeliverySortSpeed => 'Fastest first';

  @override
  String get cartCourierCheapest => 'Cheapest';

  @override
  String get cartCourierFastest => 'Fastest';

  @override
  String cartCourierOption(String name, String cost, String date) {
    return '$name, $cost, arrives by $date';
  }

  @override
  String cartCourierOptionNoDate(String name, String cost) {
    return '$name, $cost';
  }

  @override
  String cartDeliverySummaryCourier(String courier, String cost, String date) {
    return 'Delivery by $courier, $cost, by $date';
  }

  @override
  String get cartDeliveryNotAvailableItem => 'Delivery is not available for this item';

  @override
  String get cartDeliveryNotAvailablePin =>
      'Delivery is not available to this PIN code. Try another address';

  @override
  String get cartErrorCourierGone => 'This courier is no longer available. Please choose another';

  @override
  String get itemPackageHeading => 'Packed size and weight';

  @override
  String get itemPackageHelp => 'Used to book a courier. Measure the item as it will be packed.';

  @override
  String get itemPackageWeightLabel => 'Weight (kg)';

  @override
  String get itemPackageLengthLabel => 'Length (cm)';

  @override
  String get itemPackageBreadthLabel => 'Breadth (cm)';

  @override
  String get itemPackageHeightLabel => 'Height (cm)';

  @override
  String get itemPackageWeightInvalid => 'Enter a weight from 0.05 to 30 kg';

  @override
  String get itemPackageSizeInvalid => 'Enter each side from 1 to 150 cm';

  @override
  String get itemPackageRequired => 'Enter the packed weight and size of your item';

  @override
  String get cartAddressTitle => 'New address';

  @override
  String get cartAddressLine => 'Street and area';

  @override
  String get cartAddressCity => 'City';

  @override
  String get cartAddressPincode => 'Pincode';

  @override
  String get cartAddressName => 'Name this address';

  @override
  String get cartAddressNameHome => 'Home';

  @override
  String get cartAddressNameOffice => 'Office';

  @override
  String get cartAddressNameOther => 'Other';

  @override
  String get cartAddressNameCustom => 'Name (for example Mum\'s flat)';

  @override
  String get cartAddressMakeDefault => 'Make this my default address';

  @override
  String get cartAddressSave => 'Save address';

  @override
  String get cartAddressSaved => 'Address saved';

  @override
  String get cartAddressSaveFailed => 'We couldn\'t save the address. Please try again';

  @override
  String get cartAddressFirstIsDefault => 'Your first address is saved as your default';

  @override
  String get addressEditTitle => 'Edit address';

  @override
  String get myAddressesEmpty => 'You have no saved addresses';

  @override
  String get myAddressesEmptyHint => 'Add one to use it for delivery and pickup';

  @override
  String get myAddressesAdd => 'Add address';

  @override
  String get myAddressesLoadFailed => 'We couldn\'t load your addresses';

  @override
  String get addressUnnamed => 'Address';

  @override
  String get addressChipDefault => 'Default';

  @override
  String get addressChipVerified => 'Verified';

  @override
  String addressMenuLabel(String name) {
    return 'Options for $name';
  }

  @override
  String get addressMenuEdit => 'Edit';

  @override
  String get addressMenuSetDefault => 'Set as default';

  @override
  String get addressMenuDelete => 'Delete';

  @override
  String get addressDeleteTitle => 'Delete this address?';

  @override
  String addressDeleteMessage(String name) {
    return '$name will be removed from your saved addresses.';
  }

  @override
  String get addressDeleteConfirm => 'Delete';

  @override
  String get addressUpdated => 'Address updated';

  @override
  String get addressDefaultChanged => 'Default address changed';

  @override
  String get addressDeleted => 'Address deleted';

  @override
  String get addressErrorInUse =>
      'This address is used by an item in your cart or a listing. Remove it there first';

  @override
  String get addressErrorLimit => 'You can save up to 10 addresses. Delete one to add another';

  @override
  String get addressActionFailed => 'Something went wrong. Please try again';

  @override
  String get sellerOrdersTitle => 'Incoming Orders';

  @override
  String sellerOrdersSubtitle(int total, int newCount) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total orders',
      one: '1 order',
    );
    return '$_temp0 · $newCount new';
  }

  @override
  String sellerOrdersNewBadge(String count) {
    return '$count New';
  }

  @override
  String get sellerOrdersTileNew => 'New';

  @override
  String get sellerOrdersTilePacking => 'Packing';

  @override
  String get sellerOrdersTileScheduled => 'Scheduled';

  @override
  String get sellerOrdersTileShipped => 'Shipped';

  @override
  String get sellerOrdersChipNew => 'New Order';

  @override
  String get sellerOrdersChipPacking => 'Packing Required';

  @override
  String get sellerOrdersChipArranging => 'Arranging pickup';

  @override
  String get sellerOrdersChipScheduled => 'Pickup Scheduled';

  @override
  String get sellerOrdersChipShipped => 'Shipped';

  @override
  String get sellerOrdersChipReturning => 'Returning to you';

  @override
  String get sellerOrdersChipHandedOver => 'Handed over';

  @override
  String get sellerOrdersTagUrgent => 'URGENT';

  @override
  String get sellerOrdersTagSelfPickup => 'Self Pickup by Buyer';

  @override
  String get sellerOrdersTagPickupFailed => 'Pickup failed';

  @override
  String sellerOrdersBuyer(String name) {
    return 'Buyer: $name';
  }

  @override
  String get sellerOrdersBuyerUnnamed => 'Buyer';

  @override
  String get sellerOrdersStartPacking => 'Start Packing';

  @override
  String get sellerOrdersReject => 'Reject';

  @override
  String get sellerOrdersContinuePacking => 'Continue Packing';

  @override
  String get sellerOrdersSchedulePickup => 'Schedule Pickup';

  @override
  String get sellerOrdersViewSchedule => 'View Schedule';

  @override
  String get sellerOrdersReschedulePickup => 'Reschedule Pickup';

  @override
  String get sellerOrdersViewPickupDetails => 'View Pickup Details';

  @override
  String get sellerOrdersMarkHandedOver => 'Mark as handed over';

  @override
  String get sellerOrdersShippedStatus => 'Order Shipped';

  @override
  String get sellerOrdersDetails => 'Order details';

  @override
  String get sellerOrdersItemPhoto => 'Item photo';

  @override
  String get sellerOrdersHandOverQuestion => 'Has the buyer collected the item?';

  @override
  String get sellerOrdersHandOverConfirm => 'Yes, handed over';

  @override
  String get sellerOrdersPickupDetailsTitle => 'Pickup details';

  @override
  String get sellerOrdersPickupDetailsHint => 'The buyer collects the item from this address';

  @override
  String get sellerOrdersEmpty =>
      'No incoming orders yet. Orders for your listings will appear here';

  @override
  String sellerOrdersShowingAll(int count) {
    return 'Showing all $count incoming orders';
  }

  @override
  String get sellerOrdersLoadFailed =>
      'Unable to load your incoming orders. Pull down or tap Retry';

  @override
  String get sellerOrdersActionNotAllowed =>
      'This order has already moved to the next step. Refreshing';

  @override
  String get sellerOrdersNotFound => 'This order is no longer available';

  @override
  String get sellerOrdersBookingFailed => 'We could not arrange the shipment. Please try again';

  @override
  String get sellerOrdersNoLogistics => 'No pickup service in your area. Contact support';

  @override
  String get packingTitle => 'Pack & Upload Proof';

  @override
  String get packingSubtitle => 'Required before pickup is scheduled';

  @override
  String packingOrderRef(String number) {
    return 'Order #$number';
  }

  @override
  String get packingStepsTitle => 'STEPS TO FOLLOW:';

  @override
  String get packingStep1 => 'Photograph the item clearly from all angles';

  @override
  String get packingStep2 => 'Wrap item securely with bubble wrap/foam';

  @override
  String get packingStep3 => 'Place in a sturdy box or cover';

  @override
  String get packingStep4 => 'Photograph the packed item showing all sides';

  @override
  String get packingItemPhotos => 'Item Photos';

  @override
  String packingItemPhotosHint(int min, int max) {
    return 'Min $min, max $max photos required';
  }

  @override
  String get packingPackagePhotos => 'Packaging Photos';

  @override
  String get packingPackagePhotosHint => 'Show packed item clearly';

  @override
  String packingCount(int count, int max) {
    return '$count/$max';
  }

  @override
  String packingCountLabel(int count, int max) {
    return '$count of $max photos added';
  }

  @override
  String get packingAdd => 'Add';

  @override
  String get packingAddItemPhoto => 'Add item photo';

  @override
  String get packingAddPackagePhoto => 'Add packaging photo';

  @override
  String packingItemPhotoLabel(int index, int count) {
    return 'Item photo $index of $count';
  }

  @override
  String packingPackagePhotoLabel(int index, int count) {
    return 'Packaging photo $index of $count';
  }

  @override
  String get packingRemovePhoto => 'Remove photo';

  @override
  String get packingUploading => 'Uploading photo';

  @override
  String get packingRetryUpload => 'Upload failed. Tap to try again';

  @override
  String get packingTakePhoto => 'Take a photo';

  @override
  String get packingChooseGallery => 'Choose from gallery';

  @override
  String get packingSizeTitle => 'Packed size and weight';

  @override
  String get packingSizeHint => 'Used to book a courier. Measure the item as it will be packed';

  @override
  String get packingWeight => 'Weight (kg)';

  @override
  String get packingLength => 'Length (cm)';

  @override
  String get packingBreadth => 'Breadth (cm)';

  @override
  String get packingHeight => 'Height (cm)';

  @override
  String get packingWeightInvalid => 'Enter a packed weight between 0.05 and 30 kg';

  @override
  String get packingSideInvalid => 'Enter each side between 1 and 150 cm';

  @override
  String packingEscrow(String amount) {
    return 'Payment of $amount is held in escrow and will be released once buyer confirms delivery.';
  }

  @override
  String get packingSubmit => 'Submit Proof & Schedule Pickup';

  @override
  String packingMissingHint(int items, int packages) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: '$items item photos',
      one: '1 item photo',
    );
    String _temp1 = intl.Intl.pluralLogic(
      packages,
      locale: localeName,
      other: '$packages packaging photos',
      one: '1 packaging photo',
    );
    return 'Add at least $_temp0 + $_temp1';
  }

  @override
  String get packingErrorImageRequired => 'Please upload package images before scheduling pickup';

  @override
  String get packingErrorUploadFailed => 'Failed to upload images. Try again';

  @override
  String get packingErrorQualityLow => 'Image quality low. Upload clearer photo';

  @override
  String get packingErrorLimit => 'You can\'t add more photos here';

  @override
  String get packingErrorPhotoInvalid => 'This photo can\'t be used. Choose another';

  @override
  String get packingPhotoDenied =>
      'Allow access to your camera or photos in Settings to add a photo';

  @override
  String get packingLoadFailed => 'Unable to load this order. Tap Retry';

  @override
  String get packingDone => 'Proof uploaded. Schedule the pickup next';

  @override
  String get pickupTitle => 'Schedule Pickup';

  @override
  String get pickupRescheduleTitle => 'Reschedule Pickup';

  @override
  String get pickupSubtitle => 'Choose a convenient time for pickup';

  @override
  String get pickupAddressLabel => 'Pickup Address';

  @override
  String get pickupChangeAddress => 'Change';

  @override
  String get pickupChangeAddressLabel => 'Change pickup address';

  @override
  String get pickupChooseAddress => 'Choose pickup address';

  @override
  String get pickupAddAddress => 'Add a new address';

  @override
  String get pickupNoAddress => 'Add the address the courier collects from';

  @override
  String get pickupAddressIncomplete => 'This address is incomplete. Update it or choose another';

  @override
  String get pickupSelectDate => 'Select Date';

  @override
  String get pickupSelectSlot => 'Select Time Slot';

  @override
  String get pickupSlotMorning => 'Morning';

  @override
  String get pickupSlotAfternoon => 'Afternoon';

  @override
  String get pickupSlotEvening => 'Evening';

  @override
  String pickupSlotTime(String from, String to) {
    return '$from – $to';
  }

  @override
  String get pickupSlotClosed => 'Closed';

  @override
  String get pickupPartnerLabel => 'Logistics Partner';

  @override
  String get pickupPartnerFeatures => 'Tracked • Insured • Door-to-door';

  @override
  String get pickupPartnerFallback => 'Courier partner';

  @override
  String get pickupAvailable => 'I will be available at this address during this slot';

  @override
  String get pickupConsent =>
      'I agree to share my name, phone number and this address with the courier';

  @override
  String pickupScheduleBy(String time) {
    return 'Schedule by $time';
  }

  @override
  String pickupReschedulesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count reschedules left',
      one: '1 reschedule left',
      zero: 'No reschedules left',
    );
    return '$_temp0';
  }

  @override
  String get pickupConfirm => 'Confirm Pickup';

  @override
  String get pickupArranging => 'Arranging your pickup…';

  @override
  String get pickupArrangingHint => 'We\'re booking the courier. This takes a few seconds';

  @override
  String get pickupBooked => 'Pickup Scheduled!';

  @override
  String pickupBookedCourier(String courier) {
    return '$courier will collect your item';
  }

  @override
  String pickupAwb(String awb) {
    return 'Tracking number $awb';
  }

  @override
  String get pickupDone => 'Done';

  @override
  String get pickupStillArranging => 'We\'ll notify you when the pickup is booked';

  @override
  String get pickupFailedTitle => 'We couldn\'t book the pickup';

  @override
  String get pickupRescheduleFailed =>
      'The courier could not take the new date. Your pickup stays as booked';

  @override
  String get pickupTryAgain => 'Try again';

  @override
  String get pickupLoadFailed => 'Unable to load the pickup options. Tap Retry';

  @override
  String get pickupErrorInvalidTimeslot => 'Selected time slot unavailable';

  @override
  String get pickupErrorMaxReschedules => 'Pickup can be rescheduled only twice. Contact support';

  @override
  String get pickupScheduleTitle => 'Pickup schedule';

  @override
  String get pickupScheduleDate => 'Date';

  @override
  String get pickupScheduleSlot => 'Time slot';

  @override
  String get pickupScheduleCourier => 'Courier';

  @override
  String get pickupScheduleAwb => 'Tracking number (AWB)';

  @override
  String get pickupScheduleContact => 'Contact support for the courier\'s contact details';

  @override
  String pickupScheduleRequested(String date) {
    return 'New date requested: $date';
  }

  @override
  String get pickupScheduleDownloadLabel => 'Download label';

  @override
  String get pickupScheduleLabelCopied => 'Label link copied. Open it in your browser to print';

  @override
  String get pickupScheduleReschedule => 'Reschedule';

  @override
  String get pickupScheduleLoadFailed => 'Unable to load the pickup schedule. Tap Retry';

  @override
  String get notifPickupScheduledTitle => 'Pickup booked';

  @override
  String notifPickupScheduledBody(String courier, String item, String date) {
    return '$courier will collect $item on $date';
  }

  @override
  String get notifPickupReminderTitle => 'Schedule your pickup';

  @override
  String get notifPickupReminderBody =>
      'Pack the item and schedule the pickup now so the order is not delayed';

  @override
  String get notifPickupDelayedTitle => 'Pickup delayed';

  @override
  String get notifPickupDelayedBody => 'Pickup delayed. We\'ll notify you when rescheduled';

  @override
  String get sellerOrdersPickupBooked => 'Pickup booked';

  @override
  String get sellerOrdersPickupArranging =>
      'We\'re arranging your pickup. We\'ll notify you when it\'s booked';

  @override
  String get trackingTitle => 'Track order';

  @override
  String trackingOrderNumber(String orderNumber) {
    return 'Order $orderNumber';
  }

  @override
  String trackingEtaPartner(String date) {
    return 'Estimated delivery $date';
  }

  @override
  String trackingEtaQuote(String date) {
    return 'Expected by $date';
  }

  @override
  String get trackingCopyAwb => 'Copy tracking number';

  @override
  String get trackingAwbCopied => 'Tracking number copied';

  @override
  String get trackingCopyCourierLink => 'Copy courier tracking link';

  @override
  String get trackingLinkCopied => 'Link copied. Open it in your browser';

  @override
  String get trackingStaleBanner => 'Tracking not updated. We\'re investigating';

  @override
  String get trackingExceptionBanner => 'Delivery delayed due to logistical issues';

  @override
  String get trackingLostBanner => 'Item cannot be located. Dispute process initiated';

  @override
  String trackingAttempt(int count, int max) {
    return 'Attempt $count of $max';
  }

  @override
  String get trackingContactSupport => 'Contact support';

  @override
  String get trackingEmpty => 'Tracking starts once the courier collects your item';

  @override
  String get trackingLoadFailed => 'Couldn\'t load tracking. Try again';

  @override
  String get trackingProgress => 'Shipment progress';

  @override
  String get trackingStepPickedUp => 'Picked up from seller';

  @override
  String get trackingStepAtHub => 'At logistics hub';

  @override
  String get trackingStepInTransit => 'In transit to destination';

  @override
  String get trackingStepDelayed => 'Delayed';

  @override
  String get trackingStepOutForDelivery => 'Out for delivery';

  @override
  String get trackingStepDeliveryFailed => 'Delivery attempt failed';

  @override
  String get trackingStepDelivered => 'Delivered';

  @override
  String get trackingStepReturning => 'Returning to seller';

  @override
  String get trackingStepLost => 'Item cannot be located';

  @override
  String get trackingStatusAwaitingPickup => 'Awaiting pickup';

  @override
  String get trackingStatusPendingPickupPayment => 'Pay at pickup';

  @override
  String get trackingStatusPickedUp => 'Picked up';

  @override
  String get trackingStatusInTransit => 'In transit';

  @override
  String get trackingStatusOutForDelivery => 'Out for delivery';

  @override
  String get trackingStatusDelivered => 'Delivered';

  @override
  String get trackingStatusCompleted => 'Completed';

  @override
  String get trackingStatusCancelled => 'Cancelled';

  @override
  String get trackingStatusReturn => 'Return';

  @override
  String get trackingStatusDispute => 'Dispute';

  @override
  String get notifOrderUpdateTitle => 'Order update';

  @override
  String get notifOrderPickedUpBody => 'Your item has been picked up';

  @override
  String get notifOrderInTransitBody => 'Your item is on its way';

  @override
  String get notifOrderOutForDeliveryBody => 'Your item is out for delivery';

  @override
  String get notifOrderDeliveredBody => 'Your item has been delivered';

  @override
  String get notifShipmentDelayedTitle => 'Delivery delayed';

  @override
  String get notifShipmentLostTitle => 'Item cannot be located';

  @override
  String get notifPickupFailedTitle => 'Pickup failed';

  @override
  String get notifPickupFailedRescheduledBody => 'Seller not available. Rescheduling pickup';

  @override
  String notifPickupFailedNewDate(String date) {
    return 'New pickup on $date';
  }

  @override
  String get notifPickupFailedChooseAnother => 'Tap Reschedule to choose another date';

  @override
  String get notifPickupFailedEscalatedBody =>
      'Pickup failed again. Pickup can be rescheduled only twice. Contact support';

  @override
  String get notifPickupFailedMismatchBody => 'Item doesn\'t match order. Escalating to support';

  @override
  String get notifPickedUpTitle => 'Item picked up';

  @override
  String notifPickedUpBody(String courier, String awb, String orderNumber, String time) {
    return 'Picked up by $courier, AWB $awb. Order $orderNumber, $time';
  }

  @override
  String notifPickedUpNoAwbBody(String courier, String orderNumber, String time) {
    return 'Picked up by $courier. Order $orderNumber, $time';
  }

  @override
  String get checkoutTitle => 'Checkout';

  @override
  String get checkoutSummaryTitle => 'Order summary';

  @override
  String get checkoutRowItems => 'Item price';

  @override
  String get checkoutRowShipping => 'Shipping';

  @override
  String get checkoutRowFee => 'Platform fee';

  @override
  String get checkoutRowTotal => 'Total';

  @override
  String get checkoutRowPayNow => 'Pay now';

  @override
  String get checkoutRowPayAtPickup => 'Pay at pickup';

  @override
  String get checkoutTermsLabel =>
      'I agree to the terms of this purchase. My payment is held in escrow until I confirm that I received the item.';

  @override
  String get checkoutTermsLabelPickup =>
      'I agree to the terms of this purchase. I will pay the seller directly when I collect the item. This is not protected by escrow.';

  @override
  String get checkoutTermsLabelMixed =>
      'I agree to the terms of this purchase. Items paid now are held in escrow until I confirm that I received them. Items marked Pay at Pickup are paid to the seller directly and are not protected by escrow.';

  @override
  String get checkoutContinue => 'Continue to payment';

  @override
  String get checkoutContinueToConfirm => 'Continue to confirm';

  @override
  String get checkoutConfirmOrder => 'Confirm order';

  @override
  String checkoutPay(String amount) {
    return 'Pay $amount';
  }

  @override
  String checkoutPayAtPickupLineNote(String amount) {
    return 'Pay $amount to the seller at pickup';
  }

  @override
  String get checkoutTryAgain => 'Try again';

  @override
  String get checkoutCancel => 'Cancel checkout';

  @override
  String checkoutLineLabel(String title, String amount, String seller) {
    return '$title, $amount, from $seller';
  }

  @override
  String get checkoutEmptyTitle => 'Nothing to check out';

  @override
  String get checkoutEmptyBody =>
      'The items you chose are no longer in your cart or can\'t be bought.';

  @override
  String get checkoutBackToCart => 'Back to cart';

  @override
  String get checkoutTimedOutTitle => 'Payment timed out';

  @override
  String get checkoutLoadFailed => 'We couldn\'t load this checkout';

  @override
  String get checkoutInProgressTitle => 'You already have a checkout in progress';

  @override
  String get checkoutInProgressBody =>
      'Resume it, or cancel it and start a new one with these items.';

  @override
  String get checkoutResume => 'Resume checkout';

  @override
  String get checkoutCancelAndContinue => 'Cancel it and continue';

  @override
  String get checkoutCheckAgain => 'Check again';

  @override
  String get checkoutErrorPaymentFailed => 'Payment unsuccessful. Please try again';

  @override
  String get checkoutErrorTimeout => 'Payment timed out. Your cart is still saved';

  @override
  String get checkoutErrorGatewayUnavailable => 'Payment service temporarily unavailable';

  @override
  String get checkoutErrorInsufficientBalance => 'Payment failed due to insufficient funds';

  @override
  String get checkoutErrorNotFound => 'This checkout was not found';

  @override
  String get checkoutErrorNothingToPay => 'Nothing to pay online. Confirm your order instead';

  @override
  String get checkoutErrorPaymentRequired => 'This checkout needs an online payment';

  @override
  String get checkoutErrorDeliveryNotChosen => 'Choose how to receive each item';

  @override
  String get checkoutErrorInProgress => 'You already have a checkout in progress';

  @override
  String get checkoutErrorAlreadyPaid => 'This checkout is already paid';

  @override
  String get checkoutErrorClosed => 'This checkout is closed. Your cart is still saved';

  @override
  String get checkoutClosedTitle => 'Checkout closed';

  @override
  String get checkoutConfirmedTitle => 'Order confirmed';

  @override
  String checkoutConfirmedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your $count orders are placed',
      one: 'Your order is placed',
    );
    return '$_temp0';
  }

  @override
  String checkoutOrderNumber(String number) {
    return 'Order $number';
  }

  @override
  String checkoutSoldBy(String seller) {
    return 'Sold by $seller';
  }

  @override
  String get checkoutPaidByEscrow => 'Paid by escrow';

  @override
  String get checkoutPendingPickupPayment => 'Pending Pickup Payment';

  @override
  String get checkoutPayAtPickupConfirmedNote =>
      'Pay the seller when you collect it. Not protected by escrow.';

  @override
  String get checkoutDroppedHeading => 'Not ordered';

  @override
  String get checkoutDroppedNote =>
      'We could not place this order. Nothing was charged and the item is still in your cart.';

  @override
  String get checkoutTrackOrder => 'Track order';

  @override
  String get checkoutContinueShopping => 'Continue shopping';

  @override
  String get checkoutRefundedHeading => 'Refunded';

  @override
  String get checkoutRefundedNote =>
      'We could not complete this item. The money for it has been refunded.';

  @override
  String checkoutOrdersPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'We\'re still placing $count orders. Check again in a moment.',
      one: 'We\'re still placing 1 order. Check again in a moment.',
    );
    return '$_temp0';
  }

  @override
  String get notifOrderPlacedTitle => 'Order placed';

  @override
  String notifOrderPlacedBody(String orderNumber) {
    return 'Your order $orderNumber is confirmed';
  }

  @override
  String get notifNewOrderTitle => 'New order';

  @override
  String notifNewOrderBody(String buyer, String item) {
    return '$buyer bought $item';
  }

  @override
  String notifNewOrderPickupBody(String buyer, String item) {
    return '$buyer will collect $item and pay you at pickup';
  }

  @override
  String notifOrderPlacedPickupBody(String orderNumber) {
    return 'Your order $orderNumber is confirmed. Pay the seller when you collect it. Pay at Pickup is not protected by escrow';
  }

  @override
  String get notifOrderDroppedTitle => 'Order not placed';

  @override
  String notifOrderDroppedBody(String item) {
    return 'We could not place your order for $item. It is still in your cart';
  }

  @override
  String get notifPickupCancelledTitle => 'Order cancelled';

  @override
  String notifPickupCancelledBody(String orderNumber) {
    return 'Order $orderNumber was cancelled because the item was not collected in time';
  }

  @override
  String get notifPaymentFailedTitle => 'Payment unsuccessful';

  @override
  String get notifPaymentFailedBody => 'Your cart is still saved';

  @override
  String get notifPaymentFailedFundsBody =>
      'Payment failed due to insufficient funds. Your cart is still saved';

  @override
  String get notifPaymentRefundedTitle => 'Payment refunded';

  @override
  String get notifPaymentRefundedBody =>
      'Your payment arrived after the checkout expired and has been refunded';

  @override
  String get notifCheckoutExpiredTitle => 'Payment timed out';

  @override
  String get notifCheckoutExpiredBody => 'Your cart is still saved';

  @override
  String get notifOrderRefundedTitle => 'Item refunded';

  @override
  String get notifOrderRefundedBody => 'We could not complete one of your items, refunded';

  @override
  String get receiptTitle => 'Confirm Delivery';

  @override
  String get receiptSubtitle => 'Upload proof images';

  @override
  String receiptOrderId(String orderNumber) {
    return 'Order ID: $orderNumber';
  }

  @override
  String receiptConfirmBy(String date) {
    return 'Confirm or report a problem by $date';
  }

  @override
  String get receiptPhotosTitle => 'Upload Package & Item Photos';

  @override
  String get receiptPhotosIntro =>
      'Take clear photos of the sealed package and the item after opening. This helps protect both buyers and sellers.';

  @override
  String get receiptCheckSealed => 'Photo of sealed package';

  @override
  String get receiptCheckOpened => 'Photo of item after opening';

  @override
  String get receiptCheckCloseUp => 'Close-up of item condition';

  @override
  String receiptPhotoSlot(int number) {
    return 'Photo $number';
  }

  @override
  String receiptSlotLabel(int number, int total, String what) {
    return 'Photo $number of $total, $what';
  }

  @override
  String get receiptKindPackage => 'sealed package';

  @override
  String get receiptKindItem => 'item after opening';

  @override
  String receiptPhotosUploaded(int count, int total) {
    return '$count/$total photos uploaded';
  }

  @override
  String receiptSellerPhotos(int count) {
    return 'Seller\'s packing photos ($count)';
  }

  @override
  String receiptSellerPhotoLabel(int number, int total) {
    return 'Seller\'s packing photo $number of $total';
  }

  @override
  String get receiptConfirm => 'Confirm & Release Payment';

  @override
  String get receiptConfirmNoEscrow => 'Confirm Item Received';

  @override
  String get receiptImportant => 'Important:';

  @override
  String get receiptImportantBody =>
      'Only confirm delivery if you have received the item and it matches the description.';

  @override
  String get receiptImportantHint => 'If there\'s an issue, request a return before confirming.';

  @override
  String get receiptReportProblem => 'Report a problem';

  @override
  String get receiptItemMismatch => 'Item doesn\'t match? File a dispute before confirming';

  @override
  String get receiptAcknowledge =>
      'By confirming, you acknowledge that you have received the item in acceptable condition.';

  @override
  String receiptEscrowRelease(String amount) {
    return 'Payment of $amount will be released from escrow to the seller.';
  }

  @override
  String get receiptErrorUploadFailed => 'Failed to upload images. You can still confirm';

  @override
  String get receiptCompleted => 'Delivery confirmed';

  @override
  String get receiptNotOpen => 'This order is already confirmed';

  @override
  String get receiptNotYet => 'You can add photos once your item is delivered';

  @override
  String get receiptNotFound => 'This order was not found';

  @override
  String get receiptLoadFailed => 'Couldn\'t load this order. Try again';

  @override
  String get trackingConfirmDelivery => 'Confirm Delivery';

  @override
  String get notifReceiptRequestedTitle => 'Your item is delivered';

  @override
  String notifReceiptRequestedBody(int days) {
    return 'Check it and confirm within $days days';
  }

  @override
  String get confirmReceiptQuestion => 'Confirm item received in good condition?';

  @override
  String get confirmReceiptQuestionBody =>
      'Check the item matches the description before you confirm.';

  @override
  String get confirmReceiptContinue => 'Yes, continue';

  @override
  String get confirmReceiptWarningTitle => 'This can\'t be undone';

  @override
  String get confirmReceiptCannotUndo => 'Once confirmed, you cannot dispute quality';

  @override
  String get confirmReceiptReleaseNote =>
      'The payment will be released from escrow to the seller and the order will be completed.';

  @override
  String get confirmReceiptCompleteNote => 'The order will be completed.';

  @override
  String get confirmReceiptConfirm => 'Confirm';

  @override
  String get confirmReceiptSending => 'Confirming';

  @override
  String get receiptThanksPaid => 'Thanks! The seller will be paid';

  @override
  String get receiptThanksComplete => 'Thanks! The order is complete';

  @override
  String get receiptRateTitle => 'How was your experience?';

  @override
  String get receiptRateBody => 'Your rating helps other buyers choose with confidence.';

  @override
  String get receiptRateSeller => 'Rate the seller';

  @override
  String get receiptAlreadyConfirmed => 'Item already confirmed';

  @override
  String get receiptDisputePending => 'Cannot release payment during active dispute';

  @override
  String get notifOrderConfirmedTitle => 'Item received';

  @override
  String notifOrderConfirmedBody(String buyer, String orderNumber) {
    return '$buyer confirmed receipt of $orderNumber';
  }

  @override
  String get notifOrderAutoConfirmedTitle => 'Order completed';

  @override
  String get notifOrderAutoConfirmedBody => 'Payment auto-released due to no response';

  @override
  String get notifReceiptReminderTitle => 'Confirm your item';

  @override
  String notifReceiptReminderBody(int hours) {
    return '$hours hours left to confirm or report a problem';
  }

  @override
  String get orderDetailsTitle => 'Order details';

  @override
  String get orderDetailsLoadFailed => 'Could not load this order';

  @override
  String get orderCopyNumber => 'Copy order number';

  @override
  String get orderNumberCopied => 'Order number copied';

  @override
  String get orderArrivingToday => 'Arriving today';

  @override
  String get orderArrivingTomorrow => 'Arriving tomorrow';

  @override
  String orderArrivingOn(String date) {
    return 'Arriving $date';
  }

  @override
  String get orderStepOrdered => 'Ordered';

  @override
  String get orderStepShipped => 'Shipped';

  @override
  String get orderStepInTransit => 'In transit';

  @override
  String get orderStepDelivered => 'Delivered';

  @override
  String get orderStepReadyForPickup => 'Ready for pickup';

  @override
  String get orderStepCollected => 'Collected';

  @override
  String get orderStepCompleted => 'Completed';

  @override
  String get orderStepCurrent => 'Current step';

  @override
  String get orderStepDone => 'Done';

  @override
  String get orderStepTodo => 'Not yet';

  @override
  String get orderTrackLive => 'Track live shipment';

  @override
  String get orderPreOwned => 'Pre-owned';

  @override
  String get orderQtyShipping => 'Qty 1 · Shipping included';

  @override
  String get orderQtyPickup => 'Qty 1 · Self pickup';

  @override
  String get orderEscrowTitle => 'Payment protected';

  @override
  String get orderEscrowBadge => 'In escrow';

  @override
  String get orderEscrowBuyerBody =>
      'Your money goes to the seller only after you confirm the item.';

  @override
  String get orderEscrowSellerBody =>
      'The buyer\'s payment is held safely until they confirm the item.';

  @override
  String get orderNotProtectedTitle => 'Not protected by escrow';

  @override
  String get orderNotProtectedBody =>
      'Pay at Pickup: the money is paid to the seller directly when the item is collected.';

  @override
  String get orderSoldBy => 'Sold by';

  @override
  String get orderBoughtBy => 'Bought by';

  @override
  String get orderVerifiedSeller => 'Verified';

  @override
  String get orderChat => 'Chat';

  @override
  String get orderDeliveryAddress => 'Delivery address';

  @override
  String get orderPickupAddress => 'Pickup address';

  @override
  String get orderPaymentSummary => 'Payment summary';

  @override
  String get orderItemPrice => 'Item price';

  @override
  String get orderShipping => 'Shipping';

  @override
  String get orderShippingFree => 'Free';

  @override
  String get orderFees => 'Fees';

  @override
  String get orderTotal => 'Total';

  @override
  String orderPaidOn(String date) {
    return 'Paid on $date';
  }

  @override
  String get orderPayAtPickup => 'Pay at pickup';

  @override
  String get orderDownloadInvoice => 'Download invoice';

  @override
  String get orderSellerPhotos => 'Seller\'s packing photos';

  @override
  String get orderBuyerPhotos => 'Buyer\'s photos on receipt';

  @override
  String get orderTimeline => 'Order timeline';

  @override
  String get orderReportIssue => 'Report an issue';

  @override
  String get orderGetHelp => 'Get help';

  @override
  String get orderRateSeller => 'Rate seller';

  @override
  String get orderViewOrder => 'View order';

  @override
  String get myOrdersTitle => 'My Orders';

  @override
  String get myOrdersEmpty => 'You haven\'t placed any orders yet';

  @override
  String get myOrdersLoadFailed => 'Unable to load orders. Refresh';

  @override
  String myOrdersSoldBy(String name) {
    return 'Sold by $name';
  }

  @override
  String myOrdersOrderedOn(String date) {
    return 'Ordered $date';
  }

  @override
  String get myOrdersFilterAll => 'All';

  @override
  String get myOrdersFilterActive => 'Active';

  @override
  String get myOrdersFilterCompleted => 'Completed';

  @override
  String get myOrdersFilterCancelled => 'Cancelled';

  @override
  String get myOrdersFilterReturned => 'Returned';

  @override
  String myOrdersFilterEmpty(String filter) {
    return 'No $filter orders';
  }

  @override
  String get soldOrdersTitle => 'Sold Orders';

  @override
  String get soldOrdersEmpty => 'You haven\'t sold anything yet';

  @override
  String soldOrdersBoughtBy(String name) {
    return 'Bought by $name';
  }

  @override
  String get notifOrderAwaitingPickupBody => 'Your order is awaiting pickup by the courier';

  @override
  String get notifOrderCancelledBody => 'Your order was cancelled';

  @override
  String get notifOrderReturnedBody => 'Your item is being returned to the seller';

  @override
  String orderCourierLine(String courier, String awb) {
    return '$courier · AWB $awb';
  }

  @override
  String get trackingRescheduleDelivery => 'Reschedule delivery';

  @override
  String get rescheduleTitle => 'Reschedule delivery';

  @override
  String get rescheduleReasonUnavailable => 'The courier couldn\'t reach you';

  @override
  String get rescheduleReasonAddress => 'The courier couldn\'t find your address';

  @override
  String get rescheduleReasonRefused => 'The delivery was refused';

  @override
  String get rescheduleReasonOther => 'The delivery attempt failed';

  @override
  String get rescheduleFinalAttempt => 'This is your last delivery attempt';

  @override
  String rescheduleRespondBy(String time) {
    return 'Choose a new date by $time, or the courier will try again the next working day';
  }

  @override
  String get rescheduleSelectDate => 'Choose a date';

  @override
  String get rescheduleSelectSlot => 'Preferred time';

  @override
  String get rescheduleSlotHint => 'The courier will try to come at this time';

  @override
  String get rescheduleAddressTitle => 'Delivery address';

  @override
  String get rescheduleAddressLocked =>
      'City and pincode can\'t be changed here. Contact support to deliver elsewhere';

  @override
  String get rescheduleLine2 => 'Flat, floor or building (optional)';

  @override
  String get rescheduleLandmark => 'Landmark (optional)';

  @override
  String get reschedulePhone => 'Phone for the courier (optional)';

  @override
  String get reschedulePhoneInvalid => 'Enter a 10-digit mobile number';

  @override
  String get rescheduleConfirm => 'Confirm new date';

  @override
  String get rescheduleDoneTitle => 'Delivery rescheduled';

  @override
  String rescheduleDoneEta(String date) {
    return 'Expected on $date';
  }

  @override
  String get rescheduleTrackOrder => 'Track order';

  @override
  String get rescheduleClosed =>
      'The time to choose has passed. The courier will try again automatically';

  @override
  String get rescheduleMaxAttempts => 'Item returned to seller. Refund initiated';

  @override
  String get rescheduleNotFound => 'This order was not found';

  @override
  String get rescheduleLoadFailed => 'Couldn\'t load the delivery options. Try again';

  @override
  String get rescheduleErrorInvalidTime => 'Selected time unavailable';

  @override
  String get rescheduleErrorUnavailable => 'We couldn\'t reach the courier. Try again';

  @override
  String get notifDeliveryFailedTitle => 'Delivery attempt failed';

  @override
  String notifDeliveryFailedBody(String time) {
    return 'Delivery attempt failed. Reschedule by $time';
  }

  @override
  String get notifDeliveryReturningTitle => 'Item returned to seller';

  @override
  String get notifDeliveryReturningBody => 'Item returned to seller. Refund initiated';

  @override
  String get notifDeliveryReturningSellerTitle => 'Your item is coming back';

  @override
  String get notifDeliveryReturningSellerBody =>
      'The courier could not deliver the item and is returning it to you';

  @override
  String get notifReturnDeliveredTitle => 'Your item is back with you';

  @override
  String get notifReturnDeliveredBody => 'The courier has returned your item';

  @override
  String get notifRefundInitiatedTitle => 'Refund initiated';

  @override
  String notifRefundInitiatedBody(String amount) {
    return 'Refund of ₹$amount initiated. Expect it in 5 to 7 business days';
  }

  @override
  String get photoSearchTitle => 'AI Photo Search';

  @override
  String get photoSearchPremium => 'Premium';

  @override
  String get photoSearchFindTitle => 'Find Similar Items';

  @override
  String get photoSearchFindBody =>
      'Take or choose a photo of an item and we will look for listings like it.';

  @override
  String get photoSearchUseCamera => 'Use Camera';

  @override
  String get photoSearchChooseGallery => 'Choose from Gallery';

  @override
  String get photoSearchBenefitRead => 'AI reads the item in your photo';

  @override
  String get photoSearchBenefitRank => 'Ranked by match score';

  @override
  String get photoSearchBenefitPrivate => 'Your photo is not kept';

  @override
  String photoSearchRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count photo searches left today',
      one: '1 photo search left today',
      zero: 'No photo searches left today',
    );
    return '$_temp0';
  }

  @override
  String get photoSearchPreviewTitle => 'Preview';

  @override
  String get photoSearchPreviewLabel => 'Your photo';

  @override
  String get photoSearchPreviewHint => 'Make sure the item is clear, well lit and fills the frame.';

  @override
  String get photoSearchRetake => 'Retake';

  @override
  String get photoSearchUsePhoto => 'Use photo';

  @override
  String get photoSearchUploading => 'Uploading photo…';

  @override
  String get photoSearchAnalysing => 'Looking at your photo…';

  @override
  String get photoSearchAnalysingBody =>
      'Finding the item and matching it with listings. This usually takes a few seconds.';

  @override
  String get photoSearchCancel => 'Cancel';

  @override
  String get photoSearchResultsTitle => 'Search Results';

  @override
  String photoSearchFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Found $count similar items',
      one: 'Found 1 similar item',
    );
    return '$_temp0';
  }

  @override
  String get photoSearchChipsTitle => 'What we saw — tap to edit';

  @override
  String photoSearchChipUnsure(String value) {
    return '$value ?';
  }

  @override
  String photoSearchChipEditUnsure(String label, String value) {
    return '$label $value, not sure. Edit';
  }

  @override
  String photoSearchChipEdit(String label, String value) {
    return '$label $value. Edit';
  }

  @override
  String photoSearchChipRemoveNamed(String label, String value) {
    return 'Remove $label $value';
  }

  @override
  String get photoSearchNewPhoto => 'New photo search';

  @override
  String get photoSearchUpdating => 'Updating results';

  @override
  String get photoSearchMultipleItems =>
      'We searched for the main item. Edit the chips to change it.';

  @override
  String get photoSearchScreenshot =>
      'This looks like a screenshot. A photo of the item may match better.';

  @override
  String get photoSearchChipsDropped =>
      'Some details did not fit the new category and were removed.';

  @override
  String get photoSearchSimilar => 'Showing similar items';

  @override
  String get photoSearchLowConfidence => 'Results have a low match. Refine your search';

  @override
  String get photoSearchNoHighMatches => 'No close matches found. Showing similar categories';

  @override
  String photoSearchMatchPercent(int percent) {
    return '$percent% match';
  }

  @override
  String photoSearchMatchSpoken(int percent) {
    return '$percent percent match';
  }

  @override
  String get photoSearchBestMatch => 'Best match';

  @override
  String get photoSearchPartialMatch => 'Partial match';

  @override
  String get photoSearchCategorySheetTitle => 'What are you looking for?';

  @override
  String get photoSearchCategorySheetBody =>
      'Pick the right category and we\'ll search again. This does not use another photo search.';

  @override
  String photoSearchSure(int percent) {
    return '$percent% sure';
  }

  @override
  String get photoSearchOtherCategory => 'Choose another category…';

  @override
  String get photoSearchSearchAgain => 'Search again';

  @override
  String get photoSearchRemoveChip => 'Remove this chip';

  @override
  String photoSearchAttributeSheetBody(String value) {
    return 'We read this as $value. Pick another value if that looks wrong.';
  }

  @override
  String get photoSearchNoOptions => 'There are no other values to pick. You can remove this chip.';

  @override
  String get photoSearchOptionsFailed => 'The values could not be loaded. Try again';

  @override
  String get photoSearchApply => 'Apply';

  @override
  String get photoSearchEditRefused => 'This change cannot be searched. Try another value';

  @override
  String get photoSearchNoResultsTitle => 'No similar items found';

  @override
  String get photoSearchNoResultsBody =>
      'No similar items found. Try different photo or browse manually';

  @override
  String get photoSearchPropertyBody => 'Property search is by text';

  @override
  String get photoSearchTakeAnother => 'Take another photo';

  @override
  String get photoSearchBrowseCategories => 'Browse categories';

  @override
  String get photoSearchWithWords => 'Search with words';

  @override
  String get photoSearchUnclearTitle => 'Image quality too low. Try a clearer photo';

  @override
  String get photoSearchTipLight => 'Use good lighting';

  @override
  String get photoSearchTipFrame => 'Keep the whole item in the frame';

  @override
  String get photoSearchTipSteady => 'Hold steady and avoid blur';

  @override
  String get photoSearchNotCharged => 'This did not use a photo search';

  @override
  String get photoSearchRetakePhoto => 'Retake photo';

  @override
  String get photoSearchTooLargeTitle => 'Image size must be under 10MB';

  @override
  String get photoSearchTooLargeBody =>
      'Choose a smaller photo, or take a new one with the camera.';

  @override
  String get photoSearchInvalidTitle => 'This file is not a valid photo';

  @override
  String get photoSearchChooseAnother => 'Choose another photo';

  @override
  String get photoSearchTakeNew => 'Take a new photo';

  @override
  String get photoSearchUnavailableTitle =>
      'Photo search is temporarily unavailable. Try keyword search.';

  @override
  String get photoSearchTryAgain => 'Try again';

  @override
  String get photoSearchInappropriateTitle => 'Image violates content policy';

  @override
  String get photoSearchInappropriateBody => 'Please use a photo of the item you want to find.';

  @override
  String get photoSearchCharged => 'This search counted toward today’s limit';

  @override
  String get photoSearchExpiredTitle => 'This search has expired. Take the photo again.';

  @override
  String get photoSearchInactiveTitle => 'Your account cannot use photo search right now';

  @override
  String get photoSearchGoHome => 'Go to Home';

  @override
  String get photoSearchCameraDeniedTitle => 'Allow camera access';

  @override
  String get photoSearchCameraDeniedBody =>
      'JustQlic needs your camera to take a photo of the item you want to find. You can also pick a photo from your gallery.';

  @override
  String get photoSearchGalleryDeniedTitle => 'Allow photo access';

  @override
  String get photoSearchGalleryDeniedBody =>
      'JustQlic needs access to your photos to search with one. You can also take a photo with the camera.';

  @override
  String get photoSearchOpenSettings => 'Open settings';

  @override
  String get photoSearchPremiumTitle => 'Photo search is a premium feature';

  @override
  String get photoSearchPremiumBody => 'Upgrade to Premium to use photo search';

  @override
  String get photoSearchLimitTitle => 'You\'ve used today\'s photo searches';

  @override
  String get photoSearchLimitBody => 'Daily photo search limit reached. Upgrade for more';

  @override
  String get photoSearchLimitReset => 'Your searches reset at midnight IST';

  @override
  String get photoSearchSubscriptionTitle => 'Your subscription has expired';

  @override
  String get photoSearchSubscriptionBody => 'Your subscription has expired. Renew to continue';

  @override
  String get photoSearchUpgrade => 'Upgrade to Premium';

  @override
  String get photoSearchRenew => 'Renew plan';

  @override
  String get photoSearchMaybeLater => 'Maybe later';

  @override
  String get premiumPlansTitle => 'Premium plans';

  @override
  String get premiumPlansBody => 'Premium plans are coming soon.';

  @override
  String get photoSearchCategoryField => 'Category';
}
