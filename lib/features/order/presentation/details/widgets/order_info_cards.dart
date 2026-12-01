import 'package:flutter/material.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/theme/spacing.dart';
import '../../../../../core/theme/text_styles.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/app_image.dart';
import '../../../../../core/widgets/soft_card.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/entities/order_detail.dart';
import '../../tracking/tracking_text.dart';
import '../order_details_text.dart';

/// A card heading.
class _Title extends StatelessWidget {
  final String text;

  const _Title(this.text);

  @override
  Widget build(BuildContext context) =>
      Semantics(header: true, child: Text(text, style: AppTextStyles.sectionTitle));
}

/// The item: condition, title, price and quantity (Make item card, plan G7).
class OrderItemCard extends StatelessWidget {
  final OrderItemSummary item;
  final bool selfPickup;

  const OrderItemCard({super.key, required this.item, required this.selfPickup});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final condition = conditionLine(l10n, item.condition);
    final image = item.imageUrl;
    return SoftCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            child: SizedBox.square(
              dimension: 72,
              child: image == null
                  ? const ColoredBox(
                      color: AppColors.brandSurfaceTint,
                      child: Icon(Icons.inventory_2_outlined, color: AppColors.brandPrimary),
                    )
                  : ExcludeSemantics(child: AppImage(source: image, cacheWidth: 216)),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (condition != null) Text(condition, style: AppTextStyles.caption),
                Text(item.title, style: AppTextStyles.cardTitle),
                Text(Formatters.money(item.price), style: AppTextStyles.cardPrice),
                Text(selfPickup ? l10n.orderQtyPickup : l10n.orderQtyShipping,
                    style: AppTextStyles.hint),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// "Payment protected · In escrow", or "Not protected by escrow" for Pay at Pickup (US-022
/// hand-off).
class EscrowCard extends StatelessWidget {
  final bool protected;
  final bool buyer;

  const EscrowCard({super.key, required this.protected, required this.buyer});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = protected ? AppColors.brandSuccessText : AppColors.noteWarningIcon;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: protected ? AppColors.brandSuccessTint : AppColors.sellNoteTint,
        borderRadius: BorderRadius.circular(AppRadius.xl),
        border: Border.all(color: protected ? AppColors.brandSuccess : AppColors.sellNoteBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(protected ? Icons.verified_user_outlined : Icons.info_outline, color: color),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: AppSpacing.sm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      Text(protected ? l10n.orderEscrowTitle : l10n.orderNotProtectedTitle,
                          style: AppTextStyles.label.copyWith(color: color)),
                      if (protected)
                        Text(l10n.orderEscrowBadge.toUpperCase(),
                            style: AppTextStyles.caption.copyWith(color: color)),
                    ],
                  ),
                  Text(
                    !protected
                        ? l10n.orderNotProtectedBody
                        : buyer
                            ? l10n.orderEscrowBuyerBody
                            : l10n.orderEscrowSellerBody,
                    style: AppTextStyles.bodySecondary,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Sold by" for the buyer (with Chat), "Bought by" for the seller (plan G2, G5, G8).
class OrderPartyCard extends StatelessWidget {
  final OrderParty party;
  final bool buyerView;
  final VoidCallback? onChat;

  const OrderPartyCard({super.key, required this.party, required this.buyerView, this.onChat});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final name = party.displayName ?? '';
    return SoftCard(
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppColors.brandSurfaceTint,
            child: ExcludeSemantics(
              child: Text(name.isEmpty ? '?' : name.characters.first.toUpperCase(),
                  style: AppTextStyles.label.copyWith(color: AppColors.brandPrimary)),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(buyerView ? l10n.orderSoldBy : l10n.orderBoughtBy, style: AppTextStyles.hint),
                Wrap(
                  spacing: AppSpacing.xs,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(name, style: AppTextStyles.label),
                    if (party.verified)
                      Icon(Icons.verified,
                          size: 18,
                          color: AppColors.brandPrimary,
                          semanticLabel: l10n.orderVerifiedSeller),
                  ],
                ),
              ],
            ),
          ),
          if (onChat != null)
            OutlinedButton.icon(
              key: const ValueKey('order-chat'),
              style: OutlinedButton.styleFrom(
                  minimumSize: const Size(AppSizes.minTouchTarget, AppSizes.minTouchTarget)),
              onPressed: onChat,
              icon: const Icon(Icons.chat_bubble_outline, size: 18),
              label: Text(l10n.orderChat),
            ),
        ],
      ),
    );
  }
}

/// Where the item goes, or where it is collected, with the name and the masked phone.
class OrderAddressCard extends StatelessWidget {
  final OrderAddress address;
  final bool selfPickup;

  const OrderAddressCard({super.key, required this.address, required this.selfPickup});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final contact = [address.name, address.phone].whereType<String>().join(' · ');
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Title(selfPickup ? l10n.orderPickupAddress : l10n.orderDeliveryAddress),
          const SizedBox(height: AppSpacing.sm),
          if (contact.isNotEmpty) Text(contact, style: AppTextStyles.label),
          for (final line in address.lines) Text(line, style: AppTextStyles.bodySecondary),
        ],
      ),
    );
  }
}

/// The payment summary, "Paid on…" or "Pay at pickup", and Download invoice (plan G9).
class OrderPaymentCard extends StatelessWidget {
  final OrderPayment payment;
  final VoidCallback onInvoice;

  const OrderPaymentCard({super.key, required this.payment, required this.onInvoice});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final paidAt = payment.paidAt;
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Title(l10n.orderPaymentSummary),
          const SizedBox(height: AppSpacing.sm),
          _Row(l10n.orderItemPrice, Formatters.money(payment.itemPrice)),
          _Row(l10n.orderShipping,
              payment.shipping == 0 ? l10n.orderShippingFree : Formatters.money(payment.shipping)),
          if (payment.fees > 0) _Row(l10n.orderFees, Formatters.money(payment.fees)),
          const Divider(color: AppColors.brandDivider),
          _Row(l10n.orderTotal, Formatters.money(payment.total), strong: true),
          const SizedBox(height: AppSpacing.xs),
          Text(paidAt == null ? l10n.orderPayAtPickup : l10n.orderPaidOn(orderDate(locale, paidAt)),
              style: AppTextStyles.hint),
          const SizedBox(height: AppSpacing.sm),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              style: TextButton.styleFrom(minimumSize: const Size(0, AppSizes.minTouchTarget)),
              onPressed: onInvoice,
              icon: const Icon(Icons.download_outlined),
              label: Text(l10n.orderDownloadInvoice),
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  final bool strong;

  const _Row(this.label, this.value, {this.strong = false});

  @override
  Widget build(BuildContext context) {
    final style = strong ? AppTextStyles.label : AppTextStyles.bodySecondary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Expanded(child: Text(label, style: style)),
          Text(value, style: style),
        ],
      ),
    );
  }
}

/// A row of proof photos: the seller's packing photos for the buyer, the buyer's receipt photos for
/// the seller after completion (US-026 and US-031 hand-offs).
class OrderPhotosCard extends StatelessWidget {
  final String title;
  final List<OrderPhoto> photos;

  const OrderPhotosCard({super.key, required this.title, required this.photos});

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Title(title),
          const SizedBox(height: AppSpacing.sm),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final photo in photos)
                ClipRRect(
                  borderRadius: BorderRadius.circular(AppRadius.lg),
                  child: SizedBox.square(
                    dimension: 80,
                    child: AppImage(source: photo.url, cacheWidth: 240),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The buyer statuses with their times, oldest first (AC2).
class OrderTimelineCard extends StatelessWidget {
  final List<OrderTimelineEntry> timeline;

  const OrderTimelineCard({super.key, required this.timeline});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _Title(l10n.orderTimeline),
          const SizedBox(height: AppSpacing.sm),
          for (final entry in timeline)
            MergeSemantics(
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 4),
                      child: Icon(Icons.circle, size: 10, color: AppColors.brandPrimary),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(buyerStatusLabel(l10n, entry.status), style: AppTextStyles.label),
                          Text(orderDateTime(locale, entry.at), style: AppTextStyles.hint),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
