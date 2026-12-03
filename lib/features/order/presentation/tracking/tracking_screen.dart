import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/soft_card.dart';
import '../../../../core/widgets/square_back_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../home/presentation/main_nav.dart';
import '../../domain/entities/tracking.dart';
import '../providers/tracking_providers.dart';
import 'tracking_text.dart';
import 'widgets/tracking_timeline.dart';

/// Shipment tracking for the buyer and the seller (US-029, Sprint 6 LLD G.6): the delivery
/// estimate, the courier and AWB, the stale and exception banners, the attempt count after a
/// failed delivery, the timeline and Contact support. Reloads when the shipment moves and on pull
/// to refresh.
class TrackingScreen extends ConsumerWidget {
  final String orderId;

  const TrackingScreen({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final tracking = ref.watch(orderTrackingProvider(orderId));
    Future<void> reload() => ref.refresh(orderTrackingProvider(orderId).future);
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(
            tracking: tracking.value,
            onBack: () => context.canPop() ? context.pop() : context.go(RouteNames.home),
          ),
          Expanded(
            child: tracking.when(
              data: (value) => RefreshIndicator(
                onRefresh: reload,
                child: ListView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  padding: const EdgeInsets.all(AppSpacing.md),
                  children: _content(context, l10n, value),
                ),
              ),
              loading: () => const Center(child: LoadingIndicator()),
              error: (_, __) => ErrorView(
                message: l10n.trackingLoadFailed,
                onRetry: () => ref.invalidate(orderTrackingProvider(orderId)),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _content(BuildContext context, AppLocalizations l10n, OrderTracking tracking) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final exception = exceptionText(l10n, tracking.exception);
    return [
      if (tracking.stale) ...[
        TrackingBanner(text: l10n.trackingStaleBanner, icon: Icons.schedule, error: false),
        const SizedBox(height: AppSpacing.sm),
      ],
      if (exception != null) ...[
        TrackingBanner(text: exception, icon: Icons.report_problem_outlined, error: true),
        const SizedBox(height: AppSpacing.sm),
      ],
      if (tracking.eta case final eta?) ...[
        _EtaCard(
          text: tracking.etaSource == EtaSource.quote
              ? l10n.trackingEtaQuote(DateFormat.yMMMEd(locale).format(eta))
              : l10n.trackingEtaPartner(DateFormat.yMMMEd(locale).format(eta)),
        ),
        const SizedBox(height: AppSpacing.md),
      ],
      if (tracking.courierName != null || tracking.awb != null) ...[
        _CourierCard(tracking: tracking),
        const SizedBox(height: AppSpacing.md),
      ],
      Semantics(
        header: true,
        child: Text(l10n.trackingProgress, style: AppTextStyles.sectionTitle),
      ),
      const SizedBox(height: AppSpacing.sm),
      if (tracking.showAttempts && tracking.maxAttempts > 0) ...[
        Text(l10n.trackingAttempt(tracking.attempts, tracking.maxAttempts),
            style: AppTextStyles.label.copyWith(color: AppColors.brandError)),
        const SizedBox(height: AppSpacing.sm),
      ],
      if (tracking.checkpoints.isEmpty)
        Text(l10n.trackingEmpty, style: AppTextStyles.hint)
      else
        TrackingTimeline(checkpoints: tracking.checkpoints),
      if (tracking.canRescheduleDelivery) ...[
        const SizedBox(height: AppSpacing.md),
        FilledButton.icon(
          key: const ValueKey('tracking-reschedule-delivery'),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.brandPrimary,
            minimumSize: const Size.fromHeight(48),
          ),
          icon: const Icon(Icons.event_repeat),
          label: Text(l10n.trackingRescheduleDelivery),
          onPressed: () => context.push(RouteNames.orderRescheduleDelivery(tracking.orderId)),
        ),
      ],
      if (tracking.canConfirmReceipt) ...[
        const SizedBox(height: AppSpacing.md),
        FilledButton.icon(
          key: const ValueKey('tracking-confirm-delivery'),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.brandSuccess,
            minimumSize: const Size.fromHeight(48),
          ),
          icon: const Icon(Icons.check_circle_outline),
          label: Text(l10n.trackingConfirmDelivery),
          onPressed: () => context.push(RouteNames.orderReceipt(tracking.orderId)),
        ),
      ],
      if (tracking.canContactSupport) ...[
        const SizedBox(height: AppSpacing.md),
        OutlinedButton.icon(
          icon: const Icon(Icons.support_agent_outlined),
          label: Text(l10n.trackingContactSupport),
          // The support module is Sprint 11 (plan G9).
          onPressed: () => showComingSoon(context),
        ),
      ],
    ];
  }
}

class _Header extends StatelessWidget {
  final OrderTracking? tracking;
  final VoidCallback onBack;

  const _Header({required this.tracking, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final status = tracking?.buyerStatus;
    final number = tracking?.orderNumber ?? '';
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.brandDivider)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SquareBackButton(onPressed: onBack),
              const SizedBox(height: AppSpacing.sm),
              Semantics(
                header: true,
                child: Text(l10n.trackingTitle, style: AppTextStyles.heading2),
              ),
              if (number.isNotEmpty)
                Text(l10n.trackingOrderNumber(number), style: AppTextStyles.hint),
              if (status != null) ...[
                const SizedBox(height: AppSpacing.sm),
                DecoratedBox(
                  decoration: const ShapeDecoration(
                      color: AppColors.brandSurfaceTint, shape: StadiumBorder()),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    child: Text(buyerStatusLabel(l10n, status),
                        style: AppTextStyles.label.copyWith(fontWeight: FontWeight.w600)),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// The stale (amber) or exception (red) notice above the tracking; the order details reuse it (US-023).
class TrackingBanner extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool error;

  const TrackingBanner({super.key, required this.text, required this.icon, required this.error});

  @override
  Widget build(BuildContext context) {
    final foreground = error ? AppColors.brandError : AppColors.brandForeground;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: error ? AppColors.brandErrorTint : AppColors.sellNoteTint,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: error ? AppColors.brandError : AppColors.sellNoteBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Semantics(
          liveRegion: true,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 20, color: foreground),
              const SizedBox(width: AppSpacing.sm),
              Expanded(child: Text(text, style: AppTextStyles.body.copyWith(color: foreground))),
            ],
          ),
        ),
      ),
    );
  }
}

class _EtaCard extends StatelessWidget {
  final String text;

  const _EtaCard({required this.text});

  @override
  Widget build(BuildContext context) {
    return SoftCard(
      child: Row(
        children: [
          const Icon(Icons.event_available_outlined, color: AppColors.brandPrimary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(text, style: AppTextStyles.cardTitle)),
        ],
      ),
    );
  }
}

class _CourierCard extends StatelessWidget {
  final OrderTracking tracking;

  const _CourierCard({required this.tracking});

  Future<void> _copy(BuildContext context, String text, String done) async {
    await Clipboard.setData(ClipboardData(text: text));
    if (context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(done)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (tracking.courierName case final courier?)
            MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.pickupScheduleCourier, style: AppTextStyles.caption),
                  Text(courier, style: AppTextStyles.label),
                ],
              ),
            ),
          if (tracking.awb case final awb?) ...[
            const SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Expanded(
                  child: MergeSemantics(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.pickupScheduleAwb, style: AppTextStyles.caption),
                        SelectableText(awb, style: AppTextStyles.label),
                      ],
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l10n.trackingCopyAwb,
                  icon: const Icon(Icons.copy_outlined),
                  onPressed: () => unawaited(_copy(context, awb, l10n.trackingAwbCopied)),
                ),
              ],
            ),
          ],
          // The app has no browser plug-in yet, so the link is copied (plan G8, decided 2026-11-30).
          if (tracking.trackingUrl case final url?) ...[
            const SizedBox(height: AppSpacing.sm),
            OutlinedButton.icon(
              icon: const Icon(Icons.link),
              label: Text(l10n.trackingCopyCourierLink),
              onPressed: () => unawaited(_copy(context, url, l10n.trackingLinkCopied)),
            ),
          ],
        ],
      ),
    );
  }
}
