import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/photo_search_state.dart';
import 'photo_gradient_page.dart';
import 'photo_thumbnail.dart';

/// Uploading with its progress, then "Looking at your photo" while the server works
/// (frames 04 and 05). Cancel goes back to the preview.
class PhotoSendingView extends StatelessWidget {
  static const double _thumbnail = 180;

  final PhotoSending sending;
  final VoidCallback onCancel;

  const PhotoSendingView({super.key, required this.sending, required this.onCancel});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final analysing = sending.isAnalysing;
    final title = analysing ? l10n.photoSearchAnalysing : l10n.photoSearchUploading;
    final percent = (sending.progress * 100).clamp(0, 100).round();
    return PhotoGradientPage(
      onBack: onCancel,
      footer: [PhotoOutlineButton(label: l10n.photoSearchCancel, onPressed: onCancel)],
      children: [
        const SizedBox(height: AppSpacing.xl),
        Center(
          child: SizedBox.square(
            dimension: _thumbnail,
            child: PhotoThumbnail(bytes: sending.photo.bytes, label: l10n.photoSearchPreviewLabel),
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Semantics(liveRegion: true, child: PhotoGradientText(title, isHeading: true)),
        const SizedBox(height: AppSpacing.md),
        LinearProgressIndicator(
          value: analysing ? null : sending.progress,
          minHeight: AppSpacing.sm,
          color: AppColors.brandOnPrimary,
          backgroundColor: AppColors.brandOnPrimary.withValues(alpha: 0.3),
          semanticsLabel: title,
        ),
        const SizedBox(height: AppSpacing.sm),
        PhotoGradientText(analysing ? l10n.photoSearchAnalysingBody : '$percent%'),
      ],
    );
  }
}
