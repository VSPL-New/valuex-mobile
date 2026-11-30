import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/soft_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../cart/domain/delivery.dart';

/// A small item photo, with a plain tile when there is none. Decorative, so hidden from screen readers.
class CheckoutThumb extends StatelessWidget {
  static const double size = 56;

  final String? url;

  const CheckoutThumb({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      width: size,
      height: size,
      color: AppColors.brandSurfaceTint,
      child: const Icon(Icons.image_outlined, color: AppColors.brandMutedText),
    );
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: url == null
            ? placeholder
            : Image.network(
                url!,
                width: size,
                height: size,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stack) => placeholder,
              ),
      ),
    );
  }
}

/// One item in the checkout summary: photo, title, seller, what it costs with its shipping. [footer] holds
/// what the buyer still has to do for this line (review step).
class CheckoutLineTile extends StatelessWidget {
  final String title;
  final String? imageUrl;
  final String sellerName;
  final num price;
  final num shippingCost;
  final DeliveryMode? mode;
  final Widget? footer;

  const CheckoutLineTile({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.sellerName,
    required this.price,
    required this.shippingCost,
    required this.mode,
    this.footer,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final amount = Formatters.money(price + shippingCost);
    final delivery = switch (mode) {
      DeliveryMode.delivery => l10n.cartDeliveryCost(Formatters.money(shippingCost)),
      DeliveryMode.selfPickup => l10n.cartDeliveryOptionPickup,
      null => null,
    };
    return SoftCard(
      radius: AppRadius.lg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            container: true,
            label: [
              l10n.checkoutLineLabel(title, amount, sellerName),
              if (delivery != null) delivery
            ].join('. '),
            excludeSemantics: true,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CheckoutThumb(url: imageUrl),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.cardTitle.copyWith(color: AppColors.brandForeground),
                      ),
                      Text(
                        l10n.checkoutSoldBy(sellerName),
                        style: AppTextStyles.caption.copyWith(color: AppColors.brandMutedText),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        Formatters.money(price),
                        style: AppTextStyles.bodySecondary.copyWith(
                          color: AppColors.brandForeground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      if (delivery != null)
                        Text(
                          delivery,
                          style: AppTextStyles.caption.copyWith(color: AppColors.brandMutedText),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (footer != null) ...[const SizedBox(height: AppSpacing.sm), footer!],
        ],
      ),
    );
  }
}

/// A message above the buttons: an error in the error colour, or a plain note. It is announced when it
/// appears.
class CheckoutNotice extends StatelessWidget {
  final String message;
  final bool isError;
  final List<Widget> actions;

  const CheckoutNotice({
    super.key,
    required this.message,
    this.isError = true,
    this.actions = const [],
  });

  @override
  Widget build(BuildContext context) {
    final color = isError ? AppColors.brandError : AppColors.brandForeground;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: isError ? AppColors.brandErrorTint : AppColors.brandSurfaceTint,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              liveRegion: true,
              container: true,
              child: Text(message, style: AppTextStyles.body.copyWith(color: color)),
            ),
            ...actions,
          ],
        ),
      ),
    );
  }
}
