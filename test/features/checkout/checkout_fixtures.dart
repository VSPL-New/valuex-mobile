import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/checkout/data/checkout_repository.dart';
import 'package:valuex_mobile/features/checkout/domain/checkout.dart';
import 'package:valuex_mobile/features/payment/data/payment_repository.dart';
import 'package:valuex_mobile/features/payment/domain/payment_checkout.dart';
import 'package:valuex_mobile/features/payment/domain/payment_status.dart';
import 'package:valuex_mobile/features/payment/presentation/payment_flow.dart';

class MockCheckoutRepository extends Mock implements CheckoutRepository {}

class MockPaymentRepository extends Mock implements PaymentRepository {}

/// A payment flow the tests drive: it answers with [result] (or throws [error]) and counts its starts.
class FakePaymentFlow extends Fake implements PaymentFlow {
  PaymentResult result;
  Object? error;
  int started = 0;

  /// When set, a start waits for it, so a test can tap again while a payment is running.
  Completer<void>? gate;

  FakePaymentFlow({this.result = PaymentResult.confirmed, this.error});

  @override
  Future<PaymentResult> start(BuildContext context, CheckoutRequest request) async {
    started++;
    await gate?.future;
    if (error != null) throw error!;
    return result;
  }
}

/// Stands in for a mounted [BuildContext] where the fake flow never reads it.
class FakeContext extends Fake implements BuildContext {
  @override
  bool get mounted => true;
}

final DateTime checkoutServerTime = DateTime.utc(2026, 11, 30, 10);

const CheckoutRequest checkoutPaymentRequest = CheckoutRequest(
  paymentId: 'p1',
  orderId: 'gw-1',
  amount: 2160,
  currency: 'INR',
  publicKey: 'mock_public_key',
);

Map<String, dynamic> checkoutLineJson(
  String itemId, {
  String title = 'Hero phone',
  String seller = 'Asha K',
  num price = 1000,
  num shipping = 60,
  String mode = 'DELIVERY',
  String outcome = 'PENDING',
  String? orderId,
  String? orderNumber,
  bool payNow = true,
}) =>
    {
      'itemId': itemId,
      'listingId': 'l-$itemId',
      'title': title,
      'imageUrl': null,
      'sellerName': seller,
      'price': price,
      'shippingCost': shipping,
      'deliveryMode': mode,
      'paymentOption': payNow ? 'PAY_NOW' : 'PAY_AT_PICKUP',
      'payNow': payNow,
      'outcome': outcome,
      'orderId': orderId,
      'orderNumber': orderNumber,
    };

/// A checkout as the server sends it; the totals follow from [lines] and [fee]. The Pay at Pickup
/// lines are not part of what is paid online (`grandTotal`), only of `payAtPickupTotal`.
Map<String, dynamic> checkoutJson({
  String id = 'c1',
  String status = 'CHECKOUT_STARTED',
  List<Map<String, dynamic>>? lines,
  num fee = 0,
  String? paymentId,
  String? lastFailure,
  int attempts = 0,
  Duration deadlineIn = const Duration(minutes: 15),
}) {
  final all = lines ?? [checkoutLineJson('i1', price: 1000, shipping: 60)];
  num sum(String key) => all.fold<num>(0, (total, line) => total + (line[key] as num));
  final items = sum('price');
  final shipping = sum('shippingCost');
  final atPickup = all.where((line) => line['payNow'] == false).fold<num>(
      0, (total, line) => total + (line['price'] as num) + (line['shippingCost'] as num));
  return {
    'checkoutId': id,
    'status': status,
    'deadlineAt': checkoutServerTime.add(deadlineIn).toIso8601String(),
    'serverTime': checkoutServerTime.toIso8601String(),
    'attemptsUsed': attempts,
    'paymentId': paymentId,
    'lastFailureReason': lastFailure,
    'summary': {
      'lines': all,
      'itemsTotal': items,
      'shippingTotal': shipping,
      'buyerFee': fee,
      'payNowTotal': items + shipping + fee - atPickup,
      'payAtPickupTotal': atPickup,
      'grandTotal': items + shipping + fee - atPickup,
    },
  };
}

Checkout checkoutOf({
  String id = 'c1',
  String status = 'CHECKOUT_STARTED',
  List<Map<String, dynamic>>? lines,
  num fee = 0,
  String? paymentId,
  String? lastFailure,
  Duration deadlineIn = const Duration(minutes: 15),
}) =>
    Checkout.fromJson(checkoutJson(
      id: id,
      status: status,
      lines: lines,
      fee: fee,
      paymentId: paymentId,
      lastFailure: lastFailure,
      deadlineIn: deadlineIn,
    ));

/// Two paid lines with their orders, as the server sends them once the orders exist.
List<Map<String, dynamic>> orderedLines() => [
      checkoutLineJson('i1',
          outcome: 'ORDERED', orderId: 'o1', orderNumber: 'VX-100', price: 1000, shipping: 60),
      checkoutLineJson('i2',
          title: 'Old sofa',
          seller: 'Ravi',
          mode: 'SELF_PICKUP',
          outcome: 'ORDERED',
          orderId: 'o2',
          orderNumber: 'VX-101',
          price: 1100,
          shipping: 0),
    ];

PaymentStatus paymentStatusOf(String status) =>
    PaymentStatus(paymentId: 'p1', status: status, amount: 2160, currency: 'INR');

ApiError checkoutRefusal(
  String code, {
  int status = 409,
  Map<String, String> details = const {},
}) =>
    ApiError(
      type: ApiErrorType.business,
      message: 'server words',
      code: code,
      statusCode: status,
      details: details,
    );
