import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/soft_card.dart';
import '../../../../l10n/app_localizations.dart';

/// The money block of the summary: item price(s), shipping when something is delivered, the platform
/// fee only when it is above zero, and the total. When some items are paid at pickup (US-022) the total
/// splits into what is paid now and what is paid to the seller at pickup. Each row is read as one sentence.
class CheckoutTotals extends StatelessWidget {
  final num itemsTotal;
  final num shippingTotal;
  final bool showShipping;
  final num buyerFee;

  /// What is paid online: the Pay Now items.
  final num grandTotal;

  /// What is paid to the sellers at pickup; zero when nothing is.
  final num payAtPickupTotal;

  const CheckoutTotals({
    super.key,
    required this.itemsTotal,
    required this.shippingTotal,
    required this.showShipping,
    required this.buyerFee,
    required this.grandTotal,
    this.payAtPickupTotal = 0,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final split = payAtPickupTotal > 0;
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            header: true,
            child: Text(l10n.checkoutSummaryTitle, style: AppTextStyles.sectionTitle),
          ),
          const SizedBox(height: AppSpacing.sm),
          _Row(label: l10n.checkoutRowItems, amount: itemsTotal),
          if (showShipping) _Row(label: l10n.checkoutRowShipping, amount: shippingTotal),
          if (buyerFee > 0) _Row(label: l10n.checkoutRowFee, amount: buyerFee),
          const Divider(height: AppSpacing.lg, color: AppColors.brandBorder),
          if (split) ...[
            _Row(label: l10n.checkoutRowPayNow, amount: grandTotal, strong: true),
            _Row(label: l10n.checkoutRowPayAtPickup, amount: payAtPickupTotal),
          ] else
            _Row(label: l10n.checkoutRowTotal, amount: grandTotal, strong: true),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final num amount;
  final bool strong;

  const _Row({required this.label, required this.amount, this.strong = false});

  @override
  Widget build(BuildContext context) {
    final style = strong
        ? AppTextStyles.sectionTitle
        : AppTextStyles.bodySecondary.copyWith(color: AppColors.brandForeground);
    final value = Formatters.money(amount);
    return Semantics(
      container: true,
      label: '$label, $value',
      excludeSemantics: true,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: Text(label, style: style)),
            const SizedBox(width: AppSpacing.sm),
            Text(value, style: style.copyWith(fontWeight: FontWeight.w700)),
          ],
        ),
      ),
    );
  }
}
