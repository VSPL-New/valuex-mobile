import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../listing/presentation/category_picker_screen.dart';
import '../../domain/photo_chip.dart';
import '../providers/photo_search_providers.dart';

/// Opens the sheet that corrects one chip (frames 07 and 08). Null when the buyer changes nothing.
Future<PhotoChipEdit?> showPhotoChipSheet(
  BuildContext context, {
  required PhotoChip chip,
  required PhotoCategory? category,
}) {
  return showModalBottomSheet<PhotoChipEdit>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.brandBackground,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.xl)),
    ),
    builder: (context) => chip.isCategory && category != null
        ? CategoryChipSheet(chip: chip, category: category)
        : AttributeChipSheet(chip: chip, categoryCode: category?.code),
  );
}

/// The category read from the photo, the other candidates and the way to any other category.
class CategoryChipSheet extends StatefulWidget {
  final PhotoChip chip;
  final PhotoCategory category;

  const CategoryChipSheet({super.key, required this.chip, required this.category});

  @override
  State<CategoryChipSheet> createState() => _CategoryChipSheetState();
}

class _CategoryChipSheetState extends State<CategoryChipSheet> {
  late String _selected = widget.category.code;

  Future<void> _chooseOther() async {
    final navigator = Navigator.of(context);
    final code = await pickCategory(context, selectedCode: _selected, goodsOnly: true);
    if (code != null && mounted) navigator.pop(PhotoChipEdit.category(code));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final choices = <PhotoCategoryChoice>[widget.category, ...widget.category.alternatives];
    return _SheetBody(
      chip: widget.chip,
      title: l10n.photoSearchCategorySheetTitle,
      body: l10n.photoSearchCategorySheetBody,
      action: AppButton(
        label: l10n.photoSearchSearchAgain,
        onPressed: _selected == widget.category.code
            ? null
            : () => Navigator.of(context).pop(PhotoChipEdit.category(_selected)),
      ),
      children: [
        for (final choice in choices)
          _CategoryTile(
            title: choice.name,
            // A category the buyer picked themselves has no doubt to report.
            subtitle: choice.confidence > 0 && choice.confidence < 1
                ? l10n.photoSearchSure((choice.confidence * 100).round())
                : null,
            selected: choice.code == _selected,
            onTap: () => setState(() => _selected = choice.code),
          ),
        _CategoryTile(title: l10n.photoSearchOtherCategory, onTap: _chooseOther),
      ],
    );
  }
}

class _CategoryTile extends StatelessWidget {
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryTile({
    required this.title,
    required this.onTap,
    this.subtitle,
    this.selected = false,
  });

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.sm),
        child: Material(
          color: selected ? AppColors.brandSurfaceTint : AppColors.brandSurface,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            side: BorderSide(color: selected ? AppColors.brandPrimary : AppColors.brandDivider),
          ),
          clipBehavior: Clip.antiAlias,
          child: ListTile(
            selected: selected,
            title: Text(title, style: AppTextStyles.body),
            subtitle: subtitle == null ? null : Text(subtitle!, style: AppTextStyles.hint),
            trailing:
                selected ? const Icon(Icons.check_rounded, color: AppColors.brandPrimary) : null,
            onTap: onTap,
          ),
        ),
      );
}

/// The values of one attribute chip. A value read only as words can just be removed.
class AttributeChipSheet extends ConsumerStatefulWidget {
  final PhotoChip chip;
  final String? categoryCode;

  const AttributeChipSheet({super.key, required this.chip, required this.categoryCode});

  @override
  ConsumerState<AttributeChipSheet> createState() => _AttributeChipSheetState();
}

class _AttributeChipSheetState extends ConsumerState<AttributeChipSheet> {
  late String? _selected = widget.chip.valueCode;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final code = widget.categoryCode;
    final changed = _selected != null && _selected != widget.chip.valueCode;
    return _SheetBody(
      chip: widget.chip,
      title: widget.chip.label,
      body: l10n.photoSearchAttributeSheetBody(widget.chip.value),
      action: AppButton(
        label: l10n.photoSearchApply,
        onPressed: changed
            ? () => Navigator.of(context).pop(PhotoChipEdit.attribute(widget.chip.key, _selected!))
            : null,
      ),
      children: [if (code == null) _noOptions(l10n) else _options(l10n, code)],
    );
  }

  Widget _options(AppLocalizations l10n, String code) {
    final query = (category: code, key: widget.chip.key);
    return ref.watch(photoAttributeOptionsProvider(query)).when(
          loading: () => const LoadingIndicator(),
          error: (error, stack) => ErrorView(
            message: l10n.photoSearchOptionsFailed,
            onRetry: () => ref.invalidate(photoAttributeOptionsProvider(query)),
          ),
          data: (options) => options.isEmpty
              ? _noOptions(l10n)
              : Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    for (final option in options)
                      ChoiceChip(
                        label: Text(option.label),
                        selected: option.code == _selected,
                        materialTapTargetSize: MaterialTapTargetSize.padded,
                        onSelected: (_) => setState(() => _selected = option.code),
                      ),
                  ],
                ),
        );
  }

  Widget _noOptions(AppLocalizations l10n) =>
      Text(l10n.photoSearchNoOptions, style: AppTextStyles.hint);
}

/// The common frame of both sheets: title, explanation, choices, the action and Remove.
class _SheetBody extends StatelessWidget {
  final PhotoChip chip;
  final String title;
  final String body;
  final List<Widget> children;
  final Widget action;

  const _SheetBody({
    required this.chip,
    required this.title,
    required this.body,
    required this.children,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(header: true, child: Text(title, style: AppTextStyles.heading2)),
          const SizedBox(height: AppSpacing.sm),
          Text(body, style: AppTextStyles.hint),
          const SizedBox(height: AppSpacing.md),
          ...children,
          const SizedBox(height: AppSpacing.md),
          action,
          TextButton(
            style: TextButton.styleFrom(
              foregroundColor: AppColors.brandError,
              minimumSize: const Size.fromHeight(AppSizes.minTouchTarget),
            ),
            onPressed: () => Navigator.of(context).pop(PhotoChipEdit.remove(chip.id)),
            child: Text(l10n.photoSearchRemoveChip),
          ),
        ],
      ),
    );
  }
}
