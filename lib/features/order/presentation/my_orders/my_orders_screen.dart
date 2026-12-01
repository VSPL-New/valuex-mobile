import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_image.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/soft_card.dart';
import '../../../../core/widgets/square_back_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../home/presentation/main_nav.dart';
import '../../domain/entities/order_detail.dart';
import '../details/order_details_text.dart';
import '../providers/order_detail_providers.dart';
import '../tracking/tracking_text.dart';

/// The buyer's orders, newest first, following the Make "My Orders" (US-023 plan G1): each card
/// opens the order details and offers Track Order, Confirm Delivery or Rate Seller. The filter chips
/// and the history rules are US-070.
class MyOrdersScreen extends ConsumerStatefulWidget {
  const MyOrdersScreen({super.key});

  @override
  ConsumerState<MyOrdersScreen> createState() => _MyOrdersScreenState();
}

class _MyOrdersScreenState extends ConsumerState<MyOrdersScreen> {
  final _scroll = ScrollController();

  MyOrdersController get _controller => ref.read(myOrdersProvider.notifier);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(_onScroll);
    Future.microtask(_controller.load);
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scroll.position.extentAfter < 400) unawaited(_controller.loadMore());
  }

  Future<void> _open(String route) async {
    await context.push(route);
    if (mounted) unawaited(_controller.load());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(myOrdersProvider);
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DecoratedBox(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: AppColors.brandDivider)),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    SquareBackButton(
                      onPressed: () =>
                          context.canPop() ? context.pop() : context.go(RouteNames.home),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Semantics(
                        header: true,
                        child: Text(l10n.myOrdersTitle, style: AppTextStyles.heading2),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(child: _body(l10n, state)),
        ],
      ),
    );
  }

  Widget _body(AppLocalizations l10n, MyOrdersState state) {
    if (state.orders.isEmpty) {
      if (state.isLoading) return const Center(child: LoadingIndicator());
      if (state.error != null) {
        return ErrorView(
            message: l10n.myOrdersLoadFailed, onRetry: () => unawaited(_controller.load()));
      }
    }
    return RefreshIndicator(
      onRefresh: _controller.load,
      child: ListView(
        controller: _scroll,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(AppSpacing.md),
        children: [
          if (state.orders.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl),
              child:
                  Text(l10n.myOrdersEmpty, style: AppTextStyles.hint, textAlign: TextAlign.center),
            ),
          for (final order in state.orders) ...[
            _OrderCard(
              order: order,
              onOpen: () => unawaited(_open(RouteNames.orderDetails(order.orderId))),
              onTrack: () => unawaited(_open(RouteNames.orderTracking(order.orderId))),
              onConfirm: () => unawaited(_open(RouteNames.orderReceipt(order.orderId))),
              onRate: () => showComingSoon(context),
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          if (state.isLoadingMore) const Center(child: LoadingIndicator()),
        ],
      ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final OrderSummary order;
  final VoidCallback onOpen;
  final VoidCallback onTrack;
  final VoidCallback onConfirm;
  final VoidCallback onRate;

  const _OrderCard({
    required this.order,
    required this.onOpen,
    required this.onTrack,
    required this.onConfirm,
    required this.onRate,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = order.buyerStatus;
    final image = order.imageUrl;
    final createdAt = order.createdAt;
    const buttonSize = Size(0, AppSizes.minTouchTarget);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        key: ValueKey('my-order-${order.orderId}'),
        borderRadius: BorderRadius.circular(AppRadius.xl),
        onTap: onOpen,
        child: SoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(l10n.trackingOrderNumber(order.orderNumber),
                        style: AppTextStyles.hint),
                  ),
                  if (status != null)
                    DecoratedBox(
                      decoration: const ShapeDecoration(
                          color: AppColors.brandSurfaceTint, shape: StadiumBorder()),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        child: Text(buyerStatusLabel(l10n, status),
                            style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w600)),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.lg),
                    child: SizedBox.square(
                      dimension: 64,
                      child: image == null
                          ? const ColoredBox(
                              color: AppColors.brandSurfaceTint,
                              child:
                                  Icon(Icons.inventory_2_outlined, color: AppColors.brandPrimary),
                            )
                          : ExcludeSemantics(child: AppImage(source: image, cacheWidth: 192)),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (order.title case final title?)
                          Text(title, style: AppTextStyles.cardTitle),
                        Text(Formatters.money(order.total), style: AppTextStyles.cardPrice),
                        if (order.sellerName case final seller?)
                          Text(l10n.myOrdersSoldBy(seller), style: AppTextStyles.hint),
                        if (createdAt != null)
                          Text(l10n.myOrdersOrderedOn(orderDate(locale, createdAt)),
                              style: AppTextStyles.hint),
                      ],
                    ),
                  ),
                ],
              ),
              if (order.canTrack || order.canConfirmReceipt || order.canRateSeller) ...[
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    if (order.canTrack)
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(minimumSize: buttonSize),
                        onPressed: onTrack,
                        icon: const Icon(Icons.local_shipping_outlined, size: 18),
                        label: Text(l10n.checkoutTrackOrder),
                      ),
                    if (order.canConfirmReceipt)
                      FilledButton.icon(
                        style: FilledButton.styleFrom(
                            backgroundColor: AppColors.brandSuccess, minimumSize: buttonSize),
                        onPressed: onConfirm,
                        icon: const Icon(Icons.check_circle_outline, size: 18),
                        label: Text(l10n.trackingConfirmDelivery),
                      ),
                    if (order.canRateSeller)
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(minimumSize: buttonSize),
                        onPressed: onRate,
                        icon: const Icon(Icons.star_outline, size: 18),
                        label: Text(l10n.orderRateSeller),
                      ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
