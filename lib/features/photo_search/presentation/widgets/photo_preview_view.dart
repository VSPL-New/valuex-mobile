import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../listing/data/photo_source.dart';
import 'photo_gradient_page.dart';
import 'photo_header.dart';
import 'photo_quota_line.dart';
import 'photo_thumbnail.dart';

/// The picked photo with Retake and Use photo (frame 03). Retaking counts nothing.
class PhotoPreviewView extends StatelessWidget {
  final PickedPhoto photo;
  final VoidCallback onBack;
  final VoidCallback onRetake;
  final VoidCallback onUse;

  const PhotoPreviewView({
    super.key,
    required this.photo,
    required this.onBack,
    required this.onRetake,
    required this.onUse,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final height = MediaQuery.sizeOf(context).height;
    return ColoredBox(
      color: AppColors.brandForeground,
      child: SafeArea(
        child: Column(
          children: [
            PhotoHeader(onBack: onBack, onDark: true, title: l10n.photoSearchPreviewTitle),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppSpacing.md),
                children: [
                  SizedBox(
                    height: height * 0.5,
                    child: PhotoThumbnail(bytes: photo.bytes, label: l10n.photoSearchPreviewLabel),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  PhotoGradientText(l10n.photoSearchPreviewHint),
                  const SizedBox(height: AppSpacing.sm),
                  const PhotoQuotaLine(),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.md),
              child: Row(
                children: [
                  Expanded(
                    child: PhotoOutlineButton(
                      label: l10n.photoSearchRetake,
                      icon: Icons.refresh_rounded,
                      onPressed: onRetake,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: PhotoLightButton(
                      label: l10n.photoSearchUsePhoto,
                      icon: Icons.check_rounded,
                      onPressed: onUse,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
