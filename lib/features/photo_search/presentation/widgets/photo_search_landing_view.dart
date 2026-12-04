import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../listing/data/photo_source.dart';
import '../providers/photo_search_controller.dart';
import '../providers/photo_search_providers.dart';
import 'photo_gradient_page.dart';
import 'photo_quota_line.dart';

/// The start of photo search: camera or gallery, and what is left today.
class PhotoSearchLandingView extends ConsumerWidget {
  final VoidCallback onBack;

  const PhotoSearchLandingView({super.key, required this.onBack});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final quota = ref.watch(photoQuotaProvider).value;
    final controller = ref.read(photoSearchControllerProvider.notifier);
    return PhotoGradientPage(
      onBack: onBack,
      showPremium: quota != null && !quota.isUnlimited,
      footer: [
        for (final benefit in [
          l10n.photoSearchBenefitRead,
          l10n.photoSearchBenefitRank,
          l10n.photoSearchBenefitPrivate,
        ])
          Padding(
            padding: const EdgeInsets.only(top: AppSpacing.sm),
            child: Row(
              children: [
                const Icon(Icons.check_rounded, color: AppColors.brandOnPrimary),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Align(alignment: Alignment.centerLeft, child: PhotoGradientText(benefit)),
                ),
              ],
            ),
          ),
      ],
      children: [
        const SizedBox(height: AppSpacing.lg),
        const ExcludeSemantics(
          child: Icon(Icons.photo_camera_rounded, size: 96, color: AppColors.brandOnPrimary),
        ),
        const SizedBox(height: AppSpacing.md),
        PhotoGradientText(l10n.photoSearchFindTitle, isHeading: true),
        const SizedBox(height: AppSpacing.sm),
        PhotoGradientText(l10n.photoSearchFindBody),
        const SizedBox(height: AppSpacing.lg),
        PhotoLightButton(
          label: l10n.photoSearchUseCamera,
          icon: Icons.photo_camera_outlined,
          onPressed: () => controller.pick(PhotoSourceKind.camera),
        ),
        const SizedBox(height: AppSpacing.md),
        PhotoOutlineButton(
          label: l10n.photoSearchChooseGallery,
          icon: Icons.photo_library_outlined,
          onPressed: () => controller.pick(PhotoSourceKind.gallery),
        ),
        const SizedBox(height: AppSpacing.md),
        const PhotoQuotaLine(),
      ],
    );
  }
}
