import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/features/checkout/presentation/checkout_error_messages.dart';
import 'package:valuex_mobile/l10n/app_localizations_en.dart';
import 'package:valuex_mobile/l10n/app_localizations_hi.dart';

final _en = AppLocalizationsEn();
final _hi = AppLocalizationsHi();

ApiError _error(String? code, {Map<String, String> details = const {}}) => ApiError(
      type: ApiErrorType.business,
      message: 'server words',
      code: code,
      statusCode: 409,
      details: details,
    );

void main() {
  group('error texts', () {
    const exact = {
      'ERROR_PAYMENT_FAILED': 'Payment unsuccessful. Please try again',
      'ERROR_PAYMENT_TIMEOUT': 'Payment timed out. Your cart is still saved',
      'ERROR_GATEWAY_UNAVAILABLE': 'Payment service temporarily unavailable',
      'ERROR_INSUFFICIENT_BALANCE': 'Payment failed due to insufficient funds',
      'ERROR_CHECKOUT_NOT_FOUND': 'This checkout was not found',
      'ERROR_CHECKOUT_NOTHING_TO_PAY': 'Nothing to pay online. Confirm your order instead',
      'ERROR_CHECKOUT_PAYMENT_REQUIRED': 'This checkout needs an online payment',
      'ERROR_SELLER_DISABLED_PAY_AT_PICKUP': 'Seller requires advance payment',
      'ERROR_DELIVERY_NOT_CHOSEN': 'Choose how to receive each item',
      'ERROR_CHECKOUT_UNAVAILABLE': 'Checkout is coming soon',
      'ERROR_CHECKOUT_ALREADY_PAID': 'This checkout is already paid',
      'ERROR_CHECKOUT_CLOSED': 'This checkout is closed. Your cart is still saved',
    };

    test('use the exact English words of the story and the API contract', () {
      exact.forEach((code, text) {
        expect(checkoutErrorMessage(_en, _error(code)), text, reason: code);
      });
    });

    test('are translated to Hindi', () {
      for (final code in [...exact.keys, 'ERROR_CHECKOUT_IN_PROGRESS']) {
        final hindi = checkoutErrorMessage(_hi, _error(code));
        expect(hindi, isNotEmpty, reason: code);
        expect(hindi, isNot(checkoutErrorMessage(_en, _error(code))), reason: code);
      }
    });

    test('a checkout already open is told', () {
      expect(checkoutErrorMessage(_en, _error('ERROR_CHECKOUT_IN_PROGRESS')),
          'You already have a checkout in progress');
    });

    test('price and availability refusals come from the cart texts', () {
      expect(checkoutErrorMessage(_en, _error('ERROR_PRICE_CHANGED')),
          'Price has changed. Please review');
      expect(checkoutErrorMessage(_en, _error('ERROR_ITEM_UNAVAILABLE')),
          'This item is no longer available');
      expect(checkoutErrorMessage(_en, _error('ERROR_CART_EXPIRED')),
          'Cart item expired. Please add again');
      expect(checkoutErrorMessage(_en, _error('ERROR_ACCEPTANCE_EXPIRED')),
          'Price acceptance expired. Make a new offer');
      expect(
        checkoutErrorMessage(
            _en, _error('ERROR_SHIPPING_CHANGED', details: {'shippingCost': '75'})),
        'Shipping cost has changed to ₹75. Please review',
      );
      expect(checkoutErrorMessage(_en, _error('ERROR_SHIPPING_CHANGED')),
          'Shipping cost has changed. Please review');
    });

    test('anything else reads as a network or general problem', () {
      expect(checkoutErrorMessage(_en, const ApiError(type: ApiErrorType.network, message: 'x')),
          _en.errorUnableToConnect);
      expect(checkoutErrorMessage(_en, StateError('x')), _en.errorSomethingWentWrong);
      expect(checkoutErrorMessage(_en, _error('ERROR_SOMETHING_NEW')), _en.errorSomethingWentWrong);
    });

    test('a failed payment is told by its reason, and an unknown reason is the general one', () {
      expect(paymentFailureMessage(_en, 'ERROR_INSUFFICIENT_BALANCE'),
          'Payment failed due to insufficient funds');
      expect(paymentFailureMessage(_en, 'ERROR_PAYMENT_FAILED'),
          'Payment unsuccessful. Please try again');
      expect(paymentFailureMessage(_en, null), 'Payment unsuccessful. Please try again');
      expect(paymentFailureMessage(_hi, 'ERROR_INSUFFICIENT_BALANCE'),
          _hi.checkoutErrorInsufficientBalance);
    });
  });

  group('screen texts', () {
    test('keep their placeholders in both languages', () {
      expect(_en.checkoutPay('₹1,060'), 'Pay ₹1,060');
      expect(_hi.checkoutPay('₹1,060'), contains('₹1,060'));
      expect(_en.checkoutOrderNumber('VX-1'), 'Order VX-1');
      expect(_hi.checkoutOrderNumber('VX-1'), contains('VX-1'));
      expect(_en.checkoutSoldBy('Asha'), 'Sold by Asha');
      expect(_hi.checkoutSoldBy('Asha'), contains('Asha'));
      expect(_en.checkoutConfirmedSubtitle(1), 'Your order is placed');
      expect(_en.checkoutConfirmedSubtitle(3), 'Your 3 orders are placed');
      expect(_hi.checkoutConfirmedSubtitle(3), contains('3'));
      expect(_hi.checkoutOrdersPending(2), contains('2'));
      expect(_hi.checkoutOrdersPending(1), contains('1'));
      expect(_en.checkoutPayAtPickupLineNote('₹1,000'), 'Pay ₹1,000 to the seller at pickup');
      expect(_hi.checkoutPayAtPickupLineNote('₹1,000'), contains('₹1,000'));
      expect(_en.checkoutConfirmOrder, 'Confirm order');
      expect(_en.checkoutPendingPickupPayment, 'Pending Pickup Payment');
    });
  });

  group('route names', () {
    test('a checkout to review carries its lines, and with none it carries nothing', () {
      expect(RouteNames.checkoutNew(const []), '/checkout/new');
      final uri = Uri.parse(RouteNames.checkoutNew(['a', 'b']));
      expect(uri.path, '/checkout/new');
      expect(uri.queryParameters['items'], 'a,b');
      expect(RouteNames.checkout('c1'), '/checkout/c1');
      expect(RouteNames.checkoutConfirmation('c1'), '/checkout/c1/confirmation');
    });
  });
}
