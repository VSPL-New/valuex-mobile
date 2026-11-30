import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/theme/spacing.dart';
import '../../../../../core/theme/text_styles.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/entities/tracking.dart';
import '../tracking_text.dart';

/// The shipment's steps, oldest at the top, with time and place (US-029, LLD G.6). The newest step
/// is marked as the current one.
class TrackingTimeline extends StatelessWidget {
  final List<TrackingCheckpoint> checkpoints;

  const TrackingTimeline({super.key, required this.checkpoints});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final format = DateFormat('d MMM, h:mm a', Localizations.localeOf(context).toLanguageTag());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < checkpoints.length; i++)
          _Step(
            label: checkpointLabel(l10n, checkpoints[i].code),
            detail: [
              format.format(checkpoints[i].at.toLocal()),
              if (checkpoints[i].location case final place? when place.isNotEmpty) place,
            ].join(' · '),
            current: i == checkpoints.length - 1,
            last: i == checkpoints.length - 1,
            problem: checkpoints[i].code == TrackingCheckpointCode.deliveryFailed ||
                checkpoints[i].code == TrackingCheckpointCode.lost ||
                checkpoints[i].code == TrackingCheckpointCode.delayed,
          ),
      ],
    );
  }
}

class _Step extends StatelessWidget {
  final String label;
  final String detail;
  final bool current;
  final bool last;
  final bool problem;

  const _Step({
    required this.label,
    required this.detail,
    required this.current,
    required this.last,
    required this.problem,
  });

  @override
  Widget build(BuildContext context) {
    final color = problem
        ? AppColors.brandError
        : current
            ? AppColors.brandPrimary
            : AppColors.brandSuccess;
    return MergeSemantics(
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 24,
              child: Column(
                children: [
                  Container(
                    width: 14,
                    height: 14,
                    margin: const EdgeInsets.only(top: 3),
                    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
                  ),
                  if (!last)
                    const Expanded(child: VerticalDivider(width: 2, color: AppColors.brandDivider)),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: AppSpacing.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(label,
                        style: AppTextStyles.label
                            .copyWith(fontWeight: current ? FontWeight.w700 : FontWeight.w500)),
                    Text(detail, style: AppTextStyles.caption),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
