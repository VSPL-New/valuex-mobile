import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/colors.dart';
import '../../../../../core/theme/spacing.dart';
import '../../../../../core/theme/text_styles.dart';
import '../../../../../core/utils/formatters.dart';
import '../../../../../core/widgets/app_image.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/entities/receipt.dart';

BoxDecoration _card({
  Color color = AppColors.brandSurface,
  Color border = AppColors.brandBorder,
}) =>
    BoxDecoration(
      color: color,
      border: Border.all(color: border),
      borderRadius: BorderRadius.circular(AppRadius.xl),
    );

/// The order at the top of Confirm Delivery (Make): reference, item, amount and, added by plan
/// G15, the date by which the buyer must confirm or report a problem.
class ReceiptOrderCard extends StatelessWidget {
  final ReceiptView view;

  const ReceiptOrderCard({super.key, required this.view});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final confirmBy = view.confirmBy;
    return DecoratedBox(
      decoration: _card(),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(
                  Icons.inventory_2_outlined,
                  size: 18,
                  color: AppColors.brandMutedText,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    l10n.receiptOrderId(view.orderNumber),
                    style: AppTextStyles.hint,
                  ),
                ),
              ],
            ),
            if (view.itemTitle case final title?) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                title,
                style: AppTextStyles.sectionTitle,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            Text(
              Formatters.currency(view.itemAmount),
              style: AppTextStyles.heading2.copyWith(
                color: AppColors.brandPrimary,
              ),
            ),
            if (confirmBy != null && view.isOpen) ...[
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.receiptConfirmBy(
                  DateFormat.yMMMEd(l10n.localeName).format(confirmBy),
                ),
                key: const ValueKey('receipt-confirm-by'),
                style: AppTextStyles.caption,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "Take clear photos…" and the three checks (Make).
class ReceiptChecklistCard extends StatelessWidget {
  const ReceiptChecklistCard({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: _card(),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.receiptPhotosIntro, style: AppTextStyles.bodySecondary),
            const SizedBox(height: 12),
            for (final check in [
              l10n.receiptCheckSealed,
              l10n.receiptCheckOpened,
              l10n.receiptCheckCloseUp,
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.xs),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      size: 20,
                      color: AppColors.brandSuccess,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: Text(check, style: AppTextStyles.bodySecondary),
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

/// The seller's packing photos, collapsed, for comparison (plan G15).
class SellerPhotosTile extends StatelessWidget {
  final List<SellerPackingPhoto> photos;

  const SellerPhotosTile({super.key, required this.photos});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    // A Material, not a DecoratedBox, so the tile's ink shows on the card.
    return Material(
      color: AppColors.brandSurface,
      shape: RoundedRectangleBorder(
        side: const BorderSide(color: AppColors.brandBorder),
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      clipBehavior: Clip.antiAlias,
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          key: const ValueKey('receipt-seller-photos'),
          leading: const Icon(
            Icons.photo_library_outlined,
            color: AppColors.brandPrimary,
          ),
          title: Text(
            l10n.receiptSellerPhotos(photos.length),
            style: AppTextStyles.label,
          ),
          childrenPadding: const EdgeInsets.fromLTRB(
            AppSpacing.md,
            0,
            AppSpacing.md,
            AppSpacing.md,
          ),
          children: [
            GridView.count(
              crossAxisCount: 3,
              mainAxisSpacing: AppSpacing.sm,
              crossAxisSpacing: AppSpacing.sm,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                for (final (index, photo) in photos.indexed)
                  Semantics(
                    image: true,
                    label: l10n.receiptSellerPhotoLabel(
                      index + 1,
                      photos.length,
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.lg),
                      child: ExcludeSemantics(
                        child: AppImage(source: photo.url, cacheWidth: 256),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// "Important: only confirm…" on amber (Make), with "Report a problem" and the
/// `WARNING_ITEM_MISMATCH` text added inside it (plan G14).
class ReceiptWarningCard extends StatelessWidget {
  final VoidCallback onReportProblem;

  const ReceiptWarningCard({super.key, required this.onReportProblem});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: _card(
        color: AppColors.sellNoteTint,
        border: AppColors.sellNoteBorder,
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(
              Icons.warning_amber_rounded,
              color: AppColors.noteWarningIcon,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: '${l10n.receiptImportant} ',
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                        TextSpan(text: l10n.receiptImportantBody),
                      ],
                    ),
                    style: AppTextStyles.body,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(l10n.receiptImportantHint, style: AppTextStyles.caption),
                  const SizedBox(height: AppSpacing.sm),
                  Semantics(
                    button: true,
                    child: InkWell(
                      key: const ValueKey('receipt-report-problem'),
                      onTap: onReportProblem,
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 48),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              l10n.receiptReportProblem,
                              style: AppTextStyles.link.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              l10n.receiptItemMismatch,
                              style: AppTextStyles.caption,
                            ),
                          ],
                        ),
                      ),
                    ),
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

/// "By confirming, you acknowledge…" with the escrow release line, left out for Pay at Pickup,
/// which has no escrow (Make).
class ReceiptAcknowledgeNote extends StatelessWidget {
  final ReceiptView view;

  const ReceiptAcknowledgeNote({super.key, required this.view});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Icon(Icons.shield_outlined, color: AppColors.brandPrimary),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.receiptAcknowledge, style: AppTextStyles.bodySecondary),
              if (view.paidOnline) ...[
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.receiptEscrowRelease(
                    Formatters.currency(view.itemAmount),
                  ),
                  key: const ValueKey('receipt-escrow-line'),
                  style: AppTextStyles.caption,
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

/// The order is completed (US-031): a thank-you line right after the buyer confirmed (escrow or
/// Pay at Pickup wording), otherwise "Delivery confirmed", and the card to rate the seller, which
/// says "coming soon" until ratings (Sprint 8, plan G7).
class ReceiptCompletedCard extends StatelessWidget {
  final ReceiptView view;
  final bool justConfirmed;
  final VoidCallback onRate;

  const ReceiptCompletedCard({
    super.key,
    required this.view,
    required this.justConfirmed,
    required this.onRate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final message = !justConfirmed
        ? l10n.receiptCompleted
        : view.paidOnline
            ? l10n.receiptThanksPaid
            : l10n.receiptThanksComplete;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DecoratedBox(
          decoration: _card(color: AppColors.brandSuccessTint, border: AppColors.brandSuccess),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                const Icon(Icons.check_circle, color: AppColors.brandSuccess),
                const SizedBox(width: 12),
                Expanded(
                  child: Semantics(
                    liveRegion: justConfirmed,
                    child: Text(
                      message,
                      key: const ValueKey('receipt-completed'),
                      style: AppTextStyles.label.copyWith(color: AppColors.brandSuccessText),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        if (view.canRate) ...[
          const SizedBox(height: AppSpacing.md),
          DecoratedBox(
            decoration: _card(),
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l10n.receiptRateTitle, style: AppTextStyles.sectionTitle),
                  const SizedBox(height: AppSpacing.xs),
                  Text(l10n.receiptRateBody, style: AppTextStyles.caption),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    key: const ValueKey('receipt-rate-seller'),
                    style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(48)),
                    onPressed: onRate,
                    icon: const Icon(Icons.star_outline),
                    label: Text(l10n.receiptRateSeller),
                  ),
                ],
              ),
            ),
          ),
        ],
      ],
    );
  }
}
