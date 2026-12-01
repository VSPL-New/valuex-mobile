import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/network/api_error.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/brand_gradient_button.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../core/widgets/square_back_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../home/presentation/providers/home_providers.dart';
import '../domain/checkout.dart';
import 'checkout_error_messages.dart';
import 'providers/checkout_notifier.dart';
import 'widgets/checkout_line_tile.dart';
import 'widgets/checkout_review_view.dart';

/// What the buyer sees after paying (US-021, Sprint 5 LLD E.7): one card for each item that became an
/// order, with its order number, the seller, the amount and "Paid by escrow", and a button to its
/// tracking. An item that could not be completed is listed as refunded. The orders are made a moment
/// after the payment, so the screen asks the server until none is left to make.
class OrderConfirmationScreen extends ConsumerStatefulWidget {
  final String checkoutId;

  const OrderConfirmationScreen({super.key, required this.checkoutId});

  @override
  ConsumerState<OrderConfirmationScreen> createState() => _OrderConfirmationScreenState();
}

class _OrderConfirmationScreenState extends ConsumerState<OrderConfirmationScreen> {
  CheckoutArgs get _args => CheckoutArgs.started(widget.checkoutId);

  CheckoutNotifier get _notifier => ref.read(checkoutProvider(_args).notifier);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      // The paid lines have left the cart, so the cart badge on Home is stale.
      ref.invalidate(homeBadgesProvider);
      unawaited(_notifier.load());
    });
  }

  void _home() => context.go(RouteNames.home);

  void _onChange(CheckoutState? previous, CheckoutState next) {
    final checkout = next.checkout;
    final notPaid = checkout != null && !checkout.status.isPaid && !next.loading && !next.isBusy;
    if (notPaid) context.pushReplacement(RouteNames.checkout(widget.checkoutId));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ref.listen<CheckoutState>(checkoutProvider(_args), _onChange);
    final state = ref.watch(checkoutProvider(_args));
    final checkout = state.checkout;
    return Scaffold(
      backgroundColor: AppColors.brandBackground,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(title: l10n.checkoutConfirmedTitle, onBack: _home),
          Expanded(
            child: checkout != null
                ? _Content(
                    checkout: checkout,
                    onCheckAgain: () => unawaited(_notifier.load()),
                    onTrack: (orderId) =>
                        unawaited(context.push(RouteNames.orderTracking(orderId))),
                    onContinue: _home,
                  )
                : state.error != null && !state.loading
                    ? ErrorView(
                        message: state.error is ApiError && (state.error as ApiError).code != null
                            ? checkoutErrorMessage(l10n, state.error!)
                            : l10n.checkoutLoadFailed,
                        onRetry: () => unawaited(_notifier.load()),
                      )
                    : const LoadingIndicator(),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String title;
  final VoidCallback onBack;

  const _Header({required this.title, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(color: AppColors.brandSurface),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              SquareBackButton(onPressed: onBack),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(title, style: AppTextStyles.heading2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  final Checkout checkout;
  final VoidCallback onCheckAgain;
  final void Function(String orderId) onTrack;
  final VoidCallback onContinue;

  const _Content({
    required this.checkout,
    required this.onCheckAgain,
    required this.onTrack,
    required this.onContinue,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ordered = checkout.orderedLines;
    final refunded = checkout.refundedLines;
    final dropped = checkout.droppedLines;
    final pending =
        checkout.summary.lines.where((line) => line.outcome == CheckoutLineOutcome.pending).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(AppSpacing.md),
            children: [
              if (ordered.isNotEmpty)
                Semantics(
                  liveRegion: true,
                  container: true,
                  child: Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.md),
                    child: Row(
                      children: [
                        const ExcludeSemantics(
                          child: Icon(Icons.check_circle, color: AppColors.brandSuccessText),
                        ),
                        const SizedBox(width: AppSpacing.sm),
                        Expanded(
                          child: Text(
                            l10n.checkoutConfirmedSubtitle(ordered.length),
                            style: AppTextStyles.sectionTitle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              for (final line in ordered) ...[
                _OrderCard(line: line, onTrack: onTrack),
                const SizedBox(height: AppSpacing.sm),
              ],
              if (pending > 0)
                CheckoutNotice(
                  message: l10n.checkoutOrdersPending(pending),
                  isError: false,
                  actions: [
                    TextButton(onPressed: onCheckAgain, child: Text(l10n.checkoutCheckAgain)),
                  ],
                ),
              if (refunded.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Semantics(
                  header: true,
                  child: Text(l10n.checkoutRefundedHeading, style: AppTextStyles.sectionTitle),
                ),
                const SizedBox(height: AppSpacing.sm),
                for (final line in refunded) ...[
                  CheckoutLineTile(
                    title: line.title,
                    imageUrl: line.imageUrl,
                    sellerName: line.sellerName,
                    price: line.price,
                    shippingCost: line.shippingCost,
                    mode: line.deliveryMode,
                    footer: Text(
                      l10n.checkoutRefundedNote,
                      style: AppTextStyles.caption.copyWith(color: AppColors.brandMutedText),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
              if (dropped.isNotEmpty) ...[
                const SizedBox(height: AppSpacing.sm),
                Semantics(
                  header: true,
                  child: Text(l10n.checkoutDroppedHeading, style: AppTextStyles.sectionTitle),
                ),
                const SizedBox(height: AppSpacing.sm),
                for (final line in dropped) ...[
                  CheckoutLineTile(
                    title: line.title,
                    imageUrl: line.imageUrl,
                    sellerName: line.sellerName,
                    price: line.price,
                    shippingCost: line.shippingCost,
                    mode: line.deliveryMode,
                    footer: Text(
                      l10n.checkoutDroppedNote,
                      style: AppTextStyles.caption.copyWith(color: AppColors.brandMutedText),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                ],
              ],
            ],
          ),
        ),
        CheckoutBottomBar(
          children: [
            BrandGradientButton(label: l10n.checkoutContinueShopping, onPressed: onContinue),
          ],
        ),
      ],
    );
  }
}

class _OrderCard extends StatelessWidget {
  final CheckoutLine line;
  final void Function(String orderId) onTrack;

  const _OrderCard({required this.line, required this.onTrack});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final orderId = line.orderId;
    final number = line.orderNumber;
    final amount = Formatters.money(line.amount);
    return SoftCard(
      radius: AppRadius.lg,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            container: true,
            label: [
              if (number != null) l10n.checkoutOrderNumber(number),
              l10n.checkoutLineLabel(line.title, amount, line.sellerName),
              line.payNow ? l10n.checkoutPaidByEscrow : l10n.checkoutPendingPickupPayment,
            ].join('. '),
            excludeSemantics: true,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CheckoutThumb(url: line.imageUrl),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (number != null)
                        Text(
                          l10n.checkoutOrderNumber(number),
                          style: AppTextStyles.caption.copyWith(color: AppColors.brandMutedText),
                        ),
                      Text(
                        line.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.cardTitle.copyWith(color: AppColors.brandForeground),
                      ),
                      Text(
                        l10n.checkoutSoldBy(line.sellerName),
                        style: AppTextStyles.caption.copyWith(color: AppColors.brandMutedText),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        amount,
                        style: AppTextStyles.bodySecondary.copyWith(
                          color: AppColors.brandForeground,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      if (line.payNow)
                        Text(
                          l10n.checkoutPaidByEscrow,
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.brandSuccessText,
                            fontWeight: FontWeight.w600,
                          ),
                        )
                      else ...[
                        Text(
                          l10n.checkoutPendingPickupPayment,
                          style: AppTextStyles.caption.copyWith(
                            color: AppColors.brandError,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          l10n.checkoutPayAtPickupConfirmedNote,
                          style: AppTextStyles.caption.copyWith(color: AppColors.brandMutedText),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (orderId != null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  minimumSize: const Size(AppSizes.minTouchTarget, AppSizes.minTouchTarget),
                  foregroundColor: AppColors.brandLink,
                  textStyle: AppTextStyles.linkSmall,
                ),
                onPressed: () => onTrack(orderId),
                icon: const Icon(Icons.local_shipping_outlined, size: 18),
                label: Text(l10n.checkoutTrackOrder),
              ),
            ),
        ],
      ),
    );
  }
}
