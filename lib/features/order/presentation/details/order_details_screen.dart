import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/square_back_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../chat/presentation/contact_error_messages.dart';
import '../../../chat/presentation/providers/chat_launcher.dart';
import '../../../home/presentation/main_nav.dart';
import '../../domain/entities/order_detail.dart';
import '../providers/order_detail_providers.dart';
import '../tracking/tracking_screen.dart';
import '../tracking/tracking_text.dart';
import 'widgets/order_hero_card.dart';
import 'widgets/order_info_cards.dart';

/// One order for its buyer or seller, following the Make "Order Details" (US-023, Sprint 5 LLD
/// H.2): the status and progress, the item, escrow, the other party, the address, the payment, the
/// proof photos and the timeline. Reloads when the order moves and on pull to refresh.
class OrderDetailsScreen extends ConsumerWidget {
  final String orderId;

  /// The current time, for "Arriving tomorrow"; tests pass a fixed one.
  final DateTime Function() now;

  const OrderDetailsScreen({super.key, required this.orderId, this.now = DateTime.now});

  /// Opens the chat about the item (US-069, plan G8); a refusal shows its message.
  Future<void> _openChat(BuildContext context, WidgetRef ref, String listingId) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final result = await ref.read(chatLauncherProvider.notifier).open(listingId);
    if (!context.mounted) return;
    final threadId = result.threadId;
    if (threadId != null) {
      await context.push(RouteNames.chatThread(threadId));
      return;
    }
    final error = result.error;
    if (error == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(contactErrorMessage(l10n, error))));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final detail = ref.watch(orderDetailProvider(orderId));
    Future<void> reload() => ref.refresh(orderDetailProvider(orderId).future);
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(
            orderNumber: detail.value?.orderNumber ?? '',
            onBack: () => context.canPop() ? context.pop() : context.go(RouteNames.home),
          ),
          Expanded(
            child: detail.when(
              data: (order) => RefreshIndicator(
                onRefresh: reload,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: _content(context, ref, l10n, order),
                ),
              ),
              loading: () => const Center(child: LoadingIndicator()),
              error: (_, __) => ErrorView(
                message: l10n.orderDetailsLoadFailed,
                onRetry: () => ref.invalidate(orderDetailProvider(orderId)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _content(
      BuildContext context, WidgetRef ref, AppLocalizations l10n, OrderDetail order) {
    const gap = SizedBox(height: AppSpacing.md);
    final exception = exceptionText(l10n, order.exception);
    final item = order.item;
    final party = order.counterparty;
    final address = order.address;
    final payment = order.payment;
    return [
      if (order.stale) ...[
        TrackingBanner(text: l10n.trackingStaleBanner, icon: Icons.schedule, error: false),
        const SizedBox(height: AppSpacing.sm),
      ],
      if (exception != null) ...[
        TrackingBanner(text: exception, icon: Icons.report_problem_outlined, error: true),
        const SizedBox(height: AppSpacing.sm),
      ],
      if (order.canContactSupport) ...[
        OutlinedButton.icon(
          key: const ValueKey('order-contact-support'),
          style:
              OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(AppSizes.minTouchTarget)),
          icon: const Icon(Icons.support_agent_outlined),
          label: Text(l10n.trackingContactSupport),
          // The support module is Sprint 11 (plan G10).
          onPressed: () => showComingSoon(context),
        ),
        gap,
      ],
      OrderHeroCard(
        order: order,
        now: now(),
        onTrack: () => unawaited(context.push(RouteNames.orderTracking(order.orderId))),
      ),
      if (item != null) ...[gap, OrderItemCard(item: item, selfPickup: order.selfPickup)],
      gap,
      EscrowCard(protected: order.escrowProtected, buyer: order.isBuyer),
      if (party != null) ...[
        gap,
        OrderPartyCard(
          party: party,
          buyerView: order.isBuyer,
          onChat: order.canContactSeller && item != null
              ? () => unawaited(_openChat(context, ref, item.listingId))
              : null,
        ),
      ],
      if (address != null) ...[
        gap,
        OrderAddressCard(address: address, selfPickup: order.selfPickup),
      ],
      if (payment != null) ...[
        gap,
        // Invoices are not built yet (plan G9).
        OrderPaymentCard(payment: payment, onInvoice: () => showComingSoon(context)),
      ],
      if (order.sellerProofs.isNotEmpty) ...[
        gap,
        OrderPhotosCard(title: l10n.orderSellerPhotos, photos: order.sellerProofs),
      ],
      if (order.buyerProofs.isNotEmpty) ...[
        gap,
        OrderPhotosCard(title: l10n.orderBuyerPhotos, photos: order.buyerProofs),
      ],
      if (order.timeline.isNotEmpty) ...[gap, OrderTimelineCard(timeline: order.timeline)],
      if (order.canConfirmReceipt) ...[
        gap,
        FilledButton.icon(
          key: const ValueKey('order-confirm-delivery'),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.brandSuccess,
            minimumSize: const Size.fromHeight(AppSizes.minTouchTarget),
          ),
          icon: const Icon(Icons.check_circle_outline),
          label: Text(l10n.trackingConfirmDelivery),
          onPressed: () => unawaited(context.push(RouteNames.orderReceipt(order.orderId))),
        ),
      ],
      if (order.canRateSeller) ...[
        gap,
        // Ratings are Sprint 8 (US-031 plan).
        OutlinedButton.icon(
          style:
              OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(AppSizes.minTouchTarget)),
          icon: const Icon(Icons.star_outline),
          label: Text(l10n.orderRateSeller),
          onPressed: () => showComingSoon(context),
        ),
      ],
      gap,
      // Disputes are Sprint 8 and support Sprint 11 (plan G10).
      Row(
        children: [
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppSizes.minTouchTarget)),
              onPressed: () => showComingSoon(context),
              child: Text(l10n.orderReportIssue, textAlign: TextAlign.center),
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                  minimumSize: const Size.fromHeight(AppSizes.minTouchTarget)),
              onPressed: () => showComingSoon(context),
              child: Text(l10n.orderGetHelp, textAlign: TextAlign.center),
            ),
          ),
        ],
      ),
    ];
  }
}

class _Header extends StatelessWidget {
  final String orderNumber;
  final VoidCallback onBack;

  const _Header({required this.orderNumber, required this.onBack});

  Future<void> _copy(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    await Clipboard.setData(ClipboardData(text: orderNumber));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.orderNumberCopied)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.brandDivider)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              SquareBackButton(onPressed: onBack),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(l10n.orderDetailsTitle, style: AppTextStyles.heading2),
                    ),
                    if (orderNumber.isNotEmpty)
                      Text(l10n.trackingOrderNumber(orderNumber), style: AppTextStyles.hint),
                  ],
                ),
              ),
              if (orderNumber.isNotEmpty)
                IconButton(
                  key: const ValueKey('order-copy-number'),
                  tooltip: l10n.orderCopyNumber,
                  onPressed: () => unawaited(_copy(context)),
                  icon: const Icon(Icons.copy_outlined),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
