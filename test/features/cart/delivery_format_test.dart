import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/features/cart/domain/delivery.dart';
import 'package:valuex_mobile/features/cart/presentation/delivery_format.dart';
import 'package:valuex_mobile/l10n/app_localizations.dart';

void main() {
  Future<AppLocalizations> pump(WidgetTester tester, {Locale locale = const Locale('en')}) async {
    late AppLocalizations l10n;
    await tester.pumpWidget(MaterialApp(
      locale: locale,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Builder(builder: (context) {
        l10n = AppLocalizations.of(context);
        return const SizedBox();
      }),
    ));
    return l10n;
  }

  BuildContext contextOf(WidgetTester tester) => tester.element(find.byType(SizedBox));

  group('deliverySummary', () {
    testWidgets('is empty until a way is chosen', (tester) async {
      final l10n = await pump(tester);

      expect(deliverySummary(contextOf(tester), l10n, CartDelivery.none), isNull);
    });

    testWidgets('names the courier when one was picked (US-122)', (tester) async {
      final l10n = await pump(tester);

      final text = deliverySummary(
        contextOf(tester),
        l10n,
        CartDelivery(
          mode: DeliveryMode.delivery,
          shippingCost: 75,
          shippingEta: DateTime(2026, 11, 25),
          courierName: 'Xpressbees',
        ),
      );

      expect(text, 'Delivery by Xpressbees, ₹75, by Nov 25');
    });

    testWidgets('keeps the plain delivery line when there is no courier name', (tester) async {
      final l10n = await pump(tester);

      for (final courier in [null, '']) {
        final text = deliverySummary(
          contextOf(tester),
          l10n,
          CartDelivery(
            mode: DeliveryMode.delivery,
            shippingCost: 60,
            shippingEta: DateTime(2026, 11, 25),
            courierName: courier,
          ),
        );

        expect(text, 'Delivery, ₹60, by Nov 25', reason: 'courier: $courier');
      }
    });

    testWidgets('leaves the date out when the courier has none', (tester) async {
      final l10n = await pump(tester);

      final text = deliverySummary(
        contextOf(tester),
        l10n,
        const CartDelivery(mode: DeliveryMode.delivery, shippingCost: 60, courierName: 'Ecom'),
      );

      expect(text, startsWith('Delivery by Ecom, ₹60'));
    });

    testWidgets('says self-pickup with how it is paid', (tester) async {
      final l10n = await pump(tester);

      expect(
        deliverySummary(contextOf(tester), l10n, const CartDelivery(mode: DeliveryMode.selfPickup)),
        'Self-pickup, pay now',
      );
      expect(
        deliverySummary(
          contextOf(tester),
          l10n,
          const CartDelivery(
              mode: DeliveryMode.selfPickup, paymentOption: PaymentOption.payAtPickup),
        ),
        'Self-pickup, pay at pickup',
      );
    });

    testWidgets('is written in Hindi when the language is Hindi', (tester) async {
      final l10n = await pump(tester, locale: const Locale('hi'));

      final text = deliverySummary(
        contextOf(tester),
        l10n,
        CartDelivery(
          mode: DeliveryMode.delivery,
          shippingCost: 75,
          shippingEta: DateTime(2026, 11, 25),
          courierName: 'Xpressbees',
        ),
      );

      expect(text, contains('Xpressbees'));
      expect(text, isNot(contains('Delivery by')));
    });
  });

  group('deliveryUnavailableText', () {
    testWidgets('tells an item that cannot be sent from a PIN code that is not served',
        (tester) async {
      final l10n = await pump(tester);

      expect(deliveryUnavailableText(l10n, DeliveryOffer.notAvailable),
          'Delivery is not available for this item');
      expect(deliveryUnavailableText(l10n, DeliveryOffer.pinNotServiceable),
          'Delivery is not available to this PIN code. Try another address');
    });

    testWidgets('keeps the seller wording for any other reason', (tester) async {
      final l10n = await pump(tester);

      expect(deliveryUnavailableText(l10n, 'ERROR_NO_DELIVERY_AVAILABLE'),
          "Seller doesn't offer delivery to your location");
      expect(deliveryUnavailableText(l10n, null), "Seller doesn't offer delivery to your location");
    });
  });
}
