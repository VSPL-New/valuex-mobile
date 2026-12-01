import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/brand_gradient_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/domain/cart.dart';
import '../../../cart/domain/delivery.dart';
import '../../../cart/presentation/cart_error_messages.dart';
import 'checkout_line_tile.dart';
import 'checkout_totals.dart';

/// A cart line chosen for checkout, with the seller's name for its tile.
typedef ReviewLine = ({CartLine line, String seller});

/// Step one of checkout: the chosen cart lines with what is still to do for each (choose delivery),
/// the totals of the lines that are ready, the terms and the button that starts the checkout. A line
/// set to Pay at Pickup is listed with the "not protected by escrow" warning and its amount is shown as
/// paid at pickup (US-022). Nothing is held or charged until the buyer taps Continue.
class CheckoutReviewView extends StatelessWidget {
  final List<ReviewLine> lines;
  final bool termsAccepted;
  final ValueChanged<bool> onTerms;
  final VoidCallback? onContinue;
  final bool busy;
  final void Function(CartLine line) onChooseDelivery;
  final List<Widget> notices;

  const CheckoutReviewView({
    super.key,
    required this.lines,
    required this.termsAccepted,
    required this.onTerms,
    required this.onContinue,
    required this.busy,
    required this.onChooseDelivery,
    this.notices = const [],
  });

  static bool _paidAtPickup(CartLine line) =>
      line.delivery.paymentOption == PaymentOption.payAtPickup;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ready = [
      for (final entry in lines)
        if (entry.line.readyForCheckout) entry.line
    ];
    final online = ready.where((line) => !_paidAtPickup(line)).toList();
    final atPickup = ready.where(_paidAtPickup).toList();
    final shipping = [
      for (final line in ready)
        if (line.delivery.mode == DeliveryMode.delivery) line.delivery.shippingCost ?? 0,
    ].fold<num>(0, (sum, cost) => sum + cost);
    final items = ready.fold<num>(0, (sum, line) => sum + line.agreedPrice);
    final payAtPickupTotal = atPickup.fold<num>(0, (sum, line) => sum + line.agreedPrice);
    final termsLabel = atPickup.isEmpty
        ? l10n.checkoutTermsLabel
        : online.isEmpty
            ? l10n.checkoutTermsLabelPickup
            : l10n.checkoutTermsLabelMixed;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              for (final entry in lines) ...[
                CheckoutLineTile(
                  title: entry.line.title ?? l10n.cartProblemUnavailable,
                  imageUrl: entry.line.imageUrl,
                  sellerName: entry.seller,
                  price: entry.line.agreedPrice,
                  shippingCost: entry.line.delivery.shippingCost ?? 0,
                  mode: entry.line.delivery.mode,
                  footer: _LineFooter(line: entry.line, onChooseDelivery: onChooseDelivery),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              CheckoutTotals(
                itemsTotal: items,
                shippingTotal: shipping,
                showShipping: ready.any((line) => line.delivery.mode == DeliveryMode.delivery),
                buyerFee: 0,
                grandTotal: items + shipping - payAtPickupTotal,
                payAtPickupTotal: payAtPickupTotal,
              ),
              if (atPickup.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                CheckoutNotice(message: l10n.cartPayAtPickupBanner),
              ],
              const SizedBox(height: AppSpacing.sm),
              CheckboxListTile(
                value: termsAccepted,
                onChanged: busy ? null : (value) => onTerms(value ?? false),
                controlAffinity: ListTileControlAffinity.leading,
                contentPadding: EdgeInsets.zero,
                title: Text(termsLabel, style: AppTextStyles.bodySecondary),
              ),
              for (final notice in notices) ...[
                const SizedBox(height: AppSpacing.sm),
                notice,
              ],
            ],
          ),
        ),
        CheckoutBottomBar(
          children: [
            BrandGradientButton(
              label: ready.isNotEmpty && online.isEmpty
                  ? l10n.checkoutContinueToConfirm
                  : l10n.checkoutContinue,
              isLoading: busy,
              onPressed: onContinue,
            ),
          ],
        ),
      ],
    );
  }
}

class _LineFooter extends StatelessWidget {
  final CartLine line;
  final void Function(CartLine line) onChooseDelivery;

  const _LineFooter({required this.line, required this.onChooseDelivery});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final problem = !line.status.payable
        ? (cartProblemText(l10n, line.problem) ?? l10n.cartProblemUnavailable)
        : cartProblemText(l10n, line.problem);
    final note = problem ?? (line.delivery.chosen ? null : l10n.checkoutErrorDeliveryNotChosen);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (note != null)
          Text(note, style: AppTextStyles.caption.copyWith(color: AppColors.brandError)),
        if (line.status.payable)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: TextButton.icon(
              style: TextButton.styleFrom(
                minimumSize: const Size(AppSizes.minTouchTarget, AppSizes.minTouchTarget),
                foregroundColor: AppColors.brandLink,
                textStyle: AppTextStyles.linkSmall,
              ),
              onPressed: () => onChooseDelivery(line),
              icon: const Icon(Icons.local_shipping_outlined, size: 18),
              label: Text(
                line.delivery.chosen
                    ? l10n.cartDeliveryChangeButton
                    : l10n.cartDeliveryChooseButton,
              ),
            ),
          ),
      ],
    );
  }
}

/// The pinned area under the checkout screens: buttons with a top edge, above the system bar.
class CheckoutBottomBar extends StatelessWidget {
  final List<Widget> children;

  const CheckoutBottomBar({super.key, required this.children});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.brandSurface,
        border: Border(top: BorderSide(color: AppColors.brandBorder)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: children,
          ),
        ),
      ),
    );
  }
}
