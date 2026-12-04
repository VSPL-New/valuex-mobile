import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/photo_search_result.dart';

/// One line about the results: amber for a warning, tinted for information.
class PhotoBanner extends StatelessWidget {
  final String text;
  final bool isWarning;

  const PhotoBanner(this.text, {super.key, this.isWarning = false});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: isWarning ? AppColors.sellNoteTint : AppColors.brandSurfaceTint,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.md),
            child: Row(
              children: [
                Icon(
                  isWarning ? Icons.error_outline_rounded : Icons.auto_awesome_rounded,
                  color: isWarning ? AppColors.noteWarningIcon : AppColors.brandAccent,
                ),
                const SizedBox(width: AppSpacing.sm),
                Expanded(child: Text(text, style: AppTextStyles.body)),
              ],
            ),
          ),
        ),
      );
}

/// What the buyer should know about these results (US-039 edge cases, US-040).
List<PhotoBanner> photoBanners(AppLocalizations l10n, PhotoSearchResult result) {
  bool warns(String code) => result.warnings.contains(code);
  return [
    if (result.advisoryCode == PhotoNotices.noHighMatches)
      PhotoBanner(l10n.photoSearchNoHighMatches, isWarning: true),
    if (warns(PhotoNotices.lowConfidence)) PhotoBanner(l10n.photoSearchLowConfidence),
    if (result.similarMessage != null) PhotoBanner(l10n.photoSearchSimilar),
    if (warns(PhotoNotices.multipleItems))
      PhotoBanner(l10n.photoSearchMultipleItems, isWarning: true),
    if (warns(PhotoNotices.screenshot)) PhotoBanner(l10n.photoSearchScreenshot, isWarning: true),
    if (warns(PhotoNotices.chipsDropped))
      PhotoBanner(l10n.photoSearchChipsDropped, isWarning: true),
  ];
}
