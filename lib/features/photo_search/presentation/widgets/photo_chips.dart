import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/photo_chip.dart';

/// "What we saw": one chip for each thing read from the photo. A tap edits it and the cross takes
/// it away; each is its own control of full size.
class PhotoChips extends StatelessWidget {
  final List<PhotoChip> chips;
  final bool enabled;
  final ValueChanged<PhotoChip> onEdit;
  final ValueChanged<PhotoChip> onRemove;

  const PhotoChips({
    super.key,
    required this.chips,
    required this.onEdit,
    required this.onRemove,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          header: true,
          child: Text(l10n.photoSearchChipsTitle, style: AppTextStyles.label),
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [for (final chip in chips) _chip(l10n, chip)],
        ),
      ],
    );
  }

  Widget _chip(AppLocalizations l10n, PhotoChip chip) {
    // The category chip is labelled with its own value, so the field is named instead.
    final label = chip.isCategory ? l10n.photoSearchCategoryField : chip.label;
    return Material(
      key: ValueKey('photo-chip-${chip.id}'),
      color: AppColors.brandSurface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(999),
        side: BorderSide(color: chip.weak ? AppColors.brandPrimary : AppColors.brandControlBorder),
      ),
      clipBehavior: Clip.antiAlias,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: Semantics(
              button: true,
              enabled: enabled,
              label: chip.weak
                  ? l10n.photoSearchChipEditUnsure(label, chip.value)
                  : l10n.photoSearchChipEdit(label, chip.value),
              excludeSemantics: true,
              onTap: enabled ? () => onEdit(chip) : null,
              child: InkWell(
                onTap: enabled ? () => onEdit(chip) : null,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(
                    minHeight: AppSizes.minTouchTarget,
                    minWidth: AppSizes.minTouchTarget,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: AppSpacing.md),
                    child: Center(
                      widthFactor: 1,
                      heightFactor: 1,
                      child: Text(
                        chip.weak ? l10n.photoSearchChipUnsure(chip.value) : chip.value,
                        style: AppTextStyles.body,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          IconButton(
            tooltip: l10n.photoSearchChipRemoveNamed(label, chip.value),
            constraints: const BoxConstraints(
              minWidth: AppSizes.minTouchTarget,
              minHeight: AppSizes.minTouchTarget,
            ),
            onPressed: enabled ? () => onRemove(chip) : null,
            icon: const Icon(Icons.close_rounded, size: 18),
          ),
        ],
      ),
    );
  }
}
