import 'package:flutter/material.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/theme/gradients.dart';
import '../../../../../core/theme/spacing.dart';
import '../../../../../core/theme/text_styles.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/entities/order_detail.dart';
import '../../tracking/tracking_text.dart';
import '../order_details_text.dart';

/// The Make hero: the status chip, when the item arrives, the four progress steps and Track live
/// shipment (US-023, plan 3).
class OrderHeroCard extends StatelessWidget {
  final OrderDetail order;
  final DateTime now;
  final VoidCallback onTrack;

  const OrderHeroCard({super.key, required this.order, required this.now, required this.onTrack});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = order.buyerStatus;
    final eta = order.eta;
    final arriving = !order.selfPickup &&
        eta != null &&
        order.progress.isNotEmpty &&
        order.progress.last.state != OrderStepState.done;
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: AppGradients.brand,
        borderRadius: BorderRadius.circular(AppRadius.xl),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (status != null)
              DecoratedBox(
                decoration: const ShapeDecoration(color: Color(0x33FFFFFF), shape: StadiumBorder()),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child:
                      Text(buyerStatusLabel(l10n, status), style: AppTextStyles.onGradientStrong),
                ),
              ),
            if (arriving) ...[
              const SizedBox(height: AppSpacing.sm),
              Semantics(
                header: true,
                child: Text(
                  arrivingText(l10n, locale, eta, now),
                  style: AppTextStyles.heading2.copyWith(color: AppColors.brandOnPrimary),
                ),
              ),
            ],
            if (order.progress.isNotEmpty) ...[
              const SizedBox(height: AppSpacing.md),
              _Steps(steps: order.progress, locale: locale),
            ],
            if (order.shipment case OrderShipment(:final courierName?, :final awb?)) ...[
              const SizedBox(height: AppSpacing.md),
              Text(l10n.orderCourierLine(courierName, awb), style: AppTextStyles.onGradientStrong),
            ],
            if (order.canTrack && !order.selfPickup) ...[
              const SizedBox(height: AppSpacing.md),
              FilledButton.icon(
                key: const ValueKey('order-track-live'),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.brandSurface,
                  foregroundColor: AppColors.brandPrimary,
                  minimumSize: const Size.fromHeight(AppSizes.minTouchTarget),
                ),
                onPressed: onTrack,
                icon: const Icon(Icons.local_shipping_outlined),
                label: Text(l10n.orderTrackLive),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _Steps extends StatelessWidget {
  final List<OrderProgressStep> steps;
  final String locale;

  const _Steps({required this.steps, required this.locale});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (index, step) in steps.indexed)
          Expanded(child: _StepTile(step: step, last: index == steps.length - 1, locale: locale)),
      ],
    );
  }
}

class _StepTile extends StatelessWidget {
  final OrderProgressStep step;
  final bool last;
  final String locale;

  const _StepTile({required this.step, required this.last, required this.locale});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final reached = step.state != OrderStepState.todo;
    final state = switch (step.state) {
      OrderStepState.done => l10n.orderStepDone,
      OrderStepState.current => l10n.orderStepCurrent,
      OrderStepState.todo => l10n.orderStepTodo,
    };
    final at = step.at;
    final details = [
      if (at != null) orderDateTime(locale, at),
      if (step.location case final location?) location,
    ];
    return MergeSemantics(
      child: Semantics(
        label: '${orderStepLabel(l10n, step.step)}, $state',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  step.state == OrderStepState.done
                      ? Icons.check_circle
                      : step.state == OrderStepState.current
                          ? Icons.radio_button_checked
                          : Icons.radio_button_unchecked,
                  size: 20,
                  color: reached ? AppColors.brandOnPrimary : const Color(0x99FFFFFF),
                ),
                Expanded(
                  child: last
                      ? const SizedBox.shrink()
                      : Container(
                          height: 2,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          color: reached ? AppColors.brandOnPrimary : const Color(0x55FFFFFF),
                        ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xs),
            ExcludeSemantics(
              child: Text(
                orderStepLabel(l10n, step.step),
                style: step.state == OrderStepState.current
                    ? AppTextStyles.onGradientStrong
                    : AppTextStyles.onGradient,
              ),
            ),
            for (final detail in details)
              Text(detail, style: AppTextStyles.onGradient.copyWith(fontSize: 12, height: 16 / 12)),
          ],
        ),
      ),
    );
  }
}
