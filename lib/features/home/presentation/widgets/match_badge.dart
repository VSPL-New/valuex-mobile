import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../search/domain/listing_match.dart';

/// How well a listing fits the buyer's photo (US-040). The label is told by icon and words, not by
/// colour alone. The card around it speaks it, see [matchSpoken].
class MatchBadge extends StatelessWidget {
  final ListingMatch match;

  const MatchBadge({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (Color color, IconData? icon, String? words) = switch (match.label) {
      MatchLabel.best => (
          AppColors.brandSuccess,
          Icons.check_circle_rounded,
          l10n.photoSearchBestMatch
        ),
      MatchLabel.good => (AppColors.brandSuccess, null, null),
      MatchLabel.partial => (
          AppColors.noteWarningIcon,
          Icons.info_outline_rounded,
          l10n.photoSearchPartialMatch
        ),
    };
    return DecoratedBox(
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(AppRadius.md)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 12, color: AppColors.brandOnPrimary),
                  const SizedBox(width: AppSpacing.xs),
                ],
                Text(
                  l10n.photoSearchMatchPercent(match.percent),
                  style: AppTextStyles.caption.copyWith(color: AppColors.brandOnPrimary),
                ),
              ],
            ),
            if (words != null)
              Text(words, style: AppTextStyles.caption.copyWith(color: AppColors.brandOnPrimary)),
          ],
        ),
      ),
    );
  }
}

/// The match as a screen reader says it, for example "91 percent match, Best match".
String matchSpoken(AppLocalizations l10n, ListingMatch match) => [
      l10n.photoSearchMatchSpoken(match.percent),
      if (match.label == MatchLabel.best) l10n.photoSearchBestMatch,
      if (match.label == MatchLabel.partial) l10n.photoSearchPartialMatch,
    ].join(', ');
