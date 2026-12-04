import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';

/// The title row of the photo search pages: back, title and optionally the Premium badge.
class PhotoHeader extends StatelessWidget {
  final VoidCallback onBack;
  final String? title;

  /// White words, for the gradient and dark pages.
  final bool onDark;
  final bool showPremium;

  const PhotoHeader({
    super.key,
    required this.onBack,
    this.title,
    this.onDark = false,
    this.showPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final color = onDark ? AppColors.brandOnPrimary : AppColors.brandForeground;
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        children: [
          IconButton(
            tooltip: l10n.commonBack,
            constraints: const BoxConstraints(
              minWidth: AppSizes.minTouchTarget,
              minHeight: AppSizes.minTouchTarget,
            ),
            onPressed: onBack,
            icon: Icon(Icons.arrow_back_rounded, color: color),
          ),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Semantics(
              header: true,
              child: Text(
                title ?? l10n.photoSearchTitle,
                style: AppTextStyles.heading2.copyWith(color: color),
              ),
            ),
          ),
          if (showPremium) ...[
            const SizedBox(width: AppSpacing.sm),
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.brandSurface,
                borderRadius: BorderRadius.circular(999),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.sm,
                  vertical: AppSpacing.xs,
                ),
                child: Text(
                  l10n.photoSearchPremium,
                  style: AppTextStyles.caption.copyWith(color: AppColors.brandLink),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
