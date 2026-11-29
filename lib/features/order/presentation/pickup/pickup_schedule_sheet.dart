import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/pickup.dart';
import '../providers/pickup_providers.dart';
import 'widgets/pickup_choice_cards.dart';
import 'widgets/pickup_result_view.dart';

/// View Schedule (US-027, LLD E.6): date, slot, address, courier and AWB, the label link and
/// Reschedule while reschedules remain. Returns true when the seller chose to reschedule.
Future<bool?> showPickupScheduleSheet(BuildContext context, String orderId) {
  return showModalBottomSheet<bool>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (_) => PickupScheduleSheet(orderId: orderId),
  );
}

class PickupScheduleSheet extends ConsumerWidget {
  final String orderId;

  const PickupScheduleSheet({super.key, required this.orderId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final schedule = ref.watch(pickupScheduleProvider(orderId));
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(AppSpacing.md, 0, AppSpacing.md, AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Semantics(
              header: true,
              child: Text(l10n.pickupScheduleTitle, style: AppTextStyles.sectionTitle),
            ),
            const SizedBox(height: AppSpacing.md),
            ...schedule.when(
              data: (pickup) => _details(context, l10n, pickup),
              loading: () => const [LoadingIndicator()],
              error: (_, __) => [
                ErrorView(
                  message: l10n.pickupScheduleLoadFailed,
                  onRetry: () => ref.invalidate(pickupScheduleProvider(orderId)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _details(BuildContext context, AppLocalizations l10n, PickupSchedule pickup) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    String day(DateTime date) => DateFormat.yMMMEd(locale).format(date);
    final address = pickup.address;
    return [
      if (pickup.isArranging && pickup.requestedDate == null) _Note(text: l10n.pickupArranging),
      if (pickup.bookingError != null)
        _Note(text: bookingErrorText(l10n, pickup.bookingError), error: true),
      if (pickup.date case final date?) _Row(label: l10n.pickupScheduleDate, value: day(date)),
      if (pickup.slot case final slot?)
        _Row(
            label: l10n.pickupScheduleSlot,
            value: '${slotName(l10n, slot.code)}, ${slotTime(context, slot)}'),
      if (pickup.requestedDate case final requested?)
        _Note(text: l10n.pickupScheduleRequested(day(requested))),
      if (address != null) _Row(label: l10n.pickupAddressLabel, value: address.lines.join('\n')),
      if (pickup.courierName case final courier?)
        _Row(label: l10n.pickupScheduleCourier, value: courier),
      if (pickup.awb case final awb?) _Row(label: l10n.pickupScheduleAwb, value: awb),
      if (pickup.isBooked)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: Text(l10n.pickupScheduleContact, style: AppTextStyles.hint),
        ),
      if (pickup.labelUrl case final label?)
        OutlinedButton.icon(
          icon: const Icon(Icons.download_outlined),
          label: Text(l10n.pickupScheduleDownloadLabel),
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: label));
            if (context.mounted) {
              ScaffoldMessenger.of(context)
                ..hideCurrentSnackBar()
                ..showSnackBar(SnackBar(content: Text(l10n.pickupScheduleLabelCopied)));
            }
          },
        ),
      if (pickup.isBooked && pickup.reschedulesLeft > 0) ...[
        const SizedBox(height: AppSpacing.sm),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(l10n.pickupScheduleReschedule),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.pickupReschedulesLeft(pickup.reschedulesLeft),
            style: AppTextStyles.caption, textAlign: TextAlign.center),
      ],
    ];
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;

  const _Row({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: MergeSemantics(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: AppTextStyles.caption),
            Text(value, style: AppTextStyles.label),
          ],
        ),
      ),
    );
  }
}

class _Note extends StatelessWidget {
  final String text;
  final bool error;

  const _Note({required this.text, this.error = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(text,
          style: AppTextStyles.body
              .copyWith(color: error ? AppColors.brandError : AppColors.brandPrimary)),
    );
  }
}
