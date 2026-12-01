import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/brand_gradient_button.dart';
import '../../../../core/widgets/reservation_timer.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/domain/delivery.dart';
import '../../domain/checkout.dart';
import '../checkout_error_messages.dart';
import '../providers/checkout_notifier.dart';
import 'checkout_line_tile.dart';
import 'checkout_review_view.dart';
import 'checkout_totals.dart';

/// Step two of checkout: the server's summary of the started checkout, the countdown to its deadline,
/// and the Pay button. After a failed payment the reason shows and the button reads Try again until the
/// deadline. While a payment is being confirmed the button is replaced by Check again, so a payment that
/// went through is never paid twice.
class CheckoutPayView extends StatelessWidget {
  final Checkout checkout;
  final CheckoutState state;
  final VoidCallback onPay;
  final VoidCallback onCheckAgain;
  final VoidCallback onCancel;
  final VoidCallback onDeadline;

  const CheckoutPayView({
    super.key,
    required this.checkout,
    required this.state,
    required this.onPay,
    required this.onCheckAgain,
    required this.onCancel,
    required this.onDeadline,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final summary = checkout.summary;
    final error = state.error;
    final failed = state.failureCode;
    final busy = state.isBusy;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              Row(
                children: [
                  const ExcludeSemantics(
                    child: Icon(Icons.schedule, size: 18, color: AppColors.brandMutedText),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Flexible(
                    child: ReservationTimer(
                      validUntil: checkout.deadlineAt,
                      serverTime: checkout.serverTime,
                      onEnded: onDeadline,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              for (final line in summary.lines) ...[
                CheckoutLineTile(
                  title: line.title,
                  imageUrl: line.imageUrl,
                  sellerName: line.sellerName,
                  price: line.price,
                  shippingCost: line.shippingCost,
                  mode: line.deliveryMode,
                  footer: line.payNow
                      ? null
                      : Text(
                          l10n.checkoutPayAtPickupLineNote(Formatters.money(line.amount)),
                          style: AppTextStyles.caption.copyWith(color: AppColors.brandMutedText),
                        ),
                ),
                const SizedBox(height: AppSpacing.sm),
              ],
              CheckoutTotals(
                itemsTotal: summary.itemsTotal,
                shippingTotal: summary.shippingTotal,
                showShipping:
                    summary.lines.any((line) => line.deliveryMode == DeliveryMode.delivery),
                buyerFee: summary.buyerFee,
                grandTotal: summary.grandTotal,
                payAtPickupTotal: summary.payAtPickupTotal,
              ),
              if (checkout.hasPayAtPickup) ...[
                const SizedBox(height: AppSpacing.md),
                CheckoutNotice(message: l10n.cartPayAtPickupBanner),
              ],
              if (failed != null) ...[
                const SizedBox(height: AppSpacing.md),
                CheckoutNotice(message: paymentFailureMessage(l10n, failed)),
              ],
              if (error != null) ...[
                const SizedBox(height: AppSpacing.md),
                CheckoutNotice(message: checkoutErrorMessage(l10n, error)),
              ],
              if (state.confirming) ...[
                const SizedBox(height: AppSpacing.md),
                CheckoutNotice(message: l10n.paymentConfirming, isError: false),
              ],
            ],
          ),
        ),
        CheckoutBottomBar(
          children: [
            if (state.confirming)
              BrandGradientButton(
                label: l10n.checkoutCheckAgain,
                isLoading: busy,
                onPressed: busy ? null : onCheckAgain,
              )
            else
              BrandGradientButton(
                label: failed != null || error != null
                    ? l10n.checkoutTryAgain
                    : checkout.isPickupOnly
                        ? l10n.checkoutConfirmOrder
                        : l10n.checkoutPay(Formatters.money(summary.grandTotal)),
                isLoading: busy,
                onPressed: busy ? null : onPay,
              ),
            TextButton(
              style: TextButton.styleFrom(
                minimumSize: const Size(AppSizes.minTouchTarget, AppSizes.minTouchTarget),
                foregroundColor: AppColors.brandLink,
                textStyle: AppTextStyles.linkSmall,
              ),
              onPressed: busy || state.confirming ? null : onCancel,
              child: Text(l10n.checkoutCancel),
            ),
          ],
        ),
      ],
    );
  }
}
