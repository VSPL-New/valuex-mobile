import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/photo_search_failure.dart';
import 'photo_gradient_page.dart';

/// Why photo search is closed to this buyer today (frames 13 and 14). Plan names and prices come
/// with the plans screen (US-038), so none are shown here.
class PhotoPaywallView extends StatelessWidget {
  final String code;
  final VoidCallback onBack;
  final VoidCallback onPlans;

  const PhotoPaywallView({
    super.key,
    required this.code,
    required this.onBack,
    required this.onPlans,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final (title, body, action) = switch (code) {
      PhotoSearchCodes.subscriptionExpired => (
          l10n.photoSearchSubscriptionTitle,
          l10n.photoSearchSubscriptionBody,
          l10n.photoSearchRenew,
        ),
      PhotoSearchCodes.dailyLimit => (
          l10n.photoSearchLimitTitle,
          l10n.photoSearchLimitBody,
          l10n.photoSearchUpgrade,
        ),
      _ => (l10n.photoSearchPremiumTitle, l10n.photoSearchPremiumBody, l10n.photoSearchUpgrade),
    };
    return PhotoGradientPage(
      onBack: onBack,
      children: [
        const SizedBox(height: AppSpacing.xl),
        const ExcludeSemantics(
          child: Icon(Icons.lock_outline_rounded, size: 64, color: AppColors.brandOnPrimary),
        ),
        const SizedBox(height: AppSpacing.md),
        Semantics(liveRegion: true, child: PhotoGradientText(title, isHeading: true)),
        const SizedBox(height: AppSpacing.sm),
        PhotoGradientText(body),
        const SizedBox(height: AppSpacing.lg),
        PhotoLightButton(label: action, onPressed: onPlans),
        const SizedBox(height: AppSpacing.sm),
        PhotoOutlineButton(label: l10n.photoSearchMaybeLater, onPressed: onBack),
        if (code == PhotoSearchCodes.dailyLimit) ...[
          const SizedBox(height: AppSpacing.md),
          PhotoGradientText(l10n.photoSearchLimitReset),
        ],
      ],
    );
  }
}
