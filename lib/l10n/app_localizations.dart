import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en'), Locale('hi')];

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'JustQlic'**
  String get appName;

  /// No description provided for @commonBack.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get commonBack;

  /// No description provided for @commonRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get commonRetry;

  /// No description provided for @commonSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get commonSkip;

  /// No description provided for @commonNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get commonNext;

  /// No description provided for @onboardingPageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {current} of {total}'**
  String onboardingPageOf(int current, int total);

  /// No description provided for @splashInitializing.
  ///
  /// In en, this message translates to:
  /// **'Initializing A1 Engine...'**
  String get splashInitializing;

  /// No description provided for @onboardingTitle1.
  ///
  /// In en, this message translates to:
  /// **'JustQlic Makes Selling Simple'**
  String get onboardingTitle1;

  /// No description provided for @onboardingSubtitle1.
  ///
  /// In en, this message translates to:
  /// **'Snap your item and let AI create the listing, suggest details, and help you sell faster.'**
  String get onboardingSubtitle1;

  /// No description provided for @onboardingTitle2.
  ///
  /// In en, this message translates to:
  /// **'JustQlic Helps You\nFind'**
  String get onboardingTitle2;

  /// No description provided for @onboardingSubtitle2.
  ///
  /// In en, this message translates to:
  /// **'Upload or snap a photo to instantly discover the same or similar products available to buy.'**
  String get onboardingSubtitle2;

  /// No description provided for @onboardingTitle3.
  ///
  /// In en, this message translates to:
  /// **'Real People, Safer & Smarter Deals'**
  String get onboardingTitle3;

  /// No description provided for @onboardingSubtitle3.
  ///
  /// In en, this message translates to:
  /// **'Verified users, ratings, and smart fraud protection help make every deal safer and more reliable.'**
  String get onboardingSubtitle3;

  /// No description provided for @onboardingTitle4.
  ///
  /// In en, this message translates to:
  /// **'Pay Safe, Sell Safe & Secure'**
  String get onboardingTitle4;

  /// No description provided for @onboardingSubtitle4.
  ///
  /// In en, this message translates to:
  /// **'Your payment stays protected while you complete the transaction\nwith confidence.'**
  String get onboardingSubtitle4;

  /// No description provided for @createAccountCreate.
  ///
  /// In en, this message translates to:
  /// **'Create an Account'**
  String get createAccountCreate;

  /// No description provided for @createAccountSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get createAccountSignIn;

  /// No description provided for @createAccountOrLoginWith.
  ///
  /// In en, this message translates to:
  /// **'Or login with'**
  String get createAccountOrLoginWith;

  /// No description provided for @createAccountContinueGoogle.
  ///
  /// In en, this message translates to:
  /// **'Continue with Google'**
  String get createAccountContinueGoogle;

  /// No description provided for @createAccountContinueGuest.
  ///
  /// In en, this message translates to:
  /// **'Continue as Guest'**
  String get createAccountContinueGuest;

  /// No description provided for @signupMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'Create Account'**
  String get signupMobileTitle;

  /// No description provided for @signupMobileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join 10L+ users on JustQlic'**
  String get signupMobileSubtitle;

  /// No description provided for @signupMobileLabel.
  ///
  /// In en, this message translates to:
  /// **'MOBILE NUMBER'**
  String get signupMobileLabel;

  /// No description provided for @signupMobileHint.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send an OTP to verify your number'**
  String get signupMobileHint;

  /// No description provided for @signupMobileSendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get signupMobileSendOtp;

  /// No description provided for @signupMobileInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid 10-digit mobile number'**
  String get signupMobileInvalid;

  /// No description provided for @signupMobileOtpComingSoon.
  ///
  /// In en, this message translates to:
  /// **'OTP verification is coming soon'**
  String get signupMobileOtpComingSoon;

  /// No description provided for @errorUnableToConnect.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect — Retry'**
  String get errorUnableToConnect;

  /// No description provided for @errorSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong — Try Again'**
  String get errorSomethingWentWrong;

  /// No description provided for @errorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired — Login again'**
  String get errorSessionExpired;

  /// No description provided for @accountBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Account unavailable'**
  String get accountBlockedTitle;

  /// No description provided for @accountBlockedMessage.
  ///
  /// In en, this message translates to:
  /// **'This account cannot be used right now. Please contact support for help.'**
  String get accountBlockedMessage;

  /// No description provided for @accountBlockedAction.
  ///
  /// In en, this message translates to:
  /// **'Back to Sign In'**
  String get accountBlockedAction;

  /// No description provided for @authErrorMobileRegistered.
  ///
  /// In en, this message translates to:
  /// **'This mobile number is already registered'**
  String get authErrorMobileRegistered;

  /// No description provided for @authErrorEmailRegistered.
  ///
  /// In en, this message translates to:
  /// **'This email is already linked to another account'**
  String get authErrorEmailRegistered;

  /// No description provided for @authErrorInvalidOtp.
  ///
  /// In en, this message translates to:
  /// **'Invalid or expired OTP'**
  String get authErrorInvalidOtp;

  /// No description provided for @authErrorOtpExpired.
  ///
  /// In en, this message translates to:
  /// **'OTP has expired. Please request a new one'**
  String get authErrorOtpExpired;

  /// No description provided for @authErrorOtpRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many OTP requests. Please try again in 10 minutes'**
  String get authErrorOtpRateLimit;

  /// No description provided for @authErrorOtpMaxAttempts.
  ///
  /// In en, this message translates to:
  /// **'Too many failed attempts. Please request a new OTP'**
  String get authErrorOtpMaxAttempts;

  /// No description provided for @authErrorInvalidState.
  ///
  /// In en, this message translates to:
  /// **'This step is not available right now'**
  String get authErrorInvalidState;

  /// No description provided for @authErrorUserNotFound.
  ///
  /// In en, this message translates to:
  /// **'We could not find your account. Please start again'**
  String get authErrorUserNotFound;

  /// No description provided for @authErrorValidation.
  ///
  /// In en, this message translates to:
  /// **'Please check the details you entered'**
  String get authErrorValidation;

  /// No description provided for @emailEntryTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Email'**
  String get emailEntryTitle;

  /// No description provided for @emailEntrySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add your email to keep your account secure'**
  String get emailEntrySubtitle;

  /// No description provided for @emailEntryLabel.
  ///
  /// In en, this message translates to:
  /// **'EMAIL ADDRESS'**
  String get emailEntryLabel;

  /// No description provided for @emailEntryFieldHint.
  ///
  /// In en, this message translates to:
  /// **'name@example.com'**
  String get emailEntryFieldHint;

  /// No description provided for @emailEntryHint.
  ///
  /// In en, this message translates to:
  /// **'We\'ll send an OTP to verify your email'**
  String get emailEntryHint;

  /// No description provided for @emailEntrySendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send OTP'**
  String get emailEntrySendOtp;

  /// No description provided for @emailEntryInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address'**
  String get emailEntryInvalid;

  /// No description provided for @otpMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your number'**
  String get otpMobileTitle;

  /// No description provided for @otpEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your email'**
  String get otpEmailTitle;

  /// No description provided for @otpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to {target}'**
  String otpSubtitle(String target);

  /// No description provided for @otpFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'6-digit one-time code'**
  String get otpFieldLabel;

  /// No description provided for @otpVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get otpVerify;

  /// No description provided for @otpIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code'**
  String get otpIncomplete;

  /// No description provided for @otpResend.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get otpResend;

  /// No description provided for @otpResendIn.
  ///
  /// In en, this message translates to:
  /// **'Resend code in {seconds}s'**
  String otpResendIn(int seconds);

  /// No description provided for @otpExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'Code expires in {time}'**
  String otpExpiresIn(String time);

  /// No description provided for @otpExpired.
  ///
  /// In en, this message translates to:
  /// **'The code has expired. Request a new one.'**
  String get otpExpired;

  /// No description provided for @otpResendLimit.
  ///
  /// In en, this message translates to:
  /// **'Resend limit reached. Please try again later.'**
  String get otpResendLimit;

  /// No description provided for @otpResent.
  ///
  /// In en, this message translates to:
  /// **'A new code has been sent'**
  String get otpResent;

  /// No description provided for @otpChangeNumber.
  ///
  /// In en, this message translates to:
  /// **'Change number'**
  String get otpChangeNumber;

  /// No description provided for @otpChangeEmail.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get otpChangeEmail;

  /// No description provided for @aadhaarTitle.
  ///
  /// In en, this message translates to:
  /// **'Verify Aadhaar'**
  String get aadhaarTitle;

  /// No description provided for @aadhaarSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Verify your identity with your Aadhaar number'**
  String get aadhaarSubtitle;

  /// No description provided for @aadhaarNote.
  ///
  /// In en, this message translates to:
  /// **'You can ‘Skip for now’ but Aadhaar Verification is must before any transactions (Buy/Sell/Contact seller/buyer). So, before your first transaction, you must complete this one time Aadhaar Verification.'**
  String get aadhaarNote;

  /// No description provided for @aadhaarNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'AADHAAR NUMBER'**
  String get aadhaarNumberLabel;

  /// No description provided for @aadhaarNumberHint.
  ///
  /// In en, this message translates to:
  /// **'12-digit Aadhaar number'**
  String get aadhaarNumberHint;

  /// No description provided for @aadhaarShowNumber.
  ///
  /// In en, this message translates to:
  /// **'Show Aadhaar number'**
  String get aadhaarShowNumber;

  /// No description provided for @aadhaarHideNumber.
  ///
  /// In en, this message translates to:
  /// **'Hide Aadhaar number'**
  String get aadhaarHideNumber;

  /// No description provided for @aadhaarConsent.
  ///
  /// In en, this message translates to:
  /// **'I consent to JustQlic using my Aadhaar number to verify my identity'**
  String get aadhaarConsent;

  /// No description provided for @aadhaarVerifyButton.
  ///
  /// In en, this message translates to:
  /// **'Verify Aadhaar'**
  String get aadhaarVerifyButton;

  /// No description provided for @aadhaarNumberInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter your 12-digit Aadhaar number'**
  String get aadhaarNumberInvalid;

  /// No description provided for @aadhaarConsentRequired.
  ///
  /// In en, this message translates to:
  /// **'Please accept to continue'**
  String get aadhaarConsentRequired;

  /// No description provided for @aadhaarSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip for now'**
  String get aadhaarSkip;

  /// No description provided for @aadhaarNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get aadhaarNotNow;

  /// No description provided for @aadhaarComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar verification is coming soon. You can skip for now and complete it before your first transaction.'**
  String get aadhaarComingSoon;

  /// No description provided for @aadhaarDevBanner.
  ///
  /// In en, this message translates to:
  /// **'DEVELOPMENT ONLY — to be replaced with the third-party Aadhaar verification service provider'**
  String get aadhaarDevBanner;

  /// No description provided for @aadhaarOtpTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Aadhaar OTP'**
  String get aadhaarOtpTitle;

  /// No description provided for @aadhaarOtpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to your Aadhaar-linked mobile number'**
  String get aadhaarOtpSubtitle;

  /// No description provided for @aadhaarChangeNumber.
  ///
  /// In en, this message translates to:
  /// **'Change Aadhaar number'**
  String get aadhaarChangeNumber;

  /// No description provided for @authErrorAadhaarUsed.
  ///
  /// In en, this message translates to:
  /// **'This Aadhaar is already linked to an account'**
  String get authErrorAadhaarUsed;

  /// No description provided for @authErrorAadhaarRecovery.
  ///
  /// In en, this message translates to:
  /// **'This Aadhaar is linked to a closed account. Please contact support'**
  String get authErrorAadhaarRecovery;

  /// No description provided for @authErrorAadhaarUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Verification service temporarily unavailable. Please try again'**
  String get authErrorAadhaarUnavailable;

  /// No description provided for @authErrorAadhaarSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar session expired. Please enter your Aadhaar number again'**
  String get authErrorAadhaarSessionExpired;

  /// No description provided for @authErrorAadhaarFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to verify Aadhaar. Please try again'**
  String get authErrorAadhaarFailed;

  /// No description provided for @commonClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get commonClose;

  /// No description provided for @signupProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Create your profile'**
  String get signupProfileTitle;

  /// No description provided for @signupProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Almost there! Tell me a bit about yourself'**
  String get signupProfileSubtitle;

  /// No description provided for @signupAvatarEdit.
  ///
  /// In en, this message translates to:
  /// **'Change avatar'**
  String get signupAvatarEdit;

  /// No description provided for @signupAvatarSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your avatar'**
  String get signupAvatarSheetTitle;

  /// No description provided for @avatarGroupMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get avatarGroupMale;

  /// No description provided for @avatarGroupFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get avatarGroupFemale;

  /// No description provided for @avatarGroupNeutral.
  ///
  /// In en, this message translates to:
  /// **'Neutral'**
  String get avatarGroupNeutral;

  /// No description provided for @avatarLabel.
  ///
  /// In en, this message translates to:
  /// **'Avatar {number}'**
  String avatarLabel(int number);

  /// No description provided for @signupNameLabel.
  ///
  /// In en, this message translates to:
  /// **'NAME'**
  String get signupNameLabel;

  /// No description provided for @signupNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get signupNameHint;

  /// No description provided for @signupGenderLabel.
  ///
  /// In en, this message translates to:
  /// **'GENDER (OPTIONAL)'**
  String get signupGenderLabel;

  /// No description provided for @genderMale.
  ///
  /// In en, this message translates to:
  /// **'Male'**
  String get genderMale;

  /// No description provided for @genderFemale.
  ///
  /// In en, this message translates to:
  /// **'Female'**
  String get genderFemale;

  /// No description provided for @genderOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get genderOthers;

  /// No description provided for @signupEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'EMAIL'**
  String get signupEmailLabel;

  /// No description provided for @signupPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'PHONE'**
  String get signupPhoneLabel;

  /// No description provided for @signupVerifiedReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get signupVerifiedReadOnly;

  /// No description provided for @signupStateLabel.
  ///
  /// In en, this message translates to:
  /// **'STATE'**
  String get signupStateLabel;

  /// No description provided for @signupStateHint.
  ///
  /// In en, this message translates to:
  /// **'Select your state'**
  String get signupStateHint;

  /// No description provided for @signupStateSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Select your state'**
  String get signupStateSheetTitle;

  /// No description provided for @signupTermsPrefix.
  ///
  /// In en, this message translates to:
  /// **'I agree to the '**
  String get signupTermsPrefix;

  /// No description provided for @signupTermsLink.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get signupTermsLink;

  /// No description provided for @signupTermsSuffix.
  ///
  /// In en, this message translates to:
  /// **' and consent to the processing of my data'**
  String get signupTermsSuffix;

  /// No description provided for @signupTermsHint.
  ///
  /// In en, this message translates to:
  /// **'Open the Terms and Conditions first to turn this on'**
  String get signupTermsHint;

  /// No description provided for @signupSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get signupSubmit;

  /// No description provided for @signupHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account?'**
  String get signupHaveAccount;

  /// No description provided for @signupSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signupSignIn;

  /// No description provided for @signInTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign In'**
  String get signInTitle;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome back! Please sign in to continue.'**
  String get signInSubtitle;

  /// No description provided for @signInNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account?'**
  String get signInNoAccount;

  /// No description provided for @signInSignUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signInSignUp;

  /// No description provided for @signInCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get signInCreateAccount;

  /// No description provided for @authErrorMobileNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'No account found with this mobile number. Please create an account'**
  String get authErrorMobileNotRegistered;

  /// No description provided for @authErrorSignInIncomplete.
  ///
  /// In en, this message translates to:
  /// **'This number isn\'t verified yet. Please create an account to finish setting it up'**
  String get authErrorSignInIncomplete;

  /// No description provided for @authErrorAccountSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your account is suspended. Please contact support'**
  String get authErrorAccountSuspended;

  /// No description provided for @authErrorAccountRecovery.
  ///
  /// In en, this message translates to:
  /// **'Your account requires recovery. Please contact support'**
  String get authErrorAccountRecovery;

  /// No description provided for @signupErrorTerms.
  ///
  /// In en, this message translates to:
  /// **'Accept the Terms and Conditions to continue'**
  String get signupErrorTerms;

  /// No description provided for @signupErrorName.
  ///
  /// In en, this message translates to:
  /// **'Enter 3 to 50 letters'**
  String get signupErrorName;

  /// No description provided for @authErrorInvalidAddressState.
  ///
  /// In en, this message translates to:
  /// **'Please choose a valid state'**
  String get authErrorInvalidAddressState;

  /// No description provided for @authErrorTermsNotAccepted.
  ///
  /// In en, this message translates to:
  /// **'Please accept the terms and conditions to continue'**
  String get authErrorTermsNotAccepted;

  /// No description provided for @authErrorConsentRequired.
  ///
  /// In en, this message translates to:
  /// **'Consent for data processing is required'**
  String get authErrorConsentRequired;

  /// No description provided for @authErrorInvalidAvatar.
  ///
  /// In en, this message translates to:
  /// **'Selected avatar is not available. Please choose another'**
  String get authErrorInvalidAvatar;

  /// No description provided for @termsTitle.
  ///
  /// In en, this message translates to:
  /// **'Terms and Conditions'**
  String get termsTitle;

  /// No description provided for @termsLastUpdated.
  ///
  /// In en, this message translates to:
  /// **'Last updated: [date to be added]'**
  String get termsLastUpdated;

  /// No description provided for @termsPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'[Legal text to be added]'**
  String get termsPlaceholder;

  /// No description provided for @termsSection1.
  ///
  /// In en, this message translates to:
  /// **'1. Acceptance of terms'**
  String get termsSection1;

  /// No description provided for @termsSection2.
  ///
  /// In en, this message translates to:
  /// **'2. Your account'**
  String get termsSection2;

  /// No description provided for @termsSection3.
  ///
  /// In en, this message translates to:
  /// **'3. Using JustQlic'**
  String get termsSection3;

  /// No description provided for @termsSection4.
  ///
  /// In en, this message translates to:
  /// **'4. Listings and purchases'**
  String get termsSection4;

  /// No description provided for @termsSection5.
  ///
  /// In en, this message translates to:
  /// **'5. Payments and fees'**
  String get termsSection5;

  /// No description provided for @termsSection6.
  ///
  /// In en, this message translates to:
  /// **'6. Privacy and your data'**
  String get termsSection6;

  /// No description provided for @termsSection7.
  ///
  /// In en, this message translates to:
  /// **'7. Changes to these terms'**
  String get termsSection7;

  /// No description provided for @termsSection8.
  ///
  /// In en, this message translates to:
  /// **'8. Contact us'**
  String get termsSection8;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get loading;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get navSearch;

  /// No description provided for @navSell.
  ///
  /// In en, this message translates to:
  /// **'Sell'**
  String get navSell;

  /// No description provided for @navChats.
  ///
  /// In en, this message translates to:
  /// **'Chats'**
  String get navChats;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @homeSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search here ...'**
  String get homeSearchHint;

  /// No description provided for @homeSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get homeSearchLabel;

  /// No description provided for @homePhotoSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search with a photo'**
  String get homePhotoSearchLabel;

  /// No description provided for @homeCartLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Cart, empty} =1{Cart, 1 item} other{Cart, {count} items}}'**
  String homeCartLabel(int count);

  /// No description provided for @homeNotificationsLabel.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Notifications} =1{Notifications, 1 unread} other{Notifications, {count} unread}}'**
  String homeNotificationsLabel(int count);

  /// No description provided for @homeLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location: {place}. Change'**
  String homeLocationLabel(String place);

  /// No description provided for @homeLocating.
  ///
  /// In en, this message translates to:
  /// **'Finding your location…'**
  String get homeLocating;

  /// No description provided for @homeSetLocation.
  ///
  /// In en, this message translates to:
  /// **'Set your location'**
  String get homeSetLocation;

  /// No description provided for @homeSetLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Tap to choose'**
  String get homeSetLocationHint;

  /// No description provided for @homePromoSection.
  ///
  /// In en, this message translates to:
  /// **'#SPECIAL FOR YOU'**
  String get homePromoSection;

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See All'**
  String get homeSeeAll;

  /// No description provided for @homeSeeAllCount.
  ///
  /// In en, this message translates to:
  /// **'See All ({count})'**
  String homeSeeAllCount(int count);

  /// No description provided for @homeBrowse.
  ///
  /// In en, this message translates to:
  /// **'Browse'**
  String get homeBrowse;

  /// No description provided for @homeMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get homeMore;

  /// No description provided for @homeFeaturedTitle.
  ///
  /// In en, this message translates to:
  /// **'Featured Deals Near You'**
  String get homeFeaturedTitle;

  /// No description provided for @homeBoosted.
  ///
  /// In en, this message translates to:
  /// **'BOOSTED'**
  String get homeBoosted;

  /// No description provided for @conditionNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get conditionNew;

  /// No description provided for @conditionLikeNew.
  ///
  /// In en, this message translates to:
  /// **'Like New'**
  String get conditionLikeNew;

  /// No description provided for @conditionExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent'**
  String get conditionExcellent;

  /// No description provided for @conditionGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get conditionGood;

  /// No description provided for @conditionFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get conditionFair;

  /// No description provided for @conditionPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get conditionPoor;

  /// No description provided for @homeRatingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rated {rating} out of 5'**
  String homeRatingLabel(String rating);

  /// No description provided for @homeLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load Home. Pull down or tap Retry'**
  String get homeLoadFailed;

  /// No description provided for @homeNoListings.
  ///
  /// In en, this message translates to:
  /// **'No items near you yet. Try another location'**
  String get homeNoListings;

  /// No description provided for @homeCategoriesFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load categories. Try again'**
  String get homeCategoriesFailed;

  /// No description provided for @homeLocationPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'See items near you'**
  String get homeLocationPromptTitle;

  /// No description provided for @homeLocationPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Use your current location or one of your saved locations to see items near you.'**
  String get homeLocationPromptBody;

  /// No description provided for @homeUseMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my current location'**
  String get homeUseMyLocation;

  /// No description provided for @homeUseSavedLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my saved location'**
  String get homeUseSavedLocation;

  /// No description provided for @homeOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get homeOpenSettings;

  /// No description provided for @homeLocationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location access is off. Use a saved location to see items near you'**
  String get homeLocationDenied;

  /// No description provided for @homeLocationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unable to detect your location. Use a saved location instead'**
  String get homeLocationUnavailable;

  /// No description provided for @homeLocationServiceOff.
  ///
  /// In en, this message translates to:
  /// **'Location is turned off on this device. Turn it on or use a saved location'**
  String get homeLocationServiceOff;

  /// No description provided for @homeLocationSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your location'**
  String get homeLocationSheetTitle;

  /// No description provided for @homeSavedLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a saved location'**
  String get homeSavedLocationTitle;

  /// No description provided for @homeSavedLocationEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no saved locations yet. An address is saved when you buy or sell an item.'**
  String get homeSavedLocationEmpty;

  /// No description provided for @homeSavedLocationFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your saved locations. Try again'**
  String get homeSavedLocationFailed;

  /// No description provided for @homeSavedLocationUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Saved address'**
  String get homeSavedLocationUnnamed;

  /// No description provided for @homeSavedLocationConfirm.
  ///
  /// In en, this message translates to:
  /// **'Use this address'**
  String get homeSavedLocationConfirm;

  /// No description provided for @homeFeatureComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This is coming soon'**
  String get homeFeatureComingSoon;

  /// No description provided for @homeSellAadhaarRequired.
  ///
  /// In en, this message translates to:
  /// **'Please complete Aadhaar verification to proceed'**
  String get homeSellAadhaarRequired;

  /// No description provided for @categoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get categoriesTitle;

  /// No description provided for @googleMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'Add your mobile number'**
  String get googleMobileTitle;

  /// No description provided for @googleMobileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You are signing in with {email}. JustQlic uses your mobile number to identify your account.'**
  String googleMobileSubtitle(String email);

  /// No description provided for @googleErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in failed. Please try again'**
  String get googleErrorFailed;

  /// No description provided for @googleErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Google Sign-In is temporarily unavailable'**
  String get googleErrorUnavailable;

  /// No description provided for @googleErrorAlreadyLinked.
  ///
  /// In en, this message translates to:
  /// **'This Google account is already linked to another JustQlic account'**
  String get googleErrorAlreadyLinked;

  /// No description provided for @googleErrorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Google sign-in session expired. Please sign in with Google again'**
  String get googleErrorSessionExpired;

  /// No description provided for @googleErrorIncompleteAccount.
  ///
  /// In en, this message translates to:
  /// **'This number has an unfinished registration. Sign in with your mobile number to finish it'**
  String get googleErrorIncompleteAccount;

  /// No description provided for @googleMockBanner.
  ///
  /// In en, this message translates to:
  /// **'DEVELOPMENT ONLY — mock Google account. The real Google account chooser replaces this once client IDs are configured'**
  String get googleMockBanner;

  /// No description provided for @googleMockTitle.
  ///
  /// In en, this message translates to:
  /// **'Mock Google account'**
  String get googleMockTitle;

  /// No description provided for @googleMockLabel.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get googleMockLabel;

  /// No description provided for @googleMockContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get googleMockContinue;

  /// No description provided for @googleMockCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get googleMockCancel;

  /// No description provided for @profileDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Profile details'**
  String get profileDetailsTitle;

  /// No description provided for @profileEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit profile'**
  String get profileEdit;

  /// No description provided for @profileSave.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get profileSave;

  /// No description provided for @profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile updated'**
  String get profileSaved;

  /// No description provided for @profileAvatar.
  ///
  /// In en, this message translates to:
  /// **'Change avatar'**
  String get profileAvatar;

  /// No description provided for @profileName.
  ///
  /// In en, this message translates to:
  /// **'Display name'**
  String get profileName;

  /// No description provided for @profileMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get profileMobile;

  /// No description provided for @profileEmail.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get profileEmail;

  /// No description provided for @profileVerifiedName.
  ///
  /// In en, this message translates to:
  /// **'Verified name'**
  String get profileVerifiedName;

  /// No description provided for @profileJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined'**
  String get profileJoined;

  /// No description provided for @profileMissing.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get profileMissing;

  /// No description provided for @profileDiscard.
  ///
  /// In en, this message translates to:
  /// **'Discard changes?'**
  String get profileDiscard;

  /// No description provided for @profileDiscardAction.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get profileDiscardAction;

  /// No description provided for @profileKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get profileKeepEditing;

  /// No description provided for @profileGender.
  ///
  /// In en, this message translates to:
  /// **'Gender'**
  String get profileGender;

  /// No description provided for @profileCatalogEmpty.
  ///
  /// In en, this message translates to:
  /// **'No avatars are available. Please try again later'**
  String get profileCatalogEmpty;

  /// No description provided for @profileVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get profileVerified;

  /// No description provided for @profileSectionBuying.
  ///
  /// In en, this message translates to:
  /// **'Buying'**
  String get profileSectionBuying;

  /// No description provided for @profileSectionSelling.
  ///
  /// In en, this message translates to:
  /// **'Selling'**
  String get profileSectionSelling;

  /// No description provided for @profileSectionAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get profileSectionAccount;

  /// No description provided for @profileMyOrders.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get profileMyOrders;

  /// No description provided for @profileSavedItems.
  ///
  /// In en, this message translates to:
  /// **'Saved Items'**
  String get profileSavedItems;

  /// No description provided for @profilePaymentHistory.
  ///
  /// In en, this message translates to:
  /// **'Payment History'**
  String get profilePaymentHistory;

  /// No description provided for @profileMyListings.
  ///
  /// In en, this message translates to:
  /// **'My Listings'**
  String get profileMyListings;

  /// No description provided for @profilePayoutDetails.
  ///
  /// In en, this message translates to:
  /// **'Payout Details'**
  String get profilePayoutDetails;

  /// No description provided for @profileSellerAnalytics.
  ///
  /// In en, this message translates to:
  /// **'Seller Analytics'**
  String get profileSellerAnalytics;

  /// No description provided for @profileNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get profileNotifications;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @profileDisputeCenter.
  ///
  /// In en, this message translates to:
  /// **'Dispute Center'**
  String get profileDisputeCenter;

  /// No description provided for @profileHelpSupport.
  ///
  /// In en, this message translates to:
  /// **'Help & Support'**
  String get profileHelpSupport;

  /// No description provided for @profileSignOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get profileSignOut;

  /// No description provided for @logoutConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutConfirmMessage;

  /// No description provided for @logoutQueued.
  ///
  /// In en, this message translates to:
  /// **'Logged out on this device. We will finish signing you out on our servers when you are back online'**
  String get logoutQueued;

  /// No description provided for @profileIncomingOrders.
  ///
  /// In en, this message translates to:
  /// **'Incoming Orders'**
  String get profileIncomingOrders;

  /// No description provided for @profileFooter.
  ///
  /// In en, this message translates to:
  /// **'JustQlic v{version} · ValueQuo Solutions Pvt. Ltd.'**
  String profileFooter(String version);

  /// No description provided for @profileRatingLabel.
  ///
  /// In en, this message translates to:
  /// **'Rating {rating} out of 5'**
  String profileRatingLabel(String rating);

  /// No description provided for @profileTransactions.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 transaction} other{{count} transactions}}'**
  String profileTransactions(int count);

  /// No description provided for @profilePlanActive.
  ///
  /// In en, this message translates to:
  /// **'{plan} — Active'**
  String profilePlanActive(String plan);

  /// No description provided for @profileUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium →'**
  String get profileUpgrade;

  /// No description provided for @profileStatListings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get profileStatListings;

  /// No description provided for @profileStatSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get profileStatSold;

  /// No description provided for @profileStatReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get profileStatReviews;

  /// No description provided for @profileMemberSince.
  ///
  /// In en, this message translates to:
  /// **'Joined {date}'**
  String profileMemberSince(String date);

  /// No description provided for @profileMenuBadgeLabel.
  ///
  /// In en, this message translates to:
  /// **'{label}, {count, plural, =1{1 new} other{{count} new}}'**
  String profileMenuBadgeLabel(String label, int count);

  /// No description provided for @profileAccountSecurity.
  ///
  /// In en, this message translates to:
  /// **'Account Security'**
  String get profileAccountSecurity;

  /// No description provided for @profileMyAddresses.
  ///
  /// In en, this message translates to:
  /// **'My Addresses'**
  String get profileMyAddresses;

  /// No description provided for @securityTitle.
  ///
  /// In en, this message translates to:
  /// **'Account Security'**
  String get securityTitle;

  /// No description provided for @securitySectionSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign-in details'**
  String get securitySectionSignIn;

  /// No description provided for @securityMobileLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get securityMobileLabel;

  /// No description provided for @securityEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get securityEmailLabel;

  /// No description provided for @securityChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get securityChange;

  /// No description provided for @securityChangeMobileA11y.
  ///
  /// In en, this message translates to:
  /// **'Change mobile number'**
  String get securityChangeMobileA11y;

  /// No description provided for @securityChangeEmailA11y.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get securityChangeEmailA11y;

  /// No description provided for @securityAadhaarLabel.
  ///
  /// In en, this message translates to:
  /// **'Aadhaar verification'**
  String get securityAadhaarLabel;

  /// No description provided for @securityAadhaarVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get securityAadhaarVerified;

  /// No description provided for @securityAadhaarPending.
  ///
  /// In en, this message translates to:
  /// **'Not verified yet'**
  String get securityAadhaarPending;

  /// No description provided for @securityAadhaarHint.
  ///
  /// In en, this message translates to:
  /// **'Required before your first buy or sell'**
  String get securityAadhaarHint;

  /// No description provided for @securityAadhaarVerifyNow.
  ///
  /// In en, this message translates to:
  /// **'Verify now'**
  String get securityAadhaarVerifyNow;

  /// No description provided for @securitySessionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Active sessions'**
  String get securitySessionsTitle;

  /// No description provided for @securitySessionsHint.
  ///
  /// In en, this message translates to:
  /// **'Devices signed in to your account'**
  String get securitySessionsHint;

  /// No description provided for @securityThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get securityThisDevice;

  /// No description provided for @securityUnknownDevice.
  ///
  /// In en, this message translates to:
  /// **'Unknown device'**
  String get securityUnknownDevice;

  /// No description provided for @securityLastActive.
  ///
  /// In en, this message translates to:
  /// **'Last active {date}'**
  String securityLastActive(String date);

  /// No description provided for @securitySessionsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your sessions'**
  String get securitySessionsLoadFailed;

  /// No description provided for @securityOnlyThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This is the only device signed in'**
  String get securityOnlyThisDevice;

  /// No description provided for @securityLogoutOthers.
  ///
  /// In en, this message translates to:
  /// **'Log out of all other devices'**
  String get securityLogoutOthers;

  /// No description provided for @securityLogoutOthersTitle.
  ///
  /// In en, this message translates to:
  /// **'Log out of other devices?'**
  String get securityLogoutOthersTitle;

  /// No description provided for @securityLogoutOthersMessage.
  ///
  /// In en, this message translates to:
  /// **'Every other device will be signed out. This device stays signed in.'**
  String get securityLogoutOthersMessage;

  /// No description provided for @securityLogoutOthersConfirm.
  ///
  /// In en, this message translates to:
  /// **'Log out'**
  String get securityLogoutOthersConfirm;

  /// No description provided for @securityLogoutOthersDone.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Logged out of 1 other device} other{Logged out of {count} other devices}}'**
  String securityLogoutOthersDone(int count);

  /// No description provided for @securityNoOtherSessions.
  ///
  /// In en, this message translates to:
  /// **'No other active sessions found'**
  String get securityNoOtherSessions;

  /// No description provided for @securityDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete My Account'**
  String get securityDeleteAccount;

  /// No description provided for @securityChangeMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'Change mobile number'**
  String get securityChangeMobileTitle;

  /// No description provided for @securityChangeMobileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your new number. We will send a code to confirm it.'**
  String get securityChangeMobileSubtitle;

  /// No description provided for @securityChangeEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get securityChangeEmailTitle;

  /// No description provided for @securityChangeEmailSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter your new email address. We will send a code to confirm it.'**
  String get securityChangeEmailSubtitle;

  /// No description provided for @securityNewMobileLabel.
  ///
  /// In en, this message translates to:
  /// **'New mobile number'**
  String get securityNewMobileLabel;

  /// No description provided for @securityNewEmailLabel.
  ///
  /// In en, this message translates to:
  /// **'New email address'**
  String get securityNewEmailLabel;

  /// No description provided for @securitySendCode.
  ///
  /// In en, this message translates to:
  /// **'Send code'**
  String get securitySendCode;

  /// No description provided for @securityMobileStaysActive.
  ///
  /// In en, this message translates to:
  /// **'Your current number stays active until you confirm the new one.'**
  String get securityMobileStaysActive;

  /// No description provided for @securityEmailStaysActive.
  ///
  /// In en, this message translates to:
  /// **'Your current email stays active until you confirm the new one.'**
  String get securityEmailStaysActive;

  /// No description provided for @securityConfirmMobileTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm new number'**
  String get securityConfirmMobileTitle;

  /// No description provided for @securityConfirmEmailTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm new email'**
  String get securityConfirmEmailTitle;

  /// No description provided for @securityMobileUpdated.
  ///
  /// In en, this message translates to:
  /// **'Mobile number updated'**
  String get securityMobileUpdated;

  /// No description provided for @securityEmailUpdated.
  ///
  /// In en, this message translates to:
  /// **'Email updated'**
  String get securityEmailUpdated;

  /// No description provided for @securitySameMobile.
  ///
  /// In en, this message translates to:
  /// **'This is already your mobile number. Enter a different number.'**
  String get securitySameMobile;

  /// No description provided for @securitySameEmail.
  ///
  /// In en, this message translates to:
  /// **'This is already your email address. Enter a different address.'**
  String get securitySameEmail;

  /// No description provided for @notificationsTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notificationsTitle;

  /// No description provided for @notificationsUnreadCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{You\'re all caught up} =1{1 unread} other{{count} unread}}'**
  String notificationsUnreadCount(int count);

  /// No description provided for @notificationsMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get notificationsMarkAllRead;

  /// No description provided for @notificationsMarkAllFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to mark all as read. Try again'**
  String get notificationsMarkAllFailed;

  /// No description provided for @notificationsTabAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get notificationsTabAll;

  /// No description provided for @notificationsTabAccount.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get notificationsTabAccount;

  /// No description provided for @notificationsTabOrders.
  ///
  /// In en, this message translates to:
  /// **'Orders'**
  String get notificationsTabOrders;

  /// No description provided for @notificationsTabMessages.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get notificationsTabMessages;

  /// No description provided for @notificationsTabListings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get notificationsTabListings;

  /// No description provided for @notificationsTabOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get notificationsTabOthers;

  /// No description provided for @notificationsEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get notificationsEmptyTitle;

  /// No description provided for @notificationsEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Updates about your account will appear here'**
  String get notificationsEmptyBody;

  /// No description provided for @notificationsLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load more notifications'**
  String get notificationsLoadMoreFailed;

  /// No description provided for @notificationUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get notificationUnread;

  /// No description provided for @notificationJustNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get notificationJustNow;

  /// No description provided for @notificationMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 minute ago} other{{count} minutes ago}}'**
  String notificationMinutesAgo(int count);

  /// No description provided for @notificationHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 hour ago} other{{count} hours ago}}'**
  String notificationHoursAgo(int count);

  /// No description provided for @notificationDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day ago} other{{count} days ago}}'**
  String notificationDaysAgo(int count);

  /// No description provided for @addressSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search your address'**
  String get addressSearchLabel;

  /// No description provided for @addressSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Type your street, area or landmark'**
  String get addressSearchHint;

  /// No description provided for @addressSearchSearching.
  ///
  /// In en, this message translates to:
  /// **'Searching…'**
  String get addressSearchSearching;

  /// No description provided for @addressSearchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No matching address found. Enter it below'**
  String get addressSearchNoResults;

  /// No description provided for @addressSearchUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Address search is unavailable. Enter your address below'**
  String get addressSearchUnavailable;

  /// No description provided for @addressSearchPoweredBy.
  ///
  /// In en, this message translates to:
  /// **'Powered by Google'**
  String get addressSearchPoweredBy;

  /// No description provided for @addressLandmarkLabel.
  ///
  /// In en, this message translates to:
  /// **'House or flat number, landmark (optional)'**
  String get addressLandmarkLabel;

  /// No description provided for @addressLandmarkHint.
  ///
  /// In en, this message translates to:
  /// **'Flat 4, near the metro station'**
  String get addressLandmarkHint;

  /// No description provided for @addressCheckChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking your address…'**
  String get addressCheckChecking;

  /// No description provided for @addressCheckVerified.
  ///
  /// In en, this message translates to:
  /// **'Address verified'**
  String get addressCheckVerified;

  /// No description provided for @addressCheckNotVerified.
  ///
  /// In en, this message translates to:
  /// **'We could not verify this address. Please check and try again'**
  String get addressCheckNotVerified;

  /// No description provided for @addressCheckMismatch.
  ///
  /// In en, this message translates to:
  /// **'The pincode does not match the selected city or state'**
  String get addressCheckMismatch;

  /// No description provided for @addressCheckInvalid.
  ///
  /// In en, this message translates to:
  /// **'Please enter a complete address'**
  String get addressCheckInvalid;

  /// No description provided for @addressCheckUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Address verification is unavailable right now. You can still continue'**
  String get addressCheckUnavailable;

  /// No description provided for @sellAddPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Add Photos'**
  String get sellAddPhotosTitle;

  /// No description provided for @sellAddPhotosSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Clear photos sell faster (min 2, max 10)'**
  String get sellAddPhotosSubtitle;

  /// No description provided for @sellPhotoCount.
  ///
  /// In en, this message translates to:
  /// **'{count}/10 photos added'**
  String sellPhotoCount(int count);

  /// No description provided for @sellAiTitle.
  ///
  /// In en, this message translates to:
  /// **'Let AI do the work for you'**
  String get sellAiTitle;

  /// No description provided for @sellAiBody.
  ///
  /// In en, this message translates to:
  /// **'Take a few clear photos and our AI will identify the item, suggest a category, describe its condition and estimate the best selling price.'**
  String get sellAiBody;

  /// No description provided for @sellEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Take or upload photos'**
  String get sellEmptyTitle;

  /// No description provided for @sellEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'AI will auto-fill item details from your photos'**
  String get sellEmptyBody;

  /// No description provided for @sellAddPhotos.
  ///
  /// In en, this message translates to:
  /// **'Add Photos'**
  String get sellAddPhotos;

  /// No description provided for @sellAddPhotoTile.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get sellAddPhotoTile;

  /// No description provided for @sellTipsTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo tips for best results'**
  String get sellTipsTitle;

  /// No description provided for @sellTipLighting.
  ///
  /// In en, this message translates to:
  /// **'Take clear, well-lit photos'**
  String get sellTipLighting;

  /// No description provided for @sellTipAngles.
  ///
  /// In en, this message translates to:
  /// **'Capture from multiple angles'**
  String get sellTipAngles;

  /// No description provided for @sellTipDetails.
  ///
  /// In en, this message translates to:
  /// **'Include close-ups of important details (e.g. edges, scratches)'**
  String get sellTipDetails;

  /// No description provided for @sellTipAccessories.
  ///
  /// In en, this message translates to:
  /// **'Include all accessories (if available)'**
  String get sellTipAccessories;

  /// No description provided for @sellSubmitToAi.
  ///
  /// In en, this message translates to:
  /// **'Submit to AI'**
  String get sellSubmitToAi;

  /// No description provided for @sellMainPhoto.
  ///
  /// In en, this message translates to:
  /// **'MAIN'**
  String get sellMainPhoto;

  /// No description provided for @sellPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Photo {index}'**
  String sellPhotoLabel(int index);

  /// No description provided for @sellRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo {index}'**
  String sellRemovePhoto(int index);

  /// No description provided for @sellRetryPhoto.
  ///
  /// In en, this message translates to:
  /// **'Retry photo {index}'**
  String sellRetryPhoto(int index);

  /// No description provided for @sellPhotoUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading'**
  String get sellPhotoUploading;

  /// No description provided for @sellPhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get sellPhotoFailed;

  /// No description provided for @sellTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get sellTakePhoto;

  /// No description provided for @sellChooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get sellChooseFromGallery;

  /// No description provided for @sellErrorMaxPhotos.
  ///
  /// In en, this message translates to:
  /// **'Maximum 10 photos allowed'**
  String get sellErrorMaxPhotos;

  /// No description provided for @sellErrorInvalidPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo quality too low or invalid format'**
  String get sellErrorInvalidPhoto;

  /// No description provided for @sellErrorPhotoTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Photo exceeds 10MB limit'**
  String get sellErrorPhotoTooLarge;

  /// No description provided for @sellErrorUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload photo. Check your connection'**
  String get sellErrorUploadFailed;

  /// No description provided for @sellErrorCameraDenied.
  ///
  /// In en, this message translates to:
  /// **'Camera access required to capture photos'**
  String get sellErrorCameraDenied;

  /// No description provided for @sellErrorGalleryDenied.
  ///
  /// In en, this message translates to:
  /// **'Photo library access required to choose photos'**
  String get sellErrorGalleryDenied;

  /// No description provided for @sellErrorNotActive.
  ///
  /// In en, this message translates to:
  /// **'Only active accounts can create listings'**
  String get sellErrorNotActive;

  /// No description provided for @sellMinPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Add at least 2 photos to continue'**
  String get sellMinPhotosHint;

  /// No description provided for @sellErrorMinPhotos.
  ///
  /// In en, this message translates to:
  /// **'At least 2 photos required'**
  String get sellErrorMinPhotos;

  /// No description provided for @sellErrorNotEditable.
  ///
  /// In en, this message translates to:
  /// **'This listing can no longer be edited'**
  String get sellErrorNotEditable;

  /// No description provided for @itemDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Item Details'**
  String get itemDetailsTitle;

  /// No description provided for @itemDetailsSubtitleManual.
  ///
  /// In en, this message translates to:
  /// **'Fill in the details'**
  String get itemDetailsSubtitleManual;

  /// No description provided for @itemDetailsAiBanner.
  ///
  /// In en, this message translates to:
  /// **'AI filled these from your photos. Review and edit as needed.'**
  String get itemDetailsAiBanner;

  /// No description provided for @itemTitleLabel.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get itemTitleLabel;

  /// No description provided for @itemTitleHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. iPhone 13 128GB'**
  String get itemTitleHint;

  /// No description provided for @itemCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get itemCategoryLabel;

  /// No description provided for @itemCategoryOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get itemCategoryOthers;

  /// No description provided for @itemConditionLabel.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get itemConditionLabel;

  /// No description provided for @itemConditionNew.
  ///
  /// In en, this message translates to:
  /// **'Brand New'**
  String get itemConditionNew;

  /// No description provided for @itemConditionLikeNew.
  ///
  /// In en, this message translates to:
  /// **'Like New'**
  String get itemConditionLikeNew;

  /// No description provided for @itemConditionGood.
  ///
  /// In en, this message translates to:
  /// **'Good'**
  String get itemConditionGood;

  /// No description provided for @itemConditionFair.
  ///
  /// In en, this message translates to:
  /// **'Fair'**
  String get itemConditionFair;

  /// No description provided for @itemConditionPoor.
  ///
  /// In en, this message translates to:
  /// **'Poor'**
  String get itemConditionPoor;

  /// No description provided for @itemDescriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get itemDescriptionLabel;

  /// No description provided for @itemDescriptionHint.
  ///
  /// In en, this message translates to:
  /// **'Age, how it was used, accessories included'**
  String get itemDescriptionHint;

  /// No description provided for @itemLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get itemLocationLabel;

  /// No description provided for @itemLocationChange.
  ///
  /// In en, this message translates to:
  /// **'Change location'**
  String get itemLocationChange;

  /// No description provided for @itemPriceLabel.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get itemPriceLabel;

  /// No description provided for @itemPriceNote.
  ///
  /// In en, this message translates to:
  /// **'Buyers can negotiate. You can accept, counter, or reject any offer.'**
  String get itemPriceNote;

  /// No description provided for @itemChooseListingPlan.
  ///
  /// In en, this message translates to:
  /// **'Choose Listing Plan'**
  String get itemChooseListingPlan;

  /// No description provided for @itemFillMissing.
  ///
  /// In en, this message translates to:
  /// **'Fill in the required fields to continue'**
  String get itemFillMissing;

  /// No description provided for @itemTitleRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a title for your item'**
  String get itemTitleRequired;

  /// No description provided for @itemCategoryRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get itemCategoryRequired;

  /// No description provided for @itemConditionRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose the condition of your item'**
  String get itemConditionRequired;

  /// No description provided for @itemDescriptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Describe your item'**
  String get itemDescriptionRequired;

  /// No description provided for @itemPriceInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid price'**
  String get itemPriceInvalid;

  /// No description provided for @itemPriceRequiredForIntent.
  ///
  /// In en, this message translates to:
  /// **'Enter the price for your option'**
  String get itemPriceRequiredForIntent;

  /// No description provided for @itemCategoryChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get itemCategoryChoose;

  /// No description provided for @itemCategoryChange.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get itemCategoryChange;

  /// No description provided for @itemCategoryPickerTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose category'**
  String get itemCategoryPickerTitle;

  /// No description provided for @itemCategorySearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search categories'**
  String get itemCategorySearchHint;

  /// No description provided for @itemCategorySearchMin.
  ///
  /// In en, this message translates to:
  /// **'Type at least 2 letters to search'**
  String get itemCategorySearchMin;

  /// No description provided for @itemCategoryNoResults.
  ///
  /// In en, this message translates to:
  /// **'No categories match'**
  String get itemCategoryNoResults;

  /// No description provided for @itemCategoryPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get itemCategoryPopular;

  /// No description provided for @itemCategoryMore.
  ///
  /// In en, this message translates to:
  /// **'More categories'**
  String get itemCategoryMore;

  /// No description provided for @itemCategoryAll.
  ///
  /// In en, this message translates to:
  /// **'All categories'**
  String get itemCategoryAll;

  /// No description provided for @itemCategoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This category is not available. Choose another one.'**
  String get itemCategoryUnavailable;

  /// No description provided for @itemSchemaFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the details for this category. Try again'**
  String get itemSchemaFailed;

  /// No description provided for @itemAboutTitle.
  ///
  /// In en, this message translates to:
  /// **'About this item'**
  String get itemAboutTitle;

  /// No description provided for @itemMoreDetails.
  ///
  /// In en, this message translates to:
  /// **'More details'**
  String get itemMoreDetails;

  /// No description provided for @itemMoreDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'Optional, but buyers like to know'**
  String get itemMoreDetailsHint;

  /// No description provided for @itemConditionNotesLabel.
  ///
  /// In en, this message translates to:
  /// **'Condition notes'**
  String get itemConditionNotesLabel;

  /// No description provided for @itemConditionNotesHint.
  ///
  /// In en, this message translates to:
  /// **'Scratches, repairs or missing parts. Write none if there are none.'**
  String get itemConditionNotesHint;

  /// No description provided for @itemConditionNotesRequired.
  ///
  /// In en, this message translates to:
  /// **'Describe the condition, or write that there are none'**
  String get itemConditionNotesRequired;

  /// No description provided for @itemNegotiableLabel.
  ///
  /// In en, this message translates to:
  /// **'Price is negotiable'**
  String get itemNegotiableLabel;

  /// No description provided for @itemNegotiableRequired.
  ///
  /// In en, this message translates to:
  /// **'Say whether the price can be negotiated'**
  String get itemNegotiableRequired;

  /// No description provided for @itemQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get itemQuantityLabel;

  /// No description provided for @itemQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity from 1 to 1000'**
  String get itemQuantityInvalid;

  /// No description provided for @itemYes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get itemYes;

  /// No description provided for @itemNo.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get itemNo;

  /// No description provided for @itemSelect.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get itemSelect;

  /// No description provided for @itemSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select date'**
  String get itemSelectDate;

  /// No description provided for @itemSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get itemSearch;

  /// No description provided for @itemDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get itemDone;

  /// No description provided for @itemOtherValueHint.
  ///
  /// In en, this message translates to:
  /// **'Or type your own'**
  String get itemOtherValueHint;

  /// No description provided for @itemListHint.
  ///
  /// In en, this message translates to:
  /// **'Separate with commas'**
  String get itemListHint;

  /// No description provided for @itemDimLength.
  ///
  /// In en, this message translates to:
  /// **'Length (cm)'**
  String get itemDimLength;

  /// No description provided for @itemDimWidth.
  ///
  /// In en, this message translates to:
  /// **'Width (cm)'**
  String get itemDimWidth;

  /// No description provided for @itemDimHeight.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get itemDimHeight;

  /// No description provided for @itemAddDetail.
  ///
  /// In en, this message translates to:
  /// **'Add detail'**
  String get itemAddDetail;

  /// No description provided for @itemDetailName.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get itemDetailName;

  /// No description provided for @itemDetailValue.
  ///
  /// In en, this message translates to:
  /// **'Value'**
  String get itemDetailValue;

  /// No description provided for @itemRemoveDetail.
  ///
  /// In en, this message translates to:
  /// **'Remove detail'**
  String get itemRemoveDetail;

  /// No description provided for @itemFieldRequired.
  ///
  /// In en, this message translates to:
  /// **'{field} is required'**
  String itemFieldRequired(String field);

  /// No description provided for @itemFieldInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid {field}'**
  String itemFieldInvalid(String field);

  /// No description provided for @itemAttributeError.
  ///
  /// In en, this message translates to:
  /// **'Check the details you entered and try again'**
  String get itemAttributeError;

  /// No description provided for @planDevBanner.
  ///
  /// In en, this message translates to:
  /// **'Plan is under revision until US-119'**
  String get planDevBanner;

  /// No description provided for @planScreenSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Boost your visibility and sell faster'**
  String get planScreenSubtitle;

  /// No description provided for @planValidityDays.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 day} other{{count} days}}'**
  String planValidityDays(int count);

  /// No description provided for @planValidityMonths.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 month} other{{count} months}}'**
  String planValidityMonths(int count);

  /// No description provided for @planValidityLabel.
  ///
  /// In en, this message translates to:
  /// **'{validity} validity'**
  String planValidityLabel(String validity);

  /// No description provided for @planSupportAiEmail.
  ///
  /// In en, this message translates to:
  /// **'AI + Email support'**
  String get planSupportAiEmail;

  /// No description provided for @planSupportAiEmailChat.
  ///
  /// In en, this message translates to:
  /// **'AI + Email + Chat (Human) support'**
  String get planSupportAiEmailChat;

  /// No description provided for @planSupportAiEmailChatCall.
  ///
  /// In en, this message translates to:
  /// **'AI + Email + Chat + On-call support'**
  String get planSupportAiEmailChatCall;

  /// No description provided for @planBadgePopular.
  ///
  /// In en, this message translates to:
  /// **'POPULAR'**
  String get planBadgePopular;

  /// No description provided for @planBadgeBestValue.
  ///
  /// In en, this message translates to:
  /// **'BEST VALUE'**
  String get planBadgeBestValue;

  /// No description provided for @planSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get planSelected;

  /// No description provided for @planFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get planFree;

  /// No description provided for @planOriginalPriceSemantics.
  ///
  /// In en, this message translates to:
  /// **'Original price {price}'**
  String planOriginalPriceSemantics(String price);

  /// No description provided for @planBreakdownTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment breakdown'**
  String get planBreakdownTitle;

  /// No description provided for @planBreakdownOriginal.
  ///
  /// In en, this message translates to:
  /// **'Original price'**
  String get planBreakdownOriginal;

  /// No description provided for @planBreakdownDiscount.
  ///
  /// In en, this message translates to:
  /// **'Discount ({percent}% off)'**
  String planBreakdownDiscount(int percent);

  /// No description provided for @planBreakdownGstIncluded.
  ///
  /// In en, this message translates to:
  /// **'GST included'**
  String get planBreakdownGstIncluded;

  /// No description provided for @planBreakdownGstAdded.
  ///
  /// In en, this message translates to:
  /// **'GST ({rate}%)'**
  String planBreakdownGstAdded(String rate);

  /// No description provided for @planBreakdownTotal.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get planBreakdownTotal;

  /// No description provided for @planInclusiveOfGst.
  ///
  /// In en, this message translates to:
  /// **'Inclusive of GST'**
  String get planInclusiveOfGst;

  /// No description provided for @planFreeNote.
  ///
  /// In en, this message translates to:
  /// **'No payment is needed for this plan.'**
  String get planFreeNote;

  /// No description provided for @planNoPlans.
  ///
  /// In en, this message translates to:
  /// **'No plans are available right now.'**
  String get planNoPlans;

  /// No description provided for @planReviewListing.
  ///
  /// In en, this message translates to:
  /// **'Review Listing'**
  String get planReviewListing;

  /// No description provided for @sellYourPhotos.
  ///
  /// In en, this message translates to:
  /// **'Your photos'**
  String get sellYourPhotos;

  /// No description provided for @itemAiGenerated.
  ///
  /// In en, this message translates to:
  /// **'AI generated'**
  String get itemAiGenerated;

  /// No description provided for @itemPleaseVerify.
  ///
  /// In en, this message translates to:
  /// **'Please verify'**
  String get itemPleaseVerify;

  /// No description provided for @sellAiAnalysing.
  ///
  /// In en, this message translates to:
  /// **'Analysing your photos'**
  String get sellAiAnalysing;

  /// No description provided for @sellAiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'AI Service is not available at this moment or your usage quota has exhausted, please do manual entry'**
  String get sellAiUnavailable;

  /// No description provided for @sellAiNotRecognised.
  ///
  /// In en, this message translates to:
  /// **'We could not recognise the item from your photos. Please fill in the details yourself.'**
  String get sellAiNotRecognised;

  /// No description provided for @restrictedComplianceTitle.
  ///
  /// In en, this message translates to:
  /// **'Before you continue'**
  String get restrictedComplianceTitle;

  /// No description provided for @restrictedBlockedTitle.
  ///
  /// In en, this message translates to:
  /// **'This item cannot be listed'**
  String get restrictedBlockedTitle;

  /// No description provided for @restrictedAgreeContinue.
  ///
  /// In en, this message translates to:
  /// **'Agree & Continue'**
  String get restrictedAgreeContinue;

  /// No description provided for @restrictedCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get restrictedCancel;

  /// No description provided for @restrictedGoBack.
  ///
  /// In en, this message translates to:
  /// **'Go Back'**
  String get restrictedGoBack;

  /// No description provided for @restrictedAppeal.
  ///
  /// In en, this message translates to:
  /// **'Appeal'**
  String get restrictedAppeal;

  /// No description provided for @restrictedAppealTitle.
  ///
  /// In en, this message translates to:
  /// **'Appeal this decision'**
  String get restrictedAppealTitle;

  /// No description provided for @restrictedAppealHint.
  ///
  /// In en, this message translates to:
  /// **'Tell us why this item is allowed'**
  String get restrictedAppealHint;

  /// No description provided for @restrictedAppealSend.
  ///
  /// In en, this message translates to:
  /// **'Send appeal'**
  String get restrictedAppealSend;

  /// No description provided for @restrictedAppealSent.
  ///
  /// In en, this message translates to:
  /// **'Appeal sent. We will review it.'**
  String get restrictedAppealSent;

  /// No description provided for @restrictedErrorItem.
  ///
  /// In en, this message translates to:
  /// **'This item cannot be listed. See prohibited items policy'**
  String get restrictedErrorItem;

  /// No description provided for @restrictedErrorSuspended.
  ///
  /// In en, this message translates to:
  /// **'Your account is suspended due to policy violations'**
  String get restrictedErrorSuspended;

  /// No description provided for @restrictedErrorUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Listing flagged for review. You\'ll be notified within 24 hours'**
  String get restrictedErrorUnderReview;

  /// No description provided for @restrictedErrorAppealDone.
  ///
  /// In en, this message translates to:
  /// **'You have already appealed this item'**
  String get restrictedErrorAppealDone;

  /// No description provided for @paymentTestTitle.
  ///
  /// In en, this message translates to:
  /// **'Test payment'**
  String get paymentTestTitle;

  /// No description provided for @paymentTestNote.
  ///
  /// In en, this message translates to:
  /// **'This is a test checkout. No money is charged.'**
  String get paymentTestNote;

  /// No description provided for @paymentTestAmount.
  ///
  /// In en, this message translates to:
  /// **'Amount: {amount}'**
  String paymentTestAmount(String amount);

  /// No description provided for @paymentTestPay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get paymentTestPay;

  /// No description provided for @paymentTestFail.
  ///
  /// In en, this message translates to:
  /// **'Fail'**
  String get paymentTestFail;

  /// No description provided for @paymentTestCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get paymentTestCancel;

  /// No description provided for @paymentConfirming.
  ///
  /// In en, this message translates to:
  /// **'We\'re confirming your payment'**
  String get paymentConfirming;

  /// No description provided for @paymentErrorGatewayUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Payments are not available at this moment, please try again later'**
  String get paymentErrorGatewayUnavailable;

  /// No description provided for @paymentErrorFailed.
  ///
  /// In en, this message translates to:
  /// **'Your payment did not go through. You have not been charged.'**
  String get paymentErrorFailed;

  /// No description provided for @paymentErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'We could not confirm your payment yet. We will keep checking.'**
  String get paymentErrorTimeout;

  /// No description provided for @reviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review & Publish'**
  String get reviewTitle;

  /// No description provided for @reviewSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Check everything before you publish'**
  String get reviewSubtitle;

  /// No description provided for @reviewItemSection.
  ///
  /// In en, this message translates to:
  /// **'Your item'**
  String get reviewItemSection;

  /// No description provided for @reviewPlanSection.
  ///
  /// In en, this message translates to:
  /// **'Your plan'**
  String get reviewPlanSection;

  /// No description provided for @reviewValidity.
  ///
  /// In en, this message translates to:
  /// **'Valid for {days} days'**
  String reviewValidity(int days);

  /// No description provided for @reviewListedPrice.
  ///
  /// In en, this message translates to:
  /// **'Listed price'**
  String get reviewListedPrice;

  /// No description provided for @reviewPaymentSection.
  ///
  /// In en, this message translates to:
  /// **'Payment summary'**
  String get reviewPaymentSection;

  /// No description provided for @reviewTrustTitle.
  ///
  /// In en, this message translates to:
  /// **'Trust & Safety review'**
  String get reviewTrustTitle;

  /// No description provided for @reviewTrustNote.
  ///
  /// In en, this message translates to:
  /// **'Every listing is checked before going live.'**
  String get reviewTrustNote;

  /// No description provided for @reviewApprovalNote.
  ///
  /// In en, this message translates to:
  /// **'Goes live after Trust & Safety approval'**
  String get reviewApprovalNote;

  /// No description provided for @reviewPay.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} & Publish'**
  String reviewPay(String amount);

  /// No description provided for @reviewPublish.
  ///
  /// In en, this message translates to:
  /// **'Publish'**
  String get reviewPublish;

  /// No description provided for @submittedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your listing is submitted'**
  String get submittedTitle;

  /// No description provided for @submittedReviewStatus.
  ///
  /// In en, this message translates to:
  /// **'Under Trust & Safety review'**
  String get submittedReviewStatus;

  /// No description provided for @submittedReviewTiming.
  ///
  /// In en, this message translates to:
  /// **'This may take a few minutes.'**
  String get submittedReviewTiming;

  /// No description provided for @submittedApprovalTitle.
  ///
  /// In en, this message translates to:
  /// **'Approved? You are live.'**
  String get submittedApprovalTitle;

  /// No description provided for @submittedApprovalMessage.
  ///
  /// In en, this message translates to:
  /// **'We publish your listing automatically.'**
  String get submittedApprovalMessage;

  /// No description provided for @submittedActionTitle.
  ///
  /// In en, this message translates to:
  /// **'Anything needed from you?'**
  String get submittedActionTitle;

  /// No description provided for @submittedActionMessage.
  ///
  /// In en, this message translates to:
  /// **'We will notify you if any action is required.'**
  String get submittedActionMessage;

  /// No description provided for @submittedPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview your listing'**
  String get submittedPreview;

  /// No description provided for @submittedHome.
  ///
  /// In en, this message translates to:
  /// **'Back to Home'**
  String get submittedHome;

  /// No description provided for @sellErrorIncomplete.
  ///
  /// In en, this message translates to:
  /// **'Complete all required fields before choosing a plan'**
  String get sellErrorIncomplete;

  /// No description provided for @sellErrorMaxListings.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached the maximum listing limit'**
  String get sellErrorMaxListings;

  /// No description provided for @planErrorNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This plan is not available for your listing'**
  String get planErrorNotAvailable;

  /// No description provided for @notifListingUnderReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing under review'**
  String get notifListingUnderReviewTitle;

  /// No description provided for @notifListingUnderReviewBody.
  ///
  /// In en, this message translates to:
  /// **'Payment received. Your listing is under review and will be checked within a few hours.'**
  String get notifListingUnderReviewBody;

  /// No description provided for @notifListingPublishedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your listing is live'**
  String get notifListingPublishedTitle;

  /// No description provided for @notifListingPublishedBody.
  ///
  /// In en, this message translates to:
  /// **'Your listing \"{title}\" is now live. Buyers can find it.'**
  String notifListingPublishedBody(String title);

  /// No description provided for @notifListingRevisionTitle.
  ///
  /// In en, this message translates to:
  /// **'Your listing needs changes'**
  String get notifListingRevisionTitle;

  /// No description provided for @notifListingRevisionBody.
  ///
  /// In en, this message translates to:
  /// **'Your listing \"{title}\" needs changes: {reason}. Update it and resubmit (review {attempt} of 3). You will not be charged again.'**
  String notifListingRevisionBody(String title, String reason, int attempt);

  /// No description provided for @notifListingRevisionEditBody.
  ///
  /// In en, this message translates to:
  /// **'Your listing \"{title}\" needs changes: {reason}. Update it and resubmit. You will not be charged again.'**
  String notifListingRevisionEditBody(String title, String reason);

  /// No description provided for @notifListingRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing not approved'**
  String get notifListingRejectedTitle;

  /// No description provided for @notifListingRejectedBody.
  ///
  /// In en, this message translates to:
  /// **'Your listing \"{title}\" was not approved after 3 reviews.'**
  String notifListingRejectedBody(String title);

  /// No description provided for @notifListingRejectedRefundBody.
  ///
  /// In en, this message translates to:
  /// **'Your listing \"{title}\" was not approved after 3 reviews. Your plan fee of ₹{amount} will be refunded.'**
  String notifListingRejectedRefundBody(String title, String amount);

  /// No description provided for @notifListingRefundTitle.
  ///
  /// In en, this message translates to:
  /// **'Refund is being processed'**
  String get notifListingRefundTitle;

  /// No description provided for @notifListingRefundBody.
  ///
  /// In en, this message translates to:
  /// **'Your refund of ₹{amount} for the listing plan is being processed.'**
  String notifListingRefundBody(String amount);

  /// No description provided for @notifListingPaymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment unsuccessful'**
  String get notifListingPaymentFailedTitle;

  /// No description provided for @notifListingPaymentFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Your payment was unsuccessful. Please try again or choose another plan.'**
  String get notifListingPaymentFailedBody;

  /// No description provided for @notifListingExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing expired'**
  String get notifListingExpiredTitle;

  /// No description provided for @notifListingExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'Your listing \"{title}\" has expired. Renew it to make it visible again.'**
  String notifListingExpiredBody(String title);

  /// No description provided for @notifListingRemovedTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing removed'**
  String get notifListingRemovedTitle;

  /// No description provided for @notifListingRemovedBody.
  ///
  /// In en, this message translates to:
  /// **'Your listing \"{title}\" was removed by JustQlic. Contact support for details.'**
  String notifListingRemovedBody(String title);

  /// No description provided for @notifListingNotFound.
  ///
  /// In en, this message translates to:
  /// **'This listing is no longer available'**
  String get notifListingNotFound;

  /// No description provided for @notifListingNotActionable.
  ///
  /// In en, this message translates to:
  /// **'This listing can no longer be changed here'**
  String get notifListingNotActionable;

  /// No description provided for @itemResubmitForReview.
  ///
  /// In en, this message translates to:
  /// **'Resubmit for review'**
  String get itemResubmitForReview;

  /// No description provided for @commonCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get commonCancel;

  /// No description provided for @myListingsTitle.
  ///
  /// In en, this message translates to:
  /// **'My Listings'**
  String get myListingsTitle;

  /// No description provided for @myListingsTotal.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 total listing} other{{count} total listings}}'**
  String myListingsTotal(int count);

  /// No description provided for @myListingsSummaryActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get myListingsSummaryActive;

  /// No description provided for @myListingsSummarySold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get myListingsSummarySold;

  /// No description provided for @myListingsSummaryViews.
  ///
  /// In en, this message translates to:
  /// **'Total Views'**
  String get myListingsSummaryViews;

  /// No description provided for @myListingsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get myListingsFilterAll;

  /// No description provided for @myListingsFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get myListingsFilterActive;

  /// No description provided for @myListingsFilterSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get myListingsFilterSold;

  /// No description provided for @myListingsPlan.
  ///
  /// In en, this message translates to:
  /// **'{name} plan'**
  String myListingsPlan(String name);

  /// No description provided for @myListingsBadgeActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get myListingsBadgeActive;

  /// No description provided for @myListingsBadgeSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get myListingsBadgeSold;

  /// No description provided for @myListingsBadgeDraft.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get myListingsBadgeDraft;

  /// No description provided for @myListingsBadgeProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing payment'**
  String get myListingsBadgeProcessing;

  /// No description provided for @myListingsBadgeUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get myListingsBadgeUnderReview;

  /// No description provided for @myListingsBadgeNeedsChanges.
  ///
  /// In en, this message translates to:
  /// **'Needs changes'**
  String get myListingsBadgeNeedsChanges;

  /// No description provided for @myListingsBadgeExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get myListingsBadgeExpired;

  /// No description provided for @myListingsBadgeRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get myListingsBadgeRejected;

  /// No description provided for @myListingsBadgeUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get myListingsBadgeUnavailable;

  /// No description provided for @myListingsBadgeOrderPlaced.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get myListingsBadgeOrderPlaced;

  /// No description provided for @myListingsViews.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 view} other{{count} views}}'**
  String myListingsViews(int count);

  /// No description provided for @myListingsChats.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 chat} other{{count} chats}}'**
  String myListingsChats(int count);

  /// No description provided for @myListingsUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled listing'**
  String get myListingsUntitled;

  /// No description provided for @myListingsEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit {title}'**
  String myListingsEdit(String title);

  /// No description provided for @myListingsDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete {title}'**
  String myListingsDelete(String title);

  /// No description provided for @myListingsCardLabel.
  ///
  /// In en, this message translates to:
  /// **'{title}, {price}, {status}'**
  String myListingsCardLabel(String title, String price, String status);

  /// No description provided for @myListingsEmptyAll.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t listed anything yet'**
  String get myListingsEmptyAll;

  /// No description provided for @myListingsEmptyActive.
  ///
  /// In en, this message translates to:
  /// **'You have no active listings'**
  String get myListingsEmptyActive;

  /// No description provided for @myListingsEmptySold.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t sold anything yet'**
  String get myListingsEmptySold;

  /// No description provided for @myListingsListItem.
  ///
  /// In en, this message translates to:
  /// **'List an item'**
  String get myListingsListItem;

  /// No description provided for @myListingsLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get myListingsLoadMore;

  /// No description provided for @myListingsDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this listing?'**
  String get myListingsDeleteTitle;

  /// No description provided for @myListingsDeleteBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" will be removed from your listings. The plan fee is not refunded.'**
  String myListingsDeleteBody(String title);

  /// No description provided for @myListingsDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get myListingsDeleteConfirm;

  /// No description provided for @myListingsDeleted.
  ///
  /// In en, this message translates to:
  /// **'Listing deleted'**
  String get myListingsDeleted;

  /// No description provided for @myListingsUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get myListingsUndo;

  /// No description provided for @myListingsOutcomeSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get myListingsOutcomeSold;

  /// No description provided for @myListingsOutcomeRented.
  ///
  /// In en, this message translates to:
  /// **'Rented'**
  String get myListingsOutcomeRented;

  /// No description provided for @myListingsOutcomeLeased.
  ///
  /// In en, this message translates to:
  /// **'Leased'**
  String get myListingsOutcomeLeased;

  /// No description provided for @myListingsMarkClosed.
  ///
  /// In en, this message translates to:
  /// **'Mark {title} as {outcome}'**
  String myListingsMarkClosed(String title, String outcome);

  /// No description provided for @myListingsCloseTitle.
  ///
  /// In en, this message translates to:
  /// **'Mark this property as {outcome}?'**
  String myListingsCloseTitle(String outcome);

  /// No description provided for @myListingsCloseBody.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" will be removed from search for good. This works for a deal made inside or outside JustQlic, and it cannot be undone.'**
  String myListingsCloseBody(String title);

  /// No description provided for @myListingsCloseConfirm.
  ///
  /// In en, this message translates to:
  /// **'Mark as {outcome}'**
  String myListingsCloseConfirm(String outcome);

  /// No description provided for @myListingsClosed.
  ///
  /// In en, this message translates to:
  /// **'Property marked as {outcome}'**
  String myListingsClosed(String outcome);

  /// No description provided for @myListingsSaleDetailsSoon.
  ///
  /// In en, this message translates to:
  /// **'Sale details are coming soon'**
  String get myListingsSaleDetailsSoon;

  /// No description provided for @myListingsPreview.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get myListingsPreview;

  /// No description provided for @myListingsPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Preview {title}'**
  String myListingsPreviewLabel(String title);

  /// No description provided for @previewTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing preview'**
  String get previewTitle;

  /// No description provided for @previewSaveUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Save is unavailable in preview'**
  String get previewSaveUnavailable;

  /// No description provided for @previewStatusDraft.
  ///
  /// In en, this message translates to:
  /// **'Not submitted yet. Only you can see this listing.'**
  String get previewStatusDraft;

  /// No description provided for @previewStatusProcessing.
  ///
  /// In en, this message translates to:
  /// **'We\'re confirming your payment. Only you can see this listing.'**
  String get previewStatusProcessing;

  /// No description provided for @previewStatusUnderReview.
  ///
  /// In en, this message translates to:
  /// **'We\'re reviewing your listing. Only you can see it until it\'s approved.'**
  String get previewStatusUnderReview;

  /// No description provided for @previewStatusNeedsChanges.
  ///
  /// In en, this message translates to:
  /// **'Changes are needed before this listing can go live.'**
  String get previewStatusNeedsChanges;

  /// No description provided for @previewStatusActive.
  ///
  /// In en, this message translates to:
  /// **'Your listing is visible to buyers.'**
  String get previewStatusActive;

  /// No description provided for @previewStatusSold.
  ///
  /// In en, this message translates to:
  /// **'This item has been sold.'**
  String get previewStatusSold;

  /// No description provided for @previewStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Your listing plan has ended. Buyers can no longer see it.'**
  String get previewStatusExpired;

  /// No description provided for @previewStatusRejected.
  ///
  /// In en, this message translates to:
  /// **'This listing was not approved.'**
  String get previewStatusRejected;

  /// No description provided for @previewStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This listing is not available to buyers.'**
  String get previewStatusUnavailable;

  /// No description provided for @previewStatusOrderPlaced.
  ///
  /// In en, this message translates to:
  /// **'A buyer has paid for this item and an order is placed.'**
  String get previewStatusOrderPlaced;

  /// No description provided for @previewReason.
  ///
  /// In en, this message translates to:
  /// **'Reason: {reason}'**
  String previewReason(String reason);

  /// No description provided for @previewOverview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get previewOverview;

  /// No description provided for @previewDetails.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get previewDetails;

  /// No description provided for @previewAbout.
  ///
  /// In en, this message translates to:
  /// **'About this item'**
  String get previewAbout;

  /// No description provided for @previewKeyDetails.
  ///
  /// In en, this message translates to:
  /// **'Key details'**
  String get previewKeyDetails;

  /// No description provided for @previewItemDetails.
  ///
  /// In en, this message translates to:
  /// **'Item details'**
  String get previewItemDetails;

  /// No description provided for @previewNotProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get previewNotProvided;

  /// No description provided for @previewNoAdditionalDetails.
  ///
  /// In en, this message translates to:
  /// **'No additional details'**
  String get previewNoAdditionalDetails;

  /// No description provided for @previewDetailsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Some details can\'t be shown right now. Try again in a moment.'**
  String get previewDetailsUnavailable;

  /// No description provided for @previewNegotiable.
  ///
  /// In en, this message translates to:
  /// **'Negotiable'**
  String get previewNegotiable;

  /// No description provided for @previewQuantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get previewQuantity;

  /// No description provided for @previewConditionNotes.
  ///
  /// In en, this message translates to:
  /// **'Condition notes'**
  String get previewConditionNotes;

  /// No description provided for @previewPlanBadge.
  ///
  /// In en, this message translates to:
  /// **'{plan} plan'**
  String previewPlanBadge(String plan);

  /// No description provided for @previewPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Photo {index} of {total}'**
  String previewPhotoLabel(int index, int total);

  /// No description provided for @previewEnlargePhoto.
  ///
  /// In en, this message translates to:
  /// **'Enlarge photo'**
  String get previewEnlargePhoto;

  /// No description provided for @previewNoPhoto.
  ///
  /// In en, this message translates to:
  /// **'No photo'**
  String get previewNoPhoto;

  /// No description provided for @previewPhotoFailed.
  ///
  /// In en, this message translates to:
  /// **'This photo could not be loaded'**
  String get previewPhotoFailed;

  /// No description provided for @previewBuyerActionsUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Buyer actions are unavailable in preview'**
  String get previewBuyerActionsUnavailable;

  /// No description provided for @previewChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get previewChat;

  /// No description provided for @previewCall.
  ///
  /// In en, this message translates to:
  /// **'Call'**
  String get previewCall;

  /// No description provided for @previewVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get previewVideo;

  /// No description provided for @previewMakeOffer.
  ///
  /// In en, this message translates to:
  /// **'Make an Offer'**
  String get previewMakeOffer;

  /// No description provided for @previewBuyNow.
  ///
  /// In en, this message translates to:
  /// **'Buy Now'**
  String get previewBuyNow;

  /// No description provided for @listingViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Listing details'**
  String get listingViewTitle;

  /// No description provided for @listingViewNotAvailable.
  ///
  /// In en, this message translates to:
  /// **'This listing is no longer available'**
  String get listingViewNotAvailable;

  /// No description provided for @listingViewSellerSuspended.
  ///
  /// In en, this message translates to:
  /// **'This seller\'s listings are not available right now'**
  String get listingViewSellerSuspended;

  /// No description provided for @listingViewSellerNotFound.
  ///
  /// In en, this message translates to:
  /// **'This seller could not be found'**
  String get listingViewSellerNotFound;

  /// No description provided for @listingViewPosted.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =0{Posted today} =1{Posted 1 day ago} other{Posted {days} days ago}}'**
  String listingViewPosted(int days);

  /// No description provided for @listingViewStartingFrom.
  ///
  /// In en, this message translates to:
  /// **'Starting from {price}'**
  String listingViewStartingFrom(String price);

  /// No description provided for @listingViewIntentSale.
  ///
  /// In en, this message translates to:
  /// **'For sale'**
  String get listingViewIntentSale;

  /// No description provided for @listingViewIntentRent.
  ///
  /// In en, this message translates to:
  /// **'For rent'**
  String get listingViewIntentRent;

  /// No description provided for @listingViewIntentLease.
  ///
  /// In en, this message translates to:
  /// **'For lease'**
  String get listingViewIntentLease;

  /// No description provided for @listingViewDescription.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get listingViewDescription;

  /// No description provided for @listingViewAskingPrice.
  ///
  /// In en, this message translates to:
  /// **'Asking price'**
  String get listingViewAskingPrice;

  /// No description provided for @listingViewRefreshPhotos.
  ///
  /// In en, this message translates to:
  /// **'Refresh photos'**
  String get listingViewRefreshPhotos;

  /// No description provided for @listingViewShowPhoto.
  ///
  /// In en, this message translates to:
  /// **'Show photo {index}'**
  String listingViewShowPhoto(int index);

  /// No description provided for @listingViewSeller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get listingViewSeller;

  /// No description provided for @listingViewSellerJoined.
  ///
  /// In en, this message translates to:
  /// **'Joined {date}'**
  String listingViewSellerJoined(String date);

  /// No description provided for @listingViewRating.
  ///
  /// In en, this message translates to:
  /// **'Rated {rating} out of 5, {count, plural, =1{1 review} other{{count} reviews}}'**
  String listingViewRating(String rating, int count);

  /// No description provided for @listingViewNoRating.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet'**
  String get listingViewNoRating;

  /// No description provided for @listingViewOtherListings.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No other listings} =1{1 other listing} other{{count} other listings}}'**
  String listingViewOtherListings(int count);

  /// No description provided for @listingViewViewSeller.
  ///
  /// In en, this message translates to:
  /// **'View Profile'**
  String get listingViewViewSeller;

  /// No description provided for @listingViewComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get listingViewComingSoon;

  /// No description provided for @listingViewOwnListing.
  ///
  /// In en, this message translates to:
  /// **'Your listing'**
  String get listingViewOwnListing;

  /// No description provided for @listingViewActionLabel.
  ///
  /// In en, this message translates to:
  /// **'{action}, {status}'**
  String listingViewActionLabel(String action, String status);

  /// No description provided for @sellerProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Seller profile'**
  String get sellerProfileTitle;

  /// No description provided for @sellerProfileListings.
  ///
  /// In en, this message translates to:
  /// **'Listings'**
  String get sellerProfileListings;

  /// No description provided for @sellerProfileReviews.
  ///
  /// In en, this message translates to:
  /// **'Reviews'**
  String get sellerProfileReviews;

  /// No description provided for @sellerProfileNoListings.
  ///
  /// In en, this message translates to:
  /// **'This seller has no other listings'**
  String get sellerProfileNoListings;

  /// No description provided for @sellerProfileReviewsSoon.
  ///
  /// In en, this message translates to:
  /// **'Seller reviews are coming soon'**
  String get sellerProfileReviewsSoon;

  /// No description provided for @sellerProfileNoReviews.
  ///
  /// In en, this message translates to:
  /// **'No reviews yet'**
  String get sellerProfileNoReviews;

  /// No description provided for @sellerProfileLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get sellerProfileLoadMore;

  /// No description provided for @sellErrorNotDeletable.
  ///
  /// In en, this message translates to:
  /// **'This listing can\'t be deleted right now. Try again after the review is done'**
  String get sellErrorNotDeletable;

  /// No description provided for @sellErrorNotClosable.
  ///
  /// In en, this message translates to:
  /// **'This property can\'t be marked as sold, rented or leased right now'**
  String get sellErrorNotClosable;

  /// No description provided for @sellErrorNotProperty.
  ///
  /// In en, this message translates to:
  /// **'Only a published property can be marked as sold, rented or leased'**
  String get sellErrorNotProperty;

  /// No description provided for @sellErrorCategoryLocked.
  ///
  /// In en, this message translates to:
  /// **'The category can\'t be changed after your listing has gone live'**
  String get sellErrorCategoryLocked;

  /// No description provided for @sellErrorMainPhoto.
  ///
  /// In en, this message translates to:
  /// **'The main photo can\'t be deleted'**
  String get sellErrorMainPhoto;

  /// No description provided for @sellErrorActiveOrder.
  ///
  /// In en, this message translates to:
  /// **'This listing has an active order and can\'t be deleted'**
  String get sellErrorActiveOrder;

  /// No description provided for @itemEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Listing'**
  String get itemEditTitle;

  /// No description provided for @itemEditSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your listing stays live unless a change needs a review'**
  String get itemEditSubtitle;

  /// No description provided for @itemSaveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get itemSaveChanges;

  /// No description provided for @itemCategoryLocked.
  ///
  /// In en, this message translates to:
  /// **'The category can\'t be changed after your listing has gone live'**
  String get itemCategoryLocked;

  /// No description provided for @itemPhotosLabel.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get itemPhotosLabel;

  /// No description provided for @itemPhotosAdd.
  ///
  /// In en, this message translates to:
  /// **'Add photos'**
  String get itemPhotosAdd;

  /// No description provided for @itemPhotosCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of 10'**
  String itemPhotosCount(int count);

  /// No description provided for @itemPhotosMinHint.
  ///
  /// In en, this message translates to:
  /// **'A listing needs at least 2 photos'**
  String get itemPhotosMinHint;

  /// No description provided for @itemPhotosAddedNote.
  ///
  /// In en, this message translates to:
  /// **'Added photos are checked before they go live'**
  String get itemPhotosAddedNote;

  /// No description provided for @itemEditSaved.
  ///
  /// In en, this message translates to:
  /// **'Changes saved'**
  String get itemEditSaved;

  /// No description provided for @itemEditSentForReview.
  ///
  /// In en, this message translates to:
  /// **'Sent for review. Your listing is hidden until it\'s approved'**
  String get itemEditSentForReview;

  /// No description provided for @remoderationTitle.
  ///
  /// In en, this message translates to:
  /// **'This change needs a review'**
  String get remoderationTitle;

  /// No description provided for @remoderationBody.
  ///
  /// In en, this message translates to:
  /// **'Your listing will be hidden until it\'s reviewed again.'**
  String get remoderationBody;

  /// No description provided for @remoderationPlanRuns.
  ///
  /// In en, this message translates to:
  /// **'Your plan keeps running meanwhile.'**
  String get remoderationPlanRuns;

  /// No description provided for @remoderationReasonPrice.
  ///
  /// In en, this message translates to:
  /// **'The price is more than 20% away from the approved price'**
  String get remoderationReasonPrice;

  /// No description provided for @remoderationReasonContent.
  ///
  /// In en, this message translates to:
  /// **'The new text needs a look from our team'**
  String get remoderationReasonContent;

  /// No description provided for @remoderationReasonPhotos.
  ///
  /// In en, this message translates to:
  /// **'You added photos'**
  String get remoderationReasonPhotos;

  /// No description provided for @remoderationConfirm.
  ///
  /// In en, this message translates to:
  /// **'Save and send for review'**
  String get remoderationConfirm;

  /// No description provided for @remoderationCancel.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get remoderationCancel;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your preferred language'**
  String get languageSubtitle;

  /// No description provided for @languageSave.
  ///
  /// In en, this message translates to:
  /// **'Save Language Preference'**
  String get languageSave;

  /// No description provided for @languageNameEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageNameEnglish;

  /// No description provided for @languageNameHindi.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get languageNameHindi;

  /// No description provided for @languageSelected.
  ///
  /// In en, this message translates to:
  /// **'{name}, selected'**
  String languageSelected(String name);

  /// No description provided for @languageChipLabel.
  ///
  /// In en, this message translates to:
  /// **'Language, {name}'**
  String languageChipLabel(String name);

  /// No description provided for @languageSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get languageSheetTitle;

  /// No description provided for @searchTitle.
  ///
  /// In en, this message translates to:
  /// **'Search items'**
  String get searchTitle;

  /// No description provided for @searchFieldHint.
  ///
  /// In en, this message translates to:
  /// **'Search for items'**
  String get searchFieldHint;

  /// No description provided for @searchFieldLabel.
  ///
  /// In en, this message translates to:
  /// **'Search for items'**
  String get searchFieldLabel;

  /// No description provided for @searchClearText.
  ///
  /// In en, this message translates to:
  /// **'Clear search text'**
  String get searchClearText;

  /// No description provided for @searchFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get searchFilters;

  /// No description provided for @searchFiltersApplied.
  ///
  /// In en, this message translates to:
  /// **'Filters, {count} applied'**
  String searchFiltersApplied(int count);

  /// No description provided for @searchPopularCategories.
  ///
  /// In en, this message translates to:
  /// **'Popular categories'**
  String get searchPopularCategories;

  /// No description provided for @searchBrowseAll.
  ///
  /// In en, this message translates to:
  /// **'Browse all categories'**
  String get searchBrowseAll;

  /// No description provided for @searchStartHint.
  ///
  /// In en, this message translates to:
  /// **'Type what you are looking for, or pick a category'**
  String get searchStartHint;

  /// No description provided for @searchCategoriesTitle.
  ///
  /// In en, this message translates to:
  /// **'Browse categories'**
  String get searchCategoriesTitle;

  /// No description provided for @searchMoreCategories.
  ///
  /// In en, this message translates to:
  /// **'More categories'**
  String get searchMoreCategories;

  /// No description provided for @searchViewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get searchViewAll;

  /// No description provided for @searchCategoriesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No more categories'**
  String get searchCategoriesEmpty;

  /// No description provided for @searchCategoriesPopular.
  ///
  /// In en, this message translates to:
  /// **'Popular'**
  String get searchCategoriesPopular;

  /// No description provided for @searchCategoriesOthers.
  ///
  /// In en, this message translates to:
  /// **'Others'**
  String get searchCategoriesOthers;

  /// No description provided for @searchViewAllIn.
  ///
  /// In en, this message translates to:
  /// **'View all in {name}'**
  String searchViewAllIn(String name);

  /// No description provided for @searchCategoriesFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load categories. Try again'**
  String get searchCategoriesFailed;

  /// No description provided for @searchResultsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item found} other{{count} items found}}'**
  String searchResultsCount(int count);

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'No items found. Try different keywords'**
  String get searchNoResults;

  /// No description provided for @searchNoResultsFilters.
  ///
  /// In en, this message translates to:
  /// **'No items match your filters. Try fewer filters'**
  String get searchNoResultsFilters;

  /// No description provided for @searchClearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get searchClearFilters;

  /// No description provided for @searchLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load more items. Tap to try again'**
  String get searchLoadMoreFailed;

  /// No description provided for @searchStartingFrom.
  ///
  /// In en, this message translates to:
  /// **'Starting from'**
  String get searchStartingFrom;

  /// No description provided for @searchFeatured.
  ///
  /// In en, this message translates to:
  /// **'Featured'**
  String get searchFeatured;

  /// No description provided for @searchErrorTooLong.
  ///
  /// In en, this message translates to:
  /// **'Search text is too long'**
  String get searchErrorTooLong;

  /// No description provided for @searchErrorPriceRange.
  ///
  /// In en, this message translates to:
  /// **'Minimum price cannot be above maximum price'**
  String get searchErrorPriceRange;

  /// No description provided for @searchErrorInvalidFilters.
  ///
  /// In en, this message translates to:
  /// **'Invalid filter combination'**
  String get searchErrorInvalidFilters;

  /// No description provided for @searchErrorIntentRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose Buy, Rent or Lease'**
  String get searchErrorIntentRequired;

  /// No description provided for @searchErrorIntentNotSupported.
  ///
  /// In en, this message translates to:
  /// **'This option is not available for this property type'**
  String get searchErrorIntentNotSupported;

  /// No description provided for @searchErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Search is not available right now. Try again'**
  String get searchErrorUnavailable;

  /// No description provided for @searchErrorRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many searches. Wait a moment and try again'**
  String get searchErrorRateLimit;

  /// No description provided for @searchErrorCategoryUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This category is not available'**
  String get searchErrorCategoryUnavailable;

  /// No description provided for @searchIntentTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose Buy, Rent or Lease'**
  String get searchIntentTitle;

  /// No description provided for @searchIntentPrompt.
  ///
  /// In en, this message translates to:
  /// **'Choose Buy, Rent or Lease to see properties'**
  String get searchIntentPrompt;

  /// No description provided for @searchIntentChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose'**
  String get searchIntentChoose;

  /// No description provided for @searchIntentBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get searchIntentBuy;

  /// No description provided for @searchIntentRent.
  ///
  /// In en, this message translates to:
  /// **'Rent'**
  String get searchIntentRent;

  /// No description provided for @searchIntentLease.
  ///
  /// In en, this message translates to:
  /// **'Lease'**
  String get searchIntentLease;

  /// No description provided for @searchIntentChange.
  ///
  /// In en, this message translates to:
  /// **'{intent}. Change'**
  String searchIntentChange(String intent);

  /// No description provided for @searchSuggestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Search suggestions'**
  String get searchSuggestionsLabel;

  /// No description provided for @searchSuggestionListingLabel.
  ///
  /// In en, this message translates to:
  /// **'Search for {text}'**
  String searchSuggestionListingLabel(String text);

  /// No description provided for @searchSuggestionCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Browse category {name}'**
  String searchSuggestionCategoryLabel(String name);

  /// No description provided for @searchSuggestionCategoryTag.
  ///
  /// In en, this message translates to:
  /// **'in Category'**
  String get searchSuggestionCategoryTag;

  /// No description provided for @filterTitle.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get filterTitle;

  /// No description provided for @filterReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get filterReset;

  /// No description provided for @filterApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get filterApply;

  /// No description provided for @filterClose.
  ///
  /// In en, this message translates to:
  /// **'Close filters'**
  String get filterClose;

  /// No description provided for @filterSortTitle.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get filterSortTitle;

  /// No description provided for @filterSortRelevance.
  ///
  /// In en, this message translates to:
  /// **'Most relevant'**
  String get filterSortRelevance;

  /// No description provided for @filterSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest first'**
  String get filterSortNewest;

  /// No description provided for @filterSortPriceAsc.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get filterSortPriceAsc;

  /// No description provided for @filterSortPriceDesc.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get filterSortPriceDesc;

  /// No description provided for @filterPriceTitle.
  ///
  /// In en, this message translates to:
  /// **'Price (₹)'**
  String get filterPriceTitle;

  /// No description provided for @filterPriceMin.
  ///
  /// In en, this message translates to:
  /// **'Minimum price'**
  String get filterPriceMin;

  /// No description provided for @filterPriceMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum price'**
  String get filterPriceMax;

  /// No description provided for @filterConditionTitle.
  ///
  /// In en, this message translates to:
  /// **'Condition'**
  String get filterConditionTitle;

  /// No description provided for @filterLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get filterLocationTitle;

  /// No description provided for @filterCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get filterCity;

  /// No description provided for @filterClearState.
  ///
  /// In en, this message translates to:
  /// **'Clear state'**
  String get filterClearState;

  /// No description provided for @filterRangeMin.
  ///
  /// In en, this message translates to:
  /// **'{label}, minimum'**
  String filterRangeMin(String label);

  /// No description provided for @filterRangeMax.
  ///
  /// In en, this message translates to:
  /// **'{label}, maximum'**
  String filterRangeMax(String label);

  /// No description provided for @filterRangeAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available: {min} to {max}'**
  String filterRangeAvailable(String min, String max);

  /// No description provided for @filterRangeError.
  ///
  /// In en, this message translates to:
  /// **'Minimum cannot be above maximum'**
  String get filterRangeError;

  /// No description provided for @filterBucketLabel.
  ///
  /// In en, this message translates to:
  /// **'{label} ({count})'**
  String filterBucketLabel(String label, int count);

  /// No description provided for @voiceButtonLabel.
  ///
  /// In en, this message translates to:
  /// **'Search by voice'**
  String get voiceButtonLabel;

  /// No description provided for @voiceNoticeTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice search'**
  String get voiceNoticeTitle;

  /// No description provided for @voiceNoticeBody.
  ///
  /// In en, this message translates to:
  /// **'Your phone\'s speech service turns your voice into text. Depending on your phone and language, it may send your voice to Apple or Google to do this. JustQlic does not record or keep your voice.'**
  String get voiceNoticeBody;

  /// No description provided for @voiceContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get voiceContinue;

  /// No description provided for @voiceNotNow.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get voiceNotNow;

  /// No description provided for @voicePanelTitle.
  ///
  /// In en, this message translates to:
  /// **'Voice search'**
  String get voicePanelTitle;

  /// No description provided for @voiceStarting.
  ///
  /// In en, this message translates to:
  /// **'Getting ready to listen…'**
  String get voiceStarting;

  /// No description provided for @voiceListening.
  ///
  /// In en, this message translates to:
  /// **'Listening…'**
  String get voiceListening;

  /// No description provided for @voiceStop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get voiceStop;

  /// No description provided for @voiceCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get voiceCancel;

  /// No description provided for @voiceTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get voiceTryAgain;

  /// No description provided for @voiceOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get voiceOpenSettings;

  /// No description provided for @voiceSwitchLanguage.
  ///
  /// In en, this message translates to:
  /// **'Switch language'**
  String get voiceSwitchLanguage;

  /// No description provided for @voiceTypeInstead.
  ///
  /// In en, this message translates to:
  /// **'Type instead'**
  String get voiceTypeInstead;

  /// No description provided for @voiceEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get voiceEnglish;

  /// No description provided for @voiceHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get voiceHindi;

  /// No description provided for @voicePermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Microphone or speech permission was not granted. You can try again or type your search.'**
  String get voicePermissionDenied;

  /// No description provided for @voicePermissionBlocked.
  ///
  /// In en, this message translates to:
  /// **'Microphone or speech access is blocked. Allow it in your phone settings, or type your search.'**
  String get voicePermissionBlocked;

  /// No description provided for @voiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is not available on this phone. You can type your search instead.'**
  String get voiceUnavailable;

  /// No description provided for @voiceLanguageUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is not available in this language on this phone.'**
  String get voiceLanguageUnavailable;

  /// No description provided for @voiceNoSpeech.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t catch that. Try again or type your search.'**
  String get voiceNoSpeech;

  /// No description provided for @voiceNetworkRequired.
  ///
  /// In en, this message translates to:
  /// **'This language needs a network connection or an installed speech pack.'**
  String get voiceNetworkRequired;

  /// No description provided for @voiceBusy.
  ///
  /// In en, this message translates to:
  /// **'The microphone is busy. Try again when it is available.'**
  String get voiceBusy;

  /// No description provided for @savedSearchesTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved searches'**
  String get savedSearchesTitle;

  /// No description provided for @savedSearchesEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved searches yet'**
  String get savedSearchesEmpty;

  /// No description provided for @savedSearchesEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Search for something, then tap Save search to get a daily alert about new items.'**
  String get savedSearchesEmptyHint;

  /// No description provided for @savedSearchesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your saved searches. Try again'**
  String get savedSearchesLoadFailed;

  /// No description provided for @savedSearchAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get savedSearchAlerts;

  /// No description provided for @savedSearchAlertsFor.
  ///
  /// In en, this message translates to:
  /// **'Alerts for {name}'**
  String savedSearchAlertsFor(String name);

  /// No description provided for @savedSearchAlertsFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to change alerts. Try again'**
  String get savedSearchAlertsFailed;

  /// No description provided for @savedSearchDeleteLabel.
  ///
  /// In en, this message translates to:
  /// **'Delete saved search {name}'**
  String savedSearchDeleteLabel(String name);

  /// No description provided for @savedSearchDeleted.
  ///
  /// In en, this message translates to:
  /// **'Saved search deleted'**
  String get savedSearchDeleted;

  /// No description provided for @savedSearchUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get savedSearchUndo;

  /// No description provided for @savedSearchDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete the saved search. It was put back'**
  String get savedSearchDeleteFailed;

  /// No description provided for @savedSearchInvalid.
  ///
  /// In en, this message translates to:
  /// **'Search criteria no longer valid'**
  String get savedSearchInvalid;

  /// No description provided for @savedSearchOpenLabel.
  ///
  /// In en, this message translates to:
  /// **'Open saved search {name}'**
  String savedSearchOpenLabel(String name);

  /// No description provided for @savedSearchSave.
  ///
  /// In en, this message translates to:
  /// **'Save search'**
  String get savedSearchSave;

  /// No description provided for @savedSearchSaved.
  ///
  /// In en, this message translates to:
  /// **'Search saved. You will get a daily alert about new items'**
  String get savedSearchSaved;

  /// No description provided for @savedSearchAlreadySaved.
  ///
  /// In en, this message translates to:
  /// **'Already saved'**
  String get savedSearchAlreadySaved;

  /// No description provided for @savedSearchLimit.
  ///
  /// In en, this message translates to:
  /// **'Maximum {count} saved searches allowed'**
  String savedSearchLimit(int count);

  /// No description provided for @savedSearchLimitUnknown.
  ///
  /// In en, this message translates to:
  /// **'You have reached the maximum number of saved searches'**
  String get savedSearchLimitUnknown;

  /// No description provided for @savedSearchSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to save this search. Try again'**
  String get savedSearchSaveFailed;

  /// No description provided for @savedSearchNotFound.
  ///
  /// In en, this message translates to:
  /// **'This saved search no longer exists'**
  String get savedSearchNotFound;

  /// No description provided for @savedSearchViewAll.
  ///
  /// In en, this message translates to:
  /// **'View saved searches'**
  String get savedSearchViewAll;

  /// No description provided for @savedSearchSummaryPrice.
  ///
  /// In en, this message translates to:
  /// **'₹{min} – ₹{max}'**
  String savedSearchSummaryPrice(String min, String max);

  /// No description provided for @savedSearchSummaryPriceFrom.
  ///
  /// In en, this message translates to:
  /// **'From ₹{min}'**
  String savedSearchSummaryPriceFrom(String min);

  /// No description provided for @savedSearchSummaryPriceUpTo.
  ///
  /// In en, this message translates to:
  /// **'Up to ₹{max}'**
  String savedSearchSummaryPriceUpTo(String max);

  /// No description provided for @savedSearchSummaryFilters.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 filter} other{{count} filters}}'**
  String savedSearchSummaryFilters(int count);

  /// No description provided for @notifSavedSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'New matches for your saved search'**
  String get notifSavedSearchTitle;

  /// No description provided for @notifSavedSearchBody.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 new item matches \"{name}\"} other{{count} new items match \"{name}\"}}'**
  String notifSavedSearchBody(int count, String name);

  /// No description provided for @notifSavedSearchAndMore.
  ///
  /// In en, this message translates to:
  /// **'and more'**
  String get notifSavedSearchAndMore;

  /// No description provided for @notifSavedListingTitle.
  ///
  /// In en, this message translates to:
  /// **'A saved item is no longer available'**
  String get notifSavedListingTitle;

  /// No description provided for @notifSavedListingSold.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" has been sold.'**
  String notifSavedListingSold(String title);

  /// No description provided for @notifSavedListingExpired.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" has expired.'**
  String notifSavedListingExpired(String title);

  /// No description provided for @notifSavedListingRemoved.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" has been removed.'**
  String notifSavedListingRemoved(String title);

  /// No description provided for @notifSavedListingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'\"{title}\" is no longer available.'**
  String notifSavedListingUnavailable(String title);

  /// No description provided for @savedItemsTitle.
  ///
  /// In en, this message translates to:
  /// **'Saved items'**
  String get savedItemsTitle;

  /// No description provided for @savedItemsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No saved items yet'**
  String get savedItemsEmpty;

  /// No description provided for @savedItemsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on a listing to keep it here.'**
  String get savedItemsEmptyHint;

  /// No description provided for @savedItemsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your saved items. Try again'**
  String get savedItemsLoadFailed;

  /// No description provided for @savedItemsLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load more items. Try again'**
  String get savedItemsLoadMoreFailed;

  /// No description provided for @savedItemNoLongerAvailable.
  ///
  /// In en, this message translates to:
  /// **'No longer available'**
  String get savedItemNoLongerAvailable;

  /// No description provided for @savedItemUnderReview.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get savedItemUnderReview;

  /// No description provided for @savedItemRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove from saved'**
  String get savedItemRemove;

  /// No description provided for @savedItemRemoveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to remove this item. Try again'**
  String get savedItemRemoveFailed;

  /// No description provided for @savedItemSave.
  ///
  /// In en, this message translates to:
  /// **'Save listing'**
  String get savedItemSave;

  /// No description provided for @savedItemSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to update your saved items. Try again'**
  String get savedItemSaveFailed;

  /// No description provided for @savedItemLimit.
  ///
  /// In en, this message translates to:
  /// **'Maximum {count} saved items reached. Remove some to add more'**
  String savedItemLimit(int count);

  /// No description provided for @savedItemLimitUnknown.
  ///
  /// In en, this message translates to:
  /// **'You have reached the maximum number of saved items. Remove some to add more'**
  String get savedItemLimitUnknown;

  /// No description provided for @savedItemUnavailableNow.
  ///
  /// In en, this message translates to:
  /// **'This listing is no longer available'**
  String get savedItemUnavailableNow;

  /// No description provided for @profileBlockedUsers.
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get profileBlockedUsers;

  /// No description provided for @blockedUsersTitle.
  ///
  /// In en, this message translates to:
  /// **'Blocked users'**
  String get blockedUsersTitle;

  /// No description provided for @blockedUsersEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t blocked anyone'**
  String get blockedUsersEmpty;

  /// No description provided for @blockedUsersEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'People you block can\'t contact you, and you can\'t contact them.'**
  String get blockedUsersEmptyHint;

  /// No description provided for @blockedUsersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your blocked users. Try again'**
  String get blockedUsersLoadFailed;

  /// No description provided for @blockedUsersLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load more users. Try again'**
  String get blockedUsersLoadMoreFailed;

  /// No description provided for @blockedUserUnblock.
  ///
  /// In en, this message translates to:
  /// **'Unblock'**
  String get blockedUserUnblock;

  /// No description provided for @blockedUserUnblockLabel.
  ///
  /// In en, this message translates to:
  /// **'Unblock {name}'**
  String blockedUserUnblockLabel(String name);

  /// No description provided for @blockedUserUnblocked.
  ///
  /// In en, this message translates to:
  /// **'User unblocked'**
  String get blockedUserUnblocked;

  /// No description provided for @blockedUserUnblockFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to unblock this user. Try again'**
  String get blockedUserUnblockFailed;

  /// No description provided for @userSafetyMenu.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get userSafetyMenu;

  /// No description provided for @blockUserAction.
  ///
  /// In en, this message translates to:
  /// **'Block user'**
  String get blockUserAction;

  /// No description provided for @reportUserAction.
  ///
  /// In en, this message translates to:
  /// **'Report user'**
  String get reportUserAction;

  /// No description provided for @blockUserTitle.
  ///
  /// In en, this message translates to:
  /// **'Block this user?'**
  String get blockUserTitle;

  /// No description provided for @blockUserMessage.
  ///
  /// In en, this message translates to:
  /// **'They won\'t be able to message, call or make offers to you, and you won\'t be able to contact them. Existing orders and accepted prices stay as they are. You can unblock them any time from Profile > Blocked users.'**
  String get blockUserMessage;

  /// No description provided for @blockUserConfirm.
  ///
  /// In en, this message translates to:
  /// **'Block'**
  String get blockUserConfirm;

  /// No description provided for @blockUserDone.
  ///
  /// In en, this message translates to:
  /// **'User blocked'**
  String get blockUserDone;

  /// No description provided for @blockUserFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to block this user. Try again'**
  String get blockUserFailed;

  /// No description provided for @reportSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Report this user'**
  String get reportSheetTitle;

  /// No description provided for @reportSheetSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Tell us what happened. Your report is private and the user won\'t be told.'**
  String get reportSheetSubtitle;

  /// No description provided for @reportReasonSpam.
  ///
  /// In en, this message translates to:
  /// **'Spam'**
  String get reportReasonSpam;

  /// No description provided for @reportReasonHarassment.
  ///
  /// In en, this message translates to:
  /// **'Harassment'**
  String get reportReasonHarassment;

  /// No description provided for @reportReasonScamOrFraud.
  ///
  /// In en, this message translates to:
  /// **'Scam or fraud'**
  String get reportReasonScamOrFraud;

  /// No description provided for @reportReasonInappropriateContent.
  ///
  /// In en, this message translates to:
  /// **'Inappropriate content'**
  String get reportReasonInappropriateContent;

  /// No description provided for @reportReasonOffensiveBehaviour.
  ///
  /// In en, this message translates to:
  /// **'Offensive behaviour'**
  String get reportReasonOffensiveBehaviour;

  /// No description provided for @reportReasonSharingContactDetails.
  ///
  /// In en, this message translates to:
  /// **'Sharing contact details'**
  String get reportReasonSharingContactDetails;

  /// No description provided for @reportReasonOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get reportReasonOther;

  /// No description provided for @reportDetailsLabel.
  ///
  /// In en, this message translates to:
  /// **'Add details (optional)'**
  String get reportDetailsLabel;

  /// No description provided for @reportDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'What did they do?'**
  String get reportDetailsHint;

  /// No description provided for @reportSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit report'**
  String get reportSubmit;

  /// No description provided for @reportDone.
  ///
  /// In en, this message translates to:
  /// **'Thanks. We\'ve received your report'**
  String get reportDone;

  /// No description provided for @reportFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to send your report. Try again'**
  String get reportFailed;

  /// No description provided for @reportRateLimited.
  ///
  /// In en, this message translates to:
  /// **'You\'ve reached today\'s report limit. Try again tomorrow'**
  String get reportRateLimited;

  /// No description provided for @reportTargetMissing.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find what you tried to report'**
  String get reportTargetMissing;

  /// No description provided for @chatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Messages'**
  String get chatsTitle;

  /// No description provided for @chatsSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search conversations...'**
  String get chatsSearchHint;

  /// No description provided for @chatsSearchLabel.
  ///
  /// In en, this message translates to:
  /// **'Search conversations'**
  String get chatsSearchLabel;

  /// No description provided for @chatsFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get chatsFilterAll;

  /// No description provided for @chatsFilterBuying.
  ///
  /// In en, this message translates to:
  /// **'Buying'**
  String get chatsFilterBuying;

  /// No description provided for @chatsFilterSelling.
  ///
  /// In en, this message translates to:
  /// **'Selling'**
  String get chatsFilterSelling;

  /// No description provided for @chatsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No conversations yet'**
  String get chatsEmpty;

  /// No description provided for @chatsEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Start from a listing.'**
  String get chatsEmptyHint;

  /// No description provided for @chatsNoResults.
  ///
  /// In en, this message translates to:
  /// **'No conversations match your search'**
  String get chatsNoResults;

  /// No description provided for @chatsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your conversations. Try again'**
  String get chatsLoadFailed;

  /// No description provided for @chatsLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load more conversations. Try again'**
  String get chatsLoadMoreFailed;

  /// No description provided for @chatTagBuying.
  ///
  /// In en, this message translates to:
  /// **'Buying'**
  String get chatTagBuying;

  /// No description provided for @chatTagSelling.
  ///
  /// In en, this message translates to:
  /// **'Selling'**
  String get chatTagSelling;

  /// No description provided for @chatAgoNow.
  ///
  /// In en, this message translates to:
  /// **'Just now'**
  String get chatAgoNow;

  /// No description provided for @chatAgoMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count}m ago'**
  String chatAgoMinutes(int count);

  /// No description provided for @chatAgoHours.
  ///
  /// In en, this message translates to:
  /// **'{count}h ago'**
  String chatAgoHours(int count);

  /// No description provided for @chatAgoDays.
  ///
  /// In en, this message translates to:
  /// **'{count}d ago'**
  String chatAgoDays(int count);

  /// No description provided for @chatRowLabel.
  ///
  /// In en, this message translates to:
  /// **'{name}, about {listing}. {preview}. {time}'**
  String chatRowLabel(String name, String listing, String preview, String time);

  /// No description provided for @chatUnreadLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} unread'**
  String chatUnreadLabel(int count);

  /// No description provided for @chatPreviewPhoto.
  ///
  /// In en, this message translates to:
  /// **'Photo'**
  String get chatPreviewPhoto;

  /// No description provided for @chatPreviewYou.
  ///
  /// In en, this message translates to:
  /// **'You: {text}'**
  String chatPreviewYou(String text);

  /// No description provided for @chatPreviewNone.
  ///
  /// In en, this message translates to:
  /// **'No messages yet'**
  String get chatPreviewNone;

  /// No description provided for @chatThreadLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this conversation. Try again'**
  String get chatThreadLoadFailed;

  /// No description provided for @chatThreadEmpty.
  ///
  /// In en, this message translates to:
  /// **'Say hello to start the conversation'**
  String get chatThreadEmpty;

  /// No description provided for @callTitleVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice call'**
  String get callTitleVoice;

  /// No description provided for @callTitleVideo.
  ///
  /// In en, this message translates to:
  /// **'Video call'**
  String get callTitleVideo;

  /// No description provided for @callKindVoice.
  ///
  /// In en, this message translates to:
  /// **'voice call'**
  String get callKindVoice;

  /// No description provided for @callKindVideo.
  ///
  /// In en, this message translates to:
  /// **'video call'**
  String get callKindVideo;

  /// No description provided for @callCalling.
  ///
  /// In en, this message translates to:
  /// **'Calling…'**
  String get callCalling;

  /// No description provided for @callIncomingVoice.
  ///
  /// In en, this message translates to:
  /// **'Incoming voice call'**
  String get callIncomingVoice;

  /// No description provided for @callIncomingVideo.
  ///
  /// In en, this message translates to:
  /// **'Incoming video call'**
  String get callIncomingVideo;

  /// No description provided for @callAboutListing.
  ///
  /// In en, this message translates to:
  /// **'About {title}'**
  String callAboutListing(String title);

  /// No description provided for @callNotRecorded.
  ///
  /// In en, this message translates to:
  /// **'This call is not recorded'**
  String get callNotRecorded;

  /// No description provided for @callAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get callAccept;

  /// No description provided for @callDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get callDecline;

  /// No description provided for @callCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get callCancel;

  /// No description provided for @callEnd.
  ///
  /// In en, this message translates to:
  /// **'End call'**
  String get callEnd;

  /// No description provided for @callMute.
  ///
  /// In en, this message translates to:
  /// **'Mute'**
  String get callMute;

  /// No description provided for @callUnmute.
  ///
  /// In en, this message translates to:
  /// **'Unmute'**
  String get callUnmute;

  /// No description provided for @callSpeaker.
  ///
  /// In en, this message translates to:
  /// **'Speaker'**
  String get callSpeaker;

  /// No description provided for @callEarpiece.
  ///
  /// In en, this message translates to:
  /// **'Earpiece'**
  String get callEarpiece;

  /// No description provided for @callCameraOn.
  ///
  /// In en, this message translates to:
  /// **'Turn camera on'**
  String get callCameraOn;

  /// No description provided for @callCameraOff.
  ///
  /// In en, this message translates to:
  /// **'Turn camera off'**
  String get callCameraOff;

  /// No description provided for @callFlipCamera.
  ///
  /// In en, this message translates to:
  /// **'Flip camera'**
  String get callFlipCamera;

  /// No description provided for @callReport.
  ///
  /// In en, this message translates to:
  /// **'Report'**
  String get callReport;

  /// No description provided for @callConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting…'**
  String get callConnecting;

  /// No description provided for @callReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get callReconnecting;

  /// No description provided for @callWaitingFor.
  ///
  /// In en, this message translates to:
  /// **'Waiting for {name} to join…'**
  String callWaitingFor(String name);

  /// No description provided for @callConnectionLost.
  ///
  /// In en, this message translates to:
  /// **'The connection was lost. End the call and try again.'**
  String get callConnectionLost;

  /// No description provided for @callQualityExcellent.
  ///
  /// In en, this message translates to:
  /// **'Excellent connection'**
  String get callQualityExcellent;

  /// No description provided for @callQualityGood.
  ///
  /// In en, this message translates to:
  /// **'Good connection'**
  String get callQualityGood;

  /// No description provided for @callQualityPoor.
  ///
  /// In en, this message translates to:
  /// **'Weak connection'**
  String get callQualityPoor;

  /// No description provided for @callQualityLost.
  ///
  /// In en, this message translates to:
  /// **'No connection'**
  String get callQualityLost;

  /// No description provided for @callLowBandwidth.
  ///
  /// In en, this message translates to:
  /// **'Your connection is weak.'**
  String get callLowBandwidth;

  /// No description provided for @callTurnOffVideo.
  ///
  /// In en, this message translates to:
  /// **'Turn off video'**
  String get callTurnOffVideo;

  /// No description provided for @callTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'This call ends in {time}'**
  String callTimeLeft(String time);

  /// No description provided for @callDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration {time}'**
  String callDuration(String time);

  /// No description provided for @callYourCamera.
  ///
  /// In en, this message translates to:
  /// **'Your camera'**
  String get callYourCamera;

  /// No description provided for @callEndedCompleted.
  ///
  /// In en, this message translates to:
  /// **'Call ended'**
  String get callEndedCompleted;

  /// No description provided for @callEndedNoAnswerOut.
  ///
  /// In en, this message translates to:
  /// **'{name} did not answer'**
  String callEndedNoAnswerOut(String name);

  /// No description provided for @callEndedMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed call from {name}'**
  String callEndedMissed(String name);

  /// No description provided for @callEndedDeclined.
  ///
  /// In en, this message translates to:
  /// **'{name} declined the call'**
  String callEndedDeclined(String name);

  /// No description provided for @callEndedCancelled.
  ///
  /// In en, this message translates to:
  /// **'Call cancelled'**
  String get callEndedCancelled;

  /// No description provided for @callEndedDropped.
  ///
  /// In en, this message translates to:
  /// **'The call ended because the connection was lost'**
  String get callEndedDropped;

  /// No description provided for @callEndedMaxDuration.
  ///
  /// In en, this message translates to:
  /// **'The call reached its time limit'**
  String get callEndedMaxDuration;

  /// No description provided for @callEndedBlocked.
  ///
  /// In en, this message translates to:
  /// **'This call could not continue'**
  String get callEndedBlocked;

  /// No description provided for @callEndedFailed.
  ///
  /// In en, this message translates to:
  /// **'The call could not be connected'**
  String get callEndedFailed;

  /// No description provided for @callClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get callClose;

  /// No description provided for @callErrorMicrophone.
  ///
  /// In en, this message translates to:
  /// **'Microphone access is required for calls'**
  String get callErrorMicrophone;

  /// No description provided for @callErrorCamera.
  ///
  /// In en, this message translates to:
  /// **'Camera and microphone access are required for video calls'**
  String get callErrorCamera;

  /// No description provided for @callOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get callOpenSettings;

  /// No description provided for @callErrorLoad.
  ///
  /// In en, this message translates to:
  /// **'We could not open this call. Please try again.'**
  String get callErrorLoad;

  /// No description provided for @callErrorJoin.
  ///
  /// In en, this message translates to:
  /// **'We could not connect the call. Please try again.'**
  String get callErrorJoin;

  /// No description provided for @callErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Calls are not available right now. Please try again later.'**
  String get callErrorUnavailable;

  /// No description provided for @callErrorInProgress.
  ///
  /// In en, this message translates to:
  /// **'You are already on a call'**
  String get callErrorInProgress;

  /// No description provided for @callErrorBusy.
  ///
  /// In en, this message translates to:
  /// **'The seller is on another call. Please try again in a moment.'**
  String get callErrorBusy;

  /// No description provided for @callSummaryCompleted.
  ///
  /// In en, this message translates to:
  /// **'{kind} · {time}'**
  String callSummaryCompleted(String kind, String time);

  /// No description provided for @callSummaryMissed.
  ///
  /// In en, this message translates to:
  /// **'Missed {kind}'**
  String callSummaryMissed(String kind);

  /// No description provided for @callSummaryNoAnswer.
  ///
  /// In en, this message translates to:
  /// **'{kind} · No answer'**
  String callSummaryNoAnswer(String kind);

  /// No description provided for @callSummaryDeclined.
  ///
  /// In en, this message translates to:
  /// **'{kind} · Declined'**
  String callSummaryDeclined(String kind);

  /// No description provided for @callSummaryFailed.
  ///
  /// In en, this message translates to:
  /// **'{kind} · Not connected'**
  String callSummaryFailed(String kind);

  /// No description provided for @callSummaryInProgress.
  ///
  /// In en, this message translates to:
  /// **'{kind} · In progress'**
  String callSummaryInProgress(String kind);

  /// No description provided for @chatCallAction.
  ///
  /// In en, this message translates to:
  /// **'Call, coming soon'**
  String get chatCallAction;

  /// No description provided for @chatVideoAction.
  ///
  /// In en, this message translates to:
  /// **'Video call, coming soon'**
  String get chatVideoAction;

  /// No description provided for @chatBackLabel.
  ///
  /// In en, this message translates to:
  /// **'Back to messages'**
  String get chatBackLabel;

  /// No description provided for @chatListingOpen.
  ///
  /// In en, this message translates to:
  /// **'Open listing {title}'**
  String chatListingOpen(String title);

  /// No description provided for @chatListingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No longer available'**
  String get chatListingUnavailable;

  /// No description provided for @chatSafetyBanner.
  ///
  /// In en, this message translates to:
  /// **'Keep chats and payments on JustQlic. Never share OTPs or bank details.'**
  String get chatSafetyBanner;

  /// No description provided for @chatSafetyBannerDismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss safety tip'**
  String get chatSafetyBannerDismiss;

  /// No description provided for @chatSafetyTip.
  ///
  /// In en, this message translates to:
  /// **'For your safety, keep chats and payments on JustQlic.'**
  String get chatSafetyTip;

  /// No description provided for @chatMenuReportConversation.
  ///
  /// In en, this message translates to:
  /// **'Report conversation'**
  String get chatMenuReportConversation;

  /// No description provided for @chatComposerHint.
  ///
  /// In en, this message translates to:
  /// **'Type a message...'**
  String get chatComposerHint;

  /// No description provided for @chatComposerLabel.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get chatComposerLabel;

  /// No description provided for @chatSend.
  ///
  /// In en, this message translates to:
  /// **'Send message'**
  String get chatSend;

  /// No description provided for @chatAttach.
  ///
  /// In en, this message translates to:
  /// **'Attach a photo'**
  String get chatAttach;

  /// No description provided for @chatAttachCamera.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get chatAttachCamera;

  /// No description provided for @chatAttachGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chatAttachGallery;

  /// No description provided for @chatCounter.
  ///
  /// In en, this message translates to:
  /// **'{count}/{max}'**
  String chatCounter(int count, int max);

  /// No description provided for @chatStatusSending.
  ///
  /// In en, this message translates to:
  /// **'Sending'**
  String get chatStatusSending;

  /// No description provided for @chatStatusSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get chatStatusSent;

  /// No description provided for @chatStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get chatStatusDelivered;

  /// No description provided for @chatStatusRead.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get chatStatusRead;

  /// No description provided for @chatStatusFailed.
  ///
  /// In en, this message translates to:
  /// **'Not sent. Tap to retry'**
  String get chatStatusFailed;

  /// No description provided for @chatRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get chatRetry;

  /// No description provided for @chatDiscard.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get chatDiscard;

  /// No description provided for @chatBubbleMine.
  ///
  /// In en, this message translates to:
  /// **'You: {text}. {time}. {status}'**
  String chatBubbleMine(String text, String time, String status);

  /// No description provided for @chatBubbleTheirs.
  ///
  /// In en, this message translates to:
  /// **'{name}: {text}. {time}'**
  String chatBubbleTheirs(String name, String text, String time);

  /// No description provided for @chatPhotoMine.
  ///
  /// In en, this message translates to:
  /// **'Photo from you. {time}. {status}'**
  String chatPhotoMine(String time, String status);

  /// No description provided for @chatPhotoTheirs.
  ///
  /// In en, this message translates to:
  /// **'Photo from {name}. {time}'**
  String chatPhotoTheirs(String name, String time);

  /// No description provided for @chatPhotoUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Photo unavailable'**
  String get chatPhotoUnavailable;

  /// No description provided for @chatNewMessages.
  ///
  /// In en, this message translates to:
  /// **'New messages'**
  String get chatNewMessages;

  /// No description provided for @chatLoadOlder.
  ///
  /// In en, this message translates to:
  /// **'Load earlier messages'**
  String get chatLoadOlder;

  /// No description provided for @chatLoadOlderFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load earlier messages. Try again'**
  String get chatLoadOlderFailed;

  /// No description provided for @chatReadOnlyBlocked.
  ///
  /// In en, this message translates to:
  /// **'You can\'t send messages in this conversation.'**
  String get chatReadOnlyBlocked;

  /// No description provided for @chatReadOnlyUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This person is currently unavailable, so you can\'t send messages.'**
  String get chatReadOnlyUnavailable;

  /// No description provided for @chatReadOnlyListingRemoved.
  ///
  /// In en, this message translates to:
  /// **'This listing was removed, so the conversation is closed.'**
  String get chatReadOnlyListingRemoved;

  /// No description provided for @chatPhotoDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow access to your camera or photos in Settings to share a picture'**
  String get chatPhotoDenied;

  /// No description provided for @chatErrorTooLong.
  ///
  /// In en, this message translates to:
  /// **'Message exceeds {max} characters'**
  String chatErrorTooLong(int max);

  /// No description provided for @chatErrorEmpty.
  ///
  /// In en, this message translates to:
  /// **'Write a message before sending'**
  String get chatErrorEmpty;

  /// No description provided for @chatErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'You\'re sending messages too fast. Slow down a little'**
  String get chatErrorRateLimited;

  /// No description provided for @chatErrorBlocked.
  ///
  /// In en, this message translates to:
  /// **'You can\'t contact this seller'**
  String get chatErrorBlocked;

  /// No description provided for @chatErrorSellerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Seller is currently unavailable'**
  String get chatErrorSellerUnavailable;

  /// No description provided for @chatErrorImageTooLarge.
  ///
  /// In en, this message translates to:
  /// **'Image exceeds {max} MB'**
  String chatErrorImageTooLarge(int max);

  /// No description provided for @chatErrorImageInvalid.
  ///
  /// In en, this message translates to:
  /// **'This image can\'t be sent'**
  String get chatErrorImageInvalid;

  /// No description provided for @chatErrorOverrideLimit.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used all your overrides for today'**
  String get chatErrorOverrideLimit;

  /// No description provided for @chatErrorAgreementOutdated.
  ///
  /// In en, this message translates to:
  /// **'The agreement text has changed. Update the app and try again'**
  String get chatErrorAgreementOutdated;

  /// No description provided for @chatErrorThreadClosed.
  ///
  /// In en, this message translates to:
  /// **'This conversation is closed'**
  String get chatErrorThreadClosed;

  /// No description provided for @chatErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Unable to send. Try again'**
  String get chatErrorGeneric;

  /// No description provided for @chatFlaggedTitle.
  ///
  /// In en, this message translates to:
  /// **'Message blocked'**
  String get chatFlaggedTitle;

  /// No description provided for @chatFlaggedAlert.
  ///
  /// In en, this message translates to:
  /// **'We detected restricted terms in your message and blocked it. If you believe we\'ve made a wrong call, please click \'Deliver message\' else remove restricted terms and resubmit.'**
  String get chatFlaggedAlert;

  /// No description provided for @chatFlaggedEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit message'**
  String get chatFlaggedEdit;

  /// No description provided for @chatFlaggedDeliver.
  ///
  /// In en, this message translates to:
  /// **'Deliver message'**
  String get chatFlaggedDeliver;

  /// No description provided for @chatFlaggedTerm.
  ///
  /// In en, this message translates to:
  /// **'restricted term'**
  String get chatFlaggedTerm;

  /// No description provided for @chatAgreementTitle.
  ///
  /// In en, this message translates to:
  /// **'Before we deliver it'**
  String get chatAgreementTitle;

  /// No description provided for @chatAgreementBody.
  ///
  /// In en, this message translates to:
  /// **'I am confident that I\'m not violating JustQlic policies. If any violation found, I understand my account may be blocked permanently.'**
  String get chatAgreementBody;

  /// No description provided for @chatAgreementAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree and deliver'**
  String get chatAgreementAgree;

  /// No description provided for @contactLoginRequired.
  ///
  /// In en, this message translates to:
  /// **'Please login to contact seller'**
  String get contactLoginRequired;

  /// No description provided for @contactRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many contact attempts. Try again later'**
  String get contactRateLimited;

  /// No description provided for @contactSellerUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Seller is currently unavailable'**
  String get contactSellerUnavailable;

  /// No description provided for @contactBlocked.
  ///
  /// In en, this message translates to:
  /// **'You cannot contact this seller'**
  String get contactBlocked;

  /// No description provided for @contactOwnListing.
  ///
  /// In en, this message translates to:
  /// **'This is your own listing'**
  String get contactOwnListing;

  /// No description provided for @contactAccountNotActive.
  ///
  /// In en, this message translates to:
  /// **'Complete your registration to contact sellers'**
  String get contactAccountNotActive;

  /// No description provided for @contactOpenChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get contactOpenChat;

  /// No description provided for @chatCardUpdate.
  ///
  /// In en, this message translates to:
  /// **'Conversation update'**
  String get chatCardUpdate;

  /// No description provided for @chatListingCardLabel.
  ///
  /// In en, this message translates to:
  /// **'Listing: {title}'**
  String chatListingCardLabel(String title);

  /// No description provided for @contactOpening.
  ///
  /// In en, this message translates to:
  /// **'Opening chat'**
  String get contactOpening;

  /// No description provided for @listingViewUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get listingViewUnavailable;

  /// No description provided for @listingViewNotNegotiable.
  ///
  /// In en, this message translates to:
  /// **'Not negotiable'**
  String get listingViewNotNegotiable;

  /// No description provided for @listingViewIdentityRequired.
  ///
  /// In en, this message translates to:
  /// **'Identity verification needed'**
  String get listingViewIdentityRequired;

  /// No description provided for @realtimeReconnecting.
  ///
  /// In en, this message translates to:
  /// **'Reconnecting…'**
  String get realtimeReconnecting;

  /// No description provided for @chatTyping.
  ///
  /// In en, this message translates to:
  /// **'{name} is typing…'**
  String chatTyping(String name);

  /// No description provided for @negotiationTitle.
  ///
  /// In en, this message translates to:
  /// **'Offer'**
  String get negotiationTitle;

  /// No description provided for @offerSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Make an offer'**
  String get offerSheetTitle;

  /// No description provided for @offerAskingPrice.
  ///
  /// In en, this message translates to:
  /// **'Asking price: {price}'**
  String offerAskingPrice(String price);

  /// No description provided for @offerAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Your offer'**
  String get offerAmountLabel;

  /// No description provided for @offerRangeHint.
  ///
  /// In en, this message translates to:
  /// **'You can offer up to {max}'**
  String offerRangeHint(String max);

  /// No description provided for @offerAmountRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your offer'**
  String get offerAmountRequired;

  /// No description provided for @offerAmountInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount, for example 850 or 850.50'**
  String get offerAmountInvalid;

  /// No description provided for @offerAmountOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Offer must be between ₹1 and {max}'**
  String offerAmountOutOfRange(String max);

  /// No description provided for @offerSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send offer'**
  String get offerSubmit;

  /// No description provided for @offerChatWithSeller.
  ///
  /// In en, this message translates to:
  /// **'Chat with seller'**
  String get offerChatWithSeller;

  /// No description provided for @offerLowTitle.
  ///
  /// In en, this message translates to:
  /// **'Much lower than the asking price'**
  String get offerLowTitle;

  /// No description provided for @offerLowBody.
  ///
  /// In en, this message translates to:
  /// **'Your offer is significantly lower than the asking price. Send it anyway?'**
  String get offerLowBody;

  /// No description provided for @offerLowConfirm.
  ///
  /// In en, this message translates to:
  /// **'Send anyway'**
  String get offerLowConfirm;

  /// No description provided for @offerKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Change offer'**
  String get offerKeepEditing;

  /// No description provided for @counterSheetTitle.
  ///
  /// In en, this message translates to:
  /// **'Counter offer'**
  String get counterSheetTitle;

  /// No description provided for @counterRangeHint.
  ///
  /// In en, this message translates to:
  /// **'Enter between {min} and {max}'**
  String counterRangeHint(String min, String max);

  /// No description provided for @counterAmountOutOfRange.
  ///
  /// In en, this message translates to:
  /// **'Counter offer must be between {min} and {max}'**
  String counterAmountOutOfRange(String min, String max);

  /// No description provided for @counterSubmit.
  ///
  /// In en, this message translates to:
  /// **'Send counter offer'**
  String get counterSubmit;

  /// No description provided for @negotiationAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get negotiationAccept;

  /// No description provided for @negotiationAcceptAmount.
  ///
  /// In en, this message translates to:
  /// **'Accept {amount}'**
  String negotiationAcceptAmount(String amount);

  /// No description provided for @negotiationDecline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get negotiationDecline;

  /// No description provided for @negotiationCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter'**
  String get negotiationCounter;

  /// No description provided for @negotiationCancelOffer.
  ///
  /// In en, this message translates to:
  /// **'Cancel offer'**
  String get negotiationCancelOffer;

  /// No description provided for @negotiationDeclineTitle.
  ///
  /// In en, this message translates to:
  /// **'Decline this offer?'**
  String get negotiationDeclineTitle;

  /// No description provided for @negotiationDeclineBody.
  ///
  /// In en, this message translates to:
  /// **'The negotiation will end.'**
  String get negotiationDeclineBody;

  /// No description provided for @negotiationCancelTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel your offer?'**
  String get negotiationCancelTitle;

  /// No description provided for @negotiationCancelBody.
  ///
  /// In en, this message translates to:
  /// **'You can make a new offer later. An agreed price will be released.'**
  String get negotiationCancelBody;

  /// No description provided for @negotiationKeep.
  ///
  /// In en, this message translates to:
  /// **'Keep'**
  String get negotiationKeep;

  /// No description provided for @negotiationAsking.
  ///
  /// In en, this message translates to:
  /// **'Asking price: {price}'**
  String negotiationAsking(String price);

  /// No description provided for @negotiationRound.
  ///
  /// In en, this message translates to:
  /// **'Round {round} of {max}'**
  String negotiationRound(int round, int max);

  /// No description provided for @negotiationStatusWaitingSeller.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the seller'**
  String get negotiationStatusWaitingSeller;

  /// No description provided for @negotiationStatusWaitingBuyer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the buyer'**
  String get negotiationStatusWaitingBuyer;

  /// No description provided for @negotiationStatusSellerCountered.
  ///
  /// In en, this message translates to:
  /// **'Seller countered {amount}'**
  String negotiationStatusSellerCountered(String amount);

  /// No description provided for @negotiationStatusBuyerOffered.
  ///
  /// In en, this message translates to:
  /// **'Buyer offered {amount}'**
  String negotiationStatusBuyerOffered(String amount);

  /// No description provided for @negotiationStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted at {amount}'**
  String negotiationStatusAccepted(String amount);

  /// No description provided for @negotiationStatusDeclined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get negotiationStatusDeclined;

  /// No description provided for @negotiationStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get negotiationStatusExpired;

  /// No description provided for @negotiationStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get negotiationStatusCancelled;

  /// No description provided for @negotiationStatusConverted.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get negotiationStatusConverted;

  /// No description provided for @negotiationStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This item is no longer available'**
  String get negotiationStatusUnavailable;

  /// No description provided for @negotiationExpiresIn.
  ///
  /// In en, this message translates to:
  /// **'Expires in {duration}'**
  String negotiationExpiresIn(String duration);

  /// No description provided for @negotiationExpiredChip.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get negotiationExpiredChip;

  /// No description provided for @negotiationLockBanner.
  ///
  /// In en, this message translates to:
  /// **'Price locked at {amount}. Ends in {duration}'**
  String negotiationLockBanner(String amount, String duration);

  /// No description provided for @negotiationPropertyAgreed.
  ///
  /// In en, this message translates to:
  /// **'Price agreed: {amount}. The owner will close the deal.'**
  String negotiationPropertyAgreed(String amount);

  /// No description provided for @negotiationDurationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String negotiationDurationHoursMinutes(int hours, int minutes);

  /// No description provided for @negotiationDurationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String negotiationDurationMinutes(int minutes);

  /// No description provided for @negotiationDurationLessThanMinute.
  ///
  /// In en, this message translates to:
  /// **'under a minute'**
  String get negotiationDurationLessThanMinute;

  /// No description provided for @negotiationOffersHeading.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get negotiationOffersHeading;

  /// No description provided for @negotiationOfferBy.
  ///
  /// In en, this message translates to:
  /// **'{party} · round {round}'**
  String negotiationOfferBy(String party, int round);

  /// No description provided for @negotiationPartyYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get negotiationPartyYou;

  /// No description provided for @negotiationPartyBuyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get negotiationPartyBuyer;

  /// No description provided for @negotiationPartySeller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get negotiationPartySeller;

  /// No description provided for @negotiationErrorInvalidOffer.
  ///
  /// In en, this message translates to:
  /// **'Offer must be between ₹{min} and ₹{max}'**
  String negotiationErrorInvalidOffer(String min, String max);

  /// No description provided for @negotiationErrorInvalidCounter.
  ///
  /// In en, this message translates to:
  /// **'Counter offer must be between ₹{min} and ₹{max}'**
  String negotiationErrorInvalidCounter(String min, String max);

  /// No description provided for @negotiationErrorMax.
  ///
  /// In en, this message translates to:
  /// **'Maximum negotiation attempts reached'**
  String get negotiationErrorMax;

  /// No description provided for @negotiationErrorMaxSeller.
  ///
  /// In en, this message translates to:
  /// **'Maximum negotiation rounds reached'**
  String get negotiationErrorMaxSeller;

  /// No description provided for @negotiationErrorExpired.
  ///
  /// In en, this message translates to:
  /// **'This negotiation has expired'**
  String get negotiationErrorExpired;

  /// No description provided for @negotiationErrorNotNegotiable.
  ///
  /// In en, this message translates to:
  /// **'This listing does not take offers'**
  String get negotiationErrorNotNegotiable;

  /// No description provided for @negotiationErrorExists.
  ///
  /// In en, this message translates to:
  /// **'You already have an open negotiation on this listing'**
  String get negotiationErrorExists;

  /// No description provided for @negotiationErrorCooldown.
  ///
  /// In en, this message translates to:
  /// **'You can make a new offer on this item later'**
  String get negotiationErrorCooldown;

  /// No description provided for @negotiationErrorTooMany.
  ///
  /// In en, this message translates to:
  /// **'You have too many open negotiations. Finish or cancel one first'**
  String get negotiationErrorTooMany;

  /// No description provided for @negotiationErrorNotCurrent.
  ///
  /// In en, this message translates to:
  /// **'This offer has changed. The latest is shown'**
  String get negotiationErrorNotCurrent;

  /// No description provided for @negotiationErrorReserved.
  ///
  /// In en, this message translates to:
  /// **'This item is reserved for another buyer right now'**
  String get negotiationErrorReserved;

  /// No description provided for @negotiationErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This item is no longer available'**
  String get negotiationErrorUnavailable;

  /// No description provided for @negotiationErrorAlreadyAccepted.
  ///
  /// In en, this message translates to:
  /// **'A price for this item has already been accepted'**
  String get negotiationErrorAlreadyAccepted;

  /// No description provided for @negotiationErrorAadhaar.
  ///
  /// In en, this message translates to:
  /// **'Complete Aadhaar verification to make an offer'**
  String get negotiationErrorAadhaar;

  /// No description provided for @negotiationErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many offers. Try again in a minute'**
  String get negotiationErrorRateLimited;

  /// No description provided for @listingViewReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved right now'**
  String get listingViewReserved;

  /// No description provided for @listingViewViewOffer.
  ///
  /// In en, this message translates to:
  /// **'View offer'**
  String get listingViewViewOffer;

  /// No description provided for @offerCardOffered.
  ///
  /// In en, this message translates to:
  /// **'{who} offered {amount}'**
  String offerCardOffered(String who, String amount);

  /// No description provided for @offerCardCountered.
  ///
  /// In en, this message translates to:
  /// **'{who} countered with {amount}'**
  String offerCardCountered(String who, String amount);

  /// No description provided for @offerCardAccepted.
  ///
  /// In en, this message translates to:
  /// **'{who} accepted {amount}'**
  String offerCardAccepted(String who, String amount);

  /// No description provided for @offerCardDeclined.
  ///
  /// In en, this message translates to:
  /// **'{who} declined {amount}'**
  String offerCardDeclined(String who, String amount);

  /// No description provided for @offerCardWithdrawn.
  ///
  /// In en, this message translates to:
  /// **'The buyer withdrew the offer'**
  String get offerCardWithdrawn;

  /// No description provided for @offerCardEnded.
  ///
  /// In en, this message translates to:
  /// **'Negotiation ended: the item is no longer available'**
  String get offerCardEnded;

  /// No description provided for @offerCardView.
  ///
  /// In en, this message translates to:
  /// **'View offer'**
  String get offerCardView;

  /// No description provided for @offerCardAddedToCart.
  ///
  /// In en, this message translates to:
  /// **'{who} added this to the cart at {amount}'**
  String offerCardAddedToCart(String who, String amount);

  /// No description provided for @offerCardHeldUntil.
  ///
  /// In en, this message translates to:
  /// **'Price held until {time}'**
  String offerCardHeldUntil(String time);

  /// No description provided for @offerCardAddToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get offerCardAddToCart;

  /// No description provided for @savedItemViewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get savedItemViewDetails;

  /// No description provided for @offerCardWhoYou.
  ///
  /// In en, this message translates to:
  /// **'You'**
  String get offerCardWhoYou;

  /// No description provided for @offerCardWhoBuyer.
  ///
  /// In en, this message translates to:
  /// **'The buyer'**
  String get offerCardWhoBuyer;

  /// No description provided for @offerCardWhoSeller.
  ///
  /// In en, this message translates to:
  /// **'The seller'**
  String get offerCardWhoSeller;

  /// No description provided for @notifOfferReceivedTitle.
  ///
  /// In en, this message translates to:
  /// **'New offer on {title}'**
  String notifOfferReceivedTitle(String title);

  /// No description provided for @notifOfferReceivedBody.
  ///
  /// In en, this message translates to:
  /// **'A buyer offered {amount}'**
  String notifOfferReceivedBody(String amount);

  /// No description provided for @notifOfferCounteredTitle.
  ///
  /// In en, this message translates to:
  /// **'Counter offer on {title}'**
  String notifOfferCounteredTitle(String title);

  /// No description provided for @notifOfferCounteredBody.
  ///
  /// In en, this message translates to:
  /// **'The other side countered with {amount}'**
  String notifOfferCounteredBody(String amount);

  /// No description provided for @notifOfferAcceptedTitle.
  ///
  /// In en, this message translates to:
  /// **'Offer accepted for {title}'**
  String notifOfferAcceptedTitle(String title);

  /// No description provided for @notifOfferAcceptedBody.
  ///
  /// In en, this message translates to:
  /// **'The price {amount} is agreed'**
  String notifOfferAcceptedBody(String amount);

  /// No description provided for @notifOfferRejectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Offer declined for {title}'**
  String notifOfferRejectedTitle(String title);

  /// No description provided for @notifOfferRejectedBody.
  ///
  /// In en, this message translates to:
  /// **'The offer of {amount} was declined'**
  String notifOfferRejectedBody(String amount);

  /// No description provided for @notifOfferWithdrawnTitle.
  ///
  /// In en, this message translates to:
  /// **'Offer withdrawn for {title}'**
  String notifOfferWithdrawnTitle(String title);

  /// No description provided for @notifOfferWithdrawnBody.
  ///
  /// In en, this message translates to:
  /// **'The buyer withdrew the offer'**
  String get notifOfferWithdrawnBody;

  /// No description provided for @notifNegotiationCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Negotiation ended for {title}'**
  String notifNegotiationCancelledTitle(String title);

  /// No description provided for @notifNegotiationCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'This item is no longer available'**
  String get notifNegotiationCancelledBody;

  /// No description provided for @notifOfferSupersededTitle.
  ///
  /// In en, this message translates to:
  /// **'Offer closed for {title}'**
  String notifOfferSupersededTitle(String title);

  /// No description provided for @notifOfferSupersededBody.
  ///
  /// In en, this message translates to:
  /// **'The seller accepted another offer for this item. You can make a new offer if it becomes available again'**
  String get notifOfferSupersededBody;

  /// No description provided for @offerCardSuperseded.
  ///
  /// In en, this message translates to:
  /// **'The seller accepted another offer. You can make a new offer if it becomes available again'**
  String get offerCardSuperseded;

  /// No description provided for @profileOffers.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get profileOffers;

  /// No description provided for @offersTitle.
  ///
  /// In en, this message translates to:
  /// **'Offers'**
  String get offersTitle;

  /// No description provided for @offersTabReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get offersTabReceived;

  /// No description provided for @offersTabSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get offersTabSent;

  /// No description provided for @offersFilterPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get offersFilterPending;

  /// No description provided for @offersFilterAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get offersFilterAccepted;

  /// No description provided for @offersFilterClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get offersFilterClosed;

  /// No description provided for @offersEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'No offers here'**
  String get offersEmptyTitle;

  /// No description provided for @offersEmptyReceivedHint.
  ///
  /// In en, this message translates to:
  /// **'When buyers make offers on your items, they show up here.'**
  String get offersEmptyReceivedHint;

  /// No description provided for @offersEmptySentHint.
  ///
  /// In en, this message translates to:
  /// **'Offers you make on items show up here.'**
  String get offersEmptySentHint;

  /// No description provided for @offersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load offers. Pull down to try again.'**
  String get offersLoadFailed;

  /// No description provided for @offersLoadMore.
  ///
  /// In en, this message translates to:
  /// **'Load more'**
  String get offersLoadMore;

  /// No description provided for @offersLoadMoreFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load more offers'**
  String get offersLoadMoreFailed;

  /// No description provided for @offersExpiringSoon.
  ///
  /// In en, this message translates to:
  /// **'{count} expiring soon'**
  String offersExpiringSoon(int count);

  /// No description provided for @offersOfferedOf.
  ///
  /// In en, this message translates to:
  /// **'Offered {offered} of {asking}'**
  String offersOfferedOf(String offered, String asking);

  /// No description provided for @offersNoRatings.
  ///
  /// In en, this message translates to:
  /// **'No ratings yet'**
  String get offersNoRatings;

  /// No description provided for @offersRating.
  ///
  /// In en, this message translates to:
  /// **'{rating} ★ ({count})'**
  String offersRating(String rating, int count);

  /// No description provided for @offersNeedsYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Needs your answer'**
  String get offersNeedsYourAnswer;

  /// No description provided for @offersWaitingBuyer.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the buyer'**
  String get offersWaitingBuyer;

  /// No description provided for @offersWaitingSeller.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the seller'**
  String get offersWaitingSeller;

  /// No description provided for @offersLockEndsIn.
  ///
  /// In en, this message translates to:
  /// **'Price locked, {duration} left'**
  String offersLockEndsIn(String duration);

  /// No description provided for @offersCardLabel.
  ///
  /// In en, this message translates to:
  /// **'{name}, {item}. Offered {offered} of {asking}. {ago}'**
  String offersCardLabel(String name, String item, String offered, String asking, String ago);

  /// No description provided for @negotiationAcceptTitle.
  ///
  /// In en, this message translates to:
  /// **'Accept this offer?'**
  String get negotiationAcceptTitle;

  /// No description provided for @negotiationAcceptConfirm.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get negotiationAcceptConfirm;

  /// No description provided for @negotiationAcceptBodyGoods.
  ///
  /// In en, this message translates to:
  /// **'The price is locked for the buyer and the other offers on this item will be declined.'**
  String get negotiationAcceptBodyGoods;

  /// No description provided for @negotiationAcceptBodyProperty.
  ///
  /// In en, this message translates to:
  /// **'You agree on this price with the buyer. Other offers on this property stay open.'**
  String get negotiationAcceptBodyProperty;

  /// No description provided for @negotiationSellerAcceptedNote.
  ///
  /// In en, this message translates to:
  /// **'The buyer has been told and can now go to checkout.'**
  String get negotiationSellerAcceptedNote;

  /// No description provided for @negotiationRoundCap.
  ///
  /// In en, this message translates to:
  /// **'This is the last round. You can only accept or decline.'**
  String get negotiationRoundCap;

  /// No description provided for @negotiationErrorOfferExpired.
  ///
  /// In en, this message translates to:
  /// **'This offer has expired'**
  String get negotiationErrorOfferExpired;

  /// No description provided for @counterSliderLabel.
  ///
  /// In en, this message translates to:
  /// **'Counter amount'**
  String get counterSliderLabel;

  /// No description provided for @itemBuyNowLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow Buy Now'**
  String get itemBuyNowLabel;

  /// No description provided for @itemBuyNowHelp.
  ///
  /// In en, this message translates to:
  /// **'Buyers can reserve this item at your asking price without making an offer.'**
  String get itemBuyNowHelp;

  /// No description provided for @itemPayAtPickupLabel.
  ///
  /// In en, this message translates to:
  /// **'Allow Pay at Pickup'**
  String get itemPayAtPickupLabel;

  /// No description provided for @itemPayAtPickupHelp.
  ///
  /// In en, this message translates to:
  /// **'Buyers who collect this item from you can pay you directly at pickup. This is not protected by escrow.'**
  String get itemPayAtPickupHelp;

  /// No description provided for @itemPurchaseOptionRequired.
  ///
  /// In en, this message translates to:
  /// **'Turn on Buy Now or allow offers so buyers can purchase'**
  String get itemPurchaseOptionRequired;

  /// No description provided for @listingViewBuyNowOff.
  ///
  /// In en, this message translates to:
  /// **'Seller requires price negotiation for this item'**
  String get listingViewBuyNowOff;

  /// No description provided for @buyNowErrorSold.
  ///
  /// In en, this message translates to:
  /// **'This item is no longer available'**
  String get buyNowErrorSold;

  /// No description provided for @buyNowErrorPriceChanged.
  ///
  /// In en, this message translates to:
  /// **'Price has changed. Please review'**
  String get buyNowErrorPriceChanged;

  /// No description provided for @buyNowErrorDisabled.
  ///
  /// In en, this message translates to:
  /// **'Seller requires price negotiation for this item'**
  String get buyNowErrorDisabled;

  /// No description provided for @buyNowErrorNotApplicable.
  ///
  /// In en, this message translates to:
  /// **'Buy Now is not available for property'**
  String get buyNowErrorNotApplicable;

  /// No description provided for @buyNowErrorCheckoutUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Buy Now is not available yet. Please try again later'**
  String get buyNowErrorCheckoutUnavailable;

  /// No description provided for @buyNowErrorRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many Buy Now attempts. Try again later'**
  String get buyNowErrorRateLimited;

  /// No description provided for @reservationTimeLeft.
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String reservationTimeLeft(String time);

  /// No description provided for @reservationEnded.
  ///
  /// In en, this message translates to:
  /// **'Reservation ended'**
  String get reservationEnded;

  /// No description provided for @reservationSpoken.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =0{Less than a minute left to complete your purchase} =1{1 minute left to complete your purchase} other{{minutes} minutes left to complete your purchase}}'**
  String reservationSpoken(int minutes);

  /// No description provided for @reservationSpokenSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds} seconds left to complete your purchase'**
  String reservationSpokenSeconds(int seconds);

  /// No description provided for @notifBuyNowPriceChangedTitle.
  ///
  /// In en, this message translates to:
  /// **'Price changed for {title}'**
  String notifBuyNowPriceChangedTitle(String title);

  /// No description provided for @notifBuyNowPriceChangedBody.
  ///
  /// In en, this message translates to:
  /// **'Please review the new price'**
  String get notifBuyNowPriceChangedBody;

  /// No description provided for @previewBuyNowOn.
  ///
  /// In en, this message translates to:
  /// **'Buy Now on'**
  String get previewBuyNowOn;

  /// No description provided for @cartTitle.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cartTitle;

  /// No description provided for @cartItemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 item} other{{count} items}}'**
  String cartItemsCount(int count);

  /// No description provided for @cartEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartEmptyTitle;

  /// No description provided for @cartEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'Add an item once the seller accepts your offer, or reserve it with Buy Now.'**
  String get cartEmptyBody;

  /// No description provided for @cartSellerFallback.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get cartSellerFallback;

  /// No description provided for @cartStatusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get cartStatusAccepted;

  /// No description provided for @cartStatusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get cartStatusPending;

  /// No description provided for @cartStatusExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get cartStatusExpired;

  /// No description provided for @cartStatusUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get cartStatusUnavailable;

  /// No description provided for @cartAgreedPrice.
  ///
  /// In en, this message translates to:
  /// **'Agreed price {price}'**
  String cartAgreedPrice(String price);

  /// No description provided for @cartNowAsking.
  ///
  /// In en, this message translates to:
  /// **'Now asking {price}'**
  String cartNowAsking(String price);

  /// No description provided for @cartPriceValidFor.
  ///
  /// In en, this message translates to:
  /// **'Price held for {duration}'**
  String cartPriceValidFor(String duration);

  /// No description provided for @cartRemovesIn.
  ///
  /// In en, this message translates to:
  /// **'Leaves your cart in {duration}'**
  String cartRemovesIn(String duration);

  /// No description provided for @cartDeliveryChoose.
  ///
  /// In en, this message translates to:
  /// **'Choose at checkout'**
  String get cartDeliveryChoose;

  /// No description provided for @cartRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get cartRemove;

  /// No description provided for @cartRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed from your cart'**
  String get cartRemoved;

  /// No description provided for @cartUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get cartUndo;

  /// No description provided for @cartTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get cartTotal;

  /// No description provided for @cartProceed.
  ///
  /// In en, this message translates to:
  /// **'Proceed to checkout'**
  String get cartProceed;

  /// No description provided for @cartCheckoutSoon.
  ///
  /// In en, this message translates to:
  /// **'Checkout is coming soon'**
  String get cartCheckoutSoon;

  /// No description provided for @cartLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your cart'**
  String get cartLoadFailed;

  /// No description provided for @cartRefreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t refresh your cart. Showing what it held a moment ago'**
  String get cartRefreshFailed;

  /// No description provided for @cartAdded.
  ///
  /// In en, this message translates to:
  /// **'Added to your cart'**
  String get cartAdded;

  /// No description provided for @cartViewCart.
  ///
  /// In en, this message translates to:
  /// **'View cart'**
  String get cartViewCart;

  /// No description provided for @cartAddedAfterReserve.
  ///
  /// In en, this message translates to:
  /// **'Reserved for you and added to your cart'**
  String get cartAddedAfterReserve;

  /// No description provided for @cartProblemUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No longer available'**
  String get cartProblemUnavailable;

  /// No description provided for @cartProblemPriceChanged.
  ///
  /// In en, this message translates to:
  /// **'Price changed. Please review'**
  String get cartProblemPriceChanged;

  /// No description provided for @cartProblemExpired.
  ///
  /// In en, this message translates to:
  /// **'Cart item expired. Please add again'**
  String get cartProblemExpired;

  /// No description provided for @cartProblemAcceptanceExpired.
  ///
  /// In en, this message translates to:
  /// **'Price acceptance expired. Make a new offer'**
  String get cartProblemAcceptanceExpired;

  /// No description provided for @cartLineLabel.
  ///
  /// In en, this message translates to:
  /// **'{title}, {price}, {status}, from {seller}'**
  String cartLineLabel(String title, String price, String status, String seller);

  /// No description provided for @cartErrorMax.
  ///
  /// In en, this message translates to:
  /// **'Cart limit reached ({limit} items)'**
  String cartErrorMax(String limit);

  /// No description provided for @cartErrorMaxGeneric.
  ///
  /// In en, this message translates to:
  /// **'Cart limit reached. Remove an item to add another'**
  String get cartErrorMaxGeneric;

  /// No description provided for @cartErrorNotAccepted.
  ///
  /// In en, this message translates to:
  /// **'Your price hasn\'t been accepted yet. Make an offer or use Buy Now first'**
  String get cartErrorNotAccepted;

  /// No description provided for @cartErrorOwnListing.
  ///
  /// In en, this message translates to:
  /// **'You can\'t add your own item to the cart'**
  String get cartErrorOwnListing;

  /// No description provided for @cartErrorNotApplicable.
  ///
  /// In en, this message translates to:
  /// **'This item can\'t be bought through the cart'**
  String get cartErrorNotApplicable;

  /// No description provided for @cartErrorNotInCart.
  ///
  /// In en, this message translates to:
  /// **'This item is not in your cart'**
  String get cartErrorNotInCart;

  /// No description provided for @cartErrorUnavailableYet.
  ///
  /// In en, this message translates to:
  /// **'The cart is not available yet. Please try again later'**
  String get cartErrorUnavailableYet;

  /// No description provided for @pushPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Hear about messages and offers'**
  String get pushPromptTitle;

  /// No description provided for @pushPromptBody.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications to know when someone messages you or answers your offer, even when JustQlic is closed. We never show message text or amounts on your lock screen.'**
  String get pushPromptBody;

  /// No description provided for @pushPromptAllow.
  ///
  /// In en, this message translates to:
  /// **'Turn on notifications'**
  String get pushPromptAllow;

  /// No description provided for @pushPromptLater.
  ///
  /// In en, this message translates to:
  /// **'Not now'**
  String get pushPromptLater;

  /// No description provided for @pushOffTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications are off on this phone'**
  String get pushOffTitle;

  /// No description provided for @pushOffBody.
  ///
  /// In en, this message translates to:
  /// **'Turn them on in Settings to hear about messages and offers.'**
  String get pushOffBody;

  /// No description provided for @pushOffAction.
  ///
  /// In en, this message translates to:
  /// **'Open Settings'**
  String get pushOffAction;

  /// No description provided for @cartDeliveryScreenTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery or pickup'**
  String get cartDeliveryScreenTitle;

  /// No description provided for @cartDeliveryQuestion.
  ///
  /// In en, this message translates to:
  /// **'How do you want to receive this?'**
  String get cartDeliveryQuestion;

  /// No description provided for @cartDeliveryChooseButton.
  ///
  /// In en, this message translates to:
  /// **'Choose delivery'**
  String get cartDeliveryChooseButton;

  /// No description provided for @cartDeliveryChangeButton.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get cartDeliveryChangeButton;

  /// No description provided for @cartDeliverySummaryDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery, {cost}, by {date}'**
  String cartDeliverySummaryDelivery(String cost, String date);

  /// No description provided for @cartDeliverySummaryPickupNow.
  ///
  /// In en, this message translates to:
  /// **'Self-pickup, pay now'**
  String get cartDeliverySummaryPickupNow;

  /// No description provided for @cartDeliverySummaryPickupLater.
  ///
  /// In en, this message translates to:
  /// **'Self-pickup, pay at pickup'**
  String get cartDeliverySummaryPickupLater;

  /// No description provided for @cartDeliveryOptionDelivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get cartDeliveryOptionDelivery;

  /// No description provided for @cartDeliveryOptionPickup.
  ///
  /// In en, this message translates to:
  /// **'Self-pickup'**
  String get cartDeliveryOptionPickup;

  /// No description provided for @cartDeliveryAddressHeading.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get cartDeliveryAddressHeading;

  /// No description provided for @cartDeliveryDefaultTag.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get cartDeliveryDefaultTag;

  /// No description provided for @cartDeliveryAddAddress.
  ///
  /// In en, this message translates to:
  /// **'Add a new address'**
  String get cartDeliveryAddAddress;

  /// No description provided for @cartDeliveryNoAddress.
  ///
  /// In en, this message translates to:
  /// **'Add an address to see the shipping cost and date'**
  String get cartDeliveryNoAddress;

  /// No description provided for @cartDeliveryCost.
  ///
  /// In en, this message translates to:
  /// **'Shipping {cost}'**
  String cartDeliveryCost(String cost);

  /// No description provided for @cartDeliveryEta.
  ///
  /// In en, this message translates to:
  /// **'Arrives by {date}'**
  String cartDeliveryEta(String date);

  /// No description provided for @cartDeliveryExceedsPrice.
  ///
  /// In en, this message translates to:
  /// **'Shipping costs more than this item'**
  String get cartDeliveryExceedsPrice;

  /// No description provided for @cartDeliveryPricing.
  ///
  /// In en, this message translates to:
  /// **'Working out the shipping cost…'**
  String get cartDeliveryPricing;

  /// No description provided for @cartDeliveryPriceFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t work out the shipping cost. Please try again'**
  String get cartDeliveryPriceFailed;

  /// No description provided for @cartDeliveryUnavailableReason.
  ///
  /// In en, this message translates to:
  /// **'Seller doesn\'t offer delivery to your location'**
  String get cartDeliveryUnavailableReason;

  /// No description provided for @cartPickupUnavailableReason.
  ///
  /// In en, this message translates to:
  /// **'Self-pickup not available for this item'**
  String get cartPickupUnavailableReason;

  /// No description provided for @cartPickupHeading.
  ///
  /// In en, this message translates to:
  /// **'Pickup location'**
  String get cartPickupHeading;

  /// No description provided for @cartPickupSeller.
  ///
  /// In en, this message translates to:
  /// **'Seller: {name}'**
  String cartPickupSeller(String name);

  /// No description provided for @cartPickupAfterOrder.
  ///
  /// In en, this message translates to:
  /// **'The full address and the seller\'s contact are shown after you place the order.'**
  String get cartPickupAfterOrder;

  /// No description provided for @cartPayHeading.
  ///
  /// In en, this message translates to:
  /// **'How will you pay?'**
  String get cartPayHeading;

  /// No description provided for @cartPayNow.
  ///
  /// In en, this message translates to:
  /// **'Pay Now'**
  String get cartPayNow;

  /// No description provided for @cartPayNowHint.
  ///
  /// In en, this message translates to:
  /// **'Held safely in escrow until you confirm the item'**
  String get cartPayNowHint;

  /// No description provided for @cartPayAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Pay at Pickup'**
  String get cartPayAtPickup;

  /// No description provided for @cartPayAtPickupHint.
  ///
  /// In en, this message translates to:
  /// **'Pay the seller directly when you collect'**
  String get cartPayAtPickupHint;

  /// No description provided for @cartPayAtPickupBanner.
  ///
  /// In en, this message translates to:
  /// **'Pay at Pickup is not protected by escrow'**
  String get cartPayAtPickupBanner;

  /// No description provided for @cartTermsDelivery.
  ///
  /// In en, this message translates to:
  /// **'I agree that this item will be delivered to the address I chose by JustQlic\'s delivery partner, and that my name, phone number and delivery address are shared with the courier for this. The shipping cost and date shown are estimates and may change if the address is wrong or incomplete. My payment stays in escrow until I confirm that I received the item.'**
  String get cartTermsDelivery;

  /// No description provided for @cartTermsPickupNow.
  ///
  /// In en, this message translates to:
  /// **'I agree to collect this item myself from the seller\'s pickup location. My payment stays in escrow and is released to the seller only after I confirm that I received the item.'**
  String get cartTermsPickupNow;

  /// No description provided for @cartTermsPickupLater.
  ///
  /// In en, this message translates to:
  /// **'I agree to collect this item myself and to pay the seller directly at pickup. I understand that a payment made directly to the seller is not protected by escrow, and JustQlic cannot refund or recover it.'**
  String get cartTermsPickupLater;

  /// No description provided for @cartTermsAgree.
  ///
  /// In en, this message translates to:
  /// **'I agree to the terms above'**
  String get cartTermsAgree;

  /// No description provided for @cartDeliverySave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get cartDeliverySave;

  /// No description provided for @cartDeliverySaved.
  ///
  /// In en, this message translates to:
  /// **'Delivery choice saved'**
  String get cartDeliverySaved;

  /// No description provided for @cartDeliveryLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load the delivery options'**
  String get cartDeliveryLoadFailed;

  /// No description provided for @cartErrorNoDelivery.
  ///
  /// In en, this message translates to:
  /// **'Seller doesn\'t offer delivery to your location'**
  String get cartErrorNoDelivery;

  /// No description provided for @cartErrorNoPickup.
  ///
  /// In en, this message translates to:
  /// **'Self-pickup not available for this item'**
  String get cartErrorNoPickup;

  /// No description provided for @cartErrorPayAtPickupDisabled.
  ///
  /// In en, this message translates to:
  /// **'Seller requires advance payment'**
  String get cartErrorPayAtPickupDisabled;

  /// No description provided for @cartErrorInvalidAddress.
  ///
  /// In en, this message translates to:
  /// **'Please enter complete delivery address'**
  String get cartErrorInvalidAddress;

  /// No description provided for @cartErrorShippingChanged.
  ///
  /// In en, this message translates to:
  /// **'Shipping cost has changed to {cost}. Please review'**
  String cartErrorShippingChanged(String cost);

  /// No description provided for @cartErrorShippingChangedGeneric.
  ///
  /// In en, this message translates to:
  /// **'Shipping cost has changed. Please review'**
  String get cartErrorShippingChangedGeneric;

  /// No description provided for @cartDeliveryCouriersHeading.
  ///
  /// In en, this message translates to:
  /// **'Choose a courier'**
  String get cartDeliveryCouriersHeading;

  /// No description provided for @cartDeliverySortPrice.
  ///
  /// In en, this message translates to:
  /// **'Cheapest first'**
  String get cartDeliverySortPrice;

  /// No description provided for @cartDeliverySortSpeed.
  ///
  /// In en, this message translates to:
  /// **'Fastest first'**
  String get cartDeliverySortSpeed;

  /// No description provided for @cartCourierCheapest.
  ///
  /// In en, this message translates to:
  /// **'Cheapest'**
  String get cartCourierCheapest;

  /// No description provided for @cartCourierFastest.
  ///
  /// In en, this message translates to:
  /// **'Fastest'**
  String get cartCourierFastest;

  /// No description provided for @cartCourierOption.
  ///
  /// In en, this message translates to:
  /// **'{name}, {cost}, arrives by {date}'**
  String cartCourierOption(String name, String cost, String date);

  /// No description provided for @cartCourierOptionNoDate.
  ///
  /// In en, this message translates to:
  /// **'{name}, {cost}'**
  String cartCourierOptionNoDate(String name, String cost);

  /// No description provided for @cartDeliverySummaryCourier.
  ///
  /// In en, this message translates to:
  /// **'Delivery by {courier}, {cost}, by {date}'**
  String cartDeliverySummaryCourier(String courier, String cost, String date);

  /// No description provided for @cartDeliveryNotAvailableItem.
  ///
  /// In en, this message translates to:
  /// **'Delivery is not available for this item'**
  String get cartDeliveryNotAvailableItem;

  /// No description provided for @cartDeliveryNotAvailablePin.
  ///
  /// In en, this message translates to:
  /// **'Delivery is not available to this PIN code. Try another address'**
  String get cartDeliveryNotAvailablePin;

  /// No description provided for @cartErrorCourierGone.
  ///
  /// In en, this message translates to:
  /// **'This courier is no longer available. Please choose another'**
  String get cartErrorCourierGone;

  /// No description provided for @itemPackageHeading.
  ///
  /// In en, this message translates to:
  /// **'Packed size and weight'**
  String get itemPackageHeading;

  /// No description provided for @itemPackageHelp.
  ///
  /// In en, this message translates to:
  /// **'Used to book a courier. Measure the item as it will be packed.'**
  String get itemPackageHelp;

  /// No description provided for @itemPackageWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get itemPackageWeightLabel;

  /// No description provided for @itemPackageLengthLabel.
  ///
  /// In en, this message translates to:
  /// **'Length (cm)'**
  String get itemPackageLengthLabel;

  /// No description provided for @itemPackageBreadthLabel.
  ///
  /// In en, this message translates to:
  /// **'Breadth (cm)'**
  String get itemPackageBreadthLabel;

  /// No description provided for @itemPackageHeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get itemPackageHeightLabel;

  /// No description provided for @itemPackageWeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a weight from 0.05 to 30 kg'**
  String get itemPackageWeightInvalid;

  /// No description provided for @itemPackageSizeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter each side from 1 to 150 cm'**
  String get itemPackageSizeInvalid;

  /// No description provided for @itemPackageRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter the packed weight and size of your item'**
  String get itemPackageRequired;

  /// No description provided for @cartAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'New address'**
  String get cartAddressTitle;

  /// No description provided for @cartAddressLine.
  ///
  /// In en, this message translates to:
  /// **'Street and area'**
  String get cartAddressLine;

  /// No description provided for @cartAddressCity.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get cartAddressCity;

  /// No description provided for @cartAddressPincode.
  ///
  /// In en, this message translates to:
  /// **'Pincode'**
  String get cartAddressPincode;

  /// No description provided for @cartAddressName.
  ///
  /// In en, this message translates to:
  /// **'Name this address'**
  String get cartAddressName;

  /// No description provided for @cartAddressNameHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get cartAddressNameHome;

  /// No description provided for @cartAddressNameOffice.
  ///
  /// In en, this message translates to:
  /// **'Office'**
  String get cartAddressNameOffice;

  /// No description provided for @cartAddressNameOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get cartAddressNameOther;

  /// No description provided for @cartAddressNameCustom.
  ///
  /// In en, this message translates to:
  /// **'Name (for example Mum\'s flat)'**
  String get cartAddressNameCustom;

  /// No description provided for @cartAddressMakeDefault.
  ///
  /// In en, this message translates to:
  /// **'Make this my default address'**
  String get cartAddressMakeDefault;

  /// No description provided for @cartAddressSave.
  ///
  /// In en, this message translates to:
  /// **'Save address'**
  String get cartAddressSave;

  /// No description provided for @cartAddressSaved.
  ///
  /// In en, this message translates to:
  /// **'Address saved'**
  String get cartAddressSaved;

  /// No description provided for @cartAddressSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t save the address. Please try again'**
  String get cartAddressSaveFailed;

  /// No description provided for @cartAddressFirstIsDefault.
  ///
  /// In en, this message translates to:
  /// **'Your first address is saved as your default'**
  String get cartAddressFirstIsDefault;

  /// No description provided for @addressEditTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit address'**
  String get addressEditTitle;

  /// No description provided for @myAddressesEmpty.
  ///
  /// In en, this message translates to:
  /// **'You have no saved addresses'**
  String get myAddressesEmpty;

  /// No description provided for @myAddressesEmptyHint.
  ///
  /// In en, this message translates to:
  /// **'Add one to use it for delivery and pickup'**
  String get myAddressesEmptyHint;

  /// No description provided for @myAddressesAdd.
  ///
  /// In en, this message translates to:
  /// **'Add address'**
  String get myAddressesAdd;

  /// No description provided for @myAddressesLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load your addresses'**
  String get myAddressesLoadFailed;

  /// No description provided for @addressUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressUnnamed;

  /// No description provided for @addressChipDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get addressChipDefault;

  /// No description provided for @addressChipVerified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get addressChipVerified;

  /// No description provided for @addressMenuLabel.
  ///
  /// In en, this message translates to:
  /// **'Options for {name}'**
  String addressMenuLabel(String name);

  /// No description provided for @addressMenuEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get addressMenuEdit;

  /// No description provided for @addressMenuSetDefault.
  ///
  /// In en, this message translates to:
  /// **'Set as default'**
  String get addressMenuSetDefault;

  /// No description provided for @addressMenuDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get addressMenuDelete;

  /// No description provided for @addressDeleteTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this address?'**
  String get addressDeleteTitle;

  /// No description provided for @addressDeleteMessage.
  ///
  /// In en, this message translates to:
  /// **'{name} will be removed from your saved addresses.'**
  String addressDeleteMessage(String name);

  /// No description provided for @addressDeleteConfirm.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get addressDeleteConfirm;

  /// No description provided for @addressUpdated.
  ///
  /// In en, this message translates to:
  /// **'Address updated'**
  String get addressUpdated;

  /// No description provided for @addressDefaultChanged.
  ///
  /// In en, this message translates to:
  /// **'Default address changed'**
  String get addressDefaultChanged;

  /// No description provided for @addressDeleted.
  ///
  /// In en, this message translates to:
  /// **'Address deleted'**
  String get addressDeleted;

  /// No description provided for @addressErrorInUse.
  ///
  /// In en, this message translates to:
  /// **'This address is used by an item in your cart or a listing. Remove it there first'**
  String get addressErrorInUse;

  /// No description provided for @addressErrorLimit.
  ///
  /// In en, this message translates to:
  /// **'You can save up to 10 addresses. Delete one to add another'**
  String get addressErrorLimit;

  /// No description provided for @addressActionFailed.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again'**
  String get addressActionFailed;

  /// No description provided for @sellerOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'Incoming Orders'**
  String get sellerOrdersTitle;

  /// No description provided for @sellerOrdersSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{total, plural, =1{1 order} other{{total} orders}} · {newCount} new'**
  String sellerOrdersSubtitle(int total, int newCount);

  /// No description provided for @sellerOrdersNewBadge.
  ///
  /// In en, this message translates to:
  /// **'{count} New'**
  String sellerOrdersNewBadge(String count);

  /// No description provided for @sellerOrdersTileNew.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get sellerOrdersTileNew;

  /// No description provided for @sellerOrdersTilePacking.
  ///
  /// In en, this message translates to:
  /// **'Packing'**
  String get sellerOrdersTilePacking;

  /// No description provided for @sellerOrdersTileScheduled.
  ///
  /// In en, this message translates to:
  /// **'Scheduled'**
  String get sellerOrdersTileScheduled;

  /// No description provided for @sellerOrdersTileShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get sellerOrdersTileShipped;

  /// No description provided for @sellerOrdersChipNew.
  ///
  /// In en, this message translates to:
  /// **'New Order'**
  String get sellerOrdersChipNew;

  /// No description provided for @sellerOrdersChipPacking.
  ///
  /// In en, this message translates to:
  /// **'Packing Required'**
  String get sellerOrdersChipPacking;

  /// No description provided for @sellerOrdersChipArranging.
  ///
  /// In en, this message translates to:
  /// **'Arranging pickup'**
  String get sellerOrdersChipArranging;

  /// No description provided for @sellerOrdersChipScheduled.
  ///
  /// In en, this message translates to:
  /// **'Pickup Scheduled'**
  String get sellerOrdersChipScheduled;

  /// No description provided for @sellerOrdersChipShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get sellerOrdersChipShipped;

  /// No description provided for @sellerOrdersChipReturning.
  ///
  /// In en, this message translates to:
  /// **'Returning to you'**
  String get sellerOrdersChipReturning;

  /// No description provided for @sellerOrdersChipHandedOver.
  ///
  /// In en, this message translates to:
  /// **'Handed over'**
  String get sellerOrdersChipHandedOver;

  /// No description provided for @sellerOrdersTagUrgent.
  ///
  /// In en, this message translates to:
  /// **'URGENT'**
  String get sellerOrdersTagUrgent;

  /// No description provided for @sellerOrdersTagSelfPickup.
  ///
  /// In en, this message translates to:
  /// **'Self Pickup by Buyer'**
  String get sellerOrdersTagSelfPickup;

  /// No description provided for @sellerOrdersTagPickupFailed.
  ///
  /// In en, this message translates to:
  /// **'Pickup failed'**
  String get sellerOrdersTagPickupFailed;

  /// No description provided for @sellerOrdersBuyer.
  ///
  /// In en, this message translates to:
  /// **'Buyer: {name}'**
  String sellerOrdersBuyer(String name);

  /// No description provided for @sellerOrdersBuyerUnnamed.
  ///
  /// In en, this message translates to:
  /// **'Buyer'**
  String get sellerOrdersBuyerUnnamed;

  /// No description provided for @sellerOrdersStartPacking.
  ///
  /// In en, this message translates to:
  /// **'Start Packing'**
  String get sellerOrdersStartPacking;

  /// No description provided for @sellerOrdersReject.
  ///
  /// In en, this message translates to:
  /// **'Reject'**
  String get sellerOrdersReject;

  /// No description provided for @sellerOrdersContinuePacking.
  ///
  /// In en, this message translates to:
  /// **'Continue Packing'**
  String get sellerOrdersContinuePacking;

  /// No description provided for @sellerOrdersSchedulePickup.
  ///
  /// In en, this message translates to:
  /// **'Schedule Pickup'**
  String get sellerOrdersSchedulePickup;

  /// No description provided for @sellerOrdersViewSchedule.
  ///
  /// In en, this message translates to:
  /// **'View Schedule'**
  String get sellerOrdersViewSchedule;

  /// No description provided for @sellerOrdersReschedulePickup.
  ///
  /// In en, this message translates to:
  /// **'Reschedule Pickup'**
  String get sellerOrdersReschedulePickup;

  /// No description provided for @sellerOrdersViewPickupDetails.
  ///
  /// In en, this message translates to:
  /// **'View Pickup Details'**
  String get sellerOrdersViewPickupDetails;

  /// No description provided for @sellerOrdersMarkHandedOver.
  ///
  /// In en, this message translates to:
  /// **'Mark as handed over'**
  String get sellerOrdersMarkHandedOver;

  /// No description provided for @sellerOrdersShippedStatus.
  ///
  /// In en, this message translates to:
  /// **'Order Shipped'**
  String get sellerOrdersShippedStatus;

  /// No description provided for @sellerOrdersDetails.
  ///
  /// In en, this message translates to:
  /// **'Order details'**
  String get sellerOrdersDetails;

  /// No description provided for @sellerOrdersItemPhoto.
  ///
  /// In en, this message translates to:
  /// **'Item photo'**
  String get sellerOrdersItemPhoto;

  /// No description provided for @sellerOrdersHandOverQuestion.
  ///
  /// In en, this message translates to:
  /// **'Has the buyer collected the item?'**
  String get sellerOrdersHandOverQuestion;

  /// No description provided for @sellerOrdersHandOverConfirm.
  ///
  /// In en, this message translates to:
  /// **'Yes, handed over'**
  String get sellerOrdersHandOverConfirm;

  /// No description provided for @sellerOrdersPickupDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup details'**
  String get sellerOrdersPickupDetailsTitle;

  /// No description provided for @sellerOrdersPickupDetailsHint.
  ///
  /// In en, this message translates to:
  /// **'The buyer collects the item from this address'**
  String get sellerOrdersPickupDetailsHint;

  /// No description provided for @sellerOrdersEmpty.
  ///
  /// In en, this message translates to:
  /// **'No incoming orders yet. Orders for your listings will appear here'**
  String get sellerOrdersEmpty;

  /// No description provided for @sellerOrdersShowingAll.
  ///
  /// In en, this message translates to:
  /// **'Showing all {count} incoming orders'**
  String sellerOrdersShowingAll(int count);

  /// No description provided for @sellerOrdersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your incoming orders. Pull down or tap Retry'**
  String get sellerOrdersLoadFailed;

  /// No description provided for @sellerOrdersActionNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'This order has already moved to the next step. Refreshing'**
  String get sellerOrdersActionNotAllowed;

  /// No description provided for @sellerOrdersNotFound.
  ///
  /// In en, this message translates to:
  /// **'This order is no longer available'**
  String get sellerOrdersNotFound;

  /// No description provided for @sellerOrdersBookingFailed.
  ///
  /// In en, this message translates to:
  /// **'We could not arrange the shipment. Please try again'**
  String get sellerOrdersBookingFailed;

  /// No description provided for @sellerOrdersNoLogistics.
  ///
  /// In en, this message translates to:
  /// **'No pickup service in your area. Contact support'**
  String get sellerOrdersNoLogistics;

  /// No description provided for @packingTitle.
  ///
  /// In en, this message translates to:
  /// **'Pack & Upload Proof'**
  String get packingTitle;

  /// No description provided for @packingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Required before pickup is scheduled'**
  String get packingSubtitle;

  /// No description provided for @packingOrderRef.
  ///
  /// In en, this message translates to:
  /// **'Order #{number}'**
  String packingOrderRef(String number);

  /// No description provided for @packingStepsTitle.
  ///
  /// In en, this message translates to:
  /// **'STEPS TO FOLLOW:'**
  String get packingStepsTitle;

  /// No description provided for @packingStep1.
  ///
  /// In en, this message translates to:
  /// **'Photograph the item clearly from all angles'**
  String get packingStep1;

  /// No description provided for @packingStep2.
  ///
  /// In en, this message translates to:
  /// **'Wrap item securely with bubble wrap/foam'**
  String get packingStep2;

  /// No description provided for @packingStep3.
  ///
  /// In en, this message translates to:
  /// **'Place in a sturdy box or cover'**
  String get packingStep3;

  /// No description provided for @packingStep4.
  ///
  /// In en, this message translates to:
  /// **'Photograph the packed item showing all sides'**
  String get packingStep4;

  /// No description provided for @packingItemPhotos.
  ///
  /// In en, this message translates to:
  /// **'Item Photos'**
  String get packingItemPhotos;

  /// No description provided for @packingItemPhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Min {min}, max {max} photos required'**
  String packingItemPhotosHint(int min, int max);

  /// No description provided for @packingPackagePhotos.
  ///
  /// In en, this message translates to:
  /// **'Packaging Photos'**
  String get packingPackagePhotos;

  /// No description provided for @packingPackagePhotosHint.
  ///
  /// In en, this message translates to:
  /// **'Show packed item clearly'**
  String get packingPackagePhotosHint;

  /// No description provided for @packingCount.
  ///
  /// In en, this message translates to:
  /// **'{count}/{max}'**
  String packingCount(int count, int max);

  /// No description provided for @packingCountLabel.
  ///
  /// In en, this message translates to:
  /// **'{count} of {max} photos added'**
  String packingCountLabel(int count, int max);

  /// No description provided for @packingAdd.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get packingAdd;

  /// No description provided for @packingAddItemPhoto.
  ///
  /// In en, this message translates to:
  /// **'Add item photo'**
  String get packingAddItemPhoto;

  /// No description provided for @packingAddPackagePhoto.
  ///
  /// In en, this message translates to:
  /// **'Add packaging photo'**
  String get packingAddPackagePhoto;

  /// No description provided for @packingItemPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Item photo {index} of {count}'**
  String packingItemPhotoLabel(int index, int count);

  /// No description provided for @packingPackagePhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Packaging photo {index} of {count}'**
  String packingPackagePhotoLabel(int index, int count);

  /// No description provided for @packingRemovePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get packingRemovePhoto;

  /// No description provided for @packingUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading photo'**
  String get packingUploading;

  /// No description provided for @packingRetryUpload.
  ///
  /// In en, this message translates to:
  /// **'Upload failed. Tap to try again'**
  String get packingRetryUpload;

  /// No description provided for @packingTakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take a photo'**
  String get packingTakePhoto;

  /// No description provided for @packingChooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get packingChooseGallery;

  /// No description provided for @packingSizeTitle.
  ///
  /// In en, this message translates to:
  /// **'Packed size and weight'**
  String get packingSizeTitle;

  /// No description provided for @packingSizeHint.
  ///
  /// In en, this message translates to:
  /// **'Used to book a courier. Measure the item as it will be packed'**
  String get packingSizeHint;

  /// No description provided for @packingWeight.
  ///
  /// In en, this message translates to:
  /// **'Weight (kg)'**
  String get packingWeight;

  /// No description provided for @packingLength.
  ///
  /// In en, this message translates to:
  /// **'Length (cm)'**
  String get packingLength;

  /// No description provided for @packingBreadth.
  ///
  /// In en, this message translates to:
  /// **'Breadth (cm)'**
  String get packingBreadth;

  /// No description provided for @packingHeight.
  ///
  /// In en, this message translates to:
  /// **'Height (cm)'**
  String get packingHeight;

  /// No description provided for @packingWeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a packed weight between 0.05 and 30 kg'**
  String get packingWeightInvalid;

  /// No description provided for @packingSideInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter each side between 1 and 150 cm'**
  String get packingSideInvalid;

  /// No description provided for @packingEscrow.
  ///
  /// In en, this message translates to:
  /// **'Payment of {amount} is held in escrow and will be released once buyer confirms delivery.'**
  String packingEscrow(String amount);

  /// No description provided for @packingSubmit.
  ///
  /// In en, this message translates to:
  /// **'Submit Proof & Schedule Pickup'**
  String get packingSubmit;

  /// No description provided for @packingMissingHint.
  ///
  /// In en, this message translates to:
  /// **'Add at least {items, plural, =1{1 item photo} other{{items} item photos}} + {packages, plural, =1{1 packaging photo} other{{packages} packaging photos}}'**
  String packingMissingHint(int items, int packages);

  /// No description provided for @packingErrorImageRequired.
  ///
  /// In en, this message translates to:
  /// **'Please upload package images before scheduling pickup'**
  String get packingErrorImageRequired;

  /// No description provided for @packingErrorUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload images. Try again'**
  String get packingErrorUploadFailed;

  /// No description provided for @packingErrorQualityLow.
  ///
  /// In en, this message translates to:
  /// **'Image quality low. Upload clearer photo'**
  String get packingErrorQualityLow;

  /// No description provided for @packingErrorLimit.
  ///
  /// In en, this message translates to:
  /// **'You can\'t add more photos here'**
  String get packingErrorLimit;

  /// No description provided for @packingErrorPhotoInvalid.
  ///
  /// In en, this message translates to:
  /// **'This photo can\'t be used. Choose another'**
  String get packingErrorPhotoInvalid;

  /// No description provided for @packingPhotoDenied.
  ///
  /// In en, this message translates to:
  /// **'Allow access to your camera or photos in Settings to add a photo'**
  String get packingPhotoDenied;

  /// No description provided for @packingLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this order. Tap Retry'**
  String get packingLoadFailed;

  /// No description provided for @packingDone.
  ///
  /// In en, this message translates to:
  /// **'Proof uploaded. Schedule the pickup next'**
  String get packingDone;

  /// No description provided for @pickupTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule Pickup'**
  String get pickupTitle;

  /// No description provided for @pickupRescheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Reschedule Pickup'**
  String get pickupRescheduleTitle;

  /// No description provided for @pickupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose a convenient time for pickup'**
  String get pickupSubtitle;

  /// No description provided for @pickupAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup Address'**
  String get pickupAddressLabel;

  /// No description provided for @pickupChangeAddress.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get pickupChangeAddress;

  /// No description provided for @pickupChangeAddressLabel.
  ///
  /// In en, this message translates to:
  /// **'Change pickup address'**
  String get pickupChangeAddressLabel;

  /// No description provided for @pickupChooseAddress.
  ///
  /// In en, this message translates to:
  /// **'Choose pickup address'**
  String get pickupChooseAddress;

  /// No description provided for @pickupAddAddress.
  ///
  /// In en, this message translates to:
  /// **'Add a new address'**
  String get pickupAddAddress;

  /// No description provided for @pickupNoAddress.
  ///
  /// In en, this message translates to:
  /// **'Add the address the courier collects from'**
  String get pickupNoAddress;

  /// No description provided for @pickupAddressIncomplete.
  ///
  /// In en, this message translates to:
  /// **'This address is incomplete. Update it or choose another'**
  String get pickupAddressIncomplete;

  /// No description provided for @pickupSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Select Date'**
  String get pickupSelectDate;

  /// No description provided for @pickupSelectSlot.
  ///
  /// In en, this message translates to:
  /// **'Select Time Slot'**
  String get pickupSelectSlot;

  /// No description provided for @pickupSlotMorning.
  ///
  /// In en, this message translates to:
  /// **'Morning'**
  String get pickupSlotMorning;

  /// No description provided for @pickupSlotAfternoon.
  ///
  /// In en, this message translates to:
  /// **'Afternoon'**
  String get pickupSlotAfternoon;

  /// No description provided for @pickupSlotEvening.
  ///
  /// In en, this message translates to:
  /// **'Evening'**
  String get pickupSlotEvening;

  /// No description provided for @pickupSlotTime.
  ///
  /// In en, this message translates to:
  /// **'{from} – {to}'**
  String pickupSlotTime(String from, String to);

  /// No description provided for @pickupSlotClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get pickupSlotClosed;

  /// No description provided for @pickupPartnerLabel.
  ///
  /// In en, this message translates to:
  /// **'Logistics Partner'**
  String get pickupPartnerLabel;

  /// No description provided for @pickupPartnerFeatures.
  ///
  /// In en, this message translates to:
  /// **'Tracked • Insured • Door-to-door'**
  String get pickupPartnerFeatures;

  /// No description provided for @pickupPartnerFallback.
  ///
  /// In en, this message translates to:
  /// **'Courier partner'**
  String get pickupPartnerFallback;

  /// No description provided for @pickupAvailable.
  ///
  /// In en, this message translates to:
  /// **'I will be available at this address during this slot'**
  String get pickupAvailable;

  /// No description provided for @pickupConsent.
  ///
  /// In en, this message translates to:
  /// **'I agree to share my name, phone number and this address with the courier'**
  String get pickupConsent;

  /// No description provided for @pickupScheduleBy.
  ///
  /// In en, this message translates to:
  /// **'Schedule by {time}'**
  String pickupScheduleBy(String time);

  /// No description provided for @pickupReschedulesLeft.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No reschedules left} =1{1 reschedule left} other{{count} reschedules left}}'**
  String pickupReschedulesLeft(int count);

  /// No description provided for @pickupConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm Pickup'**
  String get pickupConfirm;

  /// No description provided for @pickupArranging.
  ///
  /// In en, this message translates to:
  /// **'Arranging your pickup…'**
  String get pickupArranging;

  /// No description provided for @pickupArrangingHint.
  ///
  /// In en, this message translates to:
  /// **'We\'re booking the courier. This takes a few seconds'**
  String get pickupArrangingHint;

  /// No description provided for @pickupBooked.
  ///
  /// In en, this message translates to:
  /// **'Pickup Scheduled!'**
  String get pickupBooked;

  /// No description provided for @pickupBookedCourier.
  ///
  /// In en, this message translates to:
  /// **'{courier} will collect your item'**
  String pickupBookedCourier(String courier);

  /// No description provided for @pickupAwb.
  ///
  /// In en, this message translates to:
  /// **'Tracking number {awb}'**
  String pickupAwb(String awb);

  /// No description provided for @pickupDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get pickupDone;

  /// No description provided for @pickupStillArranging.
  ///
  /// In en, this message translates to:
  /// **'We\'ll notify you when the pickup is booked'**
  String get pickupStillArranging;

  /// No description provided for @pickupFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t book the pickup'**
  String get pickupFailedTitle;

  /// No description provided for @pickupRescheduleFailed.
  ///
  /// In en, this message translates to:
  /// **'The courier could not take the new date. Your pickup stays as booked'**
  String get pickupRescheduleFailed;

  /// No description provided for @pickupTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get pickupTryAgain;

  /// No description provided for @pickupLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the pickup options. Tap Retry'**
  String get pickupLoadFailed;

  /// No description provided for @pickupErrorInvalidTimeslot.
  ///
  /// In en, this message translates to:
  /// **'Selected time slot unavailable'**
  String get pickupErrorInvalidTimeslot;

  /// No description provided for @pickupErrorMaxReschedules.
  ///
  /// In en, this message translates to:
  /// **'Pickup can be rescheduled only twice. Contact support'**
  String get pickupErrorMaxReschedules;

  /// No description provided for @pickupScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup schedule'**
  String get pickupScheduleTitle;

  /// No description provided for @pickupScheduleDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get pickupScheduleDate;

  /// No description provided for @pickupScheduleSlot.
  ///
  /// In en, this message translates to:
  /// **'Time slot'**
  String get pickupScheduleSlot;

  /// No description provided for @pickupScheduleCourier.
  ///
  /// In en, this message translates to:
  /// **'Courier'**
  String get pickupScheduleCourier;

  /// No description provided for @pickupScheduleAwb.
  ///
  /// In en, this message translates to:
  /// **'Tracking number (AWB)'**
  String get pickupScheduleAwb;

  /// No description provided for @pickupScheduleContact.
  ///
  /// In en, this message translates to:
  /// **'Contact support for the courier\'s contact details'**
  String get pickupScheduleContact;

  /// No description provided for @pickupScheduleRequested.
  ///
  /// In en, this message translates to:
  /// **'New date requested: {date}'**
  String pickupScheduleRequested(String date);

  /// No description provided for @pickupScheduleDownloadLabel.
  ///
  /// In en, this message translates to:
  /// **'Download label'**
  String get pickupScheduleDownloadLabel;

  /// No description provided for @pickupScheduleLabelCopied.
  ///
  /// In en, this message translates to:
  /// **'Label link copied. Open it in your browser to print'**
  String get pickupScheduleLabelCopied;

  /// No description provided for @pickupScheduleReschedule.
  ///
  /// In en, this message translates to:
  /// **'Reschedule'**
  String get pickupScheduleReschedule;

  /// No description provided for @pickupScheduleLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the pickup schedule. Tap Retry'**
  String get pickupScheduleLoadFailed;

  /// No description provided for @notifPickupScheduledTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup booked'**
  String get notifPickupScheduledTitle;

  /// No description provided for @notifPickupScheduledBody.
  ///
  /// In en, this message translates to:
  /// **'{courier} will collect {item} on {date}'**
  String notifPickupScheduledBody(String courier, String item, String date);

  /// No description provided for @notifPickupReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule your pickup'**
  String get notifPickupReminderTitle;

  /// No description provided for @notifPickupReminderBody.
  ///
  /// In en, this message translates to:
  /// **'Pack the item and schedule the pickup now so the order is not delayed'**
  String get notifPickupReminderBody;

  /// No description provided for @notifPickupDelayedTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup delayed'**
  String get notifPickupDelayedTitle;

  /// No description provided for @notifPickupDelayedBody.
  ///
  /// In en, this message translates to:
  /// **'Pickup delayed. We\'ll notify you when rescheduled'**
  String get notifPickupDelayedBody;

  /// No description provided for @sellerOrdersPickupBooked.
  ///
  /// In en, this message translates to:
  /// **'Pickup booked'**
  String get sellerOrdersPickupBooked;

  /// No description provided for @sellerOrdersPickupArranging.
  ///
  /// In en, this message translates to:
  /// **'We\'re arranging your pickup. We\'ll notify you when it\'s booked'**
  String get sellerOrdersPickupArranging;

  /// No description provided for @trackingTitle.
  ///
  /// In en, this message translates to:
  /// **'Track order'**
  String get trackingTitle;

  /// No description provided for @trackingOrderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order {orderNumber}'**
  String trackingOrderNumber(String orderNumber);

  /// No description provided for @trackingEtaPartner.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery {date}'**
  String trackingEtaPartner(String date);

  /// No description provided for @trackingEtaQuote.
  ///
  /// In en, this message translates to:
  /// **'Expected by {date}'**
  String trackingEtaQuote(String date);

  /// No description provided for @trackingCopyAwb.
  ///
  /// In en, this message translates to:
  /// **'Copy tracking number'**
  String get trackingCopyAwb;

  /// No description provided for @trackingAwbCopied.
  ///
  /// In en, this message translates to:
  /// **'Tracking number copied'**
  String get trackingAwbCopied;

  /// No description provided for @trackingCopyCourierLink.
  ///
  /// In en, this message translates to:
  /// **'Copy courier tracking link'**
  String get trackingCopyCourierLink;

  /// No description provided for @trackingLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied. Open it in your browser'**
  String get trackingLinkCopied;

  /// No description provided for @trackingStaleBanner.
  ///
  /// In en, this message translates to:
  /// **'Tracking not updated. We\'re investigating'**
  String get trackingStaleBanner;

  /// No description provided for @trackingExceptionBanner.
  ///
  /// In en, this message translates to:
  /// **'Delivery delayed due to logistical issues'**
  String get trackingExceptionBanner;

  /// No description provided for @trackingLostBanner.
  ///
  /// In en, this message translates to:
  /// **'Item cannot be located. Dispute process initiated'**
  String get trackingLostBanner;

  /// No description provided for @trackingAttempt.
  ///
  /// In en, this message translates to:
  /// **'Attempt {count} of {max}'**
  String trackingAttempt(int count, int max);

  /// No description provided for @trackingContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get trackingContactSupport;

  /// No description provided for @trackingEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tracking starts once the courier collects your item'**
  String get trackingEmpty;

  /// No description provided for @trackingLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load tracking. Try again'**
  String get trackingLoadFailed;

  /// No description provided for @trackingProgress.
  ///
  /// In en, this message translates to:
  /// **'Shipment progress'**
  String get trackingProgress;

  /// No description provided for @trackingStepPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up from seller'**
  String get trackingStepPickedUp;

  /// No description provided for @trackingStepAtHub.
  ///
  /// In en, this message translates to:
  /// **'At logistics hub'**
  String get trackingStepAtHub;

  /// No description provided for @trackingStepInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit to destination'**
  String get trackingStepInTransit;

  /// No description provided for @trackingStepDelayed.
  ///
  /// In en, this message translates to:
  /// **'Delayed'**
  String get trackingStepDelayed;

  /// No description provided for @trackingStepOutForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Out for delivery'**
  String get trackingStepOutForDelivery;

  /// No description provided for @trackingStepDeliveryFailed.
  ///
  /// In en, this message translates to:
  /// **'Delivery attempt failed'**
  String get trackingStepDeliveryFailed;

  /// No description provided for @trackingStepDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get trackingStepDelivered;

  /// No description provided for @trackingStepReturning.
  ///
  /// In en, this message translates to:
  /// **'Returning to seller'**
  String get trackingStepReturning;

  /// No description provided for @trackingStepLost.
  ///
  /// In en, this message translates to:
  /// **'Item cannot be located'**
  String get trackingStepLost;

  /// No description provided for @trackingStatusAwaitingPickup.
  ///
  /// In en, this message translates to:
  /// **'Awaiting pickup'**
  String get trackingStatusAwaitingPickup;

  /// No description provided for @trackingStatusPendingPickupPayment.
  ///
  /// In en, this message translates to:
  /// **'Pay at pickup'**
  String get trackingStatusPendingPickupPayment;

  /// No description provided for @trackingStatusPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Picked up'**
  String get trackingStatusPickedUp;

  /// No description provided for @trackingStatusInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get trackingStatusInTransit;

  /// No description provided for @trackingStatusOutForDelivery.
  ///
  /// In en, this message translates to:
  /// **'Out for delivery'**
  String get trackingStatusOutForDelivery;

  /// No description provided for @trackingStatusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get trackingStatusDelivered;

  /// No description provided for @trackingStatusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get trackingStatusCompleted;

  /// No description provided for @trackingStatusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get trackingStatusCancelled;

  /// No description provided for @trackingStatusReturn.
  ///
  /// In en, this message translates to:
  /// **'Return'**
  String get trackingStatusReturn;

  /// No description provided for @trackingStatusDispute.
  ///
  /// In en, this message translates to:
  /// **'Dispute'**
  String get trackingStatusDispute;

  /// No description provided for @notifOrderUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Order update'**
  String get notifOrderUpdateTitle;

  /// No description provided for @notifOrderPickedUpBody.
  ///
  /// In en, this message translates to:
  /// **'Your item has been picked up'**
  String get notifOrderPickedUpBody;

  /// No description provided for @notifOrderInTransitBody.
  ///
  /// In en, this message translates to:
  /// **'Your item is on its way'**
  String get notifOrderInTransitBody;

  /// No description provided for @notifOrderOutForDeliveryBody.
  ///
  /// In en, this message translates to:
  /// **'Your item is out for delivery'**
  String get notifOrderOutForDeliveryBody;

  /// No description provided for @notifOrderDeliveredBody.
  ///
  /// In en, this message translates to:
  /// **'Your item has been delivered'**
  String get notifOrderDeliveredBody;

  /// No description provided for @notifShipmentDelayedTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery delayed'**
  String get notifShipmentDelayedTitle;

  /// No description provided for @notifShipmentLostTitle.
  ///
  /// In en, this message translates to:
  /// **'Item cannot be located'**
  String get notifShipmentLostTitle;

  /// No description provided for @notifPickupFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup failed'**
  String get notifPickupFailedTitle;

  /// No description provided for @notifPickupFailedRescheduledBody.
  ///
  /// In en, this message translates to:
  /// **'Seller not available. Rescheduling pickup'**
  String get notifPickupFailedRescheduledBody;

  /// No description provided for @notifPickupFailedNewDate.
  ///
  /// In en, this message translates to:
  /// **'New pickup on {date}'**
  String notifPickupFailedNewDate(String date);

  /// No description provided for @notifPickupFailedChooseAnother.
  ///
  /// In en, this message translates to:
  /// **'Tap Reschedule to choose another date'**
  String get notifPickupFailedChooseAnother;

  /// No description provided for @notifPickupFailedEscalatedBody.
  ///
  /// In en, this message translates to:
  /// **'Pickup failed again. Pickup can be rescheduled only twice. Contact support'**
  String get notifPickupFailedEscalatedBody;

  /// No description provided for @notifPickupFailedMismatchBody.
  ///
  /// In en, this message translates to:
  /// **'Item doesn\'t match order. Escalating to support'**
  String get notifPickupFailedMismatchBody;

  /// No description provided for @notifPickedUpTitle.
  ///
  /// In en, this message translates to:
  /// **'Item picked up'**
  String get notifPickedUpTitle;

  /// No description provided for @notifPickedUpBody.
  ///
  /// In en, this message translates to:
  /// **'Picked up by {courier}, AWB {awb}. Order {orderNumber}, {time}'**
  String notifPickedUpBody(String courier, String awb, String orderNumber, String time);

  /// No description provided for @notifPickedUpNoAwbBody.
  ///
  /// In en, this message translates to:
  /// **'Picked up by {courier}. Order {orderNumber}, {time}'**
  String notifPickedUpNoAwbBody(String courier, String orderNumber, String time);

  /// No description provided for @checkoutTitle.
  ///
  /// In en, this message translates to:
  /// **'Checkout'**
  String get checkoutTitle;

  /// No description provided for @checkoutSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'Order summary'**
  String get checkoutSummaryTitle;

  /// No description provided for @checkoutRowItems.
  ///
  /// In en, this message translates to:
  /// **'Item price'**
  String get checkoutRowItems;

  /// No description provided for @checkoutRowShipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get checkoutRowShipping;

  /// No description provided for @checkoutRowFee.
  ///
  /// In en, this message translates to:
  /// **'Platform fee'**
  String get checkoutRowFee;

  /// No description provided for @checkoutRowTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get checkoutRowTotal;

  /// No description provided for @checkoutRowPayNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get checkoutRowPayNow;

  /// No description provided for @checkoutRowPayAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Pay at pickup'**
  String get checkoutRowPayAtPickup;

  /// No description provided for @checkoutTermsLabel.
  ///
  /// In en, this message translates to:
  /// **'I agree to the terms of this purchase. My payment is held in escrow until I confirm that I received the item.'**
  String get checkoutTermsLabel;

  /// No description provided for @checkoutTermsLabelPickup.
  ///
  /// In en, this message translates to:
  /// **'I agree to the terms of this purchase. I will pay the seller directly when I collect the item. This is not protected by escrow.'**
  String get checkoutTermsLabelPickup;

  /// No description provided for @checkoutTermsLabelMixed.
  ///
  /// In en, this message translates to:
  /// **'I agree to the terms of this purchase. Items paid now are held in escrow until I confirm that I received them. Items marked Pay at Pickup are paid to the seller directly and are not protected by escrow.'**
  String get checkoutTermsLabelMixed;

  /// No description provided for @checkoutContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue to payment'**
  String get checkoutContinue;

  /// No description provided for @checkoutContinueToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Continue to confirm'**
  String get checkoutContinueToConfirm;

  /// No description provided for @checkoutConfirmOrder.
  ///
  /// In en, this message translates to:
  /// **'Confirm order'**
  String get checkoutConfirmOrder;

  /// No description provided for @checkoutPay.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount}'**
  String checkoutPay(String amount);

  /// No description provided for @checkoutPayAtPickupLineNote.
  ///
  /// In en, this message translates to:
  /// **'Pay {amount} to the seller at pickup'**
  String checkoutPayAtPickupLineNote(String amount);

  /// No description provided for @checkoutTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get checkoutTryAgain;

  /// No description provided for @checkoutCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel checkout'**
  String get checkoutCancel;

  /// No description provided for @checkoutLineLabel.
  ///
  /// In en, this message translates to:
  /// **'{title}, {amount}, from {seller}'**
  String checkoutLineLabel(String title, String amount, String seller);

  /// No description provided for @checkoutEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to check out'**
  String get checkoutEmptyTitle;

  /// No description provided for @checkoutEmptyBody.
  ///
  /// In en, this message translates to:
  /// **'The items you chose are no longer in your cart or can\'t be bought.'**
  String get checkoutEmptyBody;

  /// No description provided for @checkoutBackToCart.
  ///
  /// In en, this message translates to:
  /// **'Back to cart'**
  String get checkoutBackToCart;

  /// No description provided for @checkoutTimedOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment timed out'**
  String get checkoutTimedOutTitle;

  /// No description provided for @checkoutLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t load this checkout'**
  String get checkoutLoadFailed;

  /// No description provided for @checkoutInProgressTitle.
  ///
  /// In en, this message translates to:
  /// **'You already have a checkout in progress'**
  String get checkoutInProgressTitle;

  /// No description provided for @checkoutInProgressBody.
  ///
  /// In en, this message translates to:
  /// **'Resume it, or cancel it and start a new one with these items.'**
  String get checkoutInProgressBody;

  /// No description provided for @checkoutResume.
  ///
  /// In en, this message translates to:
  /// **'Resume checkout'**
  String get checkoutResume;

  /// No description provided for @checkoutCancelAndContinue.
  ///
  /// In en, this message translates to:
  /// **'Cancel it and continue'**
  String get checkoutCancelAndContinue;

  /// No description provided for @checkoutCheckAgain.
  ///
  /// In en, this message translates to:
  /// **'Check again'**
  String get checkoutCheckAgain;

  /// No description provided for @checkoutErrorPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment unsuccessful. Please try again'**
  String get checkoutErrorPaymentFailed;

  /// No description provided for @checkoutErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'Payment timed out. Your cart is still saved'**
  String get checkoutErrorTimeout;

  /// No description provided for @checkoutErrorGatewayUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Payment service temporarily unavailable'**
  String get checkoutErrorGatewayUnavailable;

  /// No description provided for @checkoutErrorInsufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Payment failed due to insufficient funds'**
  String get checkoutErrorInsufficientBalance;

  /// No description provided for @checkoutErrorNotFound.
  ///
  /// In en, this message translates to:
  /// **'This checkout was not found'**
  String get checkoutErrorNotFound;

  /// No description provided for @checkoutErrorNothingToPay.
  ///
  /// In en, this message translates to:
  /// **'Nothing to pay online. Confirm your order instead'**
  String get checkoutErrorNothingToPay;

  /// No description provided for @checkoutErrorPaymentRequired.
  ///
  /// In en, this message translates to:
  /// **'This checkout needs an online payment'**
  String get checkoutErrorPaymentRequired;

  /// No description provided for @checkoutErrorDeliveryNotChosen.
  ///
  /// In en, this message translates to:
  /// **'Choose how to receive each item'**
  String get checkoutErrorDeliveryNotChosen;

  /// No description provided for @checkoutErrorInProgress.
  ///
  /// In en, this message translates to:
  /// **'You already have a checkout in progress'**
  String get checkoutErrorInProgress;

  /// No description provided for @checkoutErrorAlreadyPaid.
  ///
  /// In en, this message translates to:
  /// **'This checkout is already paid'**
  String get checkoutErrorAlreadyPaid;

  /// No description provided for @checkoutErrorClosed.
  ///
  /// In en, this message translates to:
  /// **'This checkout is closed. Your cart is still saved'**
  String get checkoutErrorClosed;

  /// No description provided for @checkoutClosedTitle.
  ///
  /// In en, this message translates to:
  /// **'Checkout closed'**
  String get checkoutClosedTitle;

  /// No description provided for @checkoutConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Order confirmed'**
  String get checkoutConfirmedTitle;

  /// No description provided for @checkoutConfirmedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Your order is placed} other{Your {count} orders are placed}}'**
  String checkoutConfirmedSubtitle(int count);

  /// No description provided for @checkoutOrderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order {number}'**
  String checkoutOrderNumber(String number);

  /// No description provided for @checkoutSoldBy.
  ///
  /// In en, this message translates to:
  /// **'Sold by {seller}'**
  String checkoutSoldBy(String seller);

  /// No description provided for @checkoutPaidByEscrow.
  ///
  /// In en, this message translates to:
  /// **'Paid by escrow'**
  String get checkoutPaidByEscrow;

  /// No description provided for @checkoutPendingPickupPayment.
  ///
  /// In en, this message translates to:
  /// **'Pending Pickup Payment'**
  String get checkoutPendingPickupPayment;

  /// No description provided for @checkoutPayAtPickupConfirmedNote.
  ///
  /// In en, this message translates to:
  /// **'Pay the seller when you collect it. Not protected by escrow.'**
  String get checkoutPayAtPickupConfirmedNote;

  /// No description provided for @checkoutDroppedHeading.
  ///
  /// In en, this message translates to:
  /// **'Not ordered'**
  String get checkoutDroppedHeading;

  /// No description provided for @checkoutDroppedNote.
  ///
  /// In en, this message translates to:
  /// **'We could not place this order. Nothing was charged and the item is still in your cart.'**
  String get checkoutDroppedNote;

  /// No description provided for @checkoutTrackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track order'**
  String get checkoutTrackOrder;

  /// No description provided for @checkoutContinueShopping.
  ///
  /// In en, this message translates to:
  /// **'Continue shopping'**
  String get checkoutContinueShopping;

  /// No description provided for @checkoutRefundedHeading.
  ///
  /// In en, this message translates to:
  /// **'Refunded'**
  String get checkoutRefundedHeading;

  /// No description provided for @checkoutRefundedNote.
  ///
  /// In en, this message translates to:
  /// **'We could not complete this item. The money for it has been refunded.'**
  String get checkoutRefundedNote;

  /// No description provided for @checkoutOrdersPending.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{We\'re still placing 1 order. Check again in a moment.} other{We\'re still placing {count} orders. Check again in a moment.}}'**
  String checkoutOrdersPending(int count);

  /// No description provided for @notifOrderPlacedTitle.
  ///
  /// In en, this message translates to:
  /// **'Order placed'**
  String get notifOrderPlacedTitle;

  /// No description provided for @notifOrderPlacedBody.
  ///
  /// In en, this message translates to:
  /// **'Your order {orderNumber} is confirmed'**
  String notifOrderPlacedBody(String orderNumber);

  /// No description provided for @notifNewOrderTitle.
  ///
  /// In en, this message translates to:
  /// **'New order'**
  String get notifNewOrderTitle;

  /// No description provided for @notifNewOrderBody.
  ///
  /// In en, this message translates to:
  /// **'{buyer} bought {item}'**
  String notifNewOrderBody(String buyer, String item);

  /// No description provided for @notifNewOrderPickupBody.
  ///
  /// In en, this message translates to:
  /// **'{buyer} will collect {item} and pay you at pickup'**
  String notifNewOrderPickupBody(String buyer, String item);

  /// No description provided for @notifOrderPlacedPickupBody.
  ///
  /// In en, this message translates to:
  /// **'Your order {orderNumber} is confirmed. Pay the seller when you collect it. Pay at Pickup is not protected by escrow'**
  String notifOrderPlacedPickupBody(String orderNumber);

  /// No description provided for @notifOrderDroppedTitle.
  ///
  /// In en, this message translates to:
  /// **'Order not placed'**
  String get notifOrderDroppedTitle;

  /// No description provided for @notifOrderDroppedBody.
  ///
  /// In en, this message translates to:
  /// **'We could not place your order for {item}. It is still in your cart'**
  String notifOrderDroppedBody(String item);

  /// No description provided for @notifPickupCancelledTitle.
  ///
  /// In en, this message translates to:
  /// **'Order cancelled'**
  String get notifPickupCancelledTitle;

  /// No description provided for @notifPickupCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'Order {orderNumber} was cancelled because the item was not collected in time'**
  String notifPickupCancelledBody(String orderNumber);

  /// No description provided for @notifPaymentFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment unsuccessful'**
  String get notifPaymentFailedTitle;

  /// No description provided for @notifPaymentFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Your cart is still saved'**
  String get notifPaymentFailedBody;

  /// No description provided for @notifPaymentFailedFundsBody.
  ///
  /// In en, this message translates to:
  /// **'Payment failed due to insufficient funds. Your cart is still saved'**
  String get notifPaymentFailedFundsBody;

  /// No description provided for @notifPaymentRefundedTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment refunded'**
  String get notifPaymentRefundedTitle;

  /// No description provided for @notifPaymentRefundedBody.
  ///
  /// In en, this message translates to:
  /// **'Your payment arrived after the checkout expired and has been refunded'**
  String get notifPaymentRefundedBody;

  /// No description provided for @notifCheckoutExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment timed out'**
  String get notifCheckoutExpiredTitle;

  /// No description provided for @notifCheckoutExpiredBody.
  ///
  /// In en, this message translates to:
  /// **'Your cart is still saved'**
  String get notifCheckoutExpiredBody;

  /// No description provided for @notifOrderRefundedTitle.
  ///
  /// In en, this message translates to:
  /// **'Item refunded'**
  String get notifOrderRefundedTitle;

  /// No description provided for @notifOrderRefundedBody.
  ///
  /// In en, this message translates to:
  /// **'We could not complete one of your items, refunded'**
  String get notifOrderRefundedBody;

  /// No description provided for @receiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delivery'**
  String get receiptTitle;

  /// No description provided for @receiptSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Upload proof images'**
  String get receiptSubtitle;

  /// No description provided for @receiptOrderId.
  ///
  /// In en, this message translates to:
  /// **'Order ID: {orderNumber}'**
  String receiptOrderId(String orderNumber);

  /// No description provided for @receiptConfirmBy.
  ///
  /// In en, this message translates to:
  /// **'Confirm or report a problem by {date}'**
  String receiptConfirmBy(String date);

  /// No description provided for @receiptPhotosTitle.
  ///
  /// In en, this message translates to:
  /// **'Upload Package & Item Photos'**
  String get receiptPhotosTitle;

  /// No description provided for @receiptPhotosIntro.
  ///
  /// In en, this message translates to:
  /// **'Take clear photos of the sealed package and the item after opening. This helps protect both buyers and sellers.'**
  String get receiptPhotosIntro;

  /// No description provided for @receiptCheckSealed.
  ///
  /// In en, this message translates to:
  /// **'Photo of sealed package'**
  String get receiptCheckSealed;

  /// No description provided for @receiptCheckOpened.
  ///
  /// In en, this message translates to:
  /// **'Photo of item after opening'**
  String get receiptCheckOpened;

  /// No description provided for @receiptCheckCloseUp.
  ///
  /// In en, this message translates to:
  /// **'Close-up of item condition'**
  String get receiptCheckCloseUp;

  /// No description provided for @receiptPhotoSlot.
  ///
  /// In en, this message translates to:
  /// **'Photo {number}'**
  String receiptPhotoSlot(int number);

  /// No description provided for @receiptSlotLabel.
  ///
  /// In en, this message translates to:
  /// **'Photo {number} of {total}, {what}'**
  String receiptSlotLabel(int number, int total, String what);

  /// No description provided for @receiptKindPackage.
  ///
  /// In en, this message translates to:
  /// **'sealed package'**
  String get receiptKindPackage;

  /// No description provided for @receiptKindItem.
  ///
  /// In en, this message translates to:
  /// **'item after opening'**
  String get receiptKindItem;

  /// No description provided for @receiptPhotosUploaded.
  ///
  /// In en, this message translates to:
  /// **'{count}/{total} photos uploaded'**
  String receiptPhotosUploaded(int count, int total);

  /// No description provided for @receiptSellerPhotos.
  ///
  /// In en, this message translates to:
  /// **'Seller\'s packing photos ({count})'**
  String receiptSellerPhotos(int count);

  /// No description provided for @receiptSellerPhotoLabel.
  ///
  /// In en, this message translates to:
  /// **'Seller\'s packing photo {number} of {total}'**
  String receiptSellerPhotoLabel(int number, int total);

  /// No description provided for @receiptConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm & Release Payment'**
  String get receiptConfirm;

  /// No description provided for @receiptConfirmNoEscrow.
  ///
  /// In en, this message translates to:
  /// **'Confirm Item Received'**
  String get receiptConfirmNoEscrow;

  /// No description provided for @receiptImportant.
  ///
  /// In en, this message translates to:
  /// **'Important:'**
  String get receiptImportant;

  /// No description provided for @receiptImportantBody.
  ///
  /// In en, this message translates to:
  /// **'Only confirm delivery if you have received the item and it matches the description.'**
  String get receiptImportantBody;

  /// No description provided for @receiptImportantHint.
  ///
  /// In en, this message translates to:
  /// **'If there\'s an issue, request a return before confirming.'**
  String get receiptImportantHint;

  /// No description provided for @receiptReportProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get receiptReportProblem;

  /// No description provided for @receiptItemMismatch.
  ///
  /// In en, this message translates to:
  /// **'Item doesn\'t match? File a dispute before confirming'**
  String get receiptItemMismatch;

  /// No description provided for @receiptAcknowledge.
  ///
  /// In en, this message translates to:
  /// **'By confirming, you acknowledge that you have received the item in acceptable condition.'**
  String get receiptAcknowledge;

  /// No description provided for @receiptEscrowRelease.
  ///
  /// In en, this message translates to:
  /// **'Payment of {amount} will be released from escrow to the seller.'**
  String receiptEscrowRelease(String amount);

  /// No description provided for @receiptErrorUploadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to upload images. You can still confirm'**
  String get receiptErrorUploadFailed;

  /// No description provided for @receiptCompleted.
  ///
  /// In en, this message translates to:
  /// **'Delivery confirmed'**
  String get receiptCompleted;

  /// No description provided for @receiptNotOpen.
  ///
  /// In en, this message translates to:
  /// **'This order is already confirmed'**
  String get receiptNotOpen;

  /// No description provided for @receiptNotYet.
  ///
  /// In en, this message translates to:
  /// **'You can add photos once your item is delivered'**
  String get receiptNotYet;

  /// No description provided for @receiptNotFound.
  ///
  /// In en, this message translates to:
  /// **'This order was not found'**
  String get receiptNotFound;

  /// No description provided for @receiptLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load this order. Try again'**
  String get receiptLoadFailed;

  /// No description provided for @trackingConfirmDelivery.
  ///
  /// In en, this message translates to:
  /// **'Confirm Delivery'**
  String get trackingConfirmDelivery;

  /// No description provided for @notifReceiptRequestedTitle.
  ///
  /// In en, this message translates to:
  /// **'Your item is delivered'**
  String get notifReceiptRequestedTitle;

  /// No description provided for @notifReceiptRequestedBody.
  ///
  /// In en, this message translates to:
  /// **'Check it and confirm within {days} days'**
  String notifReceiptRequestedBody(int days);

  /// No description provided for @confirmReceiptQuestion.
  ///
  /// In en, this message translates to:
  /// **'Confirm item received in good condition?'**
  String get confirmReceiptQuestion;

  /// No description provided for @confirmReceiptQuestionBody.
  ///
  /// In en, this message translates to:
  /// **'Check the item matches the description before you confirm.'**
  String get confirmReceiptQuestionBody;

  /// No description provided for @confirmReceiptContinue.
  ///
  /// In en, this message translates to:
  /// **'Yes, continue'**
  String get confirmReceiptContinue;

  /// No description provided for @confirmReceiptWarningTitle.
  ///
  /// In en, this message translates to:
  /// **'This can\'t be undone'**
  String get confirmReceiptWarningTitle;

  /// No description provided for @confirmReceiptCannotUndo.
  ///
  /// In en, this message translates to:
  /// **'Once confirmed, you cannot dispute quality'**
  String get confirmReceiptCannotUndo;

  /// No description provided for @confirmReceiptReleaseNote.
  ///
  /// In en, this message translates to:
  /// **'The payment will be released from escrow to the seller and the order will be completed.'**
  String get confirmReceiptReleaseNote;

  /// No description provided for @confirmReceiptCompleteNote.
  ///
  /// In en, this message translates to:
  /// **'The order will be completed.'**
  String get confirmReceiptCompleteNote;

  /// No description provided for @confirmReceiptConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirmReceiptConfirm;

  /// No description provided for @confirmReceiptSending.
  ///
  /// In en, this message translates to:
  /// **'Confirming'**
  String get confirmReceiptSending;

  /// No description provided for @receiptThanksPaid.
  ///
  /// In en, this message translates to:
  /// **'Thanks! The seller will be paid'**
  String get receiptThanksPaid;

  /// No description provided for @receiptThanksComplete.
  ///
  /// In en, this message translates to:
  /// **'Thanks! The order is complete'**
  String get receiptThanksComplete;

  /// No description provided for @receiptRateTitle.
  ///
  /// In en, this message translates to:
  /// **'How was your experience?'**
  String get receiptRateTitle;

  /// No description provided for @receiptRateBody.
  ///
  /// In en, this message translates to:
  /// **'Your rating helps other buyers choose with confidence.'**
  String get receiptRateBody;

  /// No description provided for @receiptRateSeller.
  ///
  /// In en, this message translates to:
  /// **'Rate the seller'**
  String get receiptRateSeller;

  /// No description provided for @receiptAlreadyConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Item already confirmed'**
  String get receiptAlreadyConfirmed;

  /// No description provided for @receiptDisputePending.
  ///
  /// In en, this message translates to:
  /// **'Cannot release payment during active dispute'**
  String get receiptDisputePending;

  /// No description provided for @notifOrderConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Item received'**
  String get notifOrderConfirmedTitle;

  /// No description provided for @notifOrderConfirmedBody.
  ///
  /// In en, this message translates to:
  /// **'{buyer} confirmed receipt of {orderNumber}'**
  String notifOrderConfirmedBody(String buyer, String orderNumber);

  /// No description provided for @notifOrderAutoConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Order completed'**
  String get notifOrderAutoConfirmedTitle;

  /// No description provided for @notifOrderAutoConfirmedBody.
  ///
  /// In en, this message translates to:
  /// **'Payment auto-released due to no response'**
  String get notifOrderAutoConfirmedBody;

  /// No description provided for @notifReceiptReminderTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm your item'**
  String get notifReceiptReminderTitle;

  /// No description provided for @notifReceiptReminderBody.
  ///
  /// In en, this message translates to:
  /// **'{hours} hours left to confirm or report a problem'**
  String notifReceiptReminderBody(int hours);

  /// No description provided for @orderDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Order details'**
  String get orderDetailsTitle;

  /// No description provided for @orderDetailsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load this order'**
  String get orderDetailsLoadFailed;

  /// No description provided for @orderCopyNumber.
  ///
  /// In en, this message translates to:
  /// **'Copy order number'**
  String get orderCopyNumber;

  /// No description provided for @orderNumberCopied.
  ///
  /// In en, this message translates to:
  /// **'Order number copied'**
  String get orderNumberCopied;

  /// No description provided for @orderArrivingToday.
  ///
  /// In en, this message translates to:
  /// **'Arriving today'**
  String get orderArrivingToday;

  /// No description provided for @orderArrivingTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Arriving tomorrow'**
  String get orderArrivingTomorrow;

  /// No description provided for @orderArrivingOn.
  ///
  /// In en, this message translates to:
  /// **'Arriving {date}'**
  String orderArrivingOn(String date);

  /// No description provided for @orderStepOrdered.
  ///
  /// In en, this message translates to:
  /// **'Ordered'**
  String get orderStepOrdered;

  /// No description provided for @orderStepShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get orderStepShipped;

  /// No description provided for @orderStepInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get orderStepInTransit;

  /// No description provided for @orderStepDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get orderStepDelivered;

  /// No description provided for @orderStepReadyForPickup.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup'**
  String get orderStepReadyForPickup;

  /// No description provided for @orderStepCollected.
  ///
  /// In en, this message translates to:
  /// **'Collected'**
  String get orderStepCollected;

  /// No description provided for @orderStepCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get orderStepCompleted;

  /// No description provided for @orderStepCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current step'**
  String get orderStepCurrent;

  /// No description provided for @orderStepDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get orderStepDone;

  /// No description provided for @orderStepTodo.
  ///
  /// In en, this message translates to:
  /// **'Not yet'**
  String get orderStepTodo;

  /// No description provided for @orderTrackLive.
  ///
  /// In en, this message translates to:
  /// **'Track live shipment'**
  String get orderTrackLive;

  /// No description provided for @orderPreOwned.
  ///
  /// In en, this message translates to:
  /// **'Pre-owned'**
  String get orderPreOwned;

  /// No description provided for @orderQtyShipping.
  ///
  /// In en, this message translates to:
  /// **'Qty 1 · Shipping included'**
  String get orderQtyShipping;

  /// No description provided for @orderQtyPickup.
  ///
  /// In en, this message translates to:
  /// **'Qty 1 · Self pickup'**
  String get orderQtyPickup;

  /// No description provided for @orderEscrowTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment protected'**
  String get orderEscrowTitle;

  /// No description provided for @orderEscrowBadge.
  ///
  /// In en, this message translates to:
  /// **'In escrow'**
  String get orderEscrowBadge;

  /// No description provided for @orderEscrowBuyerBody.
  ///
  /// In en, this message translates to:
  /// **'Your money goes to the seller only after you confirm the item.'**
  String get orderEscrowBuyerBody;

  /// No description provided for @orderEscrowSellerBody.
  ///
  /// In en, this message translates to:
  /// **'The buyer\'s payment is held safely until they confirm the item.'**
  String get orderEscrowSellerBody;

  /// No description provided for @orderNotProtectedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not protected by escrow'**
  String get orderNotProtectedTitle;

  /// No description provided for @orderNotProtectedBody.
  ///
  /// In en, this message translates to:
  /// **'Pay at Pickup: the money is paid to the seller directly when the item is collected.'**
  String get orderNotProtectedBody;

  /// No description provided for @orderSoldBy.
  ///
  /// In en, this message translates to:
  /// **'Sold by'**
  String get orderSoldBy;

  /// No description provided for @orderBoughtBy.
  ///
  /// In en, this message translates to:
  /// **'Bought by'**
  String get orderBoughtBy;

  /// No description provided for @orderVerifiedSeller.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get orderVerifiedSeller;

  /// No description provided for @orderChat.
  ///
  /// In en, this message translates to:
  /// **'Chat'**
  String get orderChat;

  /// No description provided for @orderDeliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get orderDeliveryAddress;

  /// No description provided for @orderPickupAddress.
  ///
  /// In en, this message translates to:
  /// **'Pickup address'**
  String get orderPickupAddress;

  /// No description provided for @orderPaymentSummary.
  ///
  /// In en, this message translates to:
  /// **'Payment summary'**
  String get orderPaymentSummary;

  /// No description provided for @orderItemPrice.
  ///
  /// In en, this message translates to:
  /// **'Item price'**
  String get orderItemPrice;

  /// No description provided for @orderShipping.
  ///
  /// In en, this message translates to:
  /// **'Shipping'**
  String get orderShipping;

  /// No description provided for @orderShippingFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get orderShippingFree;

  /// No description provided for @orderFees.
  ///
  /// In en, this message translates to:
  /// **'Fees'**
  String get orderFees;

  /// No description provided for @orderTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get orderTotal;

  /// No description provided for @orderPaidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on {date}'**
  String orderPaidOn(String date);

  /// No description provided for @orderPayAtPickup.
  ///
  /// In en, this message translates to:
  /// **'Pay at pickup'**
  String get orderPayAtPickup;

  /// No description provided for @orderDownloadInvoice.
  ///
  /// In en, this message translates to:
  /// **'Download invoice'**
  String get orderDownloadInvoice;

  /// No description provided for @orderSellerPhotos.
  ///
  /// In en, this message translates to:
  /// **'Seller\'s packing photos'**
  String get orderSellerPhotos;

  /// No description provided for @orderBuyerPhotos.
  ///
  /// In en, this message translates to:
  /// **'Buyer\'s photos on receipt'**
  String get orderBuyerPhotos;

  /// No description provided for @orderTimeline.
  ///
  /// In en, this message translates to:
  /// **'Order timeline'**
  String get orderTimeline;

  /// No description provided for @orderReportIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get orderReportIssue;

  /// No description provided for @orderGetHelp.
  ///
  /// In en, this message translates to:
  /// **'Get help'**
  String get orderGetHelp;

  /// No description provided for @orderRateSeller.
  ///
  /// In en, this message translates to:
  /// **'Rate seller'**
  String get orderRateSeller;

  /// No description provided for @orderViewOrder.
  ///
  /// In en, this message translates to:
  /// **'View order'**
  String get orderViewOrder;

  /// No description provided for @myOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get myOrdersTitle;

  /// No description provided for @myOrdersEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t placed any orders yet'**
  String get myOrdersEmpty;

  /// No description provided for @myOrdersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load orders. Refresh'**
  String get myOrdersLoadFailed;

  /// No description provided for @myOrdersSoldBy.
  ///
  /// In en, this message translates to:
  /// **'Sold by {name}'**
  String myOrdersSoldBy(String name);

  /// No description provided for @myOrdersOrderedOn.
  ///
  /// In en, this message translates to:
  /// **'Ordered {date}'**
  String myOrdersOrderedOn(String date);

  /// No description provided for @myOrdersFilterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get myOrdersFilterAll;

  /// No description provided for @myOrdersFilterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get myOrdersFilterActive;

  /// No description provided for @myOrdersFilterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get myOrdersFilterCompleted;

  /// No description provided for @myOrdersFilterCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get myOrdersFilterCancelled;

  /// No description provided for @myOrdersFilterReturned.
  ///
  /// In en, this message translates to:
  /// **'Returned'**
  String get myOrdersFilterReturned;

  /// No description provided for @myOrdersFilterEmpty.
  ///
  /// In en, this message translates to:
  /// **'No {filter} orders'**
  String myOrdersFilterEmpty(String filter);

  /// No description provided for @soldOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'Sold Orders'**
  String get soldOrdersTitle;

  /// No description provided for @soldOrdersEmpty.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t sold anything yet'**
  String get soldOrdersEmpty;

  /// No description provided for @soldOrdersBoughtBy.
  ///
  /// In en, this message translates to:
  /// **'Bought by {name}'**
  String soldOrdersBoughtBy(String name);

  /// No description provided for @notifOrderAwaitingPickupBody.
  ///
  /// In en, this message translates to:
  /// **'Your order is awaiting pickup by the courier'**
  String get notifOrderAwaitingPickupBody;

  /// No description provided for @notifOrderCancelledBody.
  ///
  /// In en, this message translates to:
  /// **'Your order was cancelled'**
  String get notifOrderCancelledBody;

  /// No description provided for @notifOrderReturnedBody.
  ///
  /// In en, this message translates to:
  /// **'Your item is being returned to the seller'**
  String get notifOrderReturnedBody;

  /// No description provided for @orderCourierLine.
  ///
  /// In en, this message translates to:
  /// **'{courier} · AWB {awb}'**
  String orderCourierLine(String courier, String awb);

  /// No description provided for @trackingRescheduleDelivery.
  ///
  /// In en, this message translates to:
  /// **'Reschedule delivery'**
  String get trackingRescheduleDelivery;

  /// No description provided for @rescheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'Reschedule delivery'**
  String get rescheduleTitle;

  /// No description provided for @rescheduleReasonUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The courier couldn\'t reach you'**
  String get rescheduleReasonUnavailable;

  /// No description provided for @rescheduleReasonAddress.
  ///
  /// In en, this message translates to:
  /// **'The courier couldn\'t find your address'**
  String get rescheduleReasonAddress;

  /// No description provided for @rescheduleReasonRefused.
  ///
  /// In en, this message translates to:
  /// **'The delivery was refused'**
  String get rescheduleReasonRefused;

  /// No description provided for @rescheduleReasonOther.
  ///
  /// In en, this message translates to:
  /// **'The delivery attempt failed'**
  String get rescheduleReasonOther;

  /// No description provided for @rescheduleFinalAttempt.
  ///
  /// In en, this message translates to:
  /// **'This is your last delivery attempt'**
  String get rescheduleFinalAttempt;

  /// No description provided for @rescheduleRespondBy.
  ///
  /// In en, this message translates to:
  /// **'Choose a new date by {time}, or the courier will try again the next working day'**
  String rescheduleRespondBy(String time);

  /// No description provided for @rescheduleSelectDate.
  ///
  /// In en, this message translates to:
  /// **'Choose a date'**
  String get rescheduleSelectDate;

  /// No description provided for @rescheduleSelectSlot.
  ///
  /// In en, this message translates to:
  /// **'Preferred time'**
  String get rescheduleSelectSlot;

  /// No description provided for @rescheduleSlotHint.
  ///
  /// In en, this message translates to:
  /// **'The courier will try to come at this time'**
  String get rescheduleSlotHint;

  /// No description provided for @rescheduleAddressTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get rescheduleAddressTitle;

  /// No description provided for @rescheduleAddressLocked.
  ///
  /// In en, this message translates to:
  /// **'City and pincode can\'t be changed here. Contact support to deliver elsewhere'**
  String get rescheduleAddressLocked;

  /// No description provided for @rescheduleLine2.
  ///
  /// In en, this message translates to:
  /// **'Flat, floor or building (optional)'**
  String get rescheduleLine2;

  /// No description provided for @rescheduleLandmark.
  ///
  /// In en, this message translates to:
  /// **'Landmark (optional)'**
  String get rescheduleLandmark;

  /// No description provided for @reschedulePhone.
  ///
  /// In en, this message translates to:
  /// **'Phone for the courier (optional)'**
  String get reschedulePhone;

  /// No description provided for @reschedulePhoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a 10-digit mobile number'**
  String get reschedulePhoneInvalid;

  /// No description provided for @rescheduleConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm new date'**
  String get rescheduleConfirm;

  /// No description provided for @rescheduleDoneTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery rescheduled'**
  String get rescheduleDoneTitle;

  /// No description provided for @rescheduleDoneEta.
  ///
  /// In en, this message translates to:
  /// **'Expected on {date}'**
  String rescheduleDoneEta(String date);

  /// No description provided for @rescheduleTrackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track order'**
  String get rescheduleTrackOrder;

  /// No description provided for @rescheduleClosed.
  ///
  /// In en, this message translates to:
  /// **'The time to choose has passed. The courier will try again automatically'**
  String get rescheduleClosed;

  /// No description provided for @rescheduleMaxAttempts.
  ///
  /// In en, this message translates to:
  /// **'Item returned to seller. Refund initiated'**
  String get rescheduleMaxAttempts;

  /// No description provided for @rescheduleNotFound.
  ///
  /// In en, this message translates to:
  /// **'This order was not found'**
  String get rescheduleNotFound;

  /// No description provided for @rescheduleLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the delivery options. Try again'**
  String get rescheduleLoadFailed;

  /// No description provided for @rescheduleErrorInvalidTime.
  ///
  /// In en, this message translates to:
  /// **'Selected time unavailable'**
  String get rescheduleErrorInvalidTime;

  /// No description provided for @rescheduleErrorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t reach the courier. Try again'**
  String get rescheduleErrorUnavailable;

  /// No description provided for @notifDeliveryFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery attempt failed'**
  String get notifDeliveryFailedTitle;

  /// No description provided for @notifDeliveryFailedBody.
  ///
  /// In en, this message translates to:
  /// **'Delivery attempt failed. Reschedule by {time}'**
  String notifDeliveryFailedBody(String time);

  /// No description provided for @notifDeliveryReturningTitle.
  ///
  /// In en, this message translates to:
  /// **'Item returned to seller'**
  String get notifDeliveryReturningTitle;

  /// No description provided for @notifDeliveryReturningBody.
  ///
  /// In en, this message translates to:
  /// **'Item returned to seller. Refund initiated'**
  String get notifDeliveryReturningBody;

  /// No description provided for @notifDeliveryReturningSellerTitle.
  ///
  /// In en, this message translates to:
  /// **'Your item is coming back'**
  String get notifDeliveryReturningSellerTitle;

  /// No description provided for @notifDeliveryReturningSellerBody.
  ///
  /// In en, this message translates to:
  /// **'The courier could not deliver the item and is returning it to you'**
  String get notifDeliveryReturningSellerBody;

  /// No description provided for @notifReturnDeliveredTitle.
  ///
  /// In en, this message translates to:
  /// **'Your item is back with you'**
  String get notifReturnDeliveredTitle;

  /// No description provided for @notifReturnDeliveredBody.
  ///
  /// In en, this message translates to:
  /// **'The courier has returned your item'**
  String get notifReturnDeliveredBody;

  /// No description provided for @notifRefundInitiatedTitle.
  ///
  /// In en, this message translates to:
  /// **'Refund initiated'**
  String get notifRefundInitiatedTitle;

  /// No description provided for @notifRefundInitiatedBody.
  ///
  /// In en, this message translates to:
  /// **'Refund of ₹{amount} initiated. Expect it in 5 to 7 business days'**
  String notifRefundInitiatedBody(String amount);

  /// No description provided for @photoSearchTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Photo Search'**
  String get photoSearchTitle;

  /// No description provided for @photoSearchPremium.
  ///
  /// In en, this message translates to:
  /// **'Premium'**
  String get photoSearchPremium;

  /// No description provided for @photoSearchFindTitle.
  ///
  /// In en, this message translates to:
  /// **'Find Similar Items'**
  String get photoSearchFindTitle;

  /// No description provided for @photoSearchFindBody.
  ///
  /// In en, this message translates to:
  /// **'Take or choose a photo of an item and we will look for listings like it.'**
  String get photoSearchFindBody;

  /// No description provided for @photoSearchUseCamera.
  ///
  /// In en, this message translates to:
  /// **'Use Camera'**
  String get photoSearchUseCamera;

  /// No description provided for @photoSearchChooseGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from Gallery'**
  String get photoSearchChooseGallery;

  /// No description provided for @photoSearchBenefitRead.
  ///
  /// In en, this message translates to:
  /// **'AI reads the item in your photo'**
  String get photoSearchBenefitRead;

  /// No description provided for @photoSearchBenefitRank.
  ///
  /// In en, this message translates to:
  /// **'Ranked by match score'**
  String get photoSearchBenefitRank;

  /// No description provided for @photoSearchBenefitPrivate.
  ///
  /// In en, this message translates to:
  /// **'Your photo is not kept'**
  String get photoSearchBenefitPrivate;

  /// No description provided for @photoSearchRemaining.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{No photo searches left today} =1{1 photo search left today} other{{count} photo searches left today}}'**
  String photoSearchRemaining(int count);

  /// No description provided for @photoSearchPreviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Preview'**
  String get photoSearchPreviewTitle;

  /// No description provided for @photoSearchPreviewLabel.
  ///
  /// In en, this message translates to:
  /// **'Your photo'**
  String get photoSearchPreviewLabel;

  /// No description provided for @photoSearchPreviewHint.
  ///
  /// In en, this message translates to:
  /// **'Make sure the item is clear, well lit and fills the frame.'**
  String get photoSearchPreviewHint;

  /// No description provided for @photoSearchRetake.
  ///
  /// In en, this message translates to:
  /// **'Retake'**
  String get photoSearchRetake;

  /// No description provided for @photoSearchUsePhoto.
  ///
  /// In en, this message translates to:
  /// **'Use photo'**
  String get photoSearchUsePhoto;

  /// No description provided for @photoSearchUploading.
  ///
  /// In en, this message translates to:
  /// **'Uploading photo…'**
  String get photoSearchUploading;

  /// No description provided for @photoSearchAnalysing.
  ///
  /// In en, this message translates to:
  /// **'Looking at your photo…'**
  String get photoSearchAnalysing;

  /// No description provided for @photoSearchAnalysingBody.
  ///
  /// In en, this message translates to:
  /// **'Finding the item and matching it with listings. This usually takes a few seconds.'**
  String get photoSearchAnalysingBody;

  /// No description provided for @photoSearchCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get photoSearchCancel;

  /// No description provided for @photoSearchResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'Search Results'**
  String get photoSearchResultsTitle;

  /// No description provided for @photoSearchFound.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Found 1 similar item} other{Found {count} similar items}}'**
  String photoSearchFound(int count);

  /// No description provided for @photoSearchChipsTitle.
  ///
  /// In en, this message translates to:
  /// **'What we saw — tap to edit'**
  String get photoSearchChipsTitle;

  /// No description provided for @photoSearchChipUnsure.
  ///
  /// In en, this message translates to:
  /// **'{value} ?'**
  String photoSearchChipUnsure(String value);

  /// No description provided for @photoSearchChipEditUnsure.
  ///
  /// In en, this message translates to:
  /// **'{label} {value}, not sure. Edit'**
  String photoSearchChipEditUnsure(String label, String value);

  /// No description provided for @photoSearchChipEdit.
  ///
  /// In en, this message translates to:
  /// **'{label} {value}. Edit'**
  String photoSearchChipEdit(String label, String value);

  /// No description provided for @photoSearchChipRemoveNamed.
  ///
  /// In en, this message translates to:
  /// **'Remove {label} {value}'**
  String photoSearchChipRemoveNamed(String label, String value);

  /// No description provided for @photoSearchNewPhoto.
  ///
  /// In en, this message translates to:
  /// **'New photo search'**
  String get photoSearchNewPhoto;

  /// No description provided for @photoSearchUpdating.
  ///
  /// In en, this message translates to:
  /// **'Updating results'**
  String get photoSearchUpdating;

  /// No description provided for @photoSearchMultipleItems.
  ///
  /// In en, this message translates to:
  /// **'We searched for the main item. Edit the chips to change it.'**
  String get photoSearchMultipleItems;

  /// No description provided for @photoSearchScreenshot.
  ///
  /// In en, this message translates to:
  /// **'This looks like a screenshot. A photo of the item may match better.'**
  String get photoSearchScreenshot;

  /// No description provided for @photoSearchChipsDropped.
  ///
  /// In en, this message translates to:
  /// **'Some details did not fit the new category and were removed.'**
  String get photoSearchChipsDropped;

  /// No description provided for @photoSearchSimilar.
  ///
  /// In en, this message translates to:
  /// **'Showing similar items'**
  String get photoSearchSimilar;

  /// No description provided for @photoSearchLowConfidence.
  ///
  /// In en, this message translates to:
  /// **'Results have a low match. Refine your search'**
  String get photoSearchLowConfidence;

  /// No description provided for @photoSearchNoHighMatches.
  ///
  /// In en, this message translates to:
  /// **'No close matches found. Showing similar categories'**
  String get photoSearchNoHighMatches;

  /// No description provided for @photoSearchMatchPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% match'**
  String photoSearchMatchPercent(int percent);

  /// No description provided for @photoSearchMatchSpoken.
  ///
  /// In en, this message translates to:
  /// **'{percent} percent match'**
  String photoSearchMatchSpoken(int percent);

  /// No description provided for @photoSearchBestMatch.
  ///
  /// In en, this message translates to:
  /// **'Best match'**
  String get photoSearchBestMatch;

  /// No description provided for @photoSearchPartialMatch.
  ///
  /// In en, this message translates to:
  /// **'Partial match'**
  String get photoSearchPartialMatch;

  /// No description provided for @photoSearchCategorySheetTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you looking for?'**
  String get photoSearchCategorySheetTitle;

  /// No description provided for @photoSearchCategorySheetBody.
  ///
  /// In en, this message translates to:
  /// **'Pick the right category and we\'ll search again. This does not use another photo search.'**
  String get photoSearchCategorySheetBody;

  /// No description provided for @photoSearchSure.
  ///
  /// In en, this message translates to:
  /// **'{percent}% sure'**
  String photoSearchSure(int percent);

  /// No description provided for @photoSearchOtherCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose another category…'**
  String get photoSearchOtherCategory;

  /// No description provided for @photoSearchSearchAgain.
  ///
  /// In en, this message translates to:
  /// **'Search again'**
  String get photoSearchSearchAgain;

  /// No description provided for @photoSearchRemoveChip.
  ///
  /// In en, this message translates to:
  /// **'Remove this chip'**
  String get photoSearchRemoveChip;

  /// No description provided for @photoSearchAttributeSheetBody.
  ///
  /// In en, this message translates to:
  /// **'We read this as {value}. Pick another value if that looks wrong.'**
  String photoSearchAttributeSheetBody(String value);

  /// No description provided for @photoSearchNoOptions.
  ///
  /// In en, this message translates to:
  /// **'There are no other values to pick. You can remove this chip.'**
  String get photoSearchNoOptions;

  /// No description provided for @photoSearchOptionsFailed.
  ///
  /// In en, this message translates to:
  /// **'The values could not be loaded. Try again'**
  String get photoSearchOptionsFailed;

  /// No description provided for @photoSearchApply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get photoSearchApply;

  /// No description provided for @photoSearchEditRefused.
  ///
  /// In en, this message translates to:
  /// **'This change cannot be searched. Try another value'**
  String get photoSearchEditRefused;

  /// No description provided for @photoSearchNoResultsTitle.
  ///
  /// In en, this message translates to:
  /// **'No similar items found'**
  String get photoSearchNoResultsTitle;

  /// No description provided for @photoSearchNoResultsBody.
  ///
  /// In en, this message translates to:
  /// **'No similar items found. Try different photo or browse manually'**
  String get photoSearchNoResultsBody;

  /// No description provided for @photoSearchPropertyBody.
  ///
  /// In en, this message translates to:
  /// **'Property search is by text'**
  String get photoSearchPropertyBody;

  /// No description provided for @photoSearchTakeAnother.
  ///
  /// In en, this message translates to:
  /// **'Take another photo'**
  String get photoSearchTakeAnother;

  /// No description provided for @photoSearchBrowseCategories.
  ///
  /// In en, this message translates to:
  /// **'Browse categories'**
  String get photoSearchBrowseCategories;

  /// No description provided for @photoSearchWithWords.
  ///
  /// In en, this message translates to:
  /// **'Search with words'**
  String get photoSearchWithWords;

  /// No description provided for @photoSearchUnclearTitle.
  ///
  /// In en, this message translates to:
  /// **'Image quality too low. Try a clearer photo'**
  String get photoSearchUnclearTitle;

  /// No description provided for @photoSearchTipLight.
  ///
  /// In en, this message translates to:
  /// **'Use good lighting'**
  String get photoSearchTipLight;

  /// No description provided for @photoSearchTipFrame.
  ///
  /// In en, this message translates to:
  /// **'Keep the whole item in the frame'**
  String get photoSearchTipFrame;

  /// No description provided for @photoSearchTipSteady.
  ///
  /// In en, this message translates to:
  /// **'Hold steady and avoid blur'**
  String get photoSearchTipSteady;

  /// No description provided for @photoSearchNotCharged.
  ///
  /// In en, this message translates to:
  /// **'This did not use a photo search'**
  String get photoSearchNotCharged;

  /// No description provided for @photoSearchRetakePhoto.
  ///
  /// In en, this message translates to:
  /// **'Retake photo'**
  String get photoSearchRetakePhoto;

  /// No description provided for @photoSearchTooLargeTitle.
  ///
  /// In en, this message translates to:
  /// **'Image size must be under 10MB'**
  String get photoSearchTooLargeTitle;

  /// No description provided for @photoSearchTooLargeBody.
  ///
  /// In en, this message translates to:
  /// **'Choose a smaller photo, or take a new one with the camera.'**
  String get photoSearchTooLargeBody;

  /// No description provided for @photoSearchInvalidTitle.
  ///
  /// In en, this message translates to:
  /// **'This file is not a valid photo'**
  String get photoSearchInvalidTitle;

  /// No description provided for @photoSearchChooseAnother.
  ///
  /// In en, this message translates to:
  /// **'Choose another photo'**
  String get photoSearchChooseAnother;

  /// No description provided for @photoSearchTakeNew.
  ///
  /// In en, this message translates to:
  /// **'Take a new photo'**
  String get photoSearchTakeNew;

  /// No description provided for @photoSearchUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo search is temporarily unavailable. Try keyword search.'**
  String get photoSearchUnavailableTitle;

  /// No description provided for @photoSearchTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get photoSearchTryAgain;

  /// No description provided for @photoSearchInappropriateTitle.
  ///
  /// In en, this message translates to:
  /// **'Image violates content policy'**
  String get photoSearchInappropriateTitle;

  /// No description provided for @photoSearchInappropriateBody.
  ///
  /// In en, this message translates to:
  /// **'Please use a photo of the item you want to find.'**
  String get photoSearchInappropriateBody;

  /// No description provided for @photoSearchCharged.
  ///
  /// In en, this message translates to:
  /// **'This search counted toward today’s limit'**
  String get photoSearchCharged;

  /// No description provided for @photoSearchExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'This search has expired. Take the photo again.'**
  String get photoSearchExpiredTitle;

  /// No description provided for @photoSearchInactiveTitle.
  ///
  /// In en, this message translates to:
  /// **'Your account cannot use photo search right now'**
  String get photoSearchInactiveTitle;

  /// No description provided for @photoSearchGoHome.
  ///
  /// In en, this message translates to:
  /// **'Go to Home'**
  String get photoSearchGoHome;

  /// No description provided for @photoSearchCameraDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow camera access'**
  String get photoSearchCameraDeniedTitle;

  /// No description provided for @photoSearchCameraDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'JustQlic needs your camera to take a photo of the item you want to find. You can also pick a photo from your gallery.'**
  String get photoSearchCameraDeniedBody;

  /// No description provided for @photoSearchGalleryDeniedTitle.
  ///
  /// In en, this message translates to:
  /// **'Allow photo access'**
  String get photoSearchGalleryDeniedTitle;

  /// No description provided for @photoSearchGalleryDeniedBody.
  ///
  /// In en, this message translates to:
  /// **'JustQlic needs access to your photos to search with one. You can also take a photo with the camera.'**
  String get photoSearchGalleryDeniedBody;

  /// No description provided for @photoSearchOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get photoSearchOpenSettings;

  /// No description provided for @photoSearchPremiumTitle.
  ///
  /// In en, this message translates to:
  /// **'Photo search is a premium feature'**
  String get photoSearchPremiumTitle;

  /// No description provided for @photoSearchPremiumBody.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium to use photo search'**
  String get photoSearchPremiumBody;

  /// No description provided for @photoSearchLimitTitle.
  ///
  /// In en, this message translates to:
  /// **'You\'ve used today\'s photo searches'**
  String get photoSearchLimitTitle;

  /// No description provided for @photoSearchLimitBody.
  ///
  /// In en, this message translates to:
  /// **'Daily photo search limit reached. Upgrade for more'**
  String get photoSearchLimitBody;

  /// No description provided for @photoSearchLimitReset.
  ///
  /// In en, this message translates to:
  /// **'Your searches reset at midnight IST'**
  String get photoSearchLimitReset;

  /// No description provided for @photoSearchSubscriptionTitle.
  ///
  /// In en, this message translates to:
  /// **'Your subscription has expired'**
  String get photoSearchSubscriptionTitle;

  /// No description provided for @photoSearchSubscriptionBody.
  ///
  /// In en, this message translates to:
  /// **'Your subscription has expired. Renew to continue'**
  String get photoSearchSubscriptionBody;

  /// No description provided for @photoSearchUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade to Premium'**
  String get photoSearchUpgrade;

  /// No description provided for @photoSearchRenew.
  ///
  /// In en, this message translates to:
  /// **'Renew plan'**
  String get photoSearchRenew;

  /// No description provided for @photoSearchMaybeLater.
  ///
  /// In en, this message translates to:
  /// **'Maybe later'**
  String get photoSearchMaybeLater;

  /// No description provided for @premiumPlansTitle.
  ///
  /// In en, this message translates to:
  /// **'Premium plans'**
  String get premiumPlansTitle;

  /// No description provided for @premiumPlansBody.
  ///
  /// In en, this message translates to:
  /// **'Premium plans are coming soon.'**
  String get premiumPlansBody;

  /// No description provided for @photoSearchCategoryField.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get photoSearchCategoryField;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'hi'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
  }

  throw FlutterError(
      'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
      'an issue with the localizations generation tool. Please file an issue '
      'on GitHub with a reproducible sample app and the gen-l10n configuration '
      'that was used.');
}
