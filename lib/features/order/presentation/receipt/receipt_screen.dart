import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/network/api_error.dart';
import '../../../../core/network/api_error_messages.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/square_back_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../home/presentation/main_nav.dart';
import '../../../listing/data/photo_source.dart';
import '../../domain/entities/receipt.dart';
import '../providers/packing_providers.dart';
import '../providers/receipt_providers.dart';
import 'confirm_receipt_dialog.dart';
import 'widgets/receipt_cards.dart';
import 'widgets/receipt_photo_grid.dart';

/// Confirm Delivery (US-030, Sprint 6 LLD I.5, Figma Make "Confirm Delivery"), opened from the
/// delivery notification and from tracking. Photos are optional (validation rule "upload optional
/// but recommended"), so the confirm button never waits for them. Confirming opens the two-step
/// dialog and completes the order (US-031); reporting a problem comes with support or disputes and
/// says "coming soon" until then (US-030 plan G5), as does rating the seller (US-031 plan G7).
class ReceiptScreen extends ConsumerStatefulWidget {
  final String orderId;

  const ReceiptScreen({super.key, required this.orderId});

  @override
  ConsumerState<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends ConsumerState<ReceiptScreen> {
  NotifierProvider<ReceiptController, ReceiptState> get _provider =>
      receiptControllerProvider(widget.orderId);

  ReceiptController get _controller => ref.read(_provider.notifier);

  @override
  void initState() {
    super.initState();
    Future.microtask(_controller.load);
  }

  Future<void> _add(ReceiptProofKind kind) async {
    final l10n = AppLocalizations.of(context);
    final source = await _chooseSource(l10n);
    if (source == null || !mounted) return;
    final photos = ref.read(photoSourceProvider);
    final state = ref.read(_provider);
    try {
      final picked = await photos.pick(
        source,
        limit: state.rules.max(kind) - state.count(kind),
      );
      for (final photo in picked) {
        if (!mounted) return;
        final inspection = await photos.inspect(photo.bytes);
        if (!mounted) return;
        if (inspection == null) {
          _say(l10n.packingErrorPhotoInvalid);
          continue;
        }
        final error = await _controller.addPhoto(kind, photo, inspection);
        if (error != null) _onError(error);
      }
    } on PhotoAccessDeniedException {
      if (mounted) _say(l10n.packingPhotoDenied);
    }
  }

  Future<PhotoSourceKind?> _chooseSource(AppLocalizations l10n) {
    return showModalBottomSheet<PhotoSourceKind>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l10n.packingTakePhoto),
              onTap: () => Navigator.of(sheetContext).pop(PhotoSourceKind.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.packingChooseGallery),
              onTap: () => Navigator.of(sheetContext).pop(PhotoSourceKind.gallery),
            ),
          ],
        ),
      ),
    );
  }

  void _onError(ApiError error) {
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    if (error.code == PackingErrors.actionNotAllowed) {
      // The order was confirmed meanwhile (another device or the 7-day auto-confirmation).
      _say(l10n.receiptNotOpen);
      unawaited(_controller.load());
      return;
    }
    _say(switch (error.code) {
      PackingErrors.uploadFailed => l10n.receiptErrorUploadFailed,
      PackingErrors.qualityLow => l10n.packingErrorQualityLow,
      PackingErrors.proofLimit => l10n.packingErrorLimit,
      'ERROR_VALIDATION' => l10n.packingErrorPhotoInvalid,
      'ERROR_ORDER_NOT_FOUND' => l10n.receiptNotFound,
      _ => apiErrorMessage(l10n, error),
    });
  }

  void _say(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _back() => context.canPop() ? context.pop() : context.go(RouteNames.home);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(_provider);
    final view = state.view;
    final header = _Header(onBack: _back);
    if (view == null) {
      return Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            Expanded(
              child: state.error != null
                  ? ErrorView(
                      message: _loadError(l10n, state.error),
                      onRetry: _controller.load,
                    )
                  : const Center(child: LoadingIndicator()),
            ),
          ],
        ),
      );
    }
    return Scaffold(
      backgroundColor: AppColors.brandBackground,
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        children: [
          header,
          const SizedBox(height: AppSpacing.md),
          for (final child in _content(l10n, state, view))
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: child,
            ),
        ],
      ),
    );
  }

  static String _loadError(AppLocalizations l10n, Object? error) => switch (error) {
        ApiError(code: 'ERROR_ORDER_NOT_FOUND') => l10n.receiptNotFound,
        ApiError(code: PackingErrors.actionNotAllowed) => l10n.receiptNotYet,
        _ => l10n.receiptLoadFailed,
      };

  List<Widget> _content(
    AppLocalizations l10n,
    ReceiptState state,
    ReceiptView view,
  ) {
    return [
      ReceiptOrderCard(view: view),
      const SizedBox(height: AppSpacing.lg),
      Semantics(
        header: true,
        child: Text(l10n.receiptPhotosTitle, style: AppTextStyles.sectionTitle),
      ),
      const SizedBox(height: 12),
      const ReceiptChecklistCard(),
      const SizedBox(height: AppSpacing.md),
      ReceiptPhotoGrid(
        state: state,
        onAdd: (kind) => unawaited(_add(kind)),
        onRemove: (proof) async {
          final error = await _controller.remove(proof.id);
          if (error != null) _onError(error);
        },
        onRetry: (photo) async {
          final error = await _controller.retry(photo.localId);
          if (error != null) _onError(error);
        },
        onDiscard: (photo) => _controller.discard(photo.localId),
      ),
      if (view.sellerPhotos.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.md),
        SellerPhotosTile(photos: view.sellerPhotos),
      ],
      const SizedBox(height: AppSpacing.md),
      if (view.isOpen) ...[
        FilledButton(
          key: const ValueKey('receipt-confirm'),
          style: FilledButton.styleFrom(
            backgroundColor: AppColors.brandPrimary,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(AppRadius.xl),
            ),
          ),
          // Photos are optional (plan G13): confirming never waits for them.
          onPressed: state.isConfirming ? null : () => unawaited(_confirm(view)),
          child: Text(
            view.paidOnline ? l10n.receiptConfirm : l10n.receiptConfirmNoEscrow,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        // Disputes are Sprint 8 and support Sprint 11 (plan G5).
        ReceiptWarningCard(onReportProblem: () => showComingSoon(context)),
        const SizedBox(height: AppSpacing.lg),
        ReceiptAcknowledgeNote(view: view),
      ] else
        ReceiptCompletedCard(
          view: view,
          justConfirmed: state.justConfirmed,
          // Ratings are Sprint 8 (plan G7).
          onRate: () => showComingSoon(context),
        ),
    ];
  }

  /// The two-step confirmation (US-031); the screen turns into the completed view on success.
  Future<void> _confirm(ReceiptView view) async {
    _controller.beginConfirm();
    final outcome = await ConfirmReceiptDialog.show(
      context,
      paidOnline: view.paidOnline,
      onConfirm: _controller.confirm,
    );
    final error = outcome?.error;
    if (error == null || !mounted) return;
    final l10n = AppLocalizations.of(context);
    switch (error.code) {
      case ReceiptErrors.alreadyConfirmed:
        _say(l10n.receiptAlreadyConfirmed);
      case ReceiptErrors.disputePending:
        _say(l10n.receiptDisputePending);
      default:
        _onError(error);
    }
  }
}

class _Header extends StatelessWidget {
  final VoidCallback onBack;

  const _Header({required this.onBack});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: const BoxDecoration(
        color: AppColors.brandSurface,
        border: Border(bottom: BorderSide(color: AppColors.brandDivider)),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SquareBackButton(onPressed: onBack),
              const SizedBox(height: AppSpacing.sm),
              Semantics(
                header: true,
                child: Text(l10n.receiptTitle, style: AppTextStyles.heading2),
              ),
              Text(l10n.receiptSubtitle, style: AppTextStyles.hint),
            ],
          ),
        ),
      ),
    );
  }
}
