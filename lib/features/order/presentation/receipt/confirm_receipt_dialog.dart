import 'package:flutter/material.dart';

import '../../../../core/network/api_error.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../l10n/app_localizations.dart';

/// How the dialog ended when the buyer went through with it: [error] is null when the order is
/// completed. A cancelled dialog returns null instead.
class ConfirmReceiptOutcome {
  final ApiError? error;

  const ConfirmReceiptOutcome([this.error]);

  bool get confirmed => error == null;
}

/// The one-time confirmation (US-031, Sprint 6 LLD J.5, plan G10): first "Confirm item received in
/// good condition?", then the warning that quality can no longer be disputed (`WARNING_CANNOT_UNDO`).
/// Two steps, so a tap by mistake never completes the order (edge case EC1).
class ConfirmReceiptDialog extends StatefulWidget {
  /// Online payment in escrow: the last step says the seller will be paid.
  final bool paidOnline;

  /// Sends the confirmation; returns why it failed, or null.
  final Future<ApiError?> Function() onConfirm;

  const ConfirmReceiptDialog({
    super.key,
    required this.paidOnline,
    required this.onConfirm,
  });

  /// Shows the dialog; null when the buyer cancelled.
  static Future<ConfirmReceiptOutcome?> show(
    BuildContext context, {
    required bool paidOnline,
    required Future<ApiError?> Function() onConfirm,
  }) {
    return showDialog<ConfirmReceiptOutcome>(
      context: context,
      barrierDismissible: false,
      builder: (_) => ConfirmReceiptDialog(paidOnline: paidOnline, onConfirm: onConfirm),
    );
  }

  @override
  State<ConfirmReceiptDialog> createState() => _ConfirmReceiptDialogState();
}

class _ConfirmReceiptDialogState extends State<ConfirmReceiptDialog> {
  bool _warned = false;
  bool _sending = false;

  Future<void> _confirm() async {
    setState(() => _sending = true);
    final error = await widget.onConfirm();
    if (!mounted) return;
    Navigator.of(context).pop(ConfirmReceiptOutcome(error));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final buttonStyle = FilledButton.styleFrom(
      backgroundColor: AppColors.brandPrimary,
      minimumSize: const Size(48, 48),
    );
    final textButtonStyle = TextButton.styleFrom(minimumSize: const Size(48, 48));
    if (!_warned) {
      return AlertDialog(
        key: const ValueKey('confirm-receipt-step-1'),
        title: Semantics(
          header: true,
          child: Text(l10n.confirmReceiptQuestion, style: AppTextStyles.sectionTitle),
        ),
        content: Text(l10n.confirmReceiptQuestionBody),
        actions: [
          TextButton(
            style: textButtonStyle,
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l10n.commonCancel),
          ),
          FilledButton(
            key: const ValueKey('confirm-receipt-continue'),
            style: buttonStyle,
            onPressed: () => setState(() => _warned = true),
            child: Text(l10n.confirmReceiptContinue),
          ),
        ],
      );
    }
    return AlertDialog(
      key: const ValueKey('confirm-receipt-step-2'),
      icon: const Icon(Icons.warning_amber_rounded, color: AppColors.noteWarningIcon, size: 32),
      title: Semantics(
        header: true,
        child: Text(l10n.confirmReceiptWarningTitle, style: AppTextStyles.sectionTitle),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.confirmReceiptCannotUndo, style: AppTextStyles.label),
          const SizedBox(height: AppSpacing.sm),
          Text(
            widget.paidOnline ? l10n.confirmReceiptReleaseNote : l10n.confirmReceiptCompleteNote,
          ),
        ],
      ),
      actions: [
        TextButton(
          style: textButtonStyle,
          onPressed: _sending ? null : () => setState(() => _warned = false),
          child: Text(l10n.commonBack),
        ),
        FilledButton(
          key: const ValueKey('confirm-receipt-send'),
          style: buttonStyle,
          onPressed: _sending ? null : _confirm,
          child: _sending
              ? Semantics(
                  label: l10n.confirmReceiptSending,
                  child: const SizedBox.square(
                    dimension: 20,
                    child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                  ),
                )
              : Text(l10n.confirmReceiptConfirm),
        ),
      ],
    );
  }
}
