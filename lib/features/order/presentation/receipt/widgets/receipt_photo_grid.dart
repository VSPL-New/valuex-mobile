import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme/colors.dart';
import '../../../../../core/theme/spacing.dart';
import '../../../../../core/theme/text_styles.dart';
import '../../../../../core/widgets/app_image.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/entities/receipt.dart';
import '../../providers/receipt_providers.dart';

/// One slot of the grid: its kind and what fills it, if anything.
class _Slot {
  final ReceiptProofKind kind;
  final ReceiptProof? proof;
  final PendingReceiptPhoto? pending;

  const _Slot(this.kind, {this.proof, this.pending});
}

/// Make's row of fixed photo slots ("Photo 1", "Photo 2", "Photo 3") and the "n/3 photos
/// uploaded" counter. The package slots come first, then the item slots (plan G12); each slot
/// shows its photo with the time it was added, the upload in progress, a failed upload to retry,
/// or the camera tile.
class ReceiptPhotoGrid extends StatelessWidget {
  final ReceiptState state;
  final ValueChanged<ReceiptProofKind> onAdd;
  final ValueChanged<ReceiptProof> onRemove;
  final ValueChanged<PendingReceiptPhoto> onRetry;
  final ValueChanged<PendingReceiptPhoto> onDiscard;

  const ReceiptPhotoGrid({
    super.key,
    required this.state,
    required this.onAdd,
    required this.onRemove,
    required this.onRetry,
    required this.onDiscard,
  });

  List<_Slot> get _slots {
    final view = state.view!;
    return [
      for (final kind in ReceiptProofKind.values) ...[
        for (final proof in view.of(kind)) _Slot(kind, proof: proof),
        for (final pending in state.pendingOf(kind)) _Slot(kind, pending: pending),
        for (var i = state.count(kind); i < state.rules.max(kind); i++) _Slot(kind),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final slots = _slots;
    final open = state.view!.isOpen;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GridView.count(
          crossAxisCount: 3,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            for (final (index, slot) in slots.indexed)
              _tile(l10n, slot, index + 1, slots.length, open),
          ],
        ),
        const SizedBox(height: 12),
        Text(
          l10n.receiptPhotosUploaded(state.uploaded, slots.length),
          textAlign: TextAlign.center,
          style: AppTextStyles.caption,
        ),
      ],
    );
  }

  Widget _tile(
    AppLocalizations l10n,
    _Slot slot,
    int number,
    int total,
    bool open,
  ) {
    final what = slot.kind == ReceiptProofKind.packageReceived
        ? l10n.receiptKindPackage
        : l10n.receiptKindItem;
    final label = l10n.receiptSlotLabel(number, total, what);
    if (slot.proof case final proof?) {
      return _PhotoTile(
        key: ValueKey('receipt-proof-${proof.id}'),
        label: label,
        image: AppImage(source: proof.url ?? '', cacheWidth: 256),
        caption: DateFormat(
          'd MMM, h:mm a',
          l10n.localeName,
        ).format(proof.uploadedAt),
        onRemove: open ? () => onRemove(proof) : null,
      );
    }
    if (slot.pending case final pending?) {
      return _PhotoTile(
        key: ValueKey('receipt-pending-${pending.localId}'),
        label: pending.failed ? l10n.packingRetryUpload : l10n.packingUploading,
        image: Image.memory(pending.bytes, fit: BoxFit.cover, cacheWidth: 256),
        failed: pending.failed,
        uploading: !pending.failed,
        onTap: pending.failed ? () => onRetry(pending) : null,
        onRemove: pending.failed ? () => onDiscard(pending) : null,
      );
    }
    return _EmptySlot(
      key: ValueKey('receipt-slot-$number'),
      title: l10n.receiptPhotoSlot(number),
      label: label,
      onTap: open && state.canAdd(slot.kind) ? () => onAdd(slot.kind) : null,
    );
  }
}

class _PhotoTile extends StatelessWidget {
  final String label;
  final Widget image;
  final String? caption;
  final bool failed;
  final bool uploading;
  final VoidCallback? onTap;
  final VoidCallback? onRemove;

  const _PhotoTile({
    super.key,
    required this.label,
    required this.image,
    this.caption,
    this.failed = false,
    this.uploading = false,
    this.onTap,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      label: caption == null ? label : '$label, $caption',
      button: onTap != null,
      image: onTap == null,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child: Stack(
          fit: StackFit.expand,
          children: [
            InkWell(
              onTap: onTap,
              child: ExcludeSemantics(child: image),
            ),
            if (caption != null)
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: ExcludeSemantics(
                  child: ColoredBox(
                    color: const Color(0x99000000),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 2,
                      ),
                      child: Text(
                        caption!,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.caption.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            if (uploading)
              const ColoredBox(
                color: Color(0x66000000),
                child: Center(
                  child: SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            if (failed)
              IgnorePointer(
                child: ColoredBox(
                  color: AppColors.brandError.withValues(alpha: 0.55),
                  child: const Center(
                    child: Icon(Icons.refresh, color: Colors.white),
                  ),
                ),
              ),
            if (onRemove != null)
              Positioned(
                top: 0,
                right: 0,
                child: IconButton(
                  tooltip: l10n.packingRemovePhoto,
                  onPressed: onRemove,
                  icon: const DecoratedBox(
                    decoration: BoxDecoration(
                      color: Color(0xB3000000),
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(3),
                      child: Icon(Icons.close, size: 12, color: Colors.white),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Make's empty slot: a camera and "Photo n" on grey with a tinted border (solid, as in US-026).
class _EmptySlot extends StatelessWidget {
  final String title;
  final String label;
  final VoidCallback? onTap;

  const _EmptySlot({
    super.key,
    required this.title,
    required this.label,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: onTap != null,
      enabled: onTap != null,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: AppColors.brandBackground,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          side: const BorderSide(color: AppColors.brandOutline, width: 1.5),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.xl),
          ),
          // Scales down on small tiles with large text, so "Photo n" never overflows.
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.sm),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    Icons.photo_camera_outlined,
                    size: 28,
                    color: AppColors.brandPlaceholder,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    title,
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.brandMutedText,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
