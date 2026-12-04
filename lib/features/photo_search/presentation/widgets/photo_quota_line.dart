import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../providers/photo_search_providers.dart';
import 'photo_gradient_page.dart';

/// "6 photo searches left today" on a dark page; nothing for an unlimited plan or when unknown.
class PhotoQuotaLine extends ConsumerWidget {
  const PhotoQuotaLine({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final remaining = ref.watch(photoQuotaProvider).value?.remainingToday;
    if (remaining == null) return const SizedBox.shrink();
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.auto_awesome_rounded, size: 16, color: AppColors.brandOnPrimary),
        const SizedBox(width: AppSpacing.sm),
        Flexible(
          child: PhotoGradientText(AppLocalizations.of(context).photoSearchRemaining(remaining)),
        ),
      ],
    );
  }
}
