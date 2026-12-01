import '../../../core/network/api_error.dart';
import '../../../l10n/app_localizations.dart';
import '../../cart/presentation/cart_error_messages.dart';
import '../domain/checkout.dart';

/// Text for a refused or failed checkout or payment (US-021 error scenarios). A code checkout does not
/// know falls back to the cart texts (price changed, item unavailable, shipping changed, ...), then to
/// the network and server texts.
String checkoutErrorMessage(AppLocalizations l10n, Object error) {
  if (error is ApiError) {
    return switch (error.code) {
      Checkout.paymentFailedCode => l10n.checkoutErrorPaymentFailed,
      Checkout.insufficientBalance => l10n.checkoutErrorInsufficientBalance,
      'ERROR_PAYMENT_TIMEOUT' => l10n.checkoutErrorTimeout,
      'ERROR_GATEWAY_UNAVAILABLE' => l10n.checkoutErrorGatewayUnavailable,
      'ERROR_CHECKOUT_NOT_FOUND' => l10n.checkoutErrorNotFound,
      'ERROR_CHECKOUT_NOTHING_TO_PAY' => l10n.checkoutErrorNothingToPay,
      'ERROR_CHECKOUT_PAYMENT_REQUIRED' => l10n.checkoutErrorPaymentRequired,
      'ERROR_DELIVERY_NOT_CHOSEN' => l10n.checkoutErrorDeliveryNotChosen,
      'ERROR_CHECKOUT_IN_PROGRESS' => l10n.checkoutErrorInProgress,
      'ERROR_CHECKOUT_ALREADY_PAID' => l10n.checkoutErrorAlreadyPaid,
      'ERROR_CHECKOUT_CLOSED' => l10n.checkoutErrorClosed,
      'ERROR_CHECKOUT_UNAVAILABLE' => l10n.cartCheckoutSoon,
      _ => cartErrorMessage(l10n, error),
    };
  }
  return cartErrorMessage(l10n, error);
}

/// The text for a failed payment's reason (`lastFailureReason`); anything else reads as a general failure.
String paymentFailureMessage(AppLocalizations l10n, String? reason) => switch (reason) {
      Checkout.insufficientBalance => l10n.checkoutErrorInsufficientBalance,
      _ => l10n.checkoutErrorPaymentFailed,
    };
