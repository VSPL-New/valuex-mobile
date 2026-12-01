import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../../payment/domain/payment_checkout.dart';
import '../domain/checkout.dart';

/// Checkout and its payment (US-021). Failures surface as `ApiError`; the screens map the codes to
/// text. The app sends the cart lines the buyer chose, the terms and a request id, never an amount: the
/// server prices the checkout and charges its own total.
class CheckoutRepository {
  final ApiClient _client;

  CheckoutRepository(this._client);

  /// Starts a checkout for [itemIds] (empty means every payable line). The same [clientRequestId]
  /// gives the same checkout back, so a retry after a lost answer is safe.
  Future<Checkout> start({
    required List<String> itemIds,
    required bool termsAccepted,
    required String clientRequestId,
  }) =>
      _client.post<Checkout>(
        ApiConstants.checkouts,
        data: {
          'itemIds': itemIds,
          'termsAccepted': termsAccepted,
          'clientRequestId': clientRequestId,
        },
        parse: (json) => Checkout.fromJson(json as Map<String, dynamic>),
      );

  Future<Checkout> get(String checkoutId) => _client.get<Checkout>(
        ApiConstants.checkout(checkoutId),
        parse: (json) => Checkout.fromJson(json as Map<String, dynamic>),
      );

  /// The gateway order for this checkout, for the first try and for paying again after a failure.
  /// While a payment is open the server hands back the same one.
  Future<CheckoutRequest> createPayment(String checkoutId) => _client.post<CheckoutRequest>(
        ApiConstants.checkoutPayment(checkoutId),
        parse: (json) => CheckoutRequest.fromJson(json as Map<String, dynamic>),
      );

  /// Gives the checkout up; the lines stay in the cart. Refused once it is paid.
  Future<void> cancel(String checkoutId) =>
      _client.post<void>(ApiConstants.checkoutCancel(checkoutId));

  /// Confirms a checkout whose lines are all Pay at Pickup (US-022): nothing is paid online and the server
  /// makes the orders. Calling it again gives the same answer.
  Future<Checkout> confirm(String checkoutId) => _client.post<Checkout>(
        ApiConstants.checkoutConfirm(checkoutId),
        parse: (json) => Checkout.fromJson(json as Map<String, dynamic>),
      );
}

final checkoutRepositoryProvider =
    Provider<CheckoutRepository>((ref) => CheckoutRepository(ref.watch(apiClientProvider)));
