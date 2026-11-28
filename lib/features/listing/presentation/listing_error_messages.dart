import '../../../core/network/api_error.dart';
import '../../../core/network/api_error_messages.dart';
import '../../../l10n/app_localizations.dart';
import '../../payment/presentation/payment_error_messages.dart';
import 'providers/create_listing_controller.dart';

/// User-facing text for a listing/media backend error code (US-004 error scenarios).
String? listingCodeMessage(AppLocalizations l10n, String? code) {
  return switch (code) {
    'ERROR_MAX_PHOTOS_EXCEEDED' => l10n.sellErrorMaxPhotos,
    'ERROR_INVALID_PHOTO' => l10n.sellErrorInvalidPhoto,
    'ERROR_PHOTO_UPLOAD_FAILED' => l10n.sellErrorUploadFailed,
    'ACCOUNT_NOT_ACTIVE' => l10n.sellErrorNotActive,
    'ERROR_MIN_PHOTOS_REQUIRED' => l10n.sellErrorMinPhotos,
    'ERROR_LISTING_NOT_EDITABLE' => l10n.sellErrorNotEditable,
    'ERROR_LISTING_NOT_DELETABLE' => l10n.sellErrorNotDeletable,
    'ERROR_LISTING_NOT_CLOSABLE' => l10n.sellErrorNotClosable,
    'ERROR_NOT_A_PROPERTY_LISTING' => l10n.sellErrorNotProperty,
    'ERROR_CATEGORY_LOCKED' => l10n.sellErrorCategoryLocked,
    'ERROR_MAIN_PHOTO_CANNOT_BE_DELETED' => l10n.sellErrorMainPhoto,
    'ERROR_CANNOT_DELETE_ACTIVE_ORDER' => l10n.sellErrorActiveOrder,
    'ERROR_TITLE_REQUIRED' => l10n.itemTitleRequired,
    'ERROR_CATEGORY_REQUIRED' => l10n.itemCategoryRequired,
    'ERROR_CONDITION_REQUIRED' => l10n.itemConditionRequired,
    'ERROR_DESCRIPTION_REQUIRED' => l10n.itemDescriptionRequired,
    'ERROR_PRICE_INVALID' => l10n.itemPriceInvalid,
    'ERROR_PRICE_REQUIRED_FOR_INTENT' => l10n.itemPriceRequiredForIntent,
    'ERROR_CONDITION_NOTES_REQUIRED' => l10n.itemConditionNotesRequired,
    'ERROR_NEGOTIABLE_REQUIRED' => l10n.itemNegotiableRequired,
    'ERROR_NO_PURCHASE_OPTION' => l10n.itemPurchaseOptionRequired,
    'ERROR_QUANTITY_INVALID' => l10n.itemQuantityInvalid,
    'ERROR_PACKAGE_REQUIRED' => l10n.itemPackageRequired,
    'ERROR_PACKAGE_WEIGHT_INVALID' => l10n.itemPackageWeightInvalid,
    'ERROR_PACKAGE_SIZE_INVALID' => l10n.itemPackageSizeInvalid,
    'ERROR_ATTRIBUTE_REQUIRED' ||
    'ERROR_ATTRIBUTE_INVALID' ||
    'ERROR_ATTRIBUTE_NOT_ALLOWED' =>
      l10n.itemAttributeError,
    'CATEGORY_NOT_FOUND' ||
    'ERROR_CATEGORY_DISABLED' ||
    'ERROR_CATEGORY_NOT_LEAF' =>
      l10n.itemCategoryUnavailable,
    'AADHAAR_VERIFICATION_REQUIRED' => l10n.homeSellAadhaarRequired,
    'ERROR_AI_SERVICE_UNAVAILABLE' => l10n.sellAiUnavailable,
    'ERROR_RESTRICTED_ITEM' => l10n.restrictedErrorItem,
    'ERROR_ACCOUNT_SUSPENDED' => l10n.restrictedErrorSuspended,
    'LISTING_UNDER_REVIEW' => l10n.restrictedErrorUnderReview,
    'ERROR_APPEAL_ALREADY_SUBMITTED' => l10n.restrictedErrorAppealDone,
    'ERROR_INCOMPLETE_LISTING' => l10n.sellErrorIncomplete,
    'ERROR_MAX_LISTINGS_REACHED' => l10n.sellErrorMaxListings,
    'ERROR_PLAN_SELECTION_NOT_ALLOWED' || 'PLAN_NOT_FOUND' => l10n.planErrorNotAvailable,
    _ => paymentCodeMessage(l10n, code),
  };
}

String listingErrorMessage(AppLocalizations l10n, Object? error) {
  if (error is ApiError) {
    return listingCodeMessage(l10n, error.code) ?? apiErrorMessage(l10n, error);
  }
  return apiErrorMessage(l10n, error ?? Object());
}

String listingNoticeMessage(AppLocalizations l10n, ListingNotice notice) {
  return switch (notice.kind) {
    ListingNoticeKind.maxPhotos => l10n.sellErrorMaxPhotos,
    ListingNoticeKind.invalidPhoto => l10n.sellErrorInvalidPhoto,
    ListingNoticeKind.photoTooLarge => l10n.sellErrorPhotoTooLarge,
    ListingNoticeKind.cameraDenied => l10n.sellErrorCameraDenied,
    ListingNoticeKind.galleryDenied => l10n.sellErrorGalleryDenied,
    ListingNoticeKind.draftFailed ||
    ListingNoticeKind.removeFailed =>
      listingErrorMessage(l10n, notice.error),
  };
}
