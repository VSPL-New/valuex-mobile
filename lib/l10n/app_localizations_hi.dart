// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get appName => 'JustQlic';

  @override
  String get commonBack => 'वापस';

  @override
  String get commonRetry => 'पुनः प्रयास करें';

  @override
  String get commonSkip => 'छोड़ें';

  @override
  String get commonNext => 'आगे';

  @override
  String onboardingPageOf(int current, int total) {
    return '$total में से पृष्ठ $current';
  }

  @override
  String get splashInitializing => 'A1 इंजन शुरू हो रहा है...';

  @override
  String get onboardingTitle1 => 'JustQlic से बेचना हुआ आसान';

  @override
  String get onboardingSubtitle1 =>
      'अपने सामान की फ़ोटो लें और AI को लिस्टिंग बनाने, विवरण सुझाने और जल्दी बेचने में मदद करने दें।';

  @override
  String get onboardingTitle2 => 'JustQlic से पाएँ\nअपनी पसंद';

  @override
  String get onboardingSubtitle2 =>
      'फ़ोटो अपलोड करें या खींचें और खरीदने के लिए वही या मिलते-जुलते उत्पाद तुरंत खोजें।';

  @override
  String get onboardingTitle3 => 'असली लोग, सुरक्षित और स्मार्ट डील';

  @override
  String get onboardingSubtitle3 =>
      'सत्यापित उपयोगकर्ता, रेटिंग और स्मार्ट धोखाधड़ी सुरक्षा हर डील को ज़्यादा सुरक्षित और भरोसेमंद बनाते हैं।';

  @override
  String get onboardingTitle4 => 'सुरक्षित भुगतान, सुरक्षित बिक्री';

  @override
  String get onboardingSubtitle4 =>
      'लेन-देन पूरा करते समय आपका भुगतान सुरक्षित रहता है,\nपूरे भरोसे के साथ।';

  @override
  String get createAccountCreate => 'खाता बनाएँ';

  @override
  String get createAccountSignIn => 'साइन इन';

  @override
  String get createAccountOrLoginWith => 'या इससे लॉगिन करें';

  @override
  String get createAccountContinueGoogle => 'Google के साथ जारी रखें';

  @override
  String get createAccountContinueGuest => 'अतिथि के रूप में जारी रखें';

  @override
  String get signupMobileTitle => 'खाता बनाएँ';

  @override
  String get signupMobileSubtitle => 'JustQlic पर 10 लाख+ उपयोगकर्ताओं से जुड़ें';

  @override
  String get signupMobileLabel => 'मोबाइल नंबर';

  @override
  String get signupMobileHint => 'हम आपका नंबर सत्यापित करने के लिए OTP भेजेंगे';

  @override
  String get signupMobileSendOtp => 'OTP भेजें';

  @override
  String get signupMobileInvalid => '10 अंकों का मान्य मोबाइल नंबर दर्ज करें';

  @override
  String get signupMobileOtpComingSoon => 'OTP सत्यापन जल्द उपलब्ध होगा';

  @override
  String get errorUnableToConnect => 'कनेक्ट नहीं हो पा रहा — पुनः प्रयास करें';

  @override
  String get errorSomethingWentWrong => 'कुछ गलत हो गया — फिर से कोशिश करें';

  @override
  String get errorSessionExpired => 'सत्र समाप्त हो गया — फिर से लॉगिन करें';

  @override
  String get accountBlockedTitle => 'खाता उपलब्ध नहीं है';

  @override
  String get accountBlockedMessage =>
      'यह खाता अभी उपयोग नहीं किया जा सकता। कृपया सहायता के लिए सपोर्ट से संपर्क करें।';

  @override
  String get accountBlockedAction => 'साइन इन पर वापस जाएँ';

  @override
  String get authErrorMobileRegistered => 'यह मोबाइल नंबर पहले से पंजीकृत है';

  @override
  String get authErrorEmailRegistered => 'यह ईमेल पहले से किसी अन्य खाते से जुड़ा है';

  @override
  String get authErrorInvalidOtp => 'OTP गलत है या समाप्त हो गया है';

  @override
  String get authErrorOtpExpired => 'OTP समाप्त हो गया है। कृपया नया OTP मँगवाएँ';

  @override
  String get authErrorOtpRateLimit => 'बहुत अधिक OTP अनुरोध। कृपया 10 मिनट बाद फिर कोशिश करें';

  @override
  String get authErrorOtpMaxAttempts => 'बहुत अधिक गलत प्रयास। कृपया नया OTP मँगवाएँ';

  @override
  String get authErrorInvalidState => 'यह चरण अभी उपलब्ध नहीं है';

  @override
  String get authErrorUserNotFound => 'आपका खाता नहीं मिला। कृपया दोबारा शुरू करें';

  @override
  String get authErrorValidation => 'कृपया दर्ज की गई जानकारी जाँच लें';

  @override
  String get emailEntryTitle => 'ईमेल सत्यापित करें';

  @override
  String get emailEntrySubtitle => 'अपने खाते को सुरक्षित रखने के लिए ईमेल जोड़ें';

  @override
  String get emailEntryLabel => 'ईमेल पता';

  @override
  String get emailEntryFieldHint => 'name@example.com';

  @override
  String get emailEntryHint => 'हम आपका ईमेल सत्यापित करने के लिए OTP भेजेंगे';

  @override
  String get emailEntrySendOtp => 'OTP भेजें';

  @override
  String get emailEntryInvalid => 'मान्य ईमेल पता दर्ज करें';

  @override
  String get otpMobileTitle => 'अपना नंबर सत्यापित करें';

  @override
  String get otpEmailTitle => 'अपना ईमेल सत्यापित करें';

  @override
  String otpSubtitle(String target) {
    return '$target पर भेजा गया 6 अंकों का कोड दर्ज करें';
  }

  @override
  String get otpFieldLabel => '6 अंकों का वन-टाइम कोड';

  @override
  String get otpVerify => 'सत्यापित करें';

  @override
  String get otpIncomplete => '6 अंकों का कोड दर्ज करें';

  @override
  String get otpResend => 'कोड फिर से भेजें';

  @override
  String otpResendIn(int seconds) {
    return '$seconds सेकंड में कोड फिर से भेजें';
  }

  @override
  String otpExpiresIn(String time) {
    return 'कोड $time में समाप्त होगा';
  }

  @override
  String get otpExpired => 'कोड समाप्त हो गया है। नया कोड मँगवाएँ।';

  @override
  String get otpResendLimit => 'दोबारा भेजने की सीमा पूरी हो गई। कृपया बाद में कोशिश करें।';

  @override
  String get otpResent => 'नया कोड भेज दिया गया है';

  @override
  String get otpChangeNumber => 'नंबर बदलें';

  @override
  String get otpChangeEmail => 'ईमेल बदलें';

  @override
  String get aadhaarTitle => 'आधार सत्यापित करें';

  @override
  String get aadhaarSubtitle => 'अपने आधार नंबर से अपनी पहचान सत्यापित करें';

  @override
  String get aadhaarNote =>
      'आप ‘अभी छोड़ें’ चुन सकते हैं, लेकिन किसी भी लेन-देन (खरीदना/बेचना/विक्रेता या खरीदार से संपर्क) से पहले आधार सत्यापन ज़रूरी है। इसलिए अपने पहले लेन-देन से पहले आपको यह एक बार का आधार सत्यापन पूरा करना होगा।';

  @override
  String get aadhaarNumberLabel => 'आधार नंबर';

  @override
  String get aadhaarNumberHint => '12 अंकों का आधार नंबर';

  @override
  String get aadhaarShowNumber => 'आधार नंबर दिखाएँ';

  @override
  String get aadhaarHideNumber => 'आधार नंबर छिपाएँ';

  @override
  String get aadhaarConsent =>
      'मैं अपनी पहचान सत्यापित करने के लिए JustQlic को अपना आधार नंबर उपयोग करने की सहमति देता/देती हूँ';

  @override
  String get aadhaarVerifyButton => 'आधार सत्यापित करें';

  @override
  String get aadhaarNumberInvalid => '12 अंकों का आधार नंबर दर्ज करें';

  @override
  String get aadhaarConsentRequired => 'आगे बढ़ने के लिए सहमति दें';

  @override
  String get aadhaarSkip => 'अभी छोड़ें';

  @override
  String get aadhaarNotNow => 'अभी नहीं';

  @override
  String get aadhaarComingSoon =>
      'आधार सत्यापन जल्द उपलब्ध होगा। आप अभी छोड़ सकते हैं और अपने पहले लेन-देन से पहले इसे पूरा कर सकते हैं।';

  @override
  String get aadhaarDevBanner =>
      'केवल डेवलपमेंट के लिए — इसे तृतीय-पक्ष आधार सत्यापन सेवा प्रदाता से बदला जाएगा';

  @override
  String get aadhaarOtpTitle => 'आधार OTP दर्ज करें';

  @override
  String get aadhaarOtpSubtitle =>
      'आपके आधार से जुड़े मोबाइल नंबर पर भेजा गया 6 अंकों का कोड दर्ज करें';

  @override
  String get aadhaarChangeNumber => 'आधार नंबर बदलें';

  @override
  String get authErrorAadhaarUsed => 'यह आधार पहले से किसी खाते से जुड़ा है';

  @override
  String get authErrorAadhaarRecovery =>
      'यह आधार एक बंद खाते से जुड़ा है। कृपया सपोर्ट से संपर्क करें';

  @override
  String get authErrorAadhaarUnavailable => 'सत्यापन सेवा अभी उपलब्ध नहीं है। कृपया फिर कोशिश करें';

  @override
  String get authErrorAadhaarSessionExpired =>
      'आधार सत्र समाप्त हो गया। कृपया आधार नंबर दोबारा दर्ज करें';

  @override
  String get authErrorAadhaarFailed => 'आधार सत्यापित नहीं हो सका। कृपया फिर कोशिश करें';

  @override
  String get commonClose => 'बंद करें';

  @override
  String get signupProfileTitle => 'अपनी प्रोफ़ाइल बनाएँ';

  @override
  String get signupProfileSubtitle => 'बस थोड़ा और! हमें अपने बारे में कुछ बताएँ';

  @override
  String get signupAvatarEdit => 'अवतार बदलें';

  @override
  String get signupAvatarSheetTitle => 'अपना अवतार चुनें';

  @override
  String get avatarGroupMale => 'पुरुष';

  @override
  String get avatarGroupFemale => 'महिला';

  @override
  String get avatarGroupNeutral => 'सामान्य';

  @override
  String avatarLabel(int number) {
    return 'अवतार $number';
  }

  @override
  String get signupNameLabel => 'नाम';

  @override
  String get signupNameHint => 'आपका पूरा नाम';

  @override
  String get signupGenderLabel => 'लिंग (वैकल्पिक)';

  @override
  String get genderMale => 'पुरुष';

  @override
  String get genderFemale => 'महिला';

  @override
  String get genderOthers => 'अन्य';

  @override
  String get signupEmailLabel => 'ईमेल';

  @override
  String get signupPhoneLabel => 'फ़ोन';

  @override
  String get signupVerifiedReadOnly => 'सत्यापित';

  @override
  String get signupStateLabel => 'राज्य';

  @override
  String get signupStateHint => 'अपना राज्य चुनें';

  @override
  String get signupStateSheetTitle => 'अपना राज्य चुनें';

  @override
  String get signupTermsPrefix => 'मैं ';

  @override
  String get signupTermsLink => 'नियम और शर्तों';

  @override
  String get signupTermsSuffix => ' से सहमत हूँ और अपने डेटा के उपयोग की सहमति देता/देती हूँ';

  @override
  String get signupTermsHint => 'इसे चालू करने के लिए पहले नियम और शर्तें खोलें';

  @override
  String get signupSubmit => 'जमा करें';

  @override
  String get signupHaveAccount => 'क्या आपके पास पहले से खाता है?';

  @override
  String get signupSignIn => 'साइन इन';

  @override
  String get signInTitle => 'साइन इन';

  @override
  String get signInSubtitle => 'वापसी पर स्वागत है! जारी रखने के लिए कृपया साइन इन करें।';

  @override
  String get signInNoAccount => 'खाता नहीं है?';

  @override
  String get signInSignUp => 'साइन अप करें';

  @override
  String get signInCreateAccount => 'खाता बनाएँ';

  @override
  String get authErrorMobileNotRegistered =>
      'इस मोबाइल नंबर से कोई खाता नहीं मिला। कृपया खाता बनाएँ';

  @override
  String get authErrorSignInIncomplete =>
      'यह नंबर अभी सत्यापित नहीं है। कृपया खाता बनाकर इसे पूरा करें';

  @override
  String get authErrorAccountSuspended => 'आपका खाता निलंबित है। कृपया सपोर्ट से संपर्क करें';

  @override
  String get authErrorAccountRecovery =>
      'आपके खाते को पुनर्प्राप्ति की आवश्यकता है। कृपया सपोर्ट से संपर्क करें';

  @override
  String get signupErrorTerms => 'आगे बढ़ने के लिए नियम और शर्तें स्वीकार करें';

  @override
  String get signupErrorName => '3 से 50 अक्षर दर्ज करें';

  @override
  String get authErrorInvalidAddressState => 'कृपया सही राज्य चुनें';

  @override
  String get authErrorTermsNotAccepted => 'आगे बढ़ने के लिए कृपया नियम और शर्तें स्वीकार करें';

  @override
  String get authErrorConsentRequired => 'डेटा के उपयोग की सहमति आवश्यक है';

  @override
  String get authErrorInvalidAvatar => 'चुना गया अवतार उपलब्ध नहीं है। कृपया दूसरा चुनें';

  @override
  String get termsTitle => 'नियम और शर्तें';

  @override
  String get termsLastUpdated => 'अंतिम अपडेट: [तारीख जोड़ी जाएगी]';

  @override
  String get termsPlaceholder => '[कानूनी पाठ जोड़ा जाएगा]';

  @override
  String get termsSection1 => '1. शर्तों की स्वीकृति';

  @override
  String get termsSection2 => '2. आपका खाता';

  @override
  String get termsSection3 => '3. JustQlic का उपयोग';

  @override
  String get termsSection4 => '4. लिस्टिंग और खरीदारी';

  @override
  String get termsSection5 => '5. भुगतान और शुल्क';

  @override
  String get termsSection6 => '6. गोपनीयता और आपका डेटा';

  @override
  String get termsSection7 => '7. इन शर्तों में बदलाव';

  @override
  String get termsSection8 => '8. हमसे संपर्क करें';

  @override
  String get loading => 'लोड हो रहा है';

  @override
  String get navHome => 'होम';

  @override
  String get navSearch => 'खोजें';

  @override
  String get navSell => 'बेचें';

  @override
  String get navChats => 'चैट';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get homeSearchHint => 'यहाँ खोजें ...';

  @override
  String get homeSearchLabel => 'खोजें';

  @override
  String get homePhotoSearchLabel => 'फ़ोटो से खोजें';

  @override
  String homeCartLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कार्ट, $count आइटम',
      one: 'कार्ट, 1 आइटम',
      zero: 'कार्ट, खाली',
    );
    return '$_temp0';
  }

  @override
  String homeNotificationsLabel(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'सूचनाएँ, $count अपठित',
      one: 'सूचनाएँ, 1 अपठित',
      zero: 'सूचनाएँ',
    );
    return '$_temp0';
  }

  @override
  String homeLocationLabel(String place) {
    return 'स्थान: $place। बदलें';
  }

  @override
  String get homeLocating => 'आपका स्थान खोजा जा रहा है…';

  @override
  String get homeSetLocation => 'अपना स्थान चुनें';

  @override
  String get homeSetLocationHint => 'चुनने के लिए टैप करें';

  @override
  String get homePromoSection => '#आपके लिए विशेष';

  @override
  String get homeSeeAll => 'सभी देखें';

  @override
  String homeSeeAllCount(int count) {
    return 'सभी देखें ($count)';
  }

  @override
  String get homeBrowse => 'ब्राउज़ करें';

  @override
  String get homeMore => 'और';

  @override
  String get homeFeaturedTitle => 'आपके पास की खास डील';

  @override
  String get homeBoosted => 'बूस्टेड';

  @override
  String get conditionNew => 'नया';

  @override
  String get conditionLikeNew => 'नए जैसा';

  @override
  String get conditionExcellent => 'उत्कृष्ट';

  @override
  String get conditionGood => 'अच्छा';

  @override
  String get conditionFair => 'ठीक-ठाक';

  @override
  String get conditionPoor => 'खराब';

  @override
  String homeRatingLabel(String rating) {
    return '5 में से $rating रेटिंग';
  }

  @override
  String get homeLoadFailed => 'होम लोड नहीं हो सका। नीचे खींचें या पुनः प्रयास दबाएँ';

  @override
  String get homeNoListings => 'आपके पास अभी कोई सामान नहीं है। कोई दूसरी लोकेशन आज़माएँ';

  @override
  String get homeCategoriesFailed => 'श्रेणियाँ लोड नहीं हो सकीं। फिर से कोशिश करें';

  @override
  String get homeLocationPromptTitle => 'अपने पास का सामान देखें';

  @override
  String get homeLocationPromptBody =>
      'अपने पास का सामान देखने के लिए अपनी मौजूदा लोकेशन या सहेजी हुई लोकेशन इस्तेमाल करें।';

  @override
  String get homeUseMyLocation => 'मेरी मौजूदा लोकेशन इस्तेमाल करें';

  @override
  String get homeUseSavedLocation => 'मेरी सहेजी हुई लोकेशन इस्तेमाल करें';

  @override
  String get homeOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get homeLocationDenied =>
      'लोकेशन की अनुमति बंद है। अपने पास का सामान देखने के लिए सहेजी हुई लोकेशन इस्तेमाल करें';

  @override
  String get homeLocationUnavailable =>
      'आपकी लोकेशन पता नहीं चल सकी। इसके बजाय सहेजी हुई लोकेशन इस्तेमाल करें';

  @override
  String get homeLocationServiceOff =>
      'इस डिवाइस पर लोकेशन बंद है। इसे चालू करें या सहेजी हुई लोकेशन इस्तेमाल करें';

  @override
  String get homeLocationSheetTitle => 'अपना स्थान चुनें';

  @override
  String get homeSavedLocationTitle => 'सहेजी हुई लोकेशन चुनें';

  @override
  String get homeSavedLocationEmpty =>
      'आपकी कोई लोकेशन अभी सहेजी नहीं गई है। सामान खरीदने या बेचने पर आपका पता सहेजा जाता है।';

  @override
  String get homeSavedLocationFailed => 'आपकी सहेजी हुई लोकेशन लोड नहीं हो सकीं। फिर से कोशिश करें';

  @override
  String get homeSavedLocationUnnamed => 'सहेजा हुआ पता';

  @override
  String get homeSavedLocationConfirm => 'यह पता इस्तेमाल करें';

  @override
  String get homeFeatureComingSoon => 'यह जल्द आ रहा है';

  @override
  String get homeSellAadhaarRequired => 'आगे बढ़ने के लिए कृपया आधार सत्यापन पूरा करें';

  @override
  String get categoriesTitle => 'सभी श्रेणियाँ';

  @override
  String get googleMobileTitle => 'अपना मोबाइल नंबर जोड़ें';

  @override
  String googleMobileSubtitle(String email) {
    return 'आप $email से साइन इन कर रहे हैं। JustQlic आपके खाते की पहचान के लिए आपके मोबाइल नंबर का उपयोग करता है।';
  }

  @override
  String get googleErrorFailed => 'Google साइन-इन विफल रहा। कृपया दोबारा प्रयास करें';

  @override
  String get googleErrorUnavailable => 'Google साइन-इन अभी अस्थायी रूप से उपलब्ध नहीं है';

  @override
  String get googleErrorAlreadyLinked =>
      'यह Google खाता पहले से किसी अन्य JustQlic खाते से जुड़ा है';

  @override
  String get googleErrorSessionExpired =>
      'Google साइन-इन सत्र समाप्त हो गया। कृपया Google से दोबारा साइन इन करें';

  @override
  String get googleErrorIncompleteAccount =>
      'इस नंबर का पंजीकरण अधूरा है। इसे पूरा करने के लिए अपने मोबाइल नंबर से साइन इन करें';

  @override
  String get googleMockBanner =>
      'केवल डेवलपमेंट के लिए — नकली Google खाता। क्लाइंट आईडी कॉन्फ़िगर होने पर असली Google खाता चयन इसकी जगह लेगा';

  @override
  String get googleMockTitle => 'नकली Google खाता';

  @override
  String get googleMockLabel => 'खाते का नाम';

  @override
  String get googleMockContinue => 'जारी रखें';

  @override
  String get googleMockCancel => 'रद्द करें';

  @override
  String get profileDetailsTitle => 'प्रोफ़ाइल विवरण';

  @override
  String get profileEdit => 'प्रोफ़ाइल संपादित करें';

  @override
  String get profileSave => 'बदलाव सहेजें';

  @override
  String get profileSaved => 'प्रोफ़ाइल अपडेट हुई';

  @override
  String get profileAvatar => 'अवतार बदलें';

  @override
  String get profileName => 'प्रदर्शित नाम';

  @override
  String get profileMobile => 'मोबाइल नंबर';

  @override
  String get profileEmail => 'ईमेल';

  @override
  String get profileVerifiedName => 'सत्यापित नाम';

  @override
  String get profileJoined => 'जुड़ने की तारीख';

  @override
  String get profileMissing => 'जानकारी उपलब्ध नहीं';

  @override
  String get profileDiscard => 'बदलाव छोड़ दें?';

  @override
  String get profileDiscardAction => 'छोड़ दें';

  @override
  String get profileKeepEditing => 'संपादन जारी रखें';

  @override
  String get profileGender => 'लिंग';

  @override
  String get profileCatalogEmpty => 'कोई अवतार उपलब्ध नहीं है। कृपया बाद में दोबारा प्रयास करें';

  @override
  String get profileVerified => 'सत्यापित';

  @override
  String get profileSectionBuying => 'खरीदारी';

  @override
  String get profileSectionSelling => 'बिक्री';

  @override
  String get profileSectionAccount => 'खाता';

  @override
  String get profileMyOrders => 'मेरे ऑर्डर';

  @override
  String get profileSavedItems => 'सहेजे गए आइटम';

  @override
  String get profilePaymentHistory => 'भुगतान इतिहास';

  @override
  String get profileMyListings => 'मेरी लिस्टिंग';

  @override
  String get profilePayoutDetails => 'पेआउट विवरण';

  @override
  String get profileSellerAnalytics => 'विक्रेता एनालिटिक्स';

  @override
  String get profileNotifications => 'सूचनाएँ';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get profileDisputeCenter => 'विवाद केंद्र';

  @override
  String get profileHelpSupport => 'सहायता और समर्थन';

  @override
  String get profileSignOut => 'साइन आउट';

  @override
  String get logoutConfirmMessage => 'क्या आप वाकई लॉग आउट करना चाहते हैं?';

  @override
  String get logoutQueued =>
      'इस डिवाइस से लॉग आउट हो गया। इंटरनेट लौटने पर हम हमारे सर्वर पर भी आपको साइन आउट कर देंगे';

  @override
  String get profileIncomingOrders => 'आने वाले ऑर्डर';

  @override
  String profileFooter(String version) {
    return 'JustQlic v$version · ValueQuo Solutions Pvt. Ltd.';
  }

  @override
  String profileRatingLabel(String rating) {
    return '5 में से $rating रेटिंग';
  }

  @override
  String profileTransactions(int count) {
    return '$count लेन-देन';
  }

  @override
  String profilePlanActive(String plan) {
    return '$plan — सक्रिय';
  }

  @override
  String get profileUpgrade => 'प्रीमियम में अपग्रेड करें →';

  @override
  String get profileStatListings => 'लिस्टिंग';

  @override
  String get profileStatSold => 'बिके';

  @override
  String get profileStatReviews => 'समीक्षाएँ';

  @override
  String profileMemberSince(String date) {
    return '$date से जुड़े';
  }

  @override
  String profileMenuBadgeLabel(String label, int count) {
    return '$label, $count नए';
  }

  @override
  String get profileAccountSecurity => 'खाता सुरक्षा';

  @override
  String get profileMyAddresses => 'मेरे पते';

  @override
  String get securityTitle => 'खाता सुरक्षा';

  @override
  String get securitySectionSignIn => 'साइन-इन विवरण';

  @override
  String get securityMobileLabel => 'मोबाइल नंबर';

  @override
  String get securityEmailLabel => 'ईमेल';

  @override
  String get securityChange => 'बदलें';

  @override
  String get securityChangeMobileA11y => 'मोबाइल नंबर बदलें';

  @override
  String get securityChangeEmailA11y => 'ईमेल बदलें';

  @override
  String get securityAadhaarLabel => 'आधार सत्यापन';

  @override
  String get securityAadhaarVerified => 'सत्यापित';

  @override
  String get securityAadhaarPending => 'अभी सत्यापित नहीं';

  @override
  String get securityAadhaarHint => 'पहली खरीद या बिक्री से पहले ज़रूरी';

  @override
  String get securityAadhaarVerifyNow => 'अभी सत्यापित करें';

  @override
  String get securitySessionsTitle => 'सक्रिय सत्र';

  @override
  String get securitySessionsHint => 'आपके खाते में साइन इन किए गए डिवाइस';

  @override
  String get securityThisDevice => 'यह डिवाइस';

  @override
  String get securityUnknownDevice => 'अज्ञात डिवाइस';

  @override
  String securityLastActive(String date) {
    return 'आखिरी बार सक्रिय: $date';
  }

  @override
  String get securitySessionsLoadFailed => 'आपके सत्र लोड नहीं हो सके';

  @override
  String get securityOnlyThisDevice => 'केवल यही डिवाइस साइन इन है';

  @override
  String get securityLogoutOthers => 'अन्य सभी डिवाइस से लॉग आउट करें';

  @override
  String get securityLogoutOthersTitle => 'अन्य डिवाइस से लॉग आउट करें?';

  @override
  String get securityLogoutOthersMessage =>
      'अन्य सभी डिवाइस साइन आउट हो जाएँगे। यह डिवाइस साइन इन रहेगा।';

  @override
  String get securityLogoutOthersConfirm => 'लॉग आउट';

  @override
  String securityLogoutOthersDone(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अन्य डिवाइस से लॉग आउट हो गया',
      one: '1 अन्य डिवाइस से लॉग आउट हो गया',
    );
    return '$_temp0';
  }

  @override
  String get securityNoOtherSessions => 'कोई अन्य सक्रिय सत्र नहीं मिला';

  @override
  String get securityDeleteAccount => 'मेरा खाता हटाएँ';

  @override
  String get securityChangeMobileTitle => 'मोबाइल नंबर बदलें';

  @override
  String get securityChangeMobileSubtitle =>
      'अपना नया नंबर दर्ज करें। पुष्टि के लिए हम एक कोड भेजेंगे।';

  @override
  String get securityChangeEmailTitle => 'ईमेल बदलें';

  @override
  String get securityChangeEmailSubtitle =>
      'अपना नया ईमेल पता दर्ज करें। पुष्टि के लिए हम एक कोड भेजेंगे।';

  @override
  String get securityNewMobileLabel => 'नया मोबाइल नंबर';

  @override
  String get securityNewEmailLabel => 'नया ईमेल पता';

  @override
  String get securitySendCode => 'कोड भेजें';

  @override
  String get securityMobileStaysActive =>
      'नए नंबर की पुष्टि होने तक आपका मौजूदा नंबर सक्रिय रहेगा।';

  @override
  String get securityEmailStaysActive => 'नए ईमेल की पुष्टि होने तक आपका मौजूदा ईमेल सक्रिय रहेगा।';

  @override
  String get securityConfirmMobileTitle => 'नए नंबर की पुष्टि करें';

  @override
  String get securityConfirmEmailTitle => 'नए ईमेल की पुष्टि करें';

  @override
  String get securityMobileUpdated => 'मोबाइल नंबर अपडेट हो गया';

  @override
  String get securityEmailUpdated => 'ईमेल अपडेट हो गया';

  @override
  String get securitySameMobile => 'यह पहले से आपका मोबाइल नंबर है। कोई दूसरा नंबर दर्ज करें।';

  @override
  String get securitySameEmail => 'यह पहले से आपका ईमेल पता है। कोई दूसरा पता दर्ज करें।';

  @override
  String get notificationsTitle => 'सूचनाएँ';

  @override
  String notificationsUnreadCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अपठित',
      one: '1 अपठित',
      zero: 'सब कुछ देख लिया गया है',
    );
    return '$_temp0';
  }

  @override
  String get notificationsMarkAllRead => 'सभी को पढ़ा हुआ करें';

  @override
  String get notificationsMarkAllFailed => 'सभी को पढ़ा हुआ नहीं किया जा सका। फिर से कोशिश करें';

  @override
  String get notificationsTabAll => 'सभी';

  @override
  String get notificationsTabAccount => 'खाता';

  @override
  String get notificationsTabOrders => 'ऑर्डर';

  @override
  String get notificationsTabMessages => 'संदेश';

  @override
  String get notificationsTabListings => 'लिस्टिंग';

  @override
  String get notificationsTabOthers => 'अन्य';

  @override
  String get notificationsEmptyTitle => 'अभी कोई सूचना नहीं';

  @override
  String get notificationsEmptyBody => 'आपके खाते से जुड़े अपडेट यहाँ दिखेंगे';

  @override
  String get notificationsLoadMoreFailed => 'और सूचनाएँ लोड नहीं हो सकीं';

  @override
  String get notificationUnread => 'अपठित';

  @override
  String get notificationJustNow => 'अभी-अभी';

  @override
  String notificationMinutesAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिनट पहले',
      one: '1 मिनट पहले',
    );
    return '$_temp0';
  }

  @override
  String notificationHoursAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count घंटे पहले',
      one: '1 घंटा पहले',
    );
    return '$_temp0';
  }

  @override
  String notificationDaysAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन पहले',
      one: '1 दिन पहले',
    );
    return '$_temp0';
  }

  @override
  String get addressSearchLabel => 'अपना पता खोजें';

  @override
  String get addressSearchHint => 'अपनी गली, इलाका या लैंडमार्क लिखें';

  @override
  String get addressSearchSearching => 'खोज रहे हैं…';

  @override
  String get addressSearchNoResults => 'कोई मिलता-जुलता पता नहीं मिला। नीचे खुद लिखें';

  @override
  String get addressSearchUnavailable => 'पता खोज अभी उपलब्ध नहीं है। अपना पता नीचे लिखें';

  @override
  String get addressSearchPoweredBy => 'Google द्वारा संचालित';

  @override
  String get addressLandmarkLabel => 'मकान या फ़्लैट नंबर, लैंडमार्क (वैकल्पिक)';

  @override
  String get addressLandmarkHint => 'फ़्लैट 4, मेट्रो स्टेशन के पास';

  @override
  String get addressCheckChecking => 'आपका पता जाँच रहे हैं…';

  @override
  String get addressCheckVerified => 'पता सत्यापित';

  @override
  String get addressCheckNotVerified =>
      'हम इस पते को सत्यापित नहीं कर सके। कृपया जाँचकर फिर कोशिश करें';

  @override
  String get addressCheckMismatch => 'पिनकोड चुने गए शहर या राज्य से मेल नहीं खाता';

  @override
  String get addressCheckInvalid => 'कृपया पूरा पता दर्ज करें';

  @override
  String get addressCheckUnavailable =>
      'पता सत्यापन अभी उपलब्ध नहीं है। आप फिर भी आगे बढ़ सकते हैं';

  @override
  String get sellAddPhotosTitle => 'फ़ोटो जोड़ें';

  @override
  String get sellAddPhotosSubtitle => 'साफ़ फ़ोटो से सामान जल्दी बिकता है (कम से कम 2, अधिकतम 10)';

  @override
  String sellPhotoCount(int count) {
    return '$count/10 फ़ोटो जोड़ी गईं';
  }

  @override
  String get sellAiTitle => 'काम AI को करने दें';

  @override
  String get sellAiBody =>
      'कुछ साफ़ फ़ोटो लें और हमारा AI सामान पहचानेगा, श्रेणी सुझाएगा, उसकी स्थिति बताएगा और सबसे अच्छी बिक्री कीमत का अनुमान लगाएगा।';

  @override
  String get sellEmptyTitle => 'फ़ोटो लें या अपलोड करें';

  @override
  String get sellEmptyBody => 'AI आपकी फ़ोटो से सामान की जानकारी अपने-आप भर देगा';

  @override
  String get sellAddPhotos => 'फ़ोटो जोड़ें';

  @override
  String get sellAddPhotoTile => 'जोड़ें';

  @override
  String get sellTipsTitle => 'अच्छे नतीजों के लिए फ़ोटो सुझाव';

  @override
  String get sellTipLighting => 'साफ़ और अच्छी रोशनी में फ़ोटो लें';

  @override
  String get sellTipAngles => 'अलग-अलग कोणों से फ़ोटो लें';

  @override
  String get sellTipDetails => 'ज़रूरी हिस्सों की नज़दीकी फ़ोटो लें (जैसे किनारे, खरोंच)';

  @override
  String get sellTipAccessories => 'सभी एक्सेसरीज़ शामिल करें (यदि हों)';

  @override
  String get sellSubmitToAi => 'AI को भेजें';

  @override
  String get sellMainPhoto => 'मुख्य';

  @override
  String sellPhotoLabel(int index) {
    return 'फ़ोटो $index';
  }

  @override
  String sellRemovePhoto(int index) {
    return 'फ़ोटो $index हटाएँ';
  }

  @override
  String sellRetryPhoto(int index) {
    return 'फ़ोटो $index फिर से भेजें';
  }

  @override
  String get sellPhotoUploading => 'अपलोड हो रही है';

  @override
  String get sellPhotoFailed => 'विफल';

  @override
  String get sellTakePhoto => 'फ़ोटो लें';

  @override
  String get sellChooseFromGallery => 'गैलरी से चुनें';

  @override
  String get sellErrorMaxPhotos => 'अधिकतम 10 फ़ोटो की अनुमति है';

  @override
  String get sellErrorInvalidPhoto => 'फ़ोटो की गुणवत्ता बहुत कम है या फ़ॉर्मेट अमान्य है';

  @override
  String get sellErrorPhotoTooLarge => 'फ़ोटो 10MB सीमा से बड़ी है';

  @override
  String get sellErrorUploadFailed => 'फ़ोटो अपलोड नहीं हुई। अपना कनेक्शन जाँचें';

  @override
  String get sellErrorCameraDenied => 'फ़ोटो लेने के लिए कैमरा की अनुमति ज़रूरी है';

  @override
  String get sellErrorGalleryDenied => 'फ़ोटो चुनने के लिए गैलरी की अनुमति ज़रूरी है';

  @override
  String get sellErrorNotActive => 'केवल सक्रिय खाते ही लिस्टिंग बना सकते हैं';

  @override
  String get sellMinPhotosHint => 'आगे बढ़ने के लिए कम से कम 2 फ़ोटो जोड़ें';

  @override
  String get sellErrorMinPhotos => 'कम से कम 2 फ़ोटो ज़रूरी हैं';

  @override
  String get sellErrorNotEditable => 'इस लिस्टिंग में अब बदलाव नहीं किया जा सकता';

  @override
  String get itemDetailsTitle => 'वस्तु का विवरण';

  @override
  String get itemDetailsSubtitleManual => 'विवरण भरें';

  @override
  String get itemDetailsAiBanner => 'AI ने ये आपकी फ़ोटो से भरे हैं। ज़रूरत हो तो देखकर बदलें।';

  @override
  String get itemTitleLabel => 'शीर्षक';

  @override
  String get itemTitleHint => 'जैसे iPhone 13 128GB';

  @override
  String get itemCategoryLabel => 'श्रेणी';

  @override
  String get itemCategoryOthers => 'अन्य';

  @override
  String get itemConditionLabel => 'स्थिति';

  @override
  String get itemConditionNew => 'बिल्कुल नया';

  @override
  String get itemConditionLikeNew => 'नए जैसा';

  @override
  String get itemConditionGood => 'अच्छा';

  @override
  String get itemConditionFair => 'ठीक-ठाक';

  @override
  String get itemConditionPoor => 'खराब';

  @override
  String get itemDescriptionLabel => 'विवरण';

  @override
  String get itemDescriptionHint => 'उम्र, इस्तेमाल कैसे हुआ, साथ में क्या-क्या है';

  @override
  String get itemLocationLabel => 'स्थान';

  @override
  String get itemLocationChange => 'स्थान बदलें';

  @override
  String get itemPriceLabel => 'कीमत';

  @override
  String get itemPriceNote =>
      'खरीदार मोलभाव कर सकते हैं। आप किसी भी ऑफ़र को स्वीकार, काउंटर या अस्वीकार कर सकते हैं।';

  @override
  String get itemChooseListingPlan => 'लिस्टिंग प्लान चुनें';

  @override
  String get itemFillMissing => 'आगे बढ़ने के लिए ज़रूरी जानकारी भरें';

  @override
  String get itemTitleRequired => 'अपनी वस्तु का शीर्षक लिखें';

  @override
  String get itemCategoryRequired => 'श्रेणी चुनें';

  @override
  String get itemConditionRequired => 'वस्तु की स्थिति चुनें';

  @override
  String get itemDescriptionRequired => 'अपनी वस्तु का विवरण लिखें';

  @override
  String get itemPriceInvalid => 'सही कीमत लिखें';

  @override
  String get itemPriceRequiredForIntent => 'अपने विकल्प की कीमत लिखें';

  @override
  String get itemCategoryChoose => 'श्रेणी चुनें';

  @override
  String get itemCategoryChange => 'बदलें';

  @override
  String get itemCategoryPickerTitle => 'श्रेणी चुनें';

  @override
  String get itemCategorySearchHint => 'श्रेणियाँ खोजें';

  @override
  String get itemCategorySearchMin => 'खोजने के लिए कम से कम 2 अक्षर लिखें';

  @override
  String get itemCategoryNoResults => 'कोई श्रेणी नहीं मिली';

  @override
  String get itemCategoryPopular => 'लोकप्रिय';

  @override
  String get itemCategoryMore => 'और श्रेणियाँ';

  @override
  String get itemCategoryAll => 'सभी श्रेणियाँ';

  @override
  String get itemCategoryUnavailable => 'यह श्रेणी उपलब्ध नहीं है। कोई और चुनें।';

  @override
  String get itemSchemaFailed => 'इस श्रेणी का विवरण लोड नहीं हो सका। फिर से कोशिश करें';

  @override
  String get itemAboutTitle => 'इस सामान के बारे में';

  @override
  String get itemMoreDetails => 'और विवरण';

  @override
  String get itemMoreDetailsHint => 'वैकल्पिक, पर खरीदार जानना पसंद करते हैं';

  @override
  String get itemConditionNotesLabel => 'स्थिति के नोट्स';

  @override
  String get itemConditionNotesHint =>
      'खरोंच, मरम्मत या गायब हिस्से। कुछ नहीं हो तो \"कुछ नहीं\" लिखें।';

  @override
  String get itemConditionNotesRequired => 'स्थिति बताएँ, या लिखें कि कोई कमी नहीं है';

  @override
  String get itemNegotiableLabel => 'कीमत पर मोलभाव हो सकता है';

  @override
  String get itemNegotiableRequired => 'बताएँ कि कीमत पर मोलभाव हो सकता है या नहीं';

  @override
  String get itemQuantityLabel => 'मात्रा';

  @override
  String get itemQuantityInvalid => '1 से 1000 के बीच मात्रा लिखें';

  @override
  String get itemYes => 'हाँ';

  @override
  String get itemNo => 'नहीं';

  @override
  String get itemSelect => 'चुनें';

  @override
  String get itemSelectDate => 'तारीख चुनें';

  @override
  String get itemSearch => 'खोजें';

  @override
  String get itemDone => 'हो गया';

  @override
  String get itemOtherValueHint => 'या अपना लिखें';

  @override
  String get itemListHint => 'कॉमा से अलग करें';

  @override
  String get itemDimLength => 'लंबाई (सेमी)';

  @override
  String get itemDimWidth => 'चौड़ाई (सेमी)';

  @override
  String get itemDimHeight => 'ऊँचाई (सेमी)';

  @override
  String get itemAddDetail => 'विवरण जोड़ें';

  @override
  String get itemDetailName => 'नाम';

  @override
  String get itemDetailValue => 'मान';

  @override
  String get itemRemoveDetail => 'विवरण हटाएँ';

  @override
  String itemFieldRequired(String field) {
    return '$field आवश्यक है';
  }

  @override
  String itemFieldInvalid(String field) {
    return 'सही $field लिखें';
  }

  @override
  String get itemAttributeError => 'आपने जो विवरण भरा है उसे जाँचें और फिर कोशिश करें';

  @override
  String get planDevBanner => 'US-119 तक प्लान में बदलाव जारी है';

  @override
  String get planScreenSubtitle => 'अपनी दृश्यता बढ़ाएँ और तेज़ी से बेचें';

  @override
  String planValidityDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count दिन',
      one: '1 दिन',
    );
    return '$_temp0';
  }

  @override
  String planValidityMonths(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count महीने',
      one: '1 महीना',
    );
    return '$_temp0';
  }

  @override
  String planValidityLabel(String validity) {
    return '$validity की वैधता';
  }

  @override
  String get planSupportAiEmail => 'AI + ईमेल सहायता';

  @override
  String get planSupportAiEmailChat => 'AI + ईमेल + चैट (मानव) सहायता';

  @override
  String get planSupportAiEmailChatCall => 'AI + ईमेल + चैट + कॉल पर सहायता';

  @override
  String get planBadgePopular => 'लोकप्रिय';

  @override
  String get planBadgeBestValue => 'सबसे बढ़िया मूल्य';

  @override
  String get planSelected => 'चुना गया';

  @override
  String get planFree => 'मुफ़्त';

  @override
  String planOriginalPriceSemantics(String price) {
    return 'मूल कीमत $price';
  }

  @override
  String get planBreakdownTitle => 'भुगतान का विवरण';

  @override
  String get planBreakdownOriginal => 'मूल कीमत';

  @override
  String planBreakdownDiscount(int percent) {
    return 'छूट ($percent% कम)';
  }

  @override
  String get planBreakdownGstIncluded => 'GST शामिल';

  @override
  String planBreakdownGstAdded(String rate) {
    return 'GST ($rate%)';
  }

  @override
  String get planBreakdownTotal => 'कुल भुगतान';

  @override
  String get planInclusiveOfGst => 'GST सहित';

  @override
  String get planFreeNote => 'इस प्लान के लिए भुगतान की ज़रूरत नहीं है।';

  @override
  String get planNoPlans => 'अभी कोई प्लान उपलब्ध नहीं है।';

  @override
  String get planReviewListing => 'लिस्टिंग की समीक्षा करें';

  @override
  String get sellYourPhotos => 'आपकी फ़ोटो';

  @override
  String get itemAiGenerated => 'AI द्वारा बनाया गया';

  @override
  String get itemPleaseVerify => 'कृपया जाँच लें';

  @override
  String get sellAiAnalysing => 'आपकी फ़ोटो का विश्लेषण हो रहा है';

  @override
  String get sellAiUnavailable =>
      'AI सेवा अभी उपलब्ध नहीं है या आपका उपयोग कोटा समाप्त हो गया है, कृपया जानकारी स्वयं भरें';

  @override
  String get sellAiNotRecognised =>
      'हम आपकी फ़ोटो से वस्तु को पहचान नहीं सके। कृपया जानकारी स्वयं भरें।';

  @override
  String get restrictedComplianceTitle => 'आगे बढ़ने से पहले';

  @override
  String get restrictedBlockedTitle => 'इस वस्तु को लिस्ट नहीं किया जा सकता';

  @override
  String get restrictedAgreeContinue => 'सहमत हों और आगे बढ़ें';

  @override
  String get restrictedCancel => 'रद्द करें';

  @override
  String get restrictedGoBack => 'वापस जाएँ';

  @override
  String get restrictedAppeal => 'अपील करें';

  @override
  String get restrictedAppealTitle => 'इस निर्णय पर अपील करें';

  @override
  String get restrictedAppealHint => 'बताएँ कि यह वस्तु क्यों अनुमत है';

  @override
  String get restrictedAppealSend => 'अपील भेजें';

  @override
  String get restrictedAppealSent => 'अपील भेज दी गई है। हम इसकी समीक्षा करेंगे।';

  @override
  String get restrictedErrorItem =>
      'इस वस्तु को लिस्ट नहीं किया जा सकता। प्रतिबंधित वस्तुओं की नीति देखें';

  @override
  String get restrictedErrorSuspended => 'नीति उल्लंघन के कारण आपका खाता निलंबित है';

  @override
  String get restrictedErrorUnderReview =>
      'लिस्टिंग समीक्षा के लिए चिह्नित की गई है। 24 घंटों के भीतर आपको सूचित किया जाएगा';

  @override
  String get restrictedErrorAppealDone => 'आप इस वस्तु पर पहले ही अपील कर चुके हैं';

  @override
  String get paymentTestTitle => 'टेस्ट भुगतान';

  @override
  String get paymentTestNote => 'यह एक टेस्ट चेकआउट है। कोई पैसा नहीं काटा जाएगा।';

  @override
  String paymentTestAmount(String amount) {
    return 'राशि: $amount';
  }

  @override
  String get paymentTestPay => 'भुगतान करें';

  @override
  String get paymentTestFail => 'विफल करें';

  @override
  String get paymentTestCancel => 'रद्द करें';

  @override
  String get paymentConfirming => 'हम आपके भुगतान की पुष्टि कर रहे हैं';

  @override
  String get paymentErrorGatewayUnavailable =>
      'इस समय भुगतान उपलब्ध नहीं है, कृपया बाद में पुनः प्रयास करें';

  @override
  String get paymentErrorFailed => 'आपका भुगतान पूरा नहीं हुआ। आपसे कोई शुल्क नहीं लिया गया।';

  @override
  String get paymentErrorTimeout =>
      'हम अभी आपके भुगतान की पुष्टि नहीं कर पाए। हम जाँच करते रहेंगे।';

  @override
  String get reviewTitle => 'समीक्षा करें और प्रकाशित करें';

  @override
  String get reviewSubtitle => 'प्रकाशित करने से पहले सब कुछ जाँच लें';

  @override
  String get reviewItemSection => 'आपकी वस्तु';

  @override
  String get reviewPlanSection => 'आपका प्लान';

  @override
  String reviewValidity(int days) {
    return '$days दिनों के लिए मान्य';
  }

  @override
  String get reviewListedPrice => 'लिस्टिंग की कीमत';

  @override
  String get reviewPaymentSection => 'भुगतान का सारांश';

  @override
  String get reviewTrustTitle => 'ट्रस्ट एंड सेफ्टी समीक्षा';

  @override
  String get reviewTrustNote => 'हर लिस्टिंग की लाइव होने से पहले जाँच होती है।';

  @override
  String get reviewApprovalNote => 'ट्रस्ट एंड सेफ्टी की मंज़ूरी के बाद लाइव होगी';

  @override
  String reviewPay(String amount) {
    return '$amount चुकाएँ और प्रकाशित करें';
  }

  @override
  String get reviewPublish => 'प्रकाशित करें';

  @override
  String get submittedTitle => 'आपकी लिस्टिंग जमा हो गई है';

  @override
  String get submittedReviewStatus => 'ट्रस्ट एंड सेफ्टी समीक्षा जारी है';

  @override
  String get submittedReviewTiming => 'इसमें कुछ मिनट लग सकते हैं।';

  @override
  String get submittedApprovalTitle => 'मंज़ूरी मिलते ही लाइव।';

  @override
  String get submittedApprovalMessage => 'आपकी लिस्टिंग अपने आप प्रकाशित हो जाएगी।';

  @override
  String get submittedActionTitle => 'आपसे कोई कार्रवाई चाहिए?';

  @override
  String get submittedActionMessage => 'आपसे किसी कार्रवाई की ज़रूरत होने पर हम आपको सूचित करेंगे।';

  @override
  String get submittedPreview => 'अपनी लिस्टिंग का पूर्वावलोकन देखें';

  @override
  String get submittedHome => 'होम पर वापस जाएँ';

  @override
  String get sellErrorIncomplete => 'प्लान चुनने से पहले सभी ज़रूरी जानकारी पूरी करें';

  @override
  String get sellErrorMaxListings => 'आप लिस्टिंग की अधिकतम सीमा तक पहुँच चुके हैं';

  @override
  String get planErrorNotAvailable => 'यह प्लान आपकी लिस्टिंग के लिए उपलब्ध नहीं है';

  @override
  String get notifListingUnderReviewTitle => 'लिस्टिंग की समीक्षा चल रही है';

  @override
  String get notifListingUnderReviewBody =>
      'भुगतान प्राप्त हुआ। आपकी लिस्टिंग की समीक्षा चल रही है, कुछ घंटों में जाँच हो जाएगी।';

  @override
  String get notifListingPublishedTitle => 'आपकी लिस्टिंग लाइव है';

  @override
  String notifListingPublishedBody(String title) {
    return 'आपकी लिस्टिंग \"$title\" अब लाइव है। खरीदार इसे देख सकते हैं।';
  }

  @override
  String get notifListingRevisionTitle => 'आपकी लिस्टिंग में बदलाव ज़रूरी हैं';

  @override
  String notifListingRevisionBody(String title, String reason, int attempt) {
    return 'आपकी लिस्टिंग \"$title\" में बदलाव ज़रूरी हैं: $reason। इसे सुधारकर दोबारा भेजें (समीक्षा $attempt/3)। दोबारा भुगतान नहीं करना होगा।';
  }

  @override
  String notifListingRevisionEditBody(String title, String reason) {
    return 'आपकी लिस्टिंग \"$title\" में बदलाव ज़रूरी हैं: $reason। इसे सुधारकर दोबारा भेजें। दोबारा भुगतान नहीं करना होगा।';
  }

  @override
  String get notifListingRejectedTitle => 'लिस्टिंग स्वीकृत नहीं हुई';

  @override
  String notifListingRejectedBody(String title) {
    return 'आपकी लिस्टिंग \"$title\" 3 समीक्षाओं के बाद भी स्वीकृत नहीं हुई।';
  }

  @override
  String notifListingRejectedRefundBody(String title, String amount) {
    return 'आपकी लिस्टिंग \"$title\" 3 समीक्षाओं के बाद भी स्वीकृत नहीं हुई। आपके प्लान शुल्क ₹$amount की वापसी की जाएगी।';
  }

  @override
  String get notifListingRefundTitle => 'वापसी प्रक्रिया में है';

  @override
  String notifListingRefundBody(String amount) {
    return 'लिस्टिंग प्लान के ₹$amount की वापसी प्रक्रिया में है।';
  }

  @override
  String get notifListingPaymentFailedTitle => 'भुगतान सफल नहीं हुआ';

  @override
  String get notifListingPaymentFailedBody =>
      'आपका भुगतान सफल नहीं हुआ। कृपया दोबारा कोशिश करें या दूसरा प्लान चुनें।';

  @override
  String get notifListingExpiredTitle => 'लिस्टिंग की अवधि समाप्त';

  @override
  String notifListingExpiredBody(String title) {
    return 'आपकी लिस्टिंग \"$title\" की अवधि समाप्त हो गई है। फिर से दिखाने के लिए इसे रिन्यू करें।';
  }

  @override
  String get notifListingRemovedTitle => 'लिस्टिंग हटाई गई';

  @override
  String notifListingRemovedBody(String title) {
    return 'आपकी लिस्टिंग \"$title\" को JustQlic ने हटा दिया है। विवरण के लिए सहायता से संपर्क करें।';
  }

  @override
  String get notifListingNotFound => 'यह लिस्टिंग अब उपलब्ध नहीं है';

  @override
  String get notifListingNotActionable => 'इस लिस्टिंग को अब यहाँ बदला नहीं जा सकता';

  @override
  String get itemResubmitForReview => 'समीक्षा के लिए दोबारा भेजें';

  @override
  String get commonCancel => 'रद्द करें';

  @override
  String get myListingsTitle => 'मेरी लिस्टिंग';

  @override
  String myListingsTotal(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'कुल $count लिस्टिंग',
      one: 'कुल 1 लिस्टिंग',
    );
    return '$_temp0';
  }

  @override
  String get myListingsSummaryActive => 'सक्रिय';

  @override
  String get myListingsSummarySold => 'बिकी';

  @override
  String get myListingsSummaryViews => 'कुल व्यू';

  @override
  String get myListingsFilterAll => 'सभी';

  @override
  String get myListingsFilterActive => 'सक्रिय';

  @override
  String get myListingsFilterSold => 'बिकी';

  @override
  String myListingsPlan(String name) {
    return '$name प्लान';
  }

  @override
  String get myListingsBadgeActive => 'सक्रिय';

  @override
  String get myListingsBadgeSold => 'बिकी';

  @override
  String get myListingsBadgeDraft => 'ड्राफ्ट';

  @override
  String get myListingsBadgeProcessing => 'भुगतान प्रक्रिया में';

  @override
  String get myListingsBadgeUnderReview => 'समीक्षा में';

  @override
  String get myListingsBadgeNeedsChanges => 'बदलाव ज़रूरी';

  @override
  String get myListingsBadgeExpired => 'समाप्त';

  @override
  String get myListingsBadgeRejected => 'अस्वीकृत';

  @override
  String get myListingsBadgeUnavailable => 'उपलब्ध नहीं';

  @override
  String get myListingsBadgeOrderPlaced => 'ऑर्डर दिया गया';

  @override
  String myListingsViews(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count व्यू',
      one: '1 व्यू',
    );
    return '$_temp0';
  }

  @override
  String myListingsChats(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count चैट',
      one: '1 चैट',
    );
    return '$_temp0';
  }

  @override
  String get myListingsUntitled => 'बिना शीर्षक की लिस्टिंग';

  @override
  String myListingsEdit(String title) {
    return '$title बदलें';
  }

  @override
  String myListingsDelete(String title) {
    return '$title हटाएं';
  }

  @override
  String myListingsCardLabel(String title, String price, String status) {
    return '$title, $price, $status';
  }

  @override
  String get myListingsEmptyAll => 'आपने अभी तक कुछ लिस्ट नहीं किया है';

  @override
  String get myListingsEmptyActive => 'आपकी कोई सक्रिय लिस्टिंग नहीं है';

  @override
  String get myListingsEmptySold => 'आपने अभी तक कुछ नहीं बेचा है';

  @override
  String get myListingsListItem => 'वस्तु लिस्ट करें';

  @override
  String get myListingsLoadMore => 'और दिखाएं';

  @override
  String get myListingsDeleteTitle => 'इस लिस्टिंग को हटाएं?';

  @override
  String myListingsDeleteBody(String title) {
    return '\"$title\" आपकी लिस्टिंग से हटा दी जाएगी। प्लान शुल्क वापस नहीं किया जाएगा।';
  }

  @override
  String get myListingsDeleteConfirm => 'हटाएं';

  @override
  String get myListingsDeleted => 'लिस्टिंग हटाई गई';

  @override
  String get myListingsUndo => 'पूर्ववत करें';

  @override
  String get myListingsOutcomeSold => 'बिक गई';

  @override
  String get myListingsOutcomeRented => 'किराये पर दी गई';

  @override
  String get myListingsOutcomeLeased => 'लीज़ पर दी गई';

  @override
  String myListingsMarkClosed(String title, String outcome) {
    return '$title को \"$outcome\" के रूप में चिह्नित करें';
  }

  @override
  String myListingsCloseTitle(String outcome) {
    return 'इस प्रॉपर्टी को \"$outcome\" के रूप में चिह्नित करें?';
  }

  @override
  String myListingsCloseBody(String title) {
    return '\"$title\" खोज से हमेशा के लिए हटा दी जाएगी। यह JustQlic के अंदर या बाहर हुए सौदे के लिए है, और इसे वापस नहीं किया जा सकता।';
  }

  @override
  String myListingsCloseConfirm(String outcome) {
    return '\"$outcome\" चिह्नित करें';
  }

  @override
  String myListingsClosed(String outcome) {
    return 'प्रॉपर्टी \"$outcome\" चिह्नित की गई';
  }

  @override
  String get myListingsSaleDetailsSoon => 'बिक्री का विवरण जल्द उपलब्ध होगा';

  @override
  String get myListingsPreview => 'पूर्वावलोकन';

  @override
  String myListingsPreviewLabel(String title) {
    return '$title का पूर्वावलोकन';
  }

  @override
  String get previewTitle => 'लिस्टिंग पूर्वावलोकन';

  @override
  String get previewSaveUnavailable => 'पूर्वावलोकन में सेव उपलब्ध नहीं है';

  @override
  String get previewStatusDraft => 'अभी जमा नहीं की गई है। यह लिस्टिंग केवल आपको दिखती है।';

  @override
  String get previewStatusProcessing =>
      'हम आपके भुगतान की पुष्टि कर रहे हैं। यह लिस्टिंग केवल आपको दिखती है।';

  @override
  String get previewStatusUnderReview =>
      'हम आपकी लिस्टिंग की समीक्षा कर रहे हैं। मंज़ूरी तक यह केवल आपको दिखती है।';

  @override
  String get previewStatusNeedsChanges => 'लिस्टिंग लाइव होने से पहले बदलाव ज़रूरी हैं।';

  @override
  String get previewStatusActive => 'आपकी लिस्टिंग खरीदारों को दिख रही है।';

  @override
  String get previewStatusSold => 'यह सामान बिक चुका है।';

  @override
  String get previewStatusExpired =>
      'आपका लिस्टिंग प्लान समाप्त हो गया है। खरीदार अब इसे नहीं देख सकते।';

  @override
  String get previewStatusRejected => 'यह लिस्टिंग मंज़ूर नहीं हुई।';

  @override
  String get previewStatusUnavailable => 'यह लिस्टिंग खरीदारों के लिए उपलब्ध नहीं है।';

  @override
  String get previewStatusOrderPlaced =>
      'एक खरीदार ने इस सामान का भुगतान कर दिया है और ऑर्डर दे दिया गया है।';

  @override
  String previewReason(String reason) {
    return 'कारण: $reason';
  }

  @override
  String get previewOverview => 'ओवरव्यू';

  @override
  String get previewDetails => 'विवरण';

  @override
  String get previewAbout => 'इस सामान के बारे में';

  @override
  String get previewKeyDetails => 'मुख्य जानकारी';

  @override
  String get previewItemDetails => 'सामान का विवरण';

  @override
  String get previewNotProvided => 'उपलब्ध नहीं कराया गया';

  @override
  String get previewNoAdditionalDetails => 'कोई अतिरिक्त विवरण नहीं';

  @override
  String get previewDetailsUnavailable =>
      'कुछ विवरण अभी नहीं दिखाए जा सकते। थोड़ी देर बाद फिर कोशिश करें।';

  @override
  String get previewNegotiable => 'मोलभाव संभव';

  @override
  String get previewQuantity => 'मात्रा';

  @override
  String get previewConditionNotes => 'स्थिति के नोट्स';

  @override
  String previewPlanBadge(String plan) {
    return '$plan प्लान';
  }

  @override
  String previewPhotoLabel(int index, int total) {
    return 'फ़ोटो $index / $total';
  }

  @override
  String get previewEnlargePhoto => 'फ़ोटो बड़ी करें';

  @override
  String get previewNoPhoto => 'कोई फ़ोटो नहीं';

  @override
  String get previewPhotoFailed => 'यह फ़ोटो लोड नहीं हो सकी';

  @override
  String get previewBuyerActionsUnavailable =>
      'पूर्वावलोकन में खरीदार की कार्रवाइयाँ उपलब्ध नहीं हैं';

  @override
  String get previewChat => 'चैट';

  @override
  String get previewCall => 'कॉल';

  @override
  String get previewVideo => 'वीडियो';

  @override
  String get previewMakeOffer => 'ऑफ़र दें';

  @override
  String get previewBuyNow => 'अभी खरीदें';

  @override
  String get listingViewTitle => 'लिस्टिंग विवरण';

  @override
  String get listingViewNotAvailable => 'यह लिस्टिंग अब उपलब्ध नहीं है';

  @override
  String get listingViewSellerSuspended => 'इस विक्रेता की लिस्टिंग अभी उपलब्ध नहीं हैं';

  @override
  String get listingViewSellerNotFound => 'यह विक्रेता नहीं मिला';

  @override
  String listingViewPosted(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days दिन पहले पोस्ट किया गया',
      one: '1 दिन पहले पोस्ट किया गया',
      zero: 'आज पोस्ट किया गया',
    );
    return '$_temp0';
  }

  @override
  String listingViewStartingFrom(String price) {
    return '$price से शुरू';
  }

  @override
  String get listingViewIntentSale => 'बिक्री के लिए';

  @override
  String get listingViewIntentRent => 'किराए के लिए';

  @override
  String get listingViewIntentLease => 'लीज़ के लिए';

  @override
  String get listingViewDescription => 'विवरण';

  @override
  String get listingViewAskingPrice => 'मांगी गई कीमत';

  @override
  String get listingViewRefreshPhotos => 'फ़ोटो रिफ़्रेश करें';

  @override
  String listingViewShowPhoto(int index) {
    return 'फ़ोटो $index दिखाएँ';
  }

  @override
  String get listingViewSeller => 'विक्रेता';

  @override
  String listingViewSellerJoined(String date) {
    return '$date को जुड़े';
  }

  @override
  String listingViewRating(String rating, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count समीक्षाएँ',
      one: '1 समीक्षा',
    );
    return '5 में से $rating रेटिंग, $_temp0';
  }

  @override
  String get listingViewNoRating => 'अभी तक कोई रेटिंग नहीं';

  @override
  String listingViewOtherListings(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count अन्य लिस्टिंग',
      one: '1 अन्य लिस्टिंग',
      zero: 'कोई अन्य लिस्टिंग नहीं',
    );
    return '$_temp0';
  }

  @override
  String get listingViewViewSeller => 'प्रोफ़ाइल देखें';

  @override
  String get listingViewComingSoon => 'जल्द आ रहा है';

  @override
  String get listingViewOwnListing => 'आपकी लिस्टिंग';

  @override
  String listingViewActionLabel(String action, String status) {
    return '$action, $status';
  }

  @override
  String get sellerProfileTitle => 'विक्रेता प्रोफ़ाइल';

  @override
  String get sellerProfileListings => 'लिस्टिंग';

  @override
  String get sellerProfileReviews => 'समीक्षाएँ';

  @override
  String get sellerProfileNoListings => 'इस विक्रेता की कोई अन्य लिस्टिंग नहीं है';

  @override
  String get sellerProfileReviewsSoon => 'विक्रेता समीक्षाएँ जल्द आ रही हैं';

  @override
  String get sellerProfileNoReviews => 'अभी तक कोई समीक्षा नहीं';

  @override
  String get sellerProfileLoadMore => 'और लोड करें';

  @override
  String get sellErrorNotDeletable =>
      'इस लिस्टिंग को अभी हटाया नहीं जा सकता। समीक्षा पूरी होने के बाद फिर कोशिश करें';

  @override
  String get sellErrorNotClosable =>
      'इस प्रॉपर्टी को अभी बिकी, किराये पर या लीज़ पर दी गई के रूप में चिह्नित नहीं किया जा सकता';

  @override
  String get sellErrorNotProperty =>
      'केवल प्रकाशित प्रॉपर्टी को ही बिकी, किराये पर या लीज़ पर दी गई के रूप में चिह्नित किया जा सकता है';

  @override
  String get sellErrorCategoryLocked => 'लिस्टिंग लाइव होने के बाद श्रेणी बदली नहीं जा सकती';

  @override
  String get sellErrorMainPhoto => 'मुख्य फ़ोटो हटाई नहीं जा सकती';

  @override
  String get sellErrorActiveOrder =>
      'इस लिस्टिंग पर एक सक्रिय ऑर्डर है, इसलिए इसे हटाया नहीं जा सकता';

  @override
  String get itemEditTitle => 'लिस्टिंग बदलें';

  @override
  String get itemEditSubtitle =>
      'जब तक किसी बदलाव की समीक्षा ज़रूरी न हो, आपकी लिस्टिंग लाइव रहती है';

  @override
  String get itemSaveChanges => 'बदलाव सहेजें';

  @override
  String get itemCategoryLocked => 'लिस्टिंग लाइव होने के बाद श्रेणी बदली नहीं जा सकती';

  @override
  String get itemPhotosLabel => 'फ़ोटो';

  @override
  String get itemPhotosAdd => 'फ़ोटो जोड़ें';

  @override
  String itemPhotosCount(int count) {
    return '$count / 10';
  }

  @override
  String get itemPhotosMinHint => 'लिस्टिंग में कम से कम 2 फ़ोटो ज़रूरी हैं';

  @override
  String get itemPhotosAddedNote => 'जोड़ी गई फ़ोटो लाइव होने से पहले जाँची जाती हैं';

  @override
  String get itemEditSaved => 'बदलाव सहेजे गए';

  @override
  String get itemEditSentForReview =>
      'समीक्षा के लिए भेजा गया। मंज़ूरी मिलने तक आपकी लिस्टिंग छिपी रहेगी';

  @override
  String get remoderationTitle => 'इस बदलाव की समीक्षा ज़रूरी है';

  @override
  String get remoderationBody => 'दोबारा समीक्षा होने तक आपकी लिस्टिंग छिपी रहेगी।';

  @override
  String get remoderationPlanRuns => 'इस बीच आपका प्लान चलता रहेगा।';

  @override
  String get remoderationReasonPrice => 'कीमत मंज़ूर की गई कीमत से 20% से ज़्यादा अलग है';

  @override
  String get remoderationReasonContent => 'नए टेक्स्ट को हमारी टीम को देखना होगा';

  @override
  String get remoderationReasonPhotos => 'आपने फ़ोटो जोड़ी हैं';

  @override
  String get remoderationConfirm => 'सहेजें और समीक्षा के लिए भेजें';

  @override
  String get remoderationCancel => 'बदलाव जारी रखें';

  @override
  String get languageTitle => 'भाषा';

  @override
  String get languageSubtitle => 'अपनी पसंदीदा भाषा चुनें';

  @override
  String get languageSave => 'भाषा की पसंद सहेजें';

  @override
  String get languageNameEnglish => 'अंग्रेज़ी';

  @override
  String get languageNameHindi => 'हिन्दी';

  @override
  String languageSelected(String name) {
    return '$name, चयनित';
  }

  @override
  String languageChipLabel(String name) {
    return 'भाषा, $name';
  }

  @override
  String get languageSheetTitle => 'अपनी भाषा चुनें';

  @override
  String get searchTitle => 'वस्तुएँ खोजें';

  @override
  String get searchFieldHint => 'वस्तुएँ खोजें';

  @override
  String get searchFieldLabel => 'वस्तुएँ खोजें';

  @override
  String get searchClearText => 'खोज का टेक्स्ट हटाएँ';

  @override
  String get searchFilters => 'फ़िल्टर';

  @override
  String searchFiltersApplied(int count) {
    return 'फ़िल्टर, $count लागू';
  }

  @override
  String get searchPopularCategories => 'लोकप्रिय श्रेणियाँ';

  @override
  String get searchBrowseAll => 'सभी श्रेणियाँ देखें';

  @override
  String get searchStartHint => 'जो चाहिए वह लिखें, या कोई श्रेणी चुनें';

  @override
  String get searchCategoriesTitle => 'श्रेणियाँ ब्राउज़ करें';

  @override
  String get searchMoreCategories => 'और श्रेणियाँ';

  @override
  String get searchViewAll => 'सभी देखें';

  @override
  String get searchCategoriesEmpty => 'और श्रेणियाँ नहीं हैं';

  @override
  String get searchCategoriesPopular => 'लोकप्रिय';

  @override
  String get searchCategoriesOthers => 'अन्य';

  @override
  String searchViewAllIn(String name) {
    return '$name में सभी देखें';
  }

  @override
  String get searchCategoriesFailed => 'श्रेणियाँ लोड नहीं हो सकीं। फिर कोशिश करें';

  @override
  String searchResultsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count वस्तुएँ मिलीं',
      one: '1 वस्तु मिली',
    );
    return '$_temp0';
  }

  @override
  String get searchNoResults => 'कोई वस्तु नहीं मिली। अलग शब्द आज़माएँ';

  @override
  String get searchNoResultsFilters => 'आपके फ़िल्टर से कोई वस्तु नहीं मिली। कम फ़िल्टर लगाएँ';

  @override
  String get searchClearFilters => 'फ़िल्टर हटाएँ';

  @override
  String get searchLoadMoreFailed => 'और वस्तुएँ लोड नहीं हो सकीं। फिर कोशिश करने के लिए टैप करें';

  @override
  String get searchStartingFrom => 'शुरुआती कीमत';

  @override
  String get searchFeatured => 'फ़ीचर्ड';

  @override
  String get searchErrorTooLong => 'खोज का टेक्स्ट बहुत लंबा है';

  @override
  String get searchErrorPriceRange => 'न्यूनतम कीमत अधिकतम कीमत से ज़्यादा नहीं हो सकती';

  @override
  String get searchErrorInvalidFilters => 'फ़िल्टर का मेल सही नहीं है';

  @override
  String get searchErrorIntentRequired => 'खरीदें, किराये पर या लीज़ पर चुनें';

  @override
  String get searchErrorIntentNotSupported =>
      'यह विकल्प इस प्रकार की संपत्ति के लिए उपलब्ध नहीं है';

  @override
  String get searchErrorUnavailable => 'खोज अभी उपलब्ध नहीं है। फिर कोशिश करें';

  @override
  String get searchErrorRateLimit => 'बहुत ज़्यादा खोजें हुईं। थोड़ा रुककर फिर कोशिश करें';

  @override
  String get searchErrorCategoryUnavailable => 'यह श्रेणी उपलब्ध नहीं है';

  @override
  String get searchIntentTitle => 'खरीदें, किराये पर या लीज़ पर चुनें';

  @override
  String get searchIntentPrompt => 'संपत्तियाँ देखने के लिए खरीदें, किराये पर या लीज़ पर चुनें';

  @override
  String get searchIntentChoose => 'चुनें';

  @override
  String get searchIntentBuy => 'खरीदें';

  @override
  String get searchIntentRent => 'किराये पर';

  @override
  String get searchIntentLease => 'लीज़ पर';

  @override
  String searchIntentChange(String intent) {
    return '$intent। बदलें';
  }

  @override
  String get searchSuggestionsLabel => 'खोज सुझाव';

  @override
  String searchSuggestionListingLabel(String text) {
    return '$text खोजें';
  }

  @override
  String searchSuggestionCategoryLabel(String name) {
    return 'श्रेणी $name देखें';
  }

  @override
  String get searchSuggestionCategoryTag => 'श्रेणी में';

  @override
  String get filterTitle => 'फ़िल्टर';

  @override
  String get filterReset => 'रीसेट';

  @override
  String get filterApply => 'लागू करें';

  @override
  String get filterClose => 'फ़िल्टर बंद करें';

  @override
  String get filterSortTitle => 'क्रमबद्ध करें';

  @override
  String get filterSortRelevance => 'सबसे प्रासंगिक';

  @override
  String get filterSortNewest => 'सबसे नई पहले';

  @override
  String get filterSortPriceAsc => 'कीमत: कम से ज़्यादा';

  @override
  String get filterSortPriceDesc => 'कीमत: ज़्यादा से कम';

  @override
  String get filterPriceTitle => 'कीमत (₹)';

  @override
  String get filterPriceMin => 'न्यूनतम कीमत';

  @override
  String get filterPriceMax => 'अधिकतम कीमत';

  @override
  String get filterConditionTitle => 'स्थिति';

  @override
  String get filterLocationTitle => 'स्थान';

  @override
  String get filterCity => 'शहर';

  @override
  String get filterClearState => 'राज्य हटाएँ';

  @override
  String filterRangeMin(String label) {
    return '$label, न्यूनतम';
  }

  @override
  String filterRangeMax(String label) {
    return '$label, अधिकतम';
  }

  @override
  String filterRangeAvailable(String min, String max) {
    return 'उपलब्ध: $min से $max';
  }

  @override
  String get filterRangeError => 'न्यूनतम मान अधिकतम से ज़्यादा नहीं हो सकता';

  @override
  String filterBucketLabel(String label, int count) {
    return '$label ($count)';
  }

  @override
  String get voiceButtonLabel => 'आवाज़ से खोजें';

  @override
  String get voiceNoticeTitle => 'आवाज़ से खोज';

  @override
  String get voiceNoticeBody =>
      'आपके फ़ोन की वाक् सेवा आपकी आवाज़ को टेक्स्ट में बदलती है। फ़ोन और भाषा के अनुसार, इसके लिए आपकी आवाज़ Apple या Google को भेजी जा सकती है। JustQlic आपकी आवाज़ रिकॉर्ड या सहेजता नहीं है।';

  @override
  String get voiceContinue => 'जारी रखें';

  @override
  String get voiceNotNow => 'अभी नहीं';

  @override
  String get voicePanelTitle => 'आवाज़ से खोज';

  @override
  String get voiceStarting => 'सुनने की तैयारी हो रही है…';

  @override
  String get voiceListening => 'सुन रहे हैं…';

  @override
  String get voiceStop => 'रोकें';

  @override
  String get voiceCancel => 'रद्द करें';

  @override
  String get voiceTryAgain => 'फिर कोशिश करें';

  @override
  String get voiceOpenSettings => 'सेटिंग खोलें';

  @override
  String get voiceSwitchLanguage => 'भाषा बदलें';

  @override
  String get voiceTypeInstead => 'इसके बजाय टाइप करें';

  @override
  String get voiceEnglish => 'English';

  @override
  String get voiceHindi => 'हिन्दी';

  @override
  String get voicePermissionDenied =>
      'माइक्रोफ़ोन या वाक् की अनुमति नहीं मिली। फिर कोशिश करें या खोज टाइप करें।';

  @override
  String get voicePermissionBlocked =>
      'माइक्रोफ़ोन या वाक् की पहुँच बंद है। फ़ोन की सेटिंग में अनुमति दें या खोज टाइप करें।';

  @override
  String get voiceUnavailable => 'इस फ़ोन पर वाक् पहचान उपलब्ध नहीं है। आप खोज टाइप कर सकते हैं।';

  @override
  String get voiceLanguageUnavailable => 'इस फ़ोन पर इस भाषा में वाक् पहचान उपलब्ध नहीं है।';

  @override
  String get voiceNoSpeech => 'समझ नहीं आया। फिर कोशिश करें या खोज टाइप करें।';

  @override
  String get voiceNetworkRequired =>
      'इस भाषा के लिए इंटरनेट कनेक्शन या इंस्टॉल किया हुआ वाक् पैक चाहिए।';

  @override
  String get voiceBusy => 'माइक्रोफ़ोन व्यस्त है। उपलब्ध होने पर फिर कोशिश करें।';

  @override
  String get savedSearchesTitle => 'सहेजी गई खोजें';

  @override
  String get savedSearchesEmpty => 'अभी कोई सहेजी गई खोज नहीं है';

  @override
  String get savedSearchesEmptyHint =>
      'कुछ खोजें, फिर \"खोज सहेजें\" दबाएँ ताकि नई वस्तुओं की रोज़ाना सूचना मिले।';

  @override
  String get savedSearchesLoadFailed => 'आपकी सहेजी गई खोजें लोड नहीं हो सकीं। फिर कोशिश करें';

  @override
  String get savedSearchAlerts => 'सूचनाएँ';

  @override
  String savedSearchAlertsFor(String name) {
    return '$name के लिए सूचनाएँ';
  }

  @override
  String get savedSearchAlertsFailed => 'सूचनाएँ बदली नहीं जा सकीं। फिर कोशिश करें';

  @override
  String savedSearchDeleteLabel(String name) {
    return 'सहेजी गई खोज $name हटाएँ';
  }

  @override
  String get savedSearchDeleted => 'सहेजी गई खोज हटा दी गई';

  @override
  String get savedSearchUndo => 'पूर्ववत करें';

  @override
  String get savedSearchDeleteFailed => 'सहेजी गई खोज हटाई नहीं जा सकी। उसे वापस रख दिया गया';

  @override
  String get savedSearchInvalid => 'खोज की शर्तें अब मान्य नहीं हैं';

  @override
  String savedSearchOpenLabel(String name) {
    return 'सहेजी गई खोज $name खोलें';
  }

  @override
  String get savedSearchSave => 'खोज सहेजें';

  @override
  String get savedSearchSaved => 'खोज सहेज ली गई। नई वस्तुओं की रोज़ाना सूचना मिलेगी';

  @override
  String get savedSearchAlreadySaved => 'पहले से सहेजी हुई है';

  @override
  String savedSearchLimit(int count) {
    return 'अधिकतम $count सहेजी गई खोजें ही रखी जा सकती हैं';
  }

  @override
  String get savedSearchLimitUnknown => 'आप सहेजी गई खोजों की अधिकतम संख्या तक पहुँच चुके हैं';

  @override
  String get savedSearchSaveFailed => 'यह खोज सहेजी नहीं जा सकी। फिर कोशिश करें';

  @override
  String get savedSearchNotFound => 'यह सहेजी गई खोज अब मौजूद नहीं है';

  @override
  String get savedSearchViewAll => 'सहेजी गई खोजें देखें';

  @override
  String savedSearchSummaryPrice(String min, String max) {
    return '₹$min – ₹$max';
  }

  @override
  String savedSearchSummaryPriceFrom(String min) {
    return '₹$min से';
  }

  @override
  String savedSearchSummaryPriceUpTo(String max) {
    return '₹$max तक';
  }

  @override
  String savedSearchSummaryFilters(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count फ़िल्टर',
      one: '1 फ़िल्टर',
    );
    return '$_temp0';
  }

  @override
  String get notifSavedSearchTitle => 'आपकी सहेजी गई खोज के नए नतीजे';

  @override
  String notifSavedSearchBody(int count, String name) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '\"$name\" से मेल खाती $count नई वस्तुएँ',
      one: '\"$name\" से मेल खाती 1 नई वस्तु',
    );
    return '$_temp0';
  }

  @override
  String get notifSavedSearchAndMore => 'और भी';

  @override
  String get notifSavedListingTitle => 'आपका सहेजा हुआ आइटम अब उपलब्ध नहीं है';

  @override
  String notifSavedListingSold(String title) {
    return '\"$title\" बिक गया है।';
  }

  @override
  String notifSavedListingExpired(String title) {
    return '\"$title\" की अवधि समाप्त हो गई है।';
  }

  @override
  String notifSavedListingRemoved(String title) {
    return '\"$title\" हटा दिया गया है।';
  }

  @override
  String notifSavedListingUnavailable(String title) {
    return '\"$title\" अब उपलब्ध नहीं है।';
  }

  @override
  String get savedItemsTitle => 'सहेजे हुए आइटम';

  @override
  String get savedItemsEmpty => 'अभी कोई आइटम सहेजा नहीं गया है';

  @override
  String get savedItemsEmptyHint =>
      'किसी लिस्टिंग को यहाँ रखने के लिए उसके दिल के निशान पर टैप करें।';

  @override
  String get savedItemsLoadFailed => 'आपके सहेजे हुए आइटम लोड नहीं हो सके। फिर कोशिश करें';

  @override
  String get savedItemsLoadMoreFailed => 'और आइटम लोड नहीं हो सके। फिर कोशिश करें';

  @override
  String get savedItemNoLongerAvailable => 'अब उपलब्ध नहीं है';

  @override
  String get savedItemUnderReview => 'समीक्षा में है';

  @override
  String get savedItemRemove => 'सहेजे हुए से हटाएँ';

  @override
  String get savedItemRemoveFailed => 'यह आइटम हटाया नहीं जा सका। फिर कोशिश करें';

  @override
  String get savedItemSave => 'लिस्टिंग सहेजें';

  @override
  String get savedItemSaveFailed => 'आपके सहेजे हुए आइटम अपडेट नहीं हो सके। फिर कोशिश करें';

  @override
  String savedItemLimit(int count) {
    return 'अधिकतम $count आइटम सहेजे जा सकते हैं। और जोड़ने के लिए कुछ हटाएँ';
  }

  @override
  String get savedItemLimitUnknown =>
      'आप सहेजे जा सकने वाले आइटम की अधिकतम सीमा तक पहुँच गए हैं। और जोड़ने के लिए कुछ हटाएँ';

  @override
  String get savedItemUnavailableNow => 'यह लिस्टिंग अब उपलब्ध नहीं है';

  @override
  String get profileBlockedUsers => 'ब्लॉक किए गए उपयोगकर्ता';

  @override
  String get blockedUsersTitle => 'ब्लॉक किए गए उपयोगकर्ता';

  @override
  String get blockedUsersEmpty => 'आपने किसी को ब्लॉक नहीं किया है';

  @override
  String get blockedUsersEmptyHint =>
      'जिन्हें आप ब्लॉक करते हैं वे आपसे संपर्क नहीं कर सकते, और आप भी उनसे संपर्क नहीं कर सकते।';

  @override
  String get blockedUsersLoadFailed => 'ब्लॉक किए गए उपयोगकर्ता लोड नहीं हो सके। दोबारा कोशिश करें';

  @override
  String get blockedUsersLoadMoreFailed => 'और उपयोगकर्ता लोड नहीं हो सके। दोबारा कोशिश करें';

  @override
  String get blockedUserUnblock => 'अनब्लॉक करें';

  @override
  String blockedUserUnblockLabel(String name) {
    return '$name को अनब्लॉक करें';
  }

  @override
  String get blockedUserUnblocked => 'उपयोगकर्ता अनब्लॉक हो गया';

  @override
  String get blockedUserUnblockFailed =>
      'उपयोगकर्ता को अनब्लॉक नहीं किया जा सका। दोबारा कोशिश करें';

  @override
  String get userSafetyMenu => 'और विकल्प';

  @override
  String get blockUserAction => 'उपयोगकर्ता को ब्लॉक करें';

  @override
  String get reportUserAction => 'उपयोगकर्ता की रिपोर्ट करें';

  @override
  String get blockUserTitle => 'इस उपयोगकर्ता को ब्लॉक करें?';

  @override
  String get blockUserMessage =>
      'वे आपको मैसेज, कॉल या ऑफ़र नहीं भेज पाएँगे, और आप भी उनसे संपर्क नहीं कर पाएँगे। मौजूदा ऑर्डर और स्वीकार की गई कीमतें जैसी हैं वैसी ही रहेंगी। आप कभी भी प्रोफ़ाइल > ब्लॉक किए गए उपयोगकर्ता से अनब्लॉक कर सकते हैं।';

  @override
  String get blockUserConfirm => 'ब्लॉक करें';

  @override
  String get blockUserDone => 'उपयोगकर्ता ब्लॉक हो गया';

  @override
  String get blockUserFailed => 'उपयोगकर्ता को ब्लॉक नहीं किया जा सका। दोबारा कोशिश करें';

  @override
  String get reportSheetTitle => 'इस उपयोगकर्ता की रिपोर्ट करें';

  @override
  String get reportSheetSubtitle =>
      'हमें बताएँ क्या हुआ। आपकी रिपोर्ट निजी रहती है और उपयोगकर्ता को इसकी जानकारी नहीं दी जाती।';

  @override
  String get reportReasonSpam => 'स्पैम';

  @override
  String get reportReasonHarassment => 'उत्पीड़न';

  @override
  String get reportReasonScamOrFraud => 'धोखाधड़ी या स्कैम';

  @override
  String get reportReasonInappropriateContent => 'अनुचित सामग्री';

  @override
  String get reportReasonOffensiveBehaviour => 'आपत्तिजनक व्यवहार';

  @override
  String get reportReasonSharingContactDetails => 'संपर्क जानकारी साझा करना';

  @override
  String get reportReasonOther => 'अन्य';

  @override
  String get reportDetailsLabel => 'विवरण जोड़ें (वैकल्पिक)';

  @override
  String get reportDetailsHint => 'उन्होंने क्या किया?';

  @override
  String get reportSubmit => 'रिपोर्ट भेजें';

  @override
  String get reportDone => 'धन्यवाद। हमें आपकी रिपोर्ट मिल गई है';

  @override
  String get reportFailed => 'आपकी रिपोर्ट नहीं भेजी जा सकी। दोबारा कोशिश करें';

  @override
  String get reportRateLimited => 'आज की रिपोर्ट सीमा पूरी हो गई है। कल दोबारा कोशिश करें';

  @override
  String get reportTargetMissing => 'हम वह नहीं ढूँढ पाए जिसकी आप रिपोर्ट करना चाहते थे';

  @override
  String get chatsTitle => 'संदेश';

  @override
  String get chatsSearchHint => 'बातचीत खोजें...';

  @override
  String get chatsSearchLabel => 'बातचीत खोजें';

  @override
  String get chatsFilterAll => 'सभी';

  @override
  String get chatsFilterBuying => 'खरीद';

  @override
  String get chatsFilterSelling => 'बिक्री';

  @override
  String get chatsEmpty => 'अभी कोई बातचीत नहीं';

  @override
  String get chatsEmptyHint => 'किसी लिस्टिंग से शुरू करें।';

  @override
  String get chatsNoResults => 'आपकी खोज से कोई बातचीत मेल नहीं खाती';

  @override
  String get chatsLoadFailed => 'आपकी बातचीत लोड नहीं हो सकी। दोबारा कोशिश करें';

  @override
  String get chatsLoadMoreFailed => 'और बातचीत लोड नहीं हो सकी। दोबारा कोशिश करें';

  @override
  String get chatTagBuying => 'खरीद';

  @override
  String get chatTagSelling => 'बिक्री';

  @override
  String get chatAgoNow => 'अभी';

  @override
  String chatAgoMinutes(int count) {
    return '$count मिनट पहले';
  }

  @override
  String chatAgoHours(int count) {
    return '$count घंटे पहले';
  }

  @override
  String chatAgoDays(int count) {
    return '$count दिन पहले';
  }

  @override
  String chatRowLabel(String name, String listing, String preview, String time) {
    return '$name, $listing के बारे में। $preview। $time';
  }

  @override
  String chatUnreadLabel(int count) {
    return '$count अपठित';
  }

  @override
  String get chatPreviewPhoto => 'फ़ोटो';

  @override
  String chatPreviewYou(String text) {
    return 'आप: $text';
  }

  @override
  String get chatPreviewNone => 'अभी कोई संदेश नहीं';

  @override
  String get chatThreadLoadFailed => 'यह बातचीत लोड नहीं हो सकी। दोबारा कोशिश करें';

  @override
  String get chatThreadEmpty => 'बातचीत शुरू करने के लिए नमस्ते कहें';

  @override
  String get callTitleVoice => 'वॉइस कॉल';

  @override
  String get callTitleVideo => 'वीडियो कॉल';

  @override
  String get callKindVoice => 'वॉइस कॉल';

  @override
  String get callKindVideo => 'वीडियो कॉल';

  @override
  String get callCalling => 'कॉल हो रही है…';

  @override
  String get callIncomingVoice => 'आने वाली वॉइस कॉल';

  @override
  String get callIncomingVideo => 'आने वाली वीडियो कॉल';

  @override
  String callAboutListing(String title) {
    return '$title के बारे में';
  }

  @override
  String get callNotRecorded => 'यह कॉल रिकॉर्ड नहीं की जाती';

  @override
  String get callAccept => 'स्वीकार करें';

  @override
  String get callDecline => 'अस्वीकार करें';

  @override
  String get callCancel => 'रद्द करें';

  @override
  String get callEnd => 'कॉल समाप्त करें';

  @override
  String get callMute => 'म्यूट करें';

  @override
  String get callUnmute => 'अनम्यूट करें';

  @override
  String get callSpeaker => 'स्पीकर';

  @override
  String get callEarpiece => 'ईयरपीस';

  @override
  String get callCameraOn => 'कैमरा चालू करें';

  @override
  String get callCameraOff => 'कैमरा बंद करें';

  @override
  String get callFlipCamera => 'कैमरा बदलें';

  @override
  String get callReport => 'रिपोर्ट करें';

  @override
  String get callConnecting => 'जुड़ रहे हैं…';

  @override
  String get callReconnecting => 'फिर से जुड़ रहे हैं…';

  @override
  String callWaitingFor(String name) {
    return '$name के जुड़ने की प्रतीक्षा…';
  }

  @override
  String get callConnectionLost => 'कनेक्शन टूट गया। कॉल समाप्त करें और फिर कोशिश करें।';

  @override
  String get callQualityExcellent => 'बहुत अच्छा कनेक्शन';

  @override
  String get callQualityGood => 'अच्छा कनेक्शन';

  @override
  String get callQualityPoor => 'कमज़ोर कनेक्शन';

  @override
  String get callQualityLost => 'कनेक्शन नहीं है';

  @override
  String get callLowBandwidth => 'आपका कनेक्शन कमज़ोर है।';

  @override
  String get callTurnOffVideo => 'वीडियो बंद करें';

  @override
  String callTimeLeft(String time) {
    return 'यह कॉल $time में समाप्त होगी';
  }

  @override
  String callDuration(String time) {
    return 'अवधि $time';
  }

  @override
  String get callYourCamera => 'आपका कैमरा';

  @override
  String get callEndedCompleted => 'कॉल समाप्त हुई';

  @override
  String callEndedNoAnswerOut(String name) {
    return '$name ने जवाब नहीं दिया';
  }

  @override
  String callEndedMissed(String name) {
    return '$name की मिस्ड कॉल';
  }

  @override
  String callEndedDeclined(String name) {
    return '$name ने कॉल अस्वीकार की';
  }

  @override
  String get callEndedCancelled => 'कॉल रद्द की गई';

  @override
  String get callEndedDropped => 'कनेक्शन टूटने से कॉल समाप्त हो गई';

  @override
  String get callEndedMaxDuration => 'कॉल की समय सीमा पूरी हो गई';

  @override
  String get callEndedBlocked => 'यह कॉल जारी नहीं रह सकी';

  @override
  String get callEndedFailed => 'कॉल जुड़ नहीं सकी';

  @override
  String get callClose => 'बंद करें';

  @override
  String get callErrorMicrophone => 'कॉल के लिए माइक्रोफ़ोन की अनुमति ज़रूरी है';

  @override
  String get callErrorCamera => 'वीडियो कॉल के लिए कैमरा और माइक्रोफ़ोन की अनुमति ज़रूरी है';

  @override
  String get callOpenSettings => 'सेटिंग्स खोलें';

  @override
  String get callErrorLoad => 'हम यह कॉल नहीं खोल सके। कृपया फिर कोशिश करें।';

  @override
  String get callErrorJoin => 'हम कॉल नहीं जोड़ सके। कृपया फिर कोशिश करें।';

  @override
  String get callErrorUnavailable => 'कॉल अभी उपलब्ध नहीं हैं। कृपया बाद में कोशिश करें।';

  @override
  String get callErrorInProgress => 'आप पहले से एक कॉल पर हैं';

  @override
  String get callErrorBusy => 'विक्रेता दूसरी कॉल पर हैं। कृपया थोड़ी देर में कोशिश करें।';

  @override
  String callSummaryCompleted(String kind, String time) {
    return '$kind · $time';
  }

  @override
  String callSummaryMissed(String kind) {
    return 'मिस्ड $kind';
  }

  @override
  String callSummaryNoAnswer(String kind) {
    return '$kind · जवाब नहीं मिला';
  }

  @override
  String callSummaryDeclined(String kind) {
    return '$kind · अस्वीकार की गई';
  }

  @override
  String callSummaryFailed(String kind) {
    return '$kind · जुड़ नहीं सकी';
  }

  @override
  String callSummaryInProgress(String kind) {
    return '$kind · जारी है';
  }

  @override
  String get chatCallAction => 'कॉल, जल्द आ रहा है';

  @override
  String get chatVideoAction => 'वीडियो कॉल, जल्द आ रहा है';

  @override
  String get chatBackLabel => 'संदेशों पर वापस जाएँ';

  @override
  String chatListingOpen(String title) {
    return 'लिस्टिंग $title खोलें';
  }

  @override
  String get chatListingUnavailable => 'अब उपलब्ध नहीं';

  @override
  String get chatSafetyBanner =>
      'बातचीत और भुगतान JustQlic पर ही रखें। OTP या बैंक विवरण कभी साझा न करें।';

  @override
  String get chatSafetyBannerDismiss => 'सुरक्षा सुझाव हटाएँ';

  @override
  String get chatSafetyTip => 'आपकी सुरक्षा के लिए बातचीत और भुगतान JustQlic पर ही रखें।';

  @override
  String get chatMenuReportConversation => 'बातचीत की रिपोर्ट करें';

  @override
  String get chatComposerHint => 'संदेश लिखें...';

  @override
  String get chatComposerLabel => 'संदेश';

  @override
  String get chatSend => 'संदेश भेजें';

  @override
  String get chatAttach => 'फ़ोटो जोड़ें';

  @override
  String get chatAttachCamera => 'फ़ोटो खींचें';

  @override
  String get chatAttachGallery => 'गैलरी से चुनें';

  @override
  String chatCounter(int count, int max) {
    return '$count/$max';
  }

  @override
  String get chatStatusSending => 'भेजा जा रहा है';

  @override
  String get chatStatusSent => 'भेजा गया';

  @override
  String get chatStatusDelivered => 'पहुँच गया';

  @override
  String get chatStatusRead => 'पढ़ लिया';

  @override
  String get chatStatusFailed => 'भेजा नहीं गया। दोबारा कोशिश के लिए टैप करें';

  @override
  String get chatRetry => 'दोबारा कोशिश करें';

  @override
  String get chatDiscard => 'हटाएँ';

  @override
  String chatBubbleMine(String text, String time, String status) {
    return 'आप: $text। $time। $status';
  }

  @override
  String chatBubbleTheirs(String name, String text, String time) {
    return '$name: $text। $time';
  }

  @override
  String chatPhotoMine(String time, String status) {
    return 'आपकी ओर से फ़ोटो। $time। $status';
  }

  @override
  String chatPhotoTheirs(String name, String time) {
    return '$name की ओर से फ़ोटो। $time';
  }

  @override
  String get chatPhotoUnavailable => 'फ़ोटो उपलब्ध नहीं';

  @override
  String get chatNewMessages => 'नए संदेश';

  @override
  String get chatLoadOlder => 'पहले के संदेश लोड करें';

  @override
  String get chatLoadOlderFailed => 'पहले के संदेश लोड नहीं हो सके। दोबारा कोशिश करें';

  @override
  String get chatReadOnlyBlocked => 'आप इस बातचीत में संदेश नहीं भेज सकते।';

  @override
  String get chatReadOnlyUnavailable =>
      'यह व्यक्ति अभी उपलब्ध नहीं है, इसलिए आप संदेश नहीं भेज सकते।';

  @override
  String get chatReadOnlyListingRemoved => 'यह लिस्टिंग हटा दी गई है, इसलिए बातचीत बंद है।';

  @override
  String get chatPhotoDenied => 'फ़ोटो साझा करने के लिए सेटिंग्स में कैमरा या फ़ोटो की अनुमति दें';

  @override
  String chatErrorTooLong(int max) {
    return 'संदेश $max अक्षरों से अधिक है';
  }

  @override
  String get chatErrorEmpty => 'भेजने से पहले संदेश लिखें';

  @override
  String get chatErrorRateLimited => 'आप बहुत तेज़ी से संदेश भेज रहे हैं। थोड़ा रुकें';

  @override
  String get chatErrorBlocked => 'आप इस विक्रेता से संपर्क नहीं कर सकते';

  @override
  String get chatErrorSellerUnavailable => 'विक्रेता अभी उपलब्ध नहीं है';

  @override
  String chatErrorImageTooLarge(int max) {
    return 'चित्र $max MB से बड़ा है';
  }

  @override
  String get chatErrorImageInvalid => 'यह चित्र भेजा नहीं जा सकता';

  @override
  String get chatErrorOverrideLimit => 'आज के लिए आपकी सभी अनुमतियाँ खत्म हो गई हैं';

  @override
  String get chatErrorAgreementOutdated =>
      'सहमति का पाठ बदल गया है। ऐप अपडेट करके दोबारा कोशिश करें';

  @override
  String get chatErrorThreadClosed => 'यह बातचीत बंद है';

  @override
  String get chatErrorGeneric => 'भेजा नहीं जा सका। दोबारा कोशिश करें';

  @override
  String get chatFlaggedTitle => 'संदेश रोका गया';

  @override
  String get chatFlaggedAlert =>
      'हमें आपके संदेश में प्रतिबंधित शब्द मिले और हमने उसे रोक दिया। यदि आपको लगता है कि हमसे गलती हुई है, तो कृपया \'संदेश भेजें\' दबाएँ, अन्यथा प्रतिबंधित शब्द हटाकर दोबारा भेजें।';

  @override
  String get chatFlaggedEdit => 'संदेश बदलें';

  @override
  String get chatFlaggedDeliver => 'संदेश भेजें';

  @override
  String get chatFlaggedTerm => 'प्रतिबंधित शब्द';

  @override
  String get chatAgreementTitle => 'भेजने से पहले';

  @override
  String get chatAgreementBody =>
      'मुझे विश्वास है कि मैं JustQlic की नीतियों का उल्लंघन नहीं कर रहा/रही हूँ। यदि कोई उल्लंघन पाया गया, तो मैं समझता/समझती हूँ कि मेरा खाता हमेशा के लिए बंद किया जा सकता है।';

  @override
  String get chatAgreementAgree => 'मैं सहमत हूँ, भेजें';

  @override
  String get contactLoginRequired => 'विक्रेता से संपर्क करने के लिए कृपया लॉगिन करें';

  @override
  String get contactRateLimited => 'संपर्क के बहुत अधिक प्रयास। बाद में दोबारा कोशिश करें';

  @override
  String get contactSellerUnavailable => 'विक्रेता अभी उपलब्ध नहीं है';

  @override
  String get contactBlocked => 'आप इस विक्रेता से संपर्क नहीं कर सकते';

  @override
  String get contactOwnListing => 'यह आपकी अपनी लिस्टिंग है';

  @override
  String get contactAccountNotActive => 'विक्रेताओं से संपर्क करने के लिए अपना पंजीकरण पूरा करें';

  @override
  String get contactOpenChat => 'चैट';

  @override
  String get chatCardUpdate => 'बातचीत अपडेट';

  @override
  String chatListingCardLabel(String title) {
    return 'लिस्टिंग: $title';
  }

  @override
  String get contactOpening => 'चैट खुल रही है';

  @override
  String get listingViewUnavailable => 'उपलब्ध नहीं';

  @override
  String get listingViewNotNegotiable => 'मोलभाव संभव नहीं';

  @override
  String get listingViewIdentityRequired => 'पहचान सत्यापन आवश्यक';

  @override
  String get realtimeReconnecting => 'फिर से कनेक्ट हो रहा है…';

  @override
  String chatTyping(String name) {
    return '$name टाइप कर रहे हैं…';
  }

  @override
  String get negotiationTitle => 'ऑफ़र';

  @override
  String get offerSheetTitle => 'ऑफ़र दें';

  @override
  String offerAskingPrice(String price) {
    return 'मांगी गई कीमत: $price';
  }

  @override
  String get offerAmountLabel => 'आपका ऑफ़र';

  @override
  String offerRangeHint(String max) {
    return 'आप अधिकतम $max तक ऑफ़र दे सकते हैं';
  }

  @override
  String get offerAmountRequired => 'अपना ऑफ़र दर्ज करें';

  @override
  String get offerAmountInvalid => 'सही राशि दर्ज करें, जैसे 850 या 850.50';

  @override
  String offerAmountOutOfRange(String max) {
    return 'ऑफ़र ₹1 से $max के बीच होना चाहिए';
  }

  @override
  String get offerSubmit => 'ऑफ़र भेजें';

  @override
  String get offerChatWithSeller => 'विक्रेता से चैट करें';

  @override
  String get offerLowTitle => 'मांगी गई कीमत से बहुत कम';

  @override
  String get offerLowBody => 'आपका ऑफ़र मांगी गई कीमत से काफ़ी कम है। फिर भी भेजें?';

  @override
  String get offerLowConfirm => 'फिर भी भेजें';

  @override
  String get offerKeepEditing => 'ऑफ़र बदलें';

  @override
  String get counterSheetTitle => 'काउंटर ऑफ़र';

  @override
  String counterRangeHint(String min, String max) {
    return '$min से $max के बीच दर्ज करें';
  }

  @override
  String counterAmountOutOfRange(String min, String max) {
    return 'काउंटर ऑफ़र $min से $max के बीच होना चाहिए';
  }

  @override
  String get counterSubmit => 'काउंटर ऑफ़र भेजें';

  @override
  String get negotiationAccept => 'स्वीकार करें';

  @override
  String negotiationAcceptAmount(String amount) {
    return '$amount स्वीकार करें';
  }

  @override
  String get negotiationDecline => 'अस्वीकार करें';

  @override
  String get negotiationCounter => 'काउंटर';

  @override
  String get negotiationCancelOffer => 'ऑफ़र रद्द करें';

  @override
  String get negotiationDeclineTitle => 'यह ऑफ़र अस्वीकार करें?';

  @override
  String get negotiationDeclineBody => 'बातचीत समाप्त हो जाएगी।';

  @override
  String get negotiationCancelTitle => 'अपना ऑफ़र रद्द करें?';

  @override
  String get negotiationCancelBody => 'आप बाद में नया ऑफ़र दे सकते हैं। तय कीमत मुक्त हो जाएगी।';

  @override
  String get negotiationKeep => 'रखें';

  @override
  String negotiationAsking(String price) {
    return 'मांगी गई कीमत: $price';
  }

  @override
  String negotiationRound(int round, int max) {
    return 'राउंड $round / $max';
  }

  @override
  String get negotiationStatusWaitingSeller => 'विक्रेता के जवाब की प्रतीक्षा';

  @override
  String get negotiationStatusWaitingBuyer => 'खरीदार के जवाब की प्रतीक्षा';

  @override
  String negotiationStatusSellerCountered(String amount) {
    return 'विक्रेता ने $amount का काउंटर दिया';
  }

  @override
  String negotiationStatusBuyerOffered(String amount) {
    return 'खरीदार ने $amount का ऑफ़र दिया';
  }

  @override
  String negotiationStatusAccepted(String amount) {
    return '$amount पर स्वीकार';
  }

  @override
  String get negotiationStatusDeclined => 'अस्वीकृत';

  @override
  String get negotiationStatusExpired => 'समाप्त';

  @override
  String get negotiationStatusCancelled => 'रद्द';

  @override
  String get negotiationStatusConverted => 'ऑर्डर दिया गया';

  @override
  String get negotiationStatusUnavailable => 'यह वस्तु अब उपलब्ध नहीं है';

  @override
  String negotiationExpiresIn(String duration) {
    return '$duration में समाप्त';
  }

  @override
  String get negotiationExpiredChip => 'समाप्त';

  @override
  String negotiationLockBanner(String amount, String duration) {
    return 'कीमत $amount पर तय है। $duration में समाप्त';
  }

  @override
  String negotiationPropertyAgreed(String amount) {
    return 'कीमत तय हुई: $amount। मालिक सौदा पूरा करेंगे।';
  }

  @override
  String negotiationDurationHoursMinutes(int hours, int minutes) {
    return '$hours घं $minutes मि';
  }

  @override
  String negotiationDurationMinutes(int minutes) {
    return '$minutes मि';
  }

  @override
  String get negotiationDurationLessThanMinute => 'एक मिनट से कम';

  @override
  String get negotiationOffersHeading => 'ऑफ़र';

  @override
  String negotiationOfferBy(String party, int round) {
    return '$party · राउंड $round';
  }

  @override
  String get negotiationPartyYou => 'आप';

  @override
  String get negotiationPartyBuyer => 'खरीदार';

  @override
  String get negotiationPartySeller => 'विक्रेता';

  @override
  String negotiationErrorInvalidOffer(String min, String max) {
    return 'ऑफ़र ₹$min से ₹$max के बीच होना चाहिए';
  }

  @override
  String negotiationErrorInvalidCounter(String min, String max) {
    return 'काउंटर ऑफ़र ₹$min से ₹$max के बीच होना चाहिए';
  }

  @override
  String get negotiationErrorMax => 'बातचीत के प्रयासों की अधिकतम सीमा पूरी हो गई';

  @override
  String get negotiationErrorMaxSeller => 'बातचीत के राउंड की अधिकतम सीमा पूरी हो गई';

  @override
  String get negotiationErrorExpired => 'यह बातचीत समाप्त हो चुकी है';

  @override
  String get negotiationErrorNotNegotiable => 'इस लिस्टिंग पर ऑफ़र स्वीकार नहीं किए जाते';

  @override
  String get negotiationErrorExists => 'इस लिस्टिंग पर आपकी बातचीत पहले से खुली है';

  @override
  String get negotiationErrorCooldown => 'आप इस वस्तु पर कुछ समय बाद नया ऑफ़र दे सकते हैं';

  @override
  String get negotiationErrorTooMany => 'आपकी बहुत सी बातचीत खुली हैं। पहले कोई पूरी या रद्द करें';

  @override
  String get negotiationErrorNotCurrent => 'यह ऑफ़र बदल गया है। नवीनतम दिखाया गया है';

  @override
  String get negotiationErrorReserved => 'यह वस्तु अभी किसी अन्य खरीदार के लिए आरक्षित है';

  @override
  String get negotiationErrorUnavailable => 'यह वस्तु अब उपलब्ध नहीं है';

  @override
  String get negotiationErrorAlreadyAccepted =>
      'इस वस्तु के लिए एक कीमत पहले ही स्वीकार हो चुकी है';

  @override
  String get negotiationErrorAadhaar => 'ऑफ़र देने के लिए आधार सत्यापन पूरा करें';

  @override
  String get negotiationErrorRateLimited => 'बहुत ज़्यादा ऑफ़र। एक मिनट बाद कोशिश करें';

  @override
  String get listingViewReserved => 'अभी आरक्षित';

  @override
  String get listingViewViewOffer => 'ऑफ़र देखें';

  @override
  String offerCardOffered(String who, String amount) {
    return '$who $amount का ऑफ़र दिया';
  }

  @override
  String offerCardCountered(String who, String amount) {
    return '$who $amount का काउंटर दिया';
  }

  @override
  String offerCardAccepted(String who, String amount) {
    return '$who $amount स्वीकार किया';
  }

  @override
  String offerCardDeclined(String who, String amount) {
    return '$who $amount अस्वीकार किया';
  }

  @override
  String get offerCardWithdrawn => 'खरीदार ने ऑफ़र वापस ले लिया';

  @override
  String get offerCardEnded => 'बातचीत समाप्त: वस्तु अब उपलब्ध नहीं है';

  @override
  String get offerCardView => 'ऑफ़र देखें';

  @override
  String offerCardAddedToCart(String who, String amount) {
    return '$who इसे $amount पर कार्ट में जोड़ा';
  }

  @override
  String offerCardHeldUntil(String time) {
    return 'कीमत $time तक सुरक्षित है';
  }

  @override
  String get offerCardAddToCart => 'कार्ट में जोड़ें';

  @override
  String get savedItemViewDetails => 'विवरण देखें';

  @override
  String get offerCardWhoYou => 'आपने';

  @override
  String get offerCardWhoBuyer => 'खरीदार ने';

  @override
  String get offerCardWhoSeller => 'विक्रेता ने';

  @override
  String notifOfferReceivedTitle(String title) {
    return '$title पर नया ऑफ़र';
  }

  @override
  String notifOfferReceivedBody(String amount) {
    return 'एक खरीदार ने $amount का ऑफ़र दिया';
  }

  @override
  String notifOfferCounteredTitle(String title) {
    return '$title पर काउंटर ऑफ़र';
  }

  @override
  String notifOfferCounteredBody(String amount) {
    return 'दूसरे पक्ष ने $amount का काउंटर दिया';
  }

  @override
  String notifOfferAcceptedTitle(String title) {
    return '$title के लिए ऑफ़र स्वीकार';
  }

  @override
  String notifOfferAcceptedBody(String amount) {
    return 'कीमत $amount तय हुई';
  }

  @override
  String notifOfferRejectedTitle(String title) {
    return '$title के लिए ऑफ़र अस्वीकार';
  }

  @override
  String notifOfferRejectedBody(String amount) {
    return '$amount का ऑफ़र अस्वीकार किया गया';
  }

  @override
  String notifOfferWithdrawnTitle(String title) {
    return '$title के लिए ऑफ़र वापस लिया गया';
  }

  @override
  String get notifOfferWithdrawnBody => 'खरीदार ने ऑफ़र वापस ले लिया';

  @override
  String notifNegotiationCancelledTitle(String title) {
    return '$title की बातचीत समाप्त';
  }

  @override
  String get notifNegotiationCancelledBody => 'यह वस्तु अब उपलब्ध नहीं है';

  @override
  String notifOfferSupersededTitle(String title) {
    return '$title के लिए ऑफ़र बंद';
  }

  @override
  String get notifOfferSupersededBody =>
      'विक्रेता ने इस वस्तु के लिए दूसरा ऑफ़र स्वीकार कर लिया। दोबारा उपलब्ध होने पर आप नया ऑफ़र दे सकते हैं';

  @override
  String get offerCardSuperseded =>
      'विक्रेता ने दूसरा ऑफ़र स्वीकार कर लिया। दोबारा उपलब्ध होने पर आप नया ऑफ़र दे सकते हैं';

  @override
  String get profileOffers => 'ऑफ़र';

  @override
  String get offersTitle => 'ऑफ़र';

  @override
  String get offersTabReceived => 'प्राप्त';

  @override
  String get offersTabSent => 'भेजे गए';

  @override
  String get offersFilterPending => 'लंबित';

  @override
  String get offersFilterAccepted => 'स्वीकृत';

  @override
  String get offersFilterClosed => 'बंद';

  @override
  String get offersEmptyTitle => 'यहाँ कोई ऑफ़र नहीं है';

  @override
  String get offersEmptyReceivedHint => 'जब खरीदार आपकी वस्तुओं पर ऑफ़र देंगे, वे यहाँ दिखेंगे।';

  @override
  String get offersEmptySentHint => 'आपके द्वारा दिए गए ऑफ़र यहाँ दिखेंगे।';

  @override
  String get offersLoadFailed => 'ऑफ़र लोड नहीं हो सके। दोबारा कोशिश के लिए नीचे खींचें।';

  @override
  String get offersLoadMore => 'और लोड करें';

  @override
  String get offersLoadMoreFailed => 'और ऑफ़र लोड नहीं हो सके';

  @override
  String offersExpiringSoon(int count) {
    return '$count जल्द समाप्त होंगे';
  }

  @override
  String offersOfferedOf(String offered, String asking) {
    return '$asking में से $offered का ऑफ़र';
  }

  @override
  String get offersNoRatings => 'अभी कोई रेटिंग नहीं';

  @override
  String offersRating(String rating, int count) {
    return '$rating ★ ($count)';
  }

  @override
  String get offersNeedsYourAnswer => 'आपके जवाब का इंतज़ार';

  @override
  String get offersWaitingBuyer => 'खरीदार के जवाब का इंतज़ार';

  @override
  String get offersWaitingSeller => 'विक्रेता के जवाब का इंतज़ार';

  @override
  String offersLockEndsIn(String duration) {
    return 'कीमत सुरक्षित, $duration बाकी';
  }

  @override
  String offersCardLabel(String name, String item, String offered, String asking, String ago) {
    return '$name, $item। $asking में से $offered का ऑफ़र। $ago';
  }

  @override
  String get negotiationAcceptTitle => 'यह ऑफ़र स्वीकार करें?';

  @override
  String get negotiationAcceptConfirm => 'स्वीकार करें';

  @override
  String get negotiationAcceptBodyGoods =>
      'कीमत खरीदार के लिए सुरक्षित हो जाएगी और इस वस्तु के बाकी ऑफ़र अस्वीकार कर दिए जाएँगे।';

  @override
  String get negotiationAcceptBodyProperty =>
      'आप खरीदार के साथ इस कीमत पर सहमत होते हैं। इस संपत्ति के बाकी ऑफ़र खुले रहेंगे।';

  @override
  String get negotiationSellerAcceptedNote =>
      'खरीदार को बता दिया गया है और वह अब चेकआउट कर सकता है।';

  @override
  String get negotiationRoundCap => 'यह आख़िरी दौर है। आप सिर्फ़ स्वीकार या अस्वीकार कर सकते हैं।';

  @override
  String get negotiationErrorOfferExpired => 'यह ऑफ़र समाप्त हो चुका है';

  @override
  String get counterSliderLabel => 'जवाबी राशि';

  @override
  String get itemBuyNowLabel => 'अभी खरीदें की अनुमति दें';

  @override
  String get itemBuyNowHelp =>
      'खरीदार ऑफ़र किए बिना आपकी माँगी गई कीमत पर यह वस्तु आरक्षित कर सकते हैं।';

  @override
  String get itemPayAtPickupLabel => 'पिकअप पर भुगतान की अनुमति दें';

  @override
  String get itemPayAtPickupHelp =>
      'आपसे यह वस्तु लेने वाले खरीदार पिकअप पर आपको सीधे भुगतान कर सकते हैं। यह एस्क्रो से सुरक्षित नहीं है।';

  @override
  String get itemPurchaseOptionRequired =>
      'खरीदार खरीद सकें, इसके लिए अभी खरीदें चालू करें या ऑफ़र की अनुमति दें';

  @override
  String get listingViewBuyNowOff => 'विक्रेता इस वस्तु के लिए मोलभाव चाहता है';

  @override
  String get buyNowErrorSold => 'यह वस्तु अब उपलब्ध नहीं है';

  @override
  String get buyNowErrorPriceChanged => 'कीमत बदल गई है। कृपया देखें';

  @override
  String get buyNowErrorDisabled => 'विक्रेता इस वस्तु के लिए मोलभाव चाहता है';

  @override
  String get buyNowErrorNotApplicable => 'संपत्ति के लिए अभी खरीदें उपलब्ध नहीं है';

  @override
  String get buyNowErrorCheckoutUnavailable =>
      'अभी खरीदें अभी उपलब्ध नहीं है। कृपया बाद में कोशिश करें';

  @override
  String get buyNowErrorRateLimited =>
      'अभी खरीदें के बहुत ज़्यादा प्रयास हुए। कुछ देर बाद कोशिश करें';

  @override
  String reservationTimeLeft(String time) {
    return '$time बाकी';
  }

  @override
  String get reservationEnded => 'आरक्षण समाप्त हो गया';

  @override
  String reservationSpoken(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'खरीद पूरी करने के लिए $minutes मिनट बचे हैं',
      one: 'खरीद पूरी करने के लिए 1 मिनट बचा है',
      zero: 'खरीद पूरी करने के लिए एक मिनट से कम बचा है',
    );
    return '$_temp0';
  }

  @override
  String reservationSpokenSeconds(int seconds) {
    return 'खरीद पूरी करने के लिए $seconds सेकंड बचे हैं';
  }

  @override
  String notifBuyNowPriceChangedTitle(String title) {
    return '$title की कीमत बदल गई';
  }

  @override
  String get notifBuyNowPriceChangedBody => 'कृपया नई कीमत देखें';

  @override
  String get previewBuyNowOn => 'अभी खरीदें चालू';

  @override
  String get cartTitle => 'कार्ट';

  @override
  String cartItemsCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count आइटम',
      one: '1 आइटम',
    );
    return '$_temp0';
  }

  @override
  String get cartEmptyTitle => 'आपका कार्ट खाली है';

  @override
  String get cartEmptyBody =>
      'विक्रेता के आपका ऑफ़र स्वीकार करने पर आइटम जोड़ें, या अभी खरीदें से उसे रिज़र्व करें।';

  @override
  String get cartSellerFallback => 'विक्रेता';

  @override
  String get cartStatusAccepted => 'स्वीकृत';

  @override
  String get cartStatusPending => 'लंबित';

  @override
  String get cartStatusExpired => 'समाप्त';

  @override
  String get cartStatusUnavailable => 'उपलब्ध नहीं';

  @override
  String cartAgreedPrice(String price) {
    return 'तय कीमत $price';
  }

  @override
  String cartNowAsking(String price) {
    return 'अब मांगी जा रही कीमत $price';
  }

  @override
  String cartPriceValidFor(String duration) {
    return 'कीमत $duration तक सुरक्षित';
  }

  @override
  String cartRemovesIn(String duration) {
    return '$duration में कार्ट से हट जाएगा';
  }

  @override
  String get cartDeliveryChoose => 'चेकआउट पर चुनें';

  @override
  String get cartRemove => 'हटाएँ';

  @override
  String get cartRemoved => 'कार्ट से हटाया गया';

  @override
  String get cartUndo => 'पूर्ववत करें';

  @override
  String get cartTotal => 'कुल';

  @override
  String get cartProceed => 'चेकआउट पर जाएँ';

  @override
  String get cartCheckoutSoon => 'चेकआउट जल्द आ रहा है';

  @override
  String get cartLoadFailed => 'हम आपका कार्ट लोड नहीं कर सके';

  @override
  String get cartRefreshFailed =>
      'कार्ट रीफ़्रेश नहीं हो सका। कुछ देर पहले का कार्ट दिखाया जा रहा है';

  @override
  String get cartAdded => 'आपके कार्ट में जोड़ा गया';

  @override
  String get cartViewCart => 'कार्ट देखें';

  @override
  String get cartAddedAfterReserve => 'आपके लिए रिज़र्व किया गया और कार्ट में जोड़ा गया';

  @override
  String get cartProblemUnavailable => 'अब उपलब्ध नहीं';

  @override
  String get cartProblemPriceChanged => 'कीमत बदल गई है। कृपया देखें';

  @override
  String get cartProblemExpired => 'कार्ट का आइटम समाप्त हो गया। कृपया फिर से जोड़ें';

  @override
  String get cartProblemAcceptanceExpired => 'कीमत की स्वीकृति समाप्त हो गई। नया ऑफ़र करें';

  @override
  String cartLineLabel(String title, String price, String status, String seller) {
    return '$title, $price, $status, विक्रेता $seller';
  }

  @override
  String cartErrorMax(String limit) {
    return 'कार्ट की सीमा पूरी हो गई ($limit आइटम)';
  }

  @override
  String get cartErrorMaxGeneric => 'कार्ट की सीमा पूरी हो गई। नया जोड़ने के लिए एक आइटम हटाएँ';

  @override
  String get cartErrorNotAccepted =>
      'आपकी कीमत अभी स्वीकार नहीं हुई है। पहले ऑफ़र करें या अभी खरीदें का उपयोग करें';

  @override
  String get cartErrorOwnListing => 'आप अपना ही आइटम कार्ट में नहीं जोड़ सकते';

  @override
  String get cartErrorNotApplicable => 'यह आइटम कार्ट से नहीं खरीदा जा सकता';

  @override
  String get cartErrorNotInCart => 'यह आइटम आपके कार्ट में नहीं है';

  @override
  String get cartErrorUnavailableYet => 'कार्ट अभी उपलब्ध नहीं है। कृपया बाद में पुनः प्रयास करें';

  @override
  String get pushPromptTitle => 'संदेश और ऑफ़र की जानकारी पाएँ';

  @override
  String get pushPromptBody =>
      'सूचनाएँ चालू करें, ताकि JustQlic बंद होने पर भी पता चले कि किसी ने आपको संदेश भेजा या आपके ऑफ़र का जवाब दिया। हम लॉक स्क्रीन पर संदेश का पाठ या रकम कभी नहीं दिखाते।';

  @override
  String get pushPromptAllow => 'सूचनाएँ चालू करें';

  @override
  String get pushPromptLater => 'अभी नहीं';

  @override
  String get pushOffTitle => 'इस फ़ोन पर सूचनाएँ बंद हैं';

  @override
  String get pushOffBody => 'संदेश और ऑफ़र की जानकारी पाने के लिए इन्हें सेटिंग में चालू करें।';

  @override
  String get pushOffAction => 'सेटिंग खोलें';

  @override
  String get cartDeliveryScreenTitle => 'डिलीवरी या पिकअप';

  @override
  String get cartDeliveryQuestion => 'आप इसे कैसे लेना चाहते हैं?';

  @override
  String get cartDeliveryChooseButton => 'डिलीवरी चुनें';

  @override
  String get cartDeliveryChangeButton => 'बदलें';

  @override
  String cartDeliverySummaryDelivery(String cost, String date) {
    return 'डिलीवरी, $cost, $date तक';
  }

  @override
  String get cartDeliverySummaryPickupNow => 'खुद लेना, अभी भुगतान';

  @override
  String get cartDeliverySummaryPickupLater => 'खुद लेना, पिकअप पर भुगतान';

  @override
  String get cartDeliveryOptionDelivery => 'डिलीवरी';

  @override
  String get cartDeliveryOptionPickup => 'खुद लेना';

  @override
  String get cartDeliveryAddressHeading => 'डिलीवरी का पता';

  @override
  String get cartDeliveryDefaultTag => 'डिफ़ॉल्ट';

  @override
  String get cartDeliveryAddAddress => 'नया पता जोड़ें';

  @override
  String get cartDeliveryNoAddress => 'शिपिंग शुल्क और तारीख देखने के लिए पता जोड़ें';

  @override
  String cartDeliveryCost(String cost) {
    return 'शिपिंग $cost';
  }

  @override
  String cartDeliveryEta(String date) {
    return '$date तक पहुँचेगा';
  }

  @override
  String get cartDeliveryExceedsPrice => 'शिपिंग शुल्क इस वस्तु की कीमत से ज़्यादा है';

  @override
  String get cartDeliveryPricing => 'शिपिंग शुल्क निकाला जा रहा है…';

  @override
  String get cartDeliveryPriceFailed => 'हम शिपिंग शुल्क नहीं निकाल सके। कृपया फिर कोशिश करें';

  @override
  String get cartDeliveryUnavailableReason => 'विक्रेता आपके स्थान पर डिलीवरी नहीं करता';

  @override
  String get cartPickupUnavailableReason => 'इस वस्तु के लिए खुद लेने की सुविधा उपलब्ध नहीं है';

  @override
  String get cartPickupHeading => 'पिकअप का स्थान';

  @override
  String cartPickupSeller(String name) {
    return 'विक्रेता: $name';
  }

  @override
  String get cartPickupAfterOrder =>
      'ऑर्डर देने के बाद पूरा पता और विक्रेता का संपर्क दिखाया जाएगा।';

  @override
  String get cartPayHeading => 'आप भुगतान कैसे करेंगे?';

  @override
  String get cartPayNow => 'अभी भुगतान करें';

  @override
  String get cartPayNowHint => 'वस्तु मिलने की पुष्टि तक एस्क्रो में सुरक्षित रहेगा';

  @override
  String get cartPayAtPickup => 'पिकअप पर भुगतान';

  @override
  String get cartPayAtPickupHint => 'वस्तु लेते समय विक्रेता को सीधे भुगतान करें';

  @override
  String get cartPayAtPickupBanner => 'पिकअप पर भुगतान एस्क्रो से सुरक्षित नहीं है';

  @override
  String get cartTermsDelivery =>
      'मैं सहमत हूँ कि यह वस्तु JustQlic के डिलीवरी पार्टनर द्वारा मेरे चुने हुए पते पर पहुँचाई जाएगी, और इसके लिए मेरा नाम, फ़ोन नंबर और डिलीवरी का पता कूरियर के साथ साझा किया जाएगा। दिखाया गया शिपिंग शुल्क और तारीख अनुमानित हैं और पता गलत या अधूरा होने पर बदल सकते हैं। वस्तु मिलने की पुष्टि करने तक मेरा भुगतान एस्क्रो में सुरक्षित रहेगा।';

  @override
  String get cartTermsPickupNow =>
      'मैं सहमत हूँ कि मैं यह वस्तु विक्रेता के पिकअप स्थान से स्वयं लूँगा/लूँगी। मेरा भुगतान एस्क्रो में रहेगा और वस्तु मिलने की मेरी पुष्टि के बाद ही विक्रेता को जारी किया जाएगा।';

  @override
  String get cartTermsPickupLater =>
      'मैं सहमत हूँ कि मैं यह वस्तु स्वयं लूँगा/लूँगी और पिकअप के समय विक्रेता को सीधे भुगतान करूँगा/करूँगी। मैं समझता/समझती हूँ कि विक्रेता को सीधे किया गया भुगतान एस्क्रो से सुरक्षित नहीं है और JustQlic उसे वापस नहीं कर सकता और न ही वसूल कर सकता है।';

  @override
  String get cartTermsAgree => 'मैं ऊपर दी गई शर्तों से सहमत हूँ';

  @override
  String get cartDeliverySave => 'सहेजें';

  @override
  String get cartDeliverySaved => 'डिलीवरी का चुनाव सहेजा गया';

  @override
  String get cartDeliveryLoadFailed => 'हम डिलीवरी के विकल्प लोड नहीं कर सके';

  @override
  String get cartErrorNoDelivery => 'विक्रेता आपके स्थान पर डिलीवरी नहीं करता';

  @override
  String get cartErrorNoPickup => 'इस वस्तु के लिए खुद लेने की सुविधा उपलब्ध नहीं है';

  @override
  String get cartErrorPayAtPickupDisabled => 'विक्रेता अग्रिम भुगतान चाहता है';

  @override
  String get cartErrorInvalidAddress => 'कृपया डिलीवरी का पूरा पता दर्ज करें';

  @override
  String cartErrorShippingChanged(String cost) {
    return 'शिपिंग शुल्क बदलकर $cost हो गया है। कृपया देख लें';
  }

  @override
  String get cartErrorShippingChangedGeneric => 'शिपिंग शुल्क बदल गया है। कृपया देख लें';

  @override
  String get cartDeliveryCouriersHeading => 'कोई कूरियर चुनें';

  @override
  String get cartDeliverySortPrice => 'सबसे सस्ता पहले';

  @override
  String get cartDeliverySortSpeed => 'सबसे तेज़ पहले';

  @override
  String get cartCourierCheapest => 'सबसे सस्ता';

  @override
  String get cartCourierFastest => 'सबसे तेज़';

  @override
  String cartCourierOption(String name, String cost, String date) {
    return '$name, $cost, $date तक पहुँचेगा';
  }

  @override
  String cartCourierOptionNoDate(String name, String cost) {
    return '$name, $cost';
  }

  @override
  String cartDeliverySummaryCourier(String courier, String cost, String date) {
    return '$courier से डिलीवरी, $cost, $date तक';
  }

  @override
  String get cartDeliveryNotAvailableItem => 'इस वस्तु की डिलीवरी उपलब्ध नहीं है';

  @override
  String get cartDeliveryNotAvailablePin =>
      'इस पिनकोड पर डिलीवरी उपलब्ध नहीं है। कोई दूसरा पता आज़माएँ';

  @override
  String get cartErrorCourierGone => 'यह कूरियर अब उपलब्ध नहीं है। कृपया दूसरा चुनें';

  @override
  String get itemPackageHeading => 'पैक की गई वस्तु का आकार और वज़न';

  @override
  String get itemPackageHelp =>
      'कूरियर बुक करने के लिए इस्तेमाल होता है। वस्तु को वैसे नापें जैसे वह पैक होगी।';

  @override
  String get itemPackageWeightLabel => 'वज़न (किग्रा)';

  @override
  String get itemPackageLengthLabel => 'लंबाई (सेमी)';

  @override
  String get itemPackageBreadthLabel => 'चौड़ाई (सेमी)';

  @override
  String get itemPackageHeightLabel => 'ऊँचाई (सेमी)';

  @override
  String get itemPackageWeightInvalid => '0.05 से 30 किग्रा के बीच वज़न लिखें';

  @override
  String get itemPackageSizeInvalid => 'हर तरफ़ 1 से 150 सेमी के बीच लिखें';

  @override
  String get itemPackageRequired => 'अपनी वस्तु का पैक किया हुआ वज़न और आकार लिखें';

  @override
  String get cartAddressTitle => 'नया पता';

  @override
  String get cartAddressLine => 'गली और इलाका';

  @override
  String get cartAddressCity => 'शहर';

  @override
  String get cartAddressPincode => 'पिनकोड';

  @override
  String get cartAddressName => 'इस पते को नाम दें';

  @override
  String get cartAddressNameHome => 'घर';

  @override
  String get cartAddressNameOffice => 'ऑफ़िस';

  @override
  String get cartAddressNameOther => 'अन्य';

  @override
  String get cartAddressNameCustom => 'नाम (जैसे माँ का घर)';

  @override
  String get cartAddressMakeDefault => 'इसे मेरा डिफ़ॉल्ट पता बनाएँ';

  @override
  String get cartAddressSave => 'पता सहेजें';

  @override
  String get cartAddressSaved => 'पता सहेजा गया';

  @override
  String get cartAddressSaveFailed => 'हम पता नहीं सहेज सके। कृपया फिर कोशिश करें';

  @override
  String get cartAddressFirstIsDefault =>
      'आपका पहला पता आपके डिफ़ॉल्ट पते के रूप में सहेजा जाता है';

  @override
  String get addressEditTitle => 'पता बदलें';

  @override
  String get myAddressesEmpty => 'आपका कोई सहेजा हुआ पता नहीं है';

  @override
  String get myAddressesEmptyHint => 'डिलीवरी और पिकअप के लिए एक पता जोड़ें';

  @override
  String get myAddressesAdd => 'पता जोड़ें';

  @override
  String get myAddressesLoadFailed => 'हम आपके पते लोड नहीं कर सके';

  @override
  String get addressUnnamed => 'पता';

  @override
  String get addressChipDefault => 'डिफ़ॉल्ट';

  @override
  String get addressChipVerified => 'सत्यापित';

  @override
  String addressMenuLabel(String name) {
    return '$name के विकल्प';
  }

  @override
  String get addressMenuEdit => 'बदलें';

  @override
  String get addressMenuSetDefault => 'डिफ़ॉल्ट बनाएँ';

  @override
  String get addressMenuDelete => 'हटाएँ';

  @override
  String get addressDeleteTitle => 'यह पता हटाएँ?';

  @override
  String addressDeleteMessage(String name) {
    return '$name आपके सहेजे हुए पतों से हटा दिया जाएगा।';
  }

  @override
  String get addressDeleteConfirm => 'हटाएँ';

  @override
  String get addressUpdated => 'पता अपडेट किया गया';

  @override
  String get addressDefaultChanged => 'डिफ़ॉल्ट पता बदल गया';

  @override
  String get addressDeleted => 'पता हटाया गया';

  @override
  String get addressErrorInUse =>
      'यह पता आपके कार्ट की किसी वस्तु या किसी लिस्टिंग में इस्तेमाल हो रहा है। पहले उसे वहाँ से हटाएँ';

  @override
  String get addressErrorLimit => 'आप अधिकतम 10 पते सहेज सकते हैं। नया जोड़ने के लिए एक हटाएँ';

  @override
  String get addressActionFailed => 'कुछ गलत हो गया। कृपया फिर कोशिश करें';

  @override
  String get sellerOrdersTitle => 'आने वाले ऑर्डर';

  @override
  String sellerOrdersSubtitle(int total, int newCount) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total ऑर्डर',
      one: '1 ऑर्डर',
    );
    return '$_temp0 · $newCount नए';
  }

  @override
  String sellerOrdersNewBadge(String count) {
    return '$count नए';
  }

  @override
  String get sellerOrdersTileNew => 'नए';

  @override
  String get sellerOrdersTilePacking => 'पैकिंग';

  @override
  String get sellerOrdersTileScheduled => 'तय';

  @override
  String get sellerOrdersTileShipped => 'भेजे गए';

  @override
  String get sellerOrdersChipNew => 'नया ऑर्डर';

  @override
  String get sellerOrdersChipPacking => 'पैकिंग बाकी';

  @override
  String get sellerOrdersChipArranging => 'पिकअप की व्यवस्था हो रही है';

  @override
  String get sellerOrdersChipScheduled => 'पिकअप तय';

  @override
  String get sellerOrdersChipShipped => 'भेजा गया';

  @override
  String get sellerOrdersChipReturning => 'आपके पास लौट रहा है';

  @override
  String get sellerOrdersChipHandedOver => 'सौंप दिया गया';

  @override
  String get sellerOrdersTagUrgent => 'अत्यावश्यक';

  @override
  String get sellerOrdersTagSelfPickup => 'खरीदार खुद ले जाएगा';

  @override
  String get sellerOrdersTagPickupFailed => 'पिकअप नहीं हुआ';

  @override
  String sellerOrdersBuyer(String name) {
    return 'खरीदार: $name';
  }

  @override
  String get sellerOrdersBuyerUnnamed => 'खरीदार';

  @override
  String get sellerOrdersStartPacking => 'पैकिंग शुरू करें';

  @override
  String get sellerOrdersReject => 'अस्वीकार करें';

  @override
  String get sellerOrdersContinuePacking => 'पैकिंग जारी रखें';

  @override
  String get sellerOrdersSchedulePickup => 'पिकअप तय करें';

  @override
  String get sellerOrdersViewSchedule => 'शेड्यूल देखें';

  @override
  String get sellerOrdersReschedulePickup => 'पिकअप दोबारा तय करें';

  @override
  String get sellerOrdersViewPickupDetails => 'पिकअप विवरण देखें';

  @override
  String get sellerOrdersMarkHandedOver => 'सौंप दिया, दर्ज करें';

  @override
  String get sellerOrdersShippedStatus => 'ऑर्डर भेज दिया गया';

  @override
  String get sellerOrdersDetails => 'ऑर्डर विवरण';

  @override
  String get sellerOrdersItemPhoto => 'सामान की फ़ोटो';

  @override
  String get sellerOrdersHandOverQuestion => 'क्या खरीदार ने सामान ले लिया है?';

  @override
  String get sellerOrdersHandOverConfirm => 'हाँ, सौंप दिया';

  @override
  String get sellerOrdersPickupDetailsTitle => 'पिकअप विवरण';

  @override
  String get sellerOrdersPickupDetailsHint => 'खरीदार इसी पते से सामान लेगा';

  @override
  String get sellerOrdersEmpty => 'अभी कोई ऑर्डर नहीं आया है। आपकी लिस्टिंग के ऑर्डर यहाँ दिखेंगे';

  @override
  String sellerOrdersShowingAll(int count) {
    return 'सभी $count ऑर्डर दिखाए गए';
  }

  @override
  String get sellerOrdersLoadFailed =>
      'आपके ऑर्डर लोड नहीं हो सके। नीचे खींचें या फिर से कोशिश करें पर टैप करें';

  @override
  String get sellerOrdersActionNotAllowed => 'यह ऑर्डर अगले चरण में जा चुका है। रीफ़्रेश हो रहा है';

  @override
  String get sellerOrdersNotFound => 'यह ऑर्डर अब उपलब्ध नहीं है';

  @override
  String get sellerOrdersBookingFailed =>
      'शिपमेंट की व्यवस्था नहीं हो सकी। कृपया फिर से कोशिश करें';

  @override
  String get sellerOrdersNoLogistics =>
      'आपके क्षेत्र में पिकअप सेवा नहीं है। सहायता से संपर्क करें';

  @override
  String get packingTitle => 'पैक करें और प्रमाण अपलोड करें';

  @override
  String get packingSubtitle => 'पिकअप शेड्यूल करने से पहले ज़रूरी';

  @override
  String packingOrderRef(String number) {
    return 'ऑर्डर #$number';
  }

  @override
  String get packingStepsTitle => 'ये कदम अपनाएँ:';

  @override
  String get packingStep1 => 'सामान की हर तरफ़ से साफ़ फ़ोटो लें';

  @override
  String get packingStep2 => 'सामान को बबल रैप/फ़ोम से अच्छी तरह लपेटें';

  @override
  String get packingStep3 => 'मज़बूत डिब्बे या कवर में रखें';

  @override
  String get packingStep4 => 'पैक किए गए सामान की हर तरफ़ से फ़ोटो लें';

  @override
  String get packingItemPhotos => 'सामान की फ़ोटो';

  @override
  String packingItemPhotosHint(int min, int max) {
    return 'कम से कम $min, ज़्यादा से ज़्यादा $max फ़ोटो ज़रूरी';
  }

  @override
  String get packingPackagePhotos => 'पैकिंग की फ़ोटो';

  @override
  String get packingPackagePhotosHint => 'पैक किया गया सामान साफ़ दिखाएँ';

  @override
  String packingCount(int count, int max) {
    return '$count/$max';
  }

  @override
  String packingCountLabel(int count, int max) {
    return '$max में से $count फ़ोटो जोड़ी गईं';
  }

  @override
  String get packingAdd => 'जोड़ें';

  @override
  String get packingAddItemPhoto => 'सामान की फ़ोटो जोड़ें';

  @override
  String get packingAddPackagePhoto => 'पैकिंग की फ़ोटो जोड़ें';

  @override
  String packingItemPhotoLabel(int index, int count) {
    return 'सामान की फ़ोटो $count में से $index';
  }

  @override
  String packingPackagePhotoLabel(int index, int count) {
    return 'पैकिंग की फ़ोटो $count में से $index';
  }

  @override
  String get packingRemovePhoto => 'फ़ोटो हटाएँ';

  @override
  String get packingUploading => 'फ़ोटो अपलोड हो रही है';

  @override
  String get packingRetryUpload => 'अपलोड नहीं हुई। फिर से कोशिश करने के लिए टैप करें';

  @override
  String get packingTakePhoto => 'फ़ोटो लें';

  @override
  String get packingChooseGallery => 'गैलरी से चुनें';

  @override
  String get packingSizeTitle => 'पैक किया गया आकार और वज़न';

  @override
  String get packingSizeHint => 'कूरियर बुक करने के लिए। सामान को पैक होने के बाद नापें';

  @override
  String get packingWeight => 'वज़न (कि.ग्रा.)';

  @override
  String get packingLength => 'लंबाई (से.मी.)';

  @override
  String get packingBreadth => 'चौड़ाई (से.मी.)';

  @override
  String get packingHeight => 'ऊँचाई (से.मी.)';

  @override
  String get packingWeightInvalid => 'पैक किया गया वज़न 0.05 से 30 कि.ग्रा. के बीच डालें';

  @override
  String get packingSideInvalid => 'हर तरफ़ की माप 1 से 150 से.मी. के बीच डालें';

  @override
  String packingEscrow(String amount) {
    return '$amount का भुगतान एस्क्रो में रखा है और खरीदार के डिलीवरी की पुष्टि करने पर जारी होगा।';
  }

  @override
  String get packingSubmit => 'प्रमाण भेजें और पिकअप शेड्यूल करें';

  @override
  String packingMissingHint(int items, int packages) {
    String _temp0 = intl.Intl.pluralLogic(
      items,
      locale: localeName,
      other: 'सामान की $items फ़ोटो',
      one: 'सामान की 1 फ़ोटो',
    );
    String _temp1 = intl.Intl.pluralLogic(
      packages,
      locale: localeName,
      other: 'पैकिंग की $packages फ़ोटो',
      one: 'पैकिंग की 1 फ़ोटो',
    );
    return 'कम से कम $_temp0 + $_temp1 जोड़ें';
  }

  @override
  String get packingErrorImageRequired => 'पिकअप शेड्यूल करने से पहले पैकेज की फ़ोटो अपलोड करें';

  @override
  String get packingErrorUploadFailed => 'फ़ोटो अपलोड नहीं हुईं। फिर से कोशिश करें';

  @override
  String get packingErrorQualityLow => 'फ़ोटो साफ़ नहीं है। ज़्यादा साफ़ फ़ोटो अपलोड करें';

  @override
  String get packingErrorLimit => 'यहाँ और फ़ोटो नहीं जोड़ी जा सकतीं';

  @override
  String get packingErrorPhotoInvalid => 'यह फ़ोटो इस्तेमाल नहीं हो सकती। दूसरी चुनें';

  @override
  String get packingPhotoDenied => 'फ़ोटो जोड़ने के लिए सेटिंग्स में कैमरा या फ़ोटो की अनुमति दें';

  @override
  String get packingLoadFailed => 'यह ऑर्डर लोड नहीं हो सका। फिर से कोशिश करें पर टैप करें';

  @override
  String get packingDone => 'प्रमाण अपलोड हो गया। अब पिकअप शेड्यूल करें';

  @override
  String get pickupTitle => 'पिकअप तय करें';

  @override
  String get pickupRescheduleTitle => 'पिकअप दोबारा तय करें';

  @override
  String get pickupSubtitle => 'पिकअप के लिए सुविधाजनक समय चुनें';

  @override
  String get pickupAddressLabel => 'पिकअप पता';

  @override
  String get pickupChangeAddress => 'बदलें';

  @override
  String get pickupChangeAddressLabel => 'पिकअप पता बदलें';

  @override
  String get pickupChooseAddress => 'पिकअप पता चुनें';

  @override
  String get pickupAddAddress => 'नया पता जोड़ें';

  @override
  String get pickupNoAddress => 'वह पता जोड़ें जहाँ से कूरियर सामान लेगा';

  @override
  String get pickupAddressIncomplete => 'यह पता अधूरा है। इसे अपडेट करें या दूसरा चुनें';

  @override
  String get pickupSelectDate => 'तारीख़ चुनें';

  @override
  String get pickupSelectSlot => 'समय स्लॉट चुनें';

  @override
  String get pickupSlotMorning => 'सुबह';

  @override
  String get pickupSlotAfternoon => 'दोपहर';

  @override
  String get pickupSlotEvening => 'शाम';

  @override
  String pickupSlotTime(String from, String to) {
    return '$from – $to';
  }

  @override
  String get pickupSlotClosed => 'बंद';

  @override
  String get pickupPartnerLabel => 'लॉजिस्टिक्स पार्टनर';

  @override
  String get pickupPartnerFeatures => 'ट्रैक्ड • बीमित • घर से घर तक';

  @override
  String get pickupPartnerFallback => 'कूरियर पार्टनर';

  @override
  String get pickupAvailable => 'मैं इस स्लॉट में इस पते पर उपलब्ध रहूँगा/रहूँगी';

  @override
  String get pickupConsent =>
      'मैं अपना नाम, फ़ोन नंबर और यह पता कूरियर के साथ साझा करने के लिए सहमत हूँ';

  @override
  String pickupScheduleBy(String time) {
    return '$time तक तय करें';
  }

  @override
  String pickupReschedulesLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count बार और दोबारा तय कर सकते हैं',
      one: '1 बार और दोबारा तय कर सकते हैं',
      zero: 'अब दोबारा तय नहीं कर सकते',
    );
    return '$_temp0';
  }

  @override
  String get pickupConfirm => 'पिकअप पक्का करें';

  @override
  String get pickupArranging => 'आपके पिकअप की व्यवस्था हो रही है…';

  @override
  String get pickupArrangingHint => 'हम कूरियर बुक कर रहे हैं। इसमें कुछ सेकंड लगते हैं';

  @override
  String get pickupBooked => 'पिकअप तय हो गया!';

  @override
  String pickupBookedCourier(String courier) {
    return '$courier आपका सामान ले जाएगा';
  }

  @override
  String pickupAwb(String awb) {
    return 'ट्रैकिंग नंबर $awb';
  }

  @override
  String get pickupDone => 'हो गया';

  @override
  String get pickupStillArranging => 'पिकअप बुक होते ही हम आपको सूचित करेंगे';

  @override
  String get pickupFailedTitle => 'हम पिकअप बुक नहीं कर सके';

  @override
  String get pickupRescheduleFailed => 'कूरियर नई तारीख़ नहीं ले सका। आपका पिकअप पहले जैसा तय है';

  @override
  String get pickupTryAgain => 'फिर से कोशिश करें';

  @override
  String get pickupLoadFailed => 'पिकअप के विकल्प लोड नहीं हो सके। फिर से कोशिश करें पर टैप करें';

  @override
  String get pickupErrorInvalidTimeslot => 'चुना गया समय स्लॉट उपलब्ध नहीं है';

  @override
  String get pickupErrorMaxReschedules =>
      'पिकअप केवल दो बार दोबारा तय किया जा सकता है। सहायता से संपर्क करें';

  @override
  String get pickupScheduleTitle => 'पिकअप का समय';

  @override
  String get pickupScheduleDate => 'तारीख़';

  @override
  String get pickupScheduleSlot => 'समय स्लॉट';

  @override
  String get pickupScheduleCourier => 'कूरियर';

  @override
  String get pickupScheduleAwb => 'ट्रैकिंग नंबर (AWB)';

  @override
  String get pickupScheduleContact => 'कूरियर के संपर्क की जानकारी के लिए सहायता से संपर्क करें';

  @override
  String pickupScheduleRequested(String date) {
    return 'नई तारीख़ का अनुरोध: $date';
  }

  @override
  String get pickupScheduleDownloadLabel => 'लेबल डाउनलोड करें';

  @override
  String get pickupScheduleLabelCopied =>
      'लेबल का लिंक कॉपी हो गया। प्रिंट करने के लिए इसे ब्राउज़र में खोलें';

  @override
  String get pickupScheduleReschedule => 'दोबारा तय करें';

  @override
  String get pickupScheduleLoadFailed =>
      'पिकअप का समय लोड नहीं हो सका। फिर से कोशिश करें पर टैप करें';

  @override
  String get notifPickupScheduledTitle => 'पिकअप बुक हो गया';

  @override
  String notifPickupScheduledBody(String courier, String item, String date) {
    return '$courier $date को $item ले जाएगा';
  }

  @override
  String get notifPickupReminderTitle => 'अपना पिकअप तय करें';

  @override
  String get notifPickupReminderBody =>
      'सामान पैक करें और अभी पिकअप तय करें ताकि ऑर्डर में देरी न हो';

  @override
  String get notifPickupDelayedTitle => 'पिकअप में देरी';

  @override
  String get notifPickupDelayedBody =>
      'पिकअप में देरी हुई है। दोबारा तय होने पर हम आपको सूचित करेंगे';

  @override
  String get sellerOrdersPickupBooked => 'पिकअप बुक हो गया';

  @override
  String get sellerOrdersPickupArranging =>
      'हम आपके पिकअप की व्यवस्था कर रहे हैं। बुक होते ही हम आपको सूचित करेंगे';

  @override
  String get trackingTitle => 'ऑर्डर ट्रैक करें';

  @override
  String trackingOrderNumber(String orderNumber) {
    return 'ऑर्डर $orderNumber';
  }

  @override
  String trackingEtaPartner(String date) {
    return 'अनुमानित डिलीवरी $date';
  }

  @override
  String trackingEtaQuote(String date) {
    return '$date तक अपेक्षित';
  }

  @override
  String get trackingCopyAwb => 'ट्रैकिंग नंबर कॉपी करें';

  @override
  String get trackingAwbCopied => 'ट्रैकिंग नंबर कॉपी हो गया';

  @override
  String get trackingCopyCourierLink => 'कूरियर ट्रैकिंग लिंक कॉपी करें';

  @override
  String get trackingLinkCopied => 'लिंक कॉपी हो गया। इसे अपने ब्राउज़र में खोलें';

  @override
  String get trackingStaleBanner => 'ट्रैकिंग अपडेट नहीं हुई है। हम जांच कर रहे हैं';

  @override
  String get trackingExceptionBanner => 'लॉजिस्टिक समस्याओं के कारण डिलीवरी में देरी हो रही है';

  @override
  String get trackingLostBanner =>
      'सामान का पता नहीं चल पा रहा है। विवाद प्रक्रिया शुरू कर दी गई है';

  @override
  String trackingAttempt(int count, int max) {
    return 'प्रयास $count / $max';
  }

  @override
  String get trackingContactSupport => 'सहायता से संपर्क करें';

  @override
  String get trackingEmpty => 'कूरियर के सामान लेते ही ट्रैकिंग शुरू हो जाएगी';

  @override
  String get trackingLoadFailed => 'ट्रैकिंग लोड नहीं हो सकी। फिर से कोशिश करें';

  @override
  String get trackingProgress => 'शिपमेंट की प्रगति';

  @override
  String get trackingStepPickedUp => 'विक्रेता से पिकअप किया गया';

  @override
  String get trackingStepAtHub => 'लॉजिस्टिक्स हब पर';

  @override
  String get trackingStepInTransit => 'गंतव्य की ओर रास्ते में';

  @override
  String get trackingStepDelayed => 'देरी';

  @override
  String get trackingStepOutForDelivery => 'डिलीवरी के लिए निकला';

  @override
  String get trackingStepDeliveryFailed => 'डिलीवरी का प्रयास विफल';

  @override
  String get trackingStepDelivered => 'डिलीवर हो गया';

  @override
  String get trackingStepReturning => 'विक्रेता को वापस भेजा जा रहा है';

  @override
  String get trackingStepLost => 'सामान का पता नहीं चल रहा';

  @override
  String get trackingStatusAwaitingPickup => 'पिकअप की प्रतीक्षा';

  @override
  String get trackingStatusPendingPickupPayment => 'पिकअप पर भुगतान';

  @override
  String get trackingStatusPickedUp => 'पिकअप हो गया';

  @override
  String get trackingStatusInTransit => 'रास्ते में';

  @override
  String get trackingStatusOutForDelivery => 'डिलीवरी के लिए निकला';

  @override
  String get trackingStatusDelivered => 'डिलीवर हो गया';

  @override
  String get trackingStatusCompleted => 'पूरा हुआ';

  @override
  String get trackingStatusCancelled => 'रद्द';

  @override
  String get trackingStatusReturn => 'वापसी';

  @override
  String get trackingStatusDispute => 'विवाद';

  @override
  String get notifOrderUpdateTitle => 'ऑर्डर अपडेट';

  @override
  String get notifOrderPickedUpBody => 'आपका सामान पिकअप हो गया है';

  @override
  String get notifOrderInTransitBody => 'आपका सामान रास्ते में है';

  @override
  String get notifOrderOutForDeliveryBody => 'आपका सामान डिलीवरी के लिए निकल चुका है';

  @override
  String get notifOrderDeliveredBody => 'आपका सामान डिलीवर हो गया है';

  @override
  String get notifShipmentDelayedTitle => 'डिलीवरी में देरी';

  @override
  String get notifShipmentLostTitle => 'सामान का पता नहीं चल रहा';

  @override
  String get notifPickupFailedTitle => 'पिकअप विफल';

  @override
  String get notifPickupFailedRescheduledBody =>
      'विक्रेता उपलब्ध नहीं थे। पिकअप दोबारा तय किया जा रहा है';

  @override
  String notifPickupFailedNewDate(String date) {
    return 'नया पिकअप $date को';
  }

  @override
  String get notifPickupFailedChooseAnother =>
      'दूसरी तारीख चुनने के लिए दोबारा तय करें पर टैप करें';

  @override
  String get notifPickupFailedEscalatedBody =>
      'पिकअप फिर से विफल हुआ। पिकअप केवल दो बार दोबारा तय किया जा सकता है। सहायता से संपर्क करें';

  @override
  String get notifPickupFailedMismatchBody =>
      'सामान ऑर्डर से मेल नहीं खाता। सहायता टीम को भेजा जा रहा है';

  @override
  String get notifPickedUpTitle => 'सामान पिकअप हो गया';

  @override
  String notifPickedUpBody(String courier, String awb, String orderNumber, String time) {
    return '$courier ने पिकअप किया, AWB $awb। ऑर्डर $orderNumber, $time';
  }

  @override
  String notifPickedUpNoAwbBody(String courier, String orderNumber, String time) {
    return '$courier ने पिकअप किया। ऑर्डर $orderNumber, $time';
  }

  @override
  String get checkoutTitle => 'चेकआउट';

  @override
  String get checkoutSummaryTitle => 'ऑर्डर का सारांश';

  @override
  String get checkoutRowItems => 'वस्तु की कीमत';

  @override
  String get checkoutRowShipping => 'शिपिंग';

  @override
  String get checkoutRowFee => 'प्लेटफ़ॉर्म शुल्क';

  @override
  String get checkoutRowTotal => 'कुल';

  @override
  String get checkoutRowPayNow => 'अभी भुगतान';

  @override
  String get checkoutRowPayAtPickup => 'पिकअप पर भुगतान';

  @override
  String get checkoutTermsLabel =>
      'मैं इस खरीद की शर्तों से सहमत हूँ। वस्तु मिलने की मेरी पुष्टि तक मेरा भुगतान एस्क्रो में रखा जाएगा।';

  @override
  String get checkoutTermsLabelPickup =>
      'मैं इस खरीद की शर्तों से सहमत हूँ। वस्तु लेते समय मैं विक्रेता को सीधे भुगतान करूँगा। यह एस्क्रो से सुरक्षित नहीं है।';

  @override
  String get checkoutTermsLabelMixed =>
      'मैं इस खरीद की शर्तों से सहमत हूँ। अभी भुगतान की गई वस्तुओं की राशि वस्तु मिलने की मेरी पुष्टि तक एस्क्रो में रखी जाएगी। \"पिकअप पर भुगतान\" वाली वस्तुओं का भुगतान सीधे विक्रेता को होगा और वह एस्क्रो से सुरक्षित नहीं है।';

  @override
  String get checkoutContinue => 'भुगतान के लिए आगे बढ़ें';

  @override
  String get checkoutContinueToConfirm => 'पुष्टि के लिए आगे बढ़ें';

  @override
  String get checkoutConfirmOrder => 'ऑर्डर की पुष्टि करें';

  @override
  String checkoutPay(String amount) {
    return '$amount का भुगतान करें';
  }

  @override
  String checkoutPayAtPickupLineNote(String amount) {
    return 'पिकअप पर विक्रेता को $amount का भुगतान करें';
  }

  @override
  String get checkoutTryAgain => 'फिर से कोशिश करें';

  @override
  String get checkoutCancel => 'चेकआउट रद्द करें';

  @override
  String checkoutLineLabel(String title, String amount, String seller) {
    return '$title, $amount, विक्रेता $seller';
  }

  @override
  String get checkoutEmptyTitle => 'चेकआउट के लिए कुछ नहीं है';

  @override
  String get checkoutEmptyBody =>
      'आपकी चुनी हुई वस्तुएँ अब कार्ट में नहीं हैं या खरीदी नहीं जा सकतीं।';

  @override
  String get checkoutBackToCart => 'कार्ट पर वापस जाएँ';

  @override
  String get checkoutTimedOutTitle => 'भुगतान का समय समाप्त हो गया';

  @override
  String get checkoutLoadFailed => 'हम यह चेकआउट लोड नहीं कर सके';

  @override
  String get checkoutInProgressTitle => 'आपका एक चेकआउट पहले से चल रहा है';

  @override
  String get checkoutInProgressBody =>
      'उसे जारी रखें, या उसे रद्द करके इन वस्तुओं के साथ नया शुरू करें।';

  @override
  String get checkoutResume => 'चेकआउट जारी रखें';

  @override
  String get checkoutCancelAndContinue => 'उसे रद्द करके आगे बढ़ें';

  @override
  String get checkoutCheckAgain => 'फिर से जाँचें';

  @override
  String get checkoutErrorPaymentFailed => 'भुगतान सफल नहीं हुआ। कृपया फिर से कोशिश करें';

  @override
  String get checkoutErrorTimeout => 'भुगतान का समय समाप्त हो गया। आपका कार्ट अभी भी सुरक्षित है';

  @override
  String get checkoutErrorGatewayUnavailable => 'भुगतान सेवा अस्थायी रूप से उपलब्ध नहीं है';

  @override
  String get checkoutErrorInsufficientBalance => 'अपर्याप्त राशि के कारण भुगतान विफल हुआ';

  @override
  String get checkoutErrorNotFound => 'यह चेकआउट नहीं मिला';

  @override
  String get checkoutErrorNothingToPay =>
      'ऑनलाइन भुगतान के लिए कुछ नहीं है। इसके बजाय अपने ऑर्डर की पुष्टि करें';

  @override
  String get checkoutErrorPaymentRequired => 'इस चेकआउट के लिए ऑनलाइन भुगतान ज़रूरी है';

  @override
  String get checkoutErrorDeliveryNotChosen => 'हर वस्तु के लिए चुनें कि आप उसे कैसे लेंगे';

  @override
  String get checkoutErrorInProgress => 'आपका एक चेकआउट पहले से चल रहा है';

  @override
  String get checkoutErrorAlreadyPaid => 'इस चेकआउट का भुगतान हो चुका है';

  @override
  String get checkoutErrorClosed => 'यह चेकआउट बंद हो चुका है। आपका कार्ट अभी भी सुरक्षित है';

  @override
  String get checkoutClosedTitle => 'चेकआउट बंद हो गया';

  @override
  String get checkoutConfirmedTitle => 'ऑर्डर की पुष्टि हो गई';

  @override
  String checkoutConfirmedSubtitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपके $count ऑर्डर दे दिए गए हैं',
      one: 'आपका ऑर्डर दे दिया गया है',
    );
    return '$_temp0';
  }

  @override
  String checkoutOrderNumber(String number) {
    return 'ऑर्डर $number';
  }

  @override
  String checkoutSoldBy(String seller) {
    return 'विक्रेता: $seller';
  }

  @override
  String get checkoutPaidByEscrow => 'एस्क्रो से भुगतान किया गया';

  @override
  String get checkoutPendingPickupPayment => 'पिकअप पर भुगतान लंबित';

  @override
  String get checkoutPayAtPickupConfirmedNote =>
      'वस्तु लेते समय विक्रेता को भुगतान करें। यह एस्क्रो से सुरक्षित नहीं है।';

  @override
  String get checkoutDroppedHeading => 'ऑर्डर नहीं हुआ';

  @override
  String get checkoutDroppedNote =>
      'हम यह ऑर्डर नहीं दे सके। कोई राशि नहीं ली गई और वस्तु अभी भी आपके कार्ट में है।';

  @override
  String get checkoutTrackOrder => 'ऑर्डर ट्रैक करें';

  @override
  String get checkoutContinueShopping => 'खरीदारी जारी रखें';

  @override
  String get checkoutRefundedHeading => 'रिफ़ंड किया गया';

  @override
  String get checkoutRefundedNote =>
      'हम यह वस्तु पूरी नहीं कर सके। इसके लिए आपकी राशि वापस कर दी गई है।';

  @override
  String checkoutOrdersPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'हम अभी भी $count ऑर्डर दे रहे हैं। थोड़ी देर बाद फिर से जाँचें।',
      one: 'हम अभी भी 1 ऑर्डर दे रहे हैं। थोड़ी देर बाद फिर से जाँचें।',
    );
    return '$_temp0';
  }

  @override
  String get notifOrderPlacedTitle => 'ऑर्डर दे दिया गया';

  @override
  String notifOrderPlacedBody(String orderNumber) {
    return 'आपके ऑर्डर $orderNumber की पुष्टि हो गई है';
  }

  @override
  String get notifNewOrderTitle => 'नया ऑर्डर';

  @override
  String notifNewOrderBody(String buyer, String item) {
    return '$buyer ने $item खरीदा';
  }

  @override
  String notifNewOrderPickupBody(String buyer, String item) {
    return '$buyer $item लेने आएँगे और पिकअप पर आपको भुगतान करेंगे';
  }

  @override
  String notifOrderPlacedPickupBody(String orderNumber) {
    return 'आपके ऑर्डर $orderNumber की पुष्टि हो गई है। वस्तु लेते समय विक्रेता को भुगतान करें। पिकअप पर भुगतान एस्क्रो से सुरक्षित नहीं है';
  }

  @override
  String get notifOrderDroppedTitle => 'ऑर्डर नहीं हुआ';

  @override
  String notifOrderDroppedBody(String item) {
    return 'हम $item के लिए आपका ऑर्डर नहीं दे सके। वह अभी भी आपके कार्ट में है';
  }

  @override
  String get notifPickupCancelledTitle => 'ऑर्डर रद्द हो गया';

  @override
  String notifPickupCancelledBody(String orderNumber) {
    return 'वस्तु समय पर न लिए जाने के कारण ऑर्डर $orderNumber रद्द हो गया';
  }

  @override
  String get notifPaymentFailedTitle => 'भुगतान सफल नहीं हुआ';

  @override
  String get notifPaymentFailedBody => 'आपका कार्ट अभी भी सुरक्षित है';

  @override
  String get notifPaymentFailedFundsBody =>
      'अपर्याप्त राशि के कारण भुगतान विफल हुआ। आपका कार्ट अभी भी सुरक्षित है';

  @override
  String get notifPaymentRefundedTitle => 'भुगतान वापस किया गया';

  @override
  String get notifPaymentRefundedBody =>
      'आपका भुगतान चेकआउट की समय सीमा खत्म होने के बाद पहुँचा और उसे वापस कर दिया गया है';

  @override
  String get notifCheckoutExpiredTitle => 'भुगतान का समय समाप्त हो गया';

  @override
  String get notifCheckoutExpiredBody => 'आपका कार्ट अभी भी सुरक्षित है';

  @override
  String get notifOrderRefundedTitle => 'वस्तु का रिफ़ंड किया गया';

  @override
  String get notifOrderRefundedBody => 'हम आपकी एक वस्तु पूरी नहीं कर सके, राशि वापस कर दी गई है';

  @override
  String get receiptTitle => 'डिलीवरी की पुष्टि करें';

  @override
  String get receiptSubtitle => 'प्रमाण की फ़ोटो अपलोड करें';

  @override
  String receiptOrderId(String orderNumber) {
    return 'ऑर्डर आईडी: $orderNumber';
  }

  @override
  String receiptConfirmBy(String date) {
    return '$date तक पुष्टि करें या समस्या बताएँ';
  }

  @override
  String get receiptPhotosTitle => 'पैकेज और सामान की फ़ोटो अपलोड करें';

  @override
  String get receiptPhotosIntro =>
      'सील पैकेज और खोलने के बाद सामान की साफ़ फ़ोटो लें। इससे ख़रीदार और विक्रेता दोनों सुरक्षित रहते हैं।';

  @override
  String get receiptCheckSealed => 'सील पैकेज की फ़ोटो';

  @override
  String get receiptCheckOpened => 'खोलने के बाद सामान की फ़ोटो';

  @override
  String get receiptCheckCloseUp => 'सामान की हालत की नज़दीकी फ़ोटो';

  @override
  String receiptPhotoSlot(int number) {
    return 'फ़ोटो $number';
  }

  @override
  String receiptSlotLabel(int number, int total, String what) {
    return 'फ़ोटो $number, कुल $total, $what';
  }

  @override
  String get receiptKindPackage => 'सील पैकेज';

  @override
  String get receiptKindItem => 'खोलने के बाद सामान';

  @override
  String receiptPhotosUploaded(int count, int total) {
    return '$count/$total फ़ोटो अपलोड हुईं';
  }

  @override
  String receiptSellerPhotos(int count) {
    return 'विक्रेता की पैकिंग फ़ोटो ($count)';
  }

  @override
  String receiptSellerPhotoLabel(int number, int total) {
    return 'विक्रेता की पैकिंग फ़ोटो $number, कुल $total';
  }

  @override
  String get receiptConfirm => 'पुष्टि करें और भुगतान जारी करें';

  @override
  String get receiptConfirmNoEscrow => 'सामान मिलने की पुष्टि करें';

  @override
  String get receiptImportant => 'ज़रूरी:';

  @override
  String get receiptImportantBody =>
      'डिलीवरी की पुष्टि तभी करें जब आपको सामान मिल गया हो और वह विवरण से मेल खाता हो।';

  @override
  String get receiptImportantHint =>
      'अगर कोई समस्या है, तो पुष्टि करने से पहले रिटर्न का अनुरोध करें।';

  @override
  String get receiptReportProblem => 'समस्या बताएँ';

  @override
  String get receiptItemMismatch => 'सामान मेल नहीं खाता? पुष्टि करने से पहले विवाद दर्ज करें';

  @override
  String get receiptAcknowledge =>
      'पुष्टि करके आप मानते हैं कि आपको सामान ठीक हालत में मिल गया है।';

  @override
  String receiptEscrowRelease(String amount) {
    return '$amount का भुगतान एस्क्रो से विक्रेता को जारी कर दिया जाएगा।';
  }

  @override
  String get receiptErrorUploadFailed => 'फ़ोटो अपलोड नहीं हुईं। आप फिर भी पुष्टि कर सकते हैं';

  @override
  String get receiptCompleted => 'डिलीवरी की पुष्टि हो गई';

  @override
  String get receiptNotOpen => 'इस ऑर्डर की पुष्टि पहले ही हो चुकी है';

  @override
  String get receiptNotYet => 'सामान डिलीवर होने के बाद आप फ़ोटो जोड़ सकते हैं';

  @override
  String get receiptNotFound => 'यह ऑर्डर नहीं मिला';

  @override
  String get receiptLoadFailed => 'यह ऑर्डर लोड नहीं हो सका। फिर से कोशिश करें';

  @override
  String get trackingConfirmDelivery => 'डिलीवरी की पुष्टि करें';

  @override
  String get notifReceiptRequestedTitle => 'आपका सामान डिलीवर हो गया है';

  @override
  String notifReceiptRequestedBody(int days) {
    return 'इसे जाँचें और $days दिनों में पुष्टि करें';
  }

  @override
  String get confirmReceiptQuestion => 'क्या सामान अच्छी हालत में मिल गया है?';

  @override
  String get confirmReceiptQuestionBody =>
      'पुष्टि करने से पहले जाँच लें कि सामान विवरण से मेल खाता है।';

  @override
  String get confirmReceiptContinue => 'हाँ, आगे बढ़ें';

  @override
  String get confirmReceiptWarningTitle => 'इसे वापस नहीं लिया जा सकता';

  @override
  String get confirmReceiptCannotUndo => 'पुष्टि के बाद आप गुणवत्ता पर विवाद नहीं कर सकते';

  @override
  String get confirmReceiptReleaseNote =>
      'भुगतान एस्क्रो से विक्रेता को भेज दिया जाएगा और ऑर्डर पूरा हो जाएगा।';

  @override
  String get confirmReceiptCompleteNote => 'ऑर्डर पूरा हो जाएगा।';

  @override
  String get confirmReceiptConfirm => 'पुष्टि करें';

  @override
  String get confirmReceiptSending => 'पुष्टि हो रही है';

  @override
  String get receiptThanksPaid => 'धन्यवाद! विक्रेता को भुगतान कर दिया जाएगा';

  @override
  String get receiptThanksComplete => 'धन्यवाद! ऑर्डर पूरा हो गया है';

  @override
  String get receiptRateTitle => 'आपका अनुभव कैसा रहा?';

  @override
  String get receiptRateBody => 'आपकी रेटिंग दूसरे खरीदारों को भरोसे से चुनने में मदद करती है।';

  @override
  String get receiptRateSeller => 'विक्रेता को रेटिंग दें';

  @override
  String get receiptAlreadyConfirmed => 'सामान की पुष्टि पहले ही हो चुकी है';

  @override
  String get receiptDisputePending => 'विवाद चलने के दौरान भुगतान जारी नहीं किया जा सकता';

  @override
  String get notifOrderConfirmedTitle => 'सामान मिल गया';

  @override
  String notifOrderConfirmedBody(String buyer, String orderNumber) {
    return '$buyer ने $orderNumber मिलने की पुष्टि की';
  }

  @override
  String get notifOrderAutoConfirmedTitle => 'ऑर्डर पूरा हुआ';

  @override
  String get notifOrderAutoConfirmedBody => 'कोई जवाब न मिलने पर भुगतान अपने आप जारी कर दिया गया';

  @override
  String get notifReceiptReminderTitle => 'अपने सामान की पुष्टि करें';

  @override
  String notifReceiptReminderBody(int hours) {
    return 'पुष्टि करने या समस्या बताने के लिए $hours घंटे बचे हैं';
  }

  @override
  String get orderDetailsTitle => 'ऑर्डर का विवरण';

  @override
  String get orderDetailsLoadFailed => 'यह ऑर्डर लोड नहीं हो सका';

  @override
  String get orderCopyNumber => 'ऑर्डर नंबर कॉपी करें';

  @override
  String get orderNumberCopied => 'ऑर्डर नंबर कॉपी हो गया';

  @override
  String get orderArrivingToday => 'आज पहुँचेगा';

  @override
  String get orderArrivingTomorrow => 'कल पहुँचेगा';

  @override
  String orderArrivingOn(String date) {
    return '$date तक पहुँचेगा';
  }

  @override
  String get orderStepOrdered => 'ऑर्डर किया';

  @override
  String get orderStepShipped => 'भेजा गया';

  @override
  String get orderStepInTransit => 'रास्ते में';

  @override
  String get orderStepDelivered => 'डिलीवर हुआ';

  @override
  String get orderStepReadyForPickup => 'पिकअप के लिए तैयार';

  @override
  String get orderStepCollected => 'ले लिया गया';

  @override
  String get orderStepCompleted => 'पूरा हुआ';

  @override
  String get orderStepCurrent => 'मौजूदा चरण';

  @override
  String get orderStepDone => 'पूरा';

  @override
  String get orderStepTodo => 'अभी नहीं';

  @override
  String get orderTrackLive => 'शिपमेंट लाइव ट्रैक करें';

  @override
  String get orderPreOwned => 'पहले इस्तेमाल किया हुआ';

  @override
  String get orderQtyShipping => 'मात्रा 1 · शिपिंग शामिल';

  @override
  String get orderQtyPickup => 'मात्रा 1 · खुद पिकअप';

  @override
  String get orderEscrowTitle => 'भुगतान सुरक्षित';

  @override
  String get orderEscrowBadge => 'एस्क्रो में';

  @override
  String get orderEscrowBuyerBody =>
      'आपके सामान की पुष्टि करने के बाद ही पैसा विक्रेता को जाता है।';

  @override
  String get orderEscrowSellerBody => 'खरीदार के पुष्टि करने तक उसका भुगतान सुरक्षित रखा गया है।';

  @override
  String get orderNotProtectedTitle => 'एस्क्रो से सुरक्षित नहीं';

  @override
  String get orderNotProtectedBody =>
      'पिकअप पर भुगतान: सामान लेते समय पैसा सीधे विक्रेता को दिया जाता है।';

  @override
  String get orderSoldBy => 'विक्रेता';

  @override
  String get orderBoughtBy => 'खरीदार';

  @override
  String get orderVerifiedSeller => 'सत्यापित';

  @override
  String get orderChat => 'चैट';

  @override
  String get orderDeliveryAddress => 'डिलीवरी का पता';

  @override
  String get orderPickupAddress => 'पिकअप का पता';

  @override
  String get orderPaymentSummary => 'भुगतान का सारांश';

  @override
  String get orderItemPrice => 'सामान की कीमत';

  @override
  String get orderShipping => 'शिपिंग';

  @override
  String get orderShippingFree => 'मुफ़्त';

  @override
  String get orderFees => 'शुल्क';

  @override
  String get orderTotal => 'कुल';

  @override
  String orderPaidOn(String date) {
    return '$date को भुगतान किया';
  }

  @override
  String get orderPayAtPickup => 'पिकअप पर भुगतान';

  @override
  String get orderDownloadInvoice => 'इनवॉइस डाउनलोड करें';

  @override
  String get orderSellerPhotos => 'विक्रेता की पैकिंग फ़ोटो';

  @override
  String get orderBuyerPhotos => 'सामान मिलने पर खरीदार की फ़ोटो';

  @override
  String get orderTimeline => 'ऑर्डर की टाइमलाइन';

  @override
  String get orderReportIssue => 'समस्या बताएं';

  @override
  String get orderGetHelp => 'मदद लें';

  @override
  String get orderRateSeller => 'विक्रेता को रेट करें';

  @override
  String get orderViewOrder => 'ऑर्डर देखें';

  @override
  String get myOrdersTitle => 'मेरे ऑर्डर';

  @override
  String get myOrdersEmpty => 'आपने अभी तक कोई ऑर्डर नहीं किया है';

  @override
  String get myOrdersLoadFailed => 'ऑर्डर लोड नहीं हो सके। रीफ़्रेश करें';

  @override
  String myOrdersSoldBy(String name) {
    return 'विक्रेता: $name';
  }

  @override
  String myOrdersOrderedOn(String date) {
    return '$date को ऑर्डर किया';
  }

  @override
  String get myOrdersFilterAll => 'सभी';

  @override
  String get myOrdersFilterActive => 'चालू';

  @override
  String get myOrdersFilterCompleted => 'पूरे हुए';

  @override
  String get myOrdersFilterCancelled => 'रद्द';

  @override
  String get myOrdersFilterReturned => 'वापस किए गए';

  @override
  String myOrdersFilterEmpty(String filter) {
    return 'कोई $filter ऑर्डर नहीं';
  }

  @override
  String get soldOrdersTitle => 'बिके हुए ऑर्डर';

  @override
  String get soldOrdersEmpty => 'आपने अभी तक कुछ नहीं बेचा है';

  @override
  String soldOrdersBoughtBy(String name) {
    return 'खरीदार: $name';
  }

  @override
  String get notifOrderAwaitingPickupBody => 'आपका ऑर्डर कूरियर के पिकअप का इंतज़ार कर रहा है';

  @override
  String get notifOrderCancelledBody => 'आपका ऑर्डर रद्द कर दिया गया';

  @override
  String get notifOrderReturnedBody => 'आपका सामान विक्रेता को वापस भेजा जा रहा है';

  @override
  String orderCourierLine(String courier, String awb) {
    return '$courier · AWB $awb';
  }

  @override
  String get trackingRescheduleDelivery => 'डिलीवरी का समय बदलें';

  @override
  String get rescheduleTitle => 'डिलीवरी का समय बदलें';

  @override
  String get rescheduleReasonUnavailable => 'कूरियर आपसे संपर्क नहीं कर सका';

  @override
  String get rescheduleReasonAddress => 'कूरियर को आपका पता नहीं मिला';

  @override
  String get rescheduleReasonRefused => 'डिलीवरी लेने से मना किया गया';

  @override
  String get rescheduleReasonOther => 'डिलीवरी का प्रयास विफल रहा';

  @override
  String get rescheduleFinalAttempt => 'यह डिलीवरी का आपका आखिरी प्रयास है';

  @override
  String rescheduleRespondBy(String time) {
    return '$time तक नई तारीख चुनें, नहीं तो कूरियर अगले कार्य-दिवस फिर कोशिश करेगा';
  }

  @override
  String get rescheduleSelectDate => 'तारीख चुनें';

  @override
  String get rescheduleSelectSlot => 'पसंदीदा समय';

  @override
  String get rescheduleSlotHint => 'कूरियर इसी समय आने की कोशिश करेगा';

  @override
  String get rescheduleAddressTitle => 'डिलीवरी का पता';

  @override
  String get rescheduleAddressLocked =>
      'शहर और पिनकोड यहाँ नहीं बदले जा सकते। कहीं और डिलीवरी के लिए सहायता से संपर्क करें';

  @override
  String get rescheduleLine2 => 'फ़्लैट, मंज़िल या इमारत (वैकल्पिक)';

  @override
  String get rescheduleLandmark => 'लैंडमार्क (वैकल्पिक)';

  @override
  String get reschedulePhone => 'कूरियर के लिए फ़ोन (वैकल्पिक)';

  @override
  String get reschedulePhoneInvalid => '10 अंकों का मोबाइल नंबर डालें';

  @override
  String get rescheduleConfirm => 'नई तारीख की पुष्टि करें';

  @override
  String get rescheduleDoneTitle => 'डिलीवरी का समय बदल गया';

  @override
  String rescheduleDoneEta(String date) {
    return '$date को पहुँचने की उम्मीद';
  }

  @override
  String get rescheduleTrackOrder => 'ऑर्डर ट्रैक करें';

  @override
  String get rescheduleClosed => 'चुनने का समय निकल गया। कूरियर अपने आप फिर कोशिश करेगा';

  @override
  String get rescheduleMaxAttempts => 'सामान विक्रेता को लौटा दिया गया। रिफंड शुरू हो गया है';

  @override
  String get rescheduleNotFound => 'यह ऑर्डर नहीं मिला';

  @override
  String get rescheduleLoadFailed => 'डिलीवरी के विकल्प लोड नहीं हो सके। फिर से कोशिश करें';

  @override
  String get rescheduleErrorInvalidTime => 'चुना गया समय उपलब्ध नहीं है';

  @override
  String get rescheduleErrorUnavailable => 'कूरियर से संपर्क नहीं हो सका। फिर से कोशिश करें';

  @override
  String get notifDeliveryFailedTitle => 'डिलीवरी का प्रयास विफल रहा';

  @override
  String notifDeliveryFailedBody(String time) {
    return 'डिलीवरी का प्रयास विफल रहा। $time तक नया समय चुनें';
  }

  @override
  String get notifDeliveryReturningTitle => 'सामान विक्रेता को लौटा दिया गया';

  @override
  String get notifDeliveryReturningBody => 'सामान विक्रेता को लौटा दिया गया। रिफंड शुरू हो गया है';

  @override
  String get notifDeliveryReturningSellerTitle => 'आपका सामान वापस आ रहा है';

  @override
  String get notifDeliveryReturningSellerBody =>
      'कूरियर सामान डिलीवर नहीं कर सका और उसे आपको लौटा रहा है';

  @override
  String get notifReturnDeliveredTitle => 'आपका सामान आपके पास वापस आ गया है';

  @override
  String get notifReturnDeliveredBody => 'कूरियर ने आपका सामान लौटा दिया है';

  @override
  String get notifRefundInitiatedTitle => 'रिफंड शुरू हो गया';

  @override
  String notifRefundInitiatedBody(String amount) {
    return '₹$amount का रिफंड शुरू हो गया है। 5 से 7 कार्य-दिवसों में मिलने की उम्मीद करें';
  }

  @override
  String get photoSearchTitle => 'AI फ़ोटो खोज';

  @override
  String get photoSearchPremium => 'प्रीमियम';

  @override
  String get photoSearchFindTitle => 'मिलती-जुलती चीज़ें खोजें';

  @override
  String get photoSearchFindBody =>
      'किसी चीज़ की फ़ोटो लें या चुनें, हम उससे मिलती लिस्टिंग खोजेंगे।';

  @override
  String get photoSearchUseCamera => 'कैमरा इस्तेमाल करें';

  @override
  String get photoSearchChooseGallery => 'गैलरी से चुनें';

  @override
  String get photoSearchBenefitRead => 'AI आपकी फ़ोटो में दिख रही चीज़ पहचानता है';

  @override
  String get photoSearchBenefitRank => 'मिलान स्कोर के अनुसार क्रम';

  @override
  String get photoSearchBenefitPrivate => 'आपकी फ़ोटो रखी नहीं जाती';

  @override
  String photoSearchRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आज $count फ़ोटो खोज बाकी',
      one: 'आज 1 फ़ोटो खोज बाकी',
      zero: 'आज कोई फ़ोटो खोज बाकी नहीं',
    );
    return '$_temp0';
  }

  @override
  String get photoSearchPreviewTitle => 'पूर्वावलोकन';

  @override
  String get photoSearchPreviewLabel => 'आपकी फ़ोटो';

  @override
  String get photoSearchPreviewHint =>
      'देख लें कि चीज़ साफ़ हो, अच्छी रोशनी में हो और फ़्रेम में पूरी भरी हो।';

  @override
  String get photoSearchRetake => 'दोबारा लें';

  @override
  String get photoSearchUsePhoto => 'यह फ़ोटो लें';

  @override
  String get photoSearchUploading => 'फ़ोटो अपलोड हो रही है…';

  @override
  String get photoSearchAnalysing => 'आपकी फ़ोटो देखी जा रही है…';

  @override
  String get photoSearchAnalysingBody =>
      'चीज़ पहचानकर लिस्टिंग से मिलाई जा रही है। इसमें आम तौर पर कुछ सेकंड लगते हैं।';

  @override
  String get photoSearchCancel => 'रद्द करें';

  @override
  String get photoSearchResultsTitle => 'खोज के नतीजे';

  @override
  String photoSearchFound(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count मिलती-जुलती चीज़ें मिलीं',
      one: '1 मिलती-जुलती चीज़ मिली',
    );
    return '$_temp0';
  }

  @override
  String get photoSearchChipsTitle => 'हमने क्या देखा — बदलने के लिए टैप करें';

  @override
  String photoSearchChipUnsure(String value) {
    return '$value ?';
  }

  @override
  String photoSearchChipEditUnsure(String label, String value) {
    return '$label $value, पक्का नहीं। बदलें';
  }

  @override
  String photoSearchChipEdit(String label, String value) {
    return '$label $value। बदलें';
  }

  @override
  String photoSearchChipRemoveNamed(String label, String value) {
    return '$label $value हटाएँ';
  }

  @override
  String get photoSearchNewPhoto => 'नई फ़ोटो खोज';

  @override
  String get photoSearchUpdating => 'नतीजे बदले जा रहे हैं';

  @override
  String get photoSearchMultipleItems => 'हमने मुख्य चीज़ खोजी है। बदलने के लिए चिप बदलें।';

  @override
  String get photoSearchScreenshot =>
      'यह स्क्रीनशॉट लगता है। चीज़ की फ़ोटो से बेहतर मिलान हो सकता है।';

  @override
  String get photoSearchChipsDropped =>
      'कुछ जानकारी नई श्रेणी से मेल नहीं खाती थी, इसलिए हटा दी गई।';

  @override
  String get photoSearchSimilar => 'मिलती-जुलती चीज़ें दिखाई जा रही हैं';

  @override
  String get photoSearchLowConfidence => 'नतीजों का मिलान कम है। अपनी खोज सुधारें';

  @override
  String get photoSearchNoHighMatches =>
      'कोई करीबी मिलान नहीं मिला। मिलती-जुलती श्रेणियाँ दिखाई जा रही हैं';

  @override
  String photoSearchMatchPercent(int percent) {
    return '$percent% मिलान';
  }

  @override
  String photoSearchMatchSpoken(int percent) {
    return '$percent प्रतिशत मिलान';
  }

  @override
  String get photoSearchBestMatch => 'सबसे अच्छा मिलान';

  @override
  String get photoSearchPartialMatch => 'आंशिक मिलान';

  @override
  String get photoSearchCategorySheetTitle => 'आप क्या ढूँढ रहे हैं?';

  @override
  String get photoSearchCategorySheetBody =>
      'सही श्रेणी चुनें, हम फिर से खोजेंगे। इससे कोई और फ़ोटो खोज खर्च नहीं होती।';

  @override
  String photoSearchSure(int percent) {
    return '$percent% पक्का';
  }

  @override
  String get photoSearchOtherCategory => 'दूसरी श्रेणी चुनें…';

  @override
  String get photoSearchSearchAgain => 'फिर से खोजें';

  @override
  String get photoSearchRemoveChip => 'यह चिप हटाएँ';

  @override
  String photoSearchAttributeSheetBody(String value) {
    return 'हमने इसे $value पढ़ा। गलत लगे तो दूसरा मान चुनें।';
  }

  @override
  String get photoSearchNoOptions => 'चुनने के लिए और मान नहीं हैं। आप यह चिप हटा सकते हैं।';

  @override
  String get photoSearchOptionsFailed => 'मान लोड नहीं हो सके। फिर कोशिश करें';

  @override
  String get photoSearchApply => 'लागू करें';

  @override
  String get photoSearchEditRefused => 'इस बदलाव से खोज नहीं हो सकती। दूसरा मान आज़माएँ';

  @override
  String get photoSearchNoResultsTitle => 'कोई मिलती-जुलती चीज़ नहीं मिली';

  @override
  String get photoSearchNoResultsBody =>
      'कोई मिलती-जुलती चीज़ नहीं मिली। दूसरी फ़ोटो आज़माएँ या खुद ब्राउज़ करें';

  @override
  String get photoSearchPropertyBody => 'प्रॉपर्टी की खोज शब्दों से होती है';

  @override
  String get photoSearchTakeAnother => 'दूसरी फ़ोटो लें';

  @override
  String get photoSearchBrowseCategories => 'श्रेणियाँ देखें';

  @override
  String get photoSearchWithWords => 'शब्दों से खोजें';

  @override
  String get photoSearchUnclearTitle => 'फ़ोटो की गुणवत्ता बहुत कम है। साफ़ फ़ोटो आज़माएँ';

  @override
  String get photoSearchTipLight => 'अच्छी रोशनी रखें';

  @override
  String get photoSearchTipFrame => 'पूरी चीज़ फ़्रेम में रखें';

  @override
  String get photoSearchTipSteady => 'हाथ स्थिर रखें, धुंधलापन न आने दें';

  @override
  String get photoSearchNotCharged => 'इसमें कोई फ़ोटो खोज खर्च नहीं हुई';

  @override
  String get photoSearchRetakePhoto => 'फ़ोटो दोबारा लें';

  @override
  String get photoSearchTooLargeTitle => 'फ़ोटो का आकार 10MB से कम होना चाहिए';

  @override
  String get photoSearchTooLargeBody => 'छोटी फ़ोटो चुनें, या कैमरे से नई लें।';

  @override
  String get photoSearchInvalidTitle => 'यह फ़ाइल सही फ़ोटो नहीं है';

  @override
  String get photoSearchChooseAnother => 'दूसरी फ़ोटो चुनें';

  @override
  String get photoSearchTakeNew => 'नई फ़ोटो लें';

  @override
  String get photoSearchUnavailableTitle => 'फ़ोटो खोज अभी उपलब्ध नहीं है। शब्दों से खोजें।';

  @override
  String get photoSearchTryAgain => 'फिर कोशिश करें';

  @override
  String get photoSearchInappropriateTitle => 'फ़ोटो सामग्री नीति के खिलाफ़ है';

  @override
  String get photoSearchInappropriateBody => 'कृपया उस चीज़ की फ़ोटो लें जिसे आप ढूँढना चाहते हैं।';

  @override
  String get photoSearchCharged => 'यह खोज आज की सीमा में गिनी गई';

  @override
  String get photoSearchExpiredTitle => 'यह खोज समाप्त हो गई है। फ़ोटो दोबारा लें।';

  @override
  String get photoSearchInactiveTitle => 'आपका खाता अभी फ़ोटो खोज इस्तेमाल नहीं कर सकता';

  @override
  String get photoSearchGoHome => 'होम पर जाएँ';

  @override
  String get photoSearchCameraDeniedTitle => 'कैमरे की अनुमति दें';

  @override
  String get photoSearchCameraDeniedBody =>
      'आप जो चीज़ ढूँढना चाहते हैं उसकी फ़ोटो लेने के लिए JustQlic को कैमरा चाहिए। आप गैलरी से भी फ़ोटो चुन सकते हैं।';

  @override
  String get photoSearchGalleryDeniedTitle => 'फ़ोटो की अनुमति दें';

  @override
  String get photoSearchGalleryDeniedBody =>
      'फ़ोटो से खोजने के लिए JustQlic को आपकी फ़ोटो चाहिए। आप कैमरे से भी फ़ोटो ले सकते हैं।';

  @override
  String get photoSearchOpenSettings => 'सेटिंग खोलें';

  @override
  String get photoSearchPremiumTitle => 'फ़ोटो खोज एक प्रीमियम सुविधा है';

  @override
  String get photoSearchPremiumBody => 'फ़ोटो खोज के लिए प्रीमियम लें';

  @override
  String get photoSearchLimitTitle => 'आज की फ़ोटो खोज पूरी हो गई';

  @override
  String get photoSearchLimitBody => 'रोज़ की फ़ोटो खोज सीमा पूरी हुई। ज़्यादा के लिए अपग्रेड करें';

  @override
  String get photoSearchLimitReset => 'आपकी खोजें आधी रात (IST) को फिर मिलेंगी';

  @override
  String get photoSearchSubscriptionTitle => 'आपकी सदस्यता समाप्त हो गई है';

  @override
  String get photoSearchSubscriptionBody =>
      'आपकी सदस्यता समाप्त हो गई है। जारी रखने के लिए नवीनीकरण करें';

  @override
  String get photoSearchUpgrade => 'प्रीमियम लें';

  @override
  String get photoSearchRenew => 'प्लान नवीनीकरण करें';

  @override
  String get photoSearchMaybeLater => 'बाद में';

  @override
  String get premiumPlansTitle => 'प्रीमियम प्लान';

  @override
  String get premiumPlansBody => 'प्रीमियम प्लान जल्द आ रहे हैं।';

  @override
  String get photoSearchCategoryField => 'श्रेणी';
}
