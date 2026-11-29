import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/theme/spacing.dart';
import '../../../../../core/theme/text_styles.dart';
import '../../../../../core/widgets/brand_gradient_button.dart';
import '../../../../../core/widgets/loading_indicator.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/entities/pickup.dart';
import '../../providers/pickup_providers.dart';
import 'pickup_choice_cards.dart';

/// What Schedule Pickup shows after the seller confirmed (LLD E.6): the courier being booked, the
/// Make's "Pickup Scheduled!" page, the failure with "Try again", or the promise to notify.
class PickupResultView extends StatelessWidget {
  final PickupPhase phase;
  final PickupSchedule? schedule;
  final bool rescheduling;
  final VoidCallback onDone;
  final VoidCallback onTryAgain;

  const PickupResultView({
    super.key,
    required this.phase,
    this.schedule,
    this.rescheduling = false,
    required this.onDone,
    required this.onTryAgain,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (title, lines, action) = switch (phase) {
      PickupPhase.booked => (
          l10n.pickupBooked,
          _bookedLines(context),
          _button(l10n.pickupDone, onDone)
        ),
      PickupPhase.failed => (
          l10n.pickupFailedTitle,
          [
            rescheduling
                ? l10n.pickupRescheduleFailed
                : bookingErrorText(l10n, schedule?.bookingError)
          ],
          _button(l10n.pickupTryAgain, onTryAgain),
        ),
      PickupPhase.stillArranging => (
          l10n.pickupArranging,
          [l10n.pickupStillArranging],
          _button(l10n.pickupDone, onDone),
        ),
      _ => (l10n.pickupArranging, [l10n.pickupArrangingHint], null),
    };
    return SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Badge(failed: phase == PickupPhase.failed),
              const SizedBox(height: AppSpacing.lg),
              Semantics(
                header: true,
                liveRegion: true,
                child: Text(title, style: AppTextStyles.heading2, textAlign: TextAlign.center),
              ),
              const SizedBox(height: AppSpacing.sm),
              for (final line in lines)
                Text(line, style: AppTextStyles.hint, textAlign: TextAlign.center),
              const SizedBox(height: AppSpacing.lg),
              action ?? const LoadingIndicator(),
            ],
          ),
        ),
      ),
    );
  }

  List<String> _bookedLines(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final booked = schedule;
    if (booked == null) return const [];
    final locale = Localizations.localeOf(context).toLanguageTag();
    return [
      if (booked.date case final date?) DateFormat.MMMEd(locale).format(date),
      if (booked.slot case final slot?) slotTime(context, slot),
      if (booked.courierName case final courier?) l10n.pickupBookedCourier(courier),
      if (booked.awb case final awb?) l10n.pickupAwb(awb),
    ];
  }

  static Widget _button(String label, VoidCallback onPressed) => SizedBox(
        width: double.infinity,
        child: BrandGradientButton(label: label, onPressed: onPressed),
      );
}

/// The seller's text for a booking failure code (LLD 0.4).
String bookingErrorText(AppLocalizations l10n, String? code) => switch (code) {
      PickupErrors.noLogistics => l10n.sellerOrdersNoLogistics,
      PickupErrors.invalidAddress => l10n.pickupAddressIncomplete,
      PickupErrors.invalidTimeslot => l10n.pickupErrorInvalidTimeslot,
      _ => l10n.sellerOrdersBookingFailed,
    };

class _Badge extends StatelessWidget {
  final bool failed;

  const _Badge({required this.failed});

  @override
  Widget build(BuildContext context) {
    final color = failed ? AppColors.brandError : AppColors.brandAccent;
    return ExcludeSemantics(
      child: Container(
        width: 96,
        height: 96,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: 0.1),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
        ),
        child: Icon(failed ? Icons.error_outline : Icons.local_shipping_outlined,
            size: 40, color: color),
      ),
    );
  }
}
