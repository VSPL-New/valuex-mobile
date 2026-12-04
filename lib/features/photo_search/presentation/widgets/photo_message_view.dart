import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/app_button.dart';

/// One way on from an empty or failed search.
class PhotoAction {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;

  const PhotoAction(this.label, this.onPressed, {this.icon});
}

/// An empty or failed photo search (frames 11, 15 to 19): what happened and what can be done. The
/// first action is filled, the second outlined and any other a text link.
class PhotoMessageView extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? body;
  final List<String> tips;

  /// Whether the attempt was counted, when that matters.
  final String? note;
  final List<PhotoAction> actions;

  const PhotoMessageView({
    super.key,
    required this.icon,
    required this.title,
    required this.actions,
    this.body,
    this.tips = const [],
    this.note,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ExcludeSemantics(child: Icon(icon, size: 48, color: AppColors.brandPrimary)),
          const SizedBox(height: AppSpacing.md),
          Semantics(
            liveRegion: true,
            child: Text(title, style: AppTextStyles.heading2, textAlign: TextAlign.center),
          ),
          if (body != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(body!, style: AppTextStyles.body, textAlign: TextAlign.center),
          ],
          if (tips.isNotEmpty) const SizedBox(height: AppSpacing.md),
          for (final tip in tips)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: Row(
                children: [
                  const Icon(Icons.check_rounded, color: AppColors.brandSuccess),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(child: Text(tip, style: AppTextStyles.body)),
                ],
              ),
            ),
          if (note != null) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(note!, style: AppTextStyles.hint, textAlign: TextAlign.center),
          ],
          const SizedBox(height: AppSpacing.lg),
          for (final (index, action) in actions.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.sm),
              child: index < 2
                  ? AppButton(
                      label: action.label,
                      icon: action.icon,
                      onPressed: action.onPressed,
                      isOutlined: index == 1,
                    )
                  : TextButton(
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.brandLink,
                        minimumSize: const Size.fromHeight(AppSizes.minTouchTarget),
                      ),
                      onPressed: action.onPressed,
                      child: Text(action.label, textAlign: TextAlign.center),
                    ),
            ),
        ],
      ),
    );
  }
}
