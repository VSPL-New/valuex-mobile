import 'package:flutter/material.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/theme/spacing.dart';
import '../../../../../core/theme/text_styles.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/entities/pickup.dart';

/// What the seller chose in the address sheet: a saved address, or to add a new one.
sealed class PickupAddressChoice {
  const PickupAddressChoice();
}

class SavedPickupAddress extends PickupAddressChoice {
  final String id;

  const SavedPickupAddress(this.id);
}

class NewPickupAddress extends PickupAddressChoice {
  const NewPickupAddress();
}

/// Lets the seller pick another saved address or add a new one (LLD E.6). An address the courier
/// could not use is marked.
Future<PickupAddressChoice?> showPickupAddressSheet(BuildContext context,
    {required List<PickupAddressOption> addresses, String? selectedId}) {
  final l10n = AppLocalizations.of(context);
  return showModalBottomSheet<PickupAddressChoice>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    builder: (sheetContext) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(0, 0, 0, AppSpacing.md),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
              child: Semantics(
                header: true,
                child: Text(l10n.pickupChooseAddress, style: AppTextStyles.sectionTitle),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            for (final address in addresses)
              ListTile(
                selected: address.id == selectedId,
                leading: Icon(address.id == selectedId
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked),
                title: Text(address.label ?? address.line1, style: AppTextStyles.label),
                subtitle: Text(
                  [
                    if (address.label != null) address.line1,
                    '${address.city}, ${address.state} — ${address.pincode}',
                    if (!address.complete) l10n.pickupAddressIncomplete,
                  ].join('\n'),
                  style: AppTextStyles.hint
                      .copyWith(color: address.complete ? null : AppColors.brandError),
                ),
                onTap: () => Navigator.of(sheetContext).pop(SavedPickupAddress(address.id)),
              ),
            ListTile(
              leading: const Icon(Icons.add_location_alt_outlined, color: AppColors.brandPrimary),
              title: Text(l10n.pickupAddAddress,
                  style: AppTextStyles.label.copyWith(color: AppColors.brandLink)),
              onTap: () => Navigator.of(sheetContext).pop(const NewPickupAddress()),
            ),
          ],
        ),
      ),
    ),
  );
}
