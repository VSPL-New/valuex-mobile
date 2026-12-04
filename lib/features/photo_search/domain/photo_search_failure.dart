/// The error codes of a photo search (LLD A.9). The app words each one and offers a way on.
class PhotoSearchCodes {
  PhotoSearchCodes._();

  static const String premiumRequired = 'ERROR_PREMIUM_REQUIRED';
  static const String subscriptionExpired = 'ERROR_SUBSCRIPTION_EXPIRED';
  static const String dailyLimit = 'ERROR_DAILY_LIMIT_REACHED';
  static const String tooLarge = 'ERROR_IMAGE_TOO_LARGE';
  static const String invalidImage = 'ERROR_INVALID_IMAGE';
  static const String unclear = 'ERROR_IMAGE_UNCLEAR';
  static const String inappropriate = 'ERROR_INAPPROPRIATE_IMAGE';
  static const String unavailable = 'ERROR_PHOTO_SEARCH_UNAVAILABLE';
  static const String indexUnavailable = 'ERROR_SEARCH_UNAVAILABLE';
  static const String rateLimit = 'RATE_LIMIT_EXCEEDED';
  static const String accountNotActive = 'ACCOUNT_NOT_ACTIVE';
  static const String notFound = 'ERROR_PHOTO_SEARCH_NOT_FOUND';
  static const String expired = 'ERROR_PHOTO_SEARCH_EXPIRED';
  static const String invalidFilters = 'ERROR_INVALID_FILTERS';

  static const Set<String> paywall = {premiumRequired, subscriptionExpired, dailyLimit};

  /// The search itself is gone, so only a new photo helps.
  static const Set<String> gone = {notFound, expired};
}

/// The limits the app checks before uploading (LLD A.8); the server still decides.
class PhotoSearchRules {
  PhotoSearchRules._();

  static const int maxBytes = 10 * 1024 * 1024;
  static const int minSide = 480;

  /// The longest side and JPEG quality of the picture that leaves the phone.
  static const double uploadSide = 1280;
  static const int uploadQuality = 80;

  /// The error code the server would answer with, or null when the photo may be uploaded. Without
  /// a readable size the server decides.
  static String? violation({required int sizeBytes, int? width, int? height}) {
    if (sizeBytes > maxBytes) return PhotoSearchCodes.tooLarge;
    if (width != null && height != null && (width < minSide || height < minSide)) {
      return PhotoSearchCodes.unclear;
    }
    return null;
  }
}
