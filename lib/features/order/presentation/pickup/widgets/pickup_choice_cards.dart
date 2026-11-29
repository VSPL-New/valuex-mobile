import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../../core/theme/colors.dart';
import '../../../../../core/theme/spacing.dart';
import '../../../../../core/theme/text_styles.dart';
import '../../../../../core/widgets/soft_card.dart';
import '../../../../../l10n/app_localizations.dart';
import '../../../domain/entities/incoming_order.dart';
import '../../../domain/entities/pickup.dart';

/// The Make's section title: an icon and a bold label.
class PickupSectionTitle extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;

  const PickupSectionTitle(
      {super.key, required this.icon, required this.color, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          ExcludeSemantics(child: Icon(icon, size: 16, color: color)),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Semantics(header: true, child: Text(title, style: AppTextStyles.sectionTitle)),
          ),
        ],
      ),
    );
  }
}

/// The pickup address card (Make). In schedule mode it opens the address chooser; an address the
/// courier could not use is flagged.
class PickupAddressCard extends StatelessWidget {
  final PickupAddress? address;
  final bool incomplete;
  final VoidCallback? onChange;

  const PickupAddressCard({super.key, this.address, this.incomplete = false, this.onChange});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final shown = address;
    return SoftCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const IconTile(icon: Icons.location_on_outlined, size: 36),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l10n.pickupAddressLabel, style: AppTextStyles.caption),
                const SizedBox(height: 2),
                if (shown == null)
                  Text(l10n.pickupNoAddress, style: AppTextStyles.label)
                else ...[
                  Text(
                    [shown.line1, if (shown.line2 case final line2? when line2.isNotEmpty) line2]
                        .join(', '),
                    style: AppTextStyles.label,
                  ),
                  Text('${shown.city}, ${shown.state} — ${shown.pincode}',
                      style: AppTextStyles.hint),
                ],
                if (incomplete)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.xs),
                    child: Text(l10n.pickupAddressIncomplete,
                        style: AppTextStyles.caption.copyWith(color: AppColors.brandError)),
                  ),
              ],
            ),
          ),
          if (onChange != null)
            Semantics(
              button: true,
              label: l10n.pickupChangeAddressLabel,
              excludeSemantics: true,
              child: TextButton(onPressed: onChange, child: Text(l10n.pickupChangeAddress)),
            ),
        ],
      ),
    );
  }
}

/// The date chips (Make): weekday, day of the month and month.
class PickupDateChips extends StatelessWidget {
  final List<PickupDateOption> dates;
  final DateTime? selected;
  final ValueChanged<DateTime> onSelected;

  const PickupDateChips(
      {super.key, required this.dates, required this.selected, required this.onSelected});

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    // A row sized by its tallest chip, so larger text grows the chips instead of clipping them.
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final (index, option) in dates.indexed) ...[
            if (index > 0) const SizedBox(width: AppSpacing.sm),
            _chip(locale, option.date),
          ],
        ],
      ),
    );
  }

  Widget _chip(String locale, DateTime date) {
    final isSelected = selected != null && DateUtils.isSameDay(date, selected);
    return Semantics(
      button: true,
      selected: isSelected,
      label: DateFormat.MMMMEEEEd(locale).format(date),
      excludeSemantics: true,
      child: InkWell(
        onTap: () => onSelected(date),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: Container(
          constraints: const BoxConstraints(minWidth: 60),
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? AppColors.brandPrimary.withValues(alpha: 0.15)
                : AppColors.brandSurface,
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: isSelected ? AppColors.brandPrimary : AppColors.brandBorder,
              width: isSelected ? 1.5 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(DateFormat.E(locale).format(date), style: AppTextStyles.caption),
              Text(
                '${date.day}',
                style: AppTextStyles.heading2.copyWith(
                    color: isSelected ? AppColors.brandPrimary : AppColors.brandForeground),
              ),
              Text(DateFormat.MMM(locale).format(date), style: AppTextStyles.caption),
            ],
          ),
        ),
      ),
    );
  }
}

/// The slot grid (Make): two columns; a slot that has started, or starts within two hours, is
/// shown closed (plan G3: no "Full", the courier takes a date only).
class PickupSlotGrid extends StatelessWidget {
  final List<PickupSlotOption> slots;
  final List<PickupSlotCode> open;
  final PickupSlotCode? selected;
  final ValueChanged<PickupSlotCode> onSelected;

  const PickupSlotGrid({
    super.key,
    required this.slots,
    required this.open,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return LayoutBuilder(builder: (context, constraints) {
      final width = (constraints.maxWidth - AppSpacing.sm) / 2;
      return Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final slot in slots)
            SizedBox(
              width: width,
              child: _SlotCard(
                name: slotName(l10n, slot.code),
                time: slotTime(context, slot),
                closedLabel: l10n.pickupSlotClosed,
                isOpen: open.contains(slot.code),
                isSelected: slot.code == selected,
                onTap: () => onSelected(slot.code),
              ),
            ),
        ],
      );
    });
  }
}

/// The slot's name in the app's language.
String slotName(AppLocalizations l10n, PickupSlotCode code) => switch (code) {
      PickupSlotCode.morning => l10n.pickupSlotMorning,
      PickupSlotCode.afternoon => l10n.pickupSlotAfternoon,
      PickupSlotCode.evening => l10n.pickupSlotEvening,
    };

/// "10:00 AM – 1:00 PM" in the phone's time format.
String slotTime(BuildContext context, PickupSlotOption slot) {
  final material = MaterialLocalizations.of(context);
  String format(String hhmm) {
    final parts = hhmm.split(':');
    final time = TimeOfDay(
        hour: int.tryParse(parts.first) ?? 0,
        minute: int.tryParse(parts.elementAtOrNull(1) ?? '') ?? 0);
    return material.formatTimeOfDay(time);
  }

  return AppLocalizations.of(context).pickupSlotTime(format(slot.from), format(slot.to));
}

class _SlotCard extends StatelessWidget {
  final String name;
  final String time;
  final String closedLabel;
  final bool isOpen;
  final bool isSelected;
  final VoidCallback onTap;

  const _SlotCard({
    required this.name,
    required this.time,
    required this.closedLabel,
    required this.isOpen,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: isSelected ? AppColors.brandAccent.withValues(alpha: 0.1) : AppColors.brandSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(
          color: isSelected ? AppColors.brandAccent : AppColors.brandBorder,
          width: isSelected ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(child: Text(name, style: AppTextStyles.caption)),
              if (isSelected) const Icon(Icons.check, size: 14, color: AppColors.brandAccent),
              if (!isOpen)
                Text(closedLabel,
                    style: AppTextStyles.caption.copyWith(color: AppColors.brandError)),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(time,
              style: AppTextStyles.label
                  .copyWith(color: isSelected ? AppColors.brandAccent : AppColors.brandMutedText)),
        ],
      ),
    );
    return Semantics(
      button: true,
      enabled: isOpen,
      selected: isSelected,
      label: isOpen ? '$name, $time' : '$name, $time, $closedLabel',
      excludeSemantics: true,
      child: Opacity(
        opacity: isOpen ? 1 : 0.4,
        child: InkWell(
          onTap: isOpen ? onTap : null,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          child: card,
        ),
      ),
    );
  }
}

/// The logistics partner card (Make): the courier the buyer chose (plan G5).
class PickupPartnerCard extends StatelessWidget {
  final String? courierName;

  const PickupPartnerCard({super.key, this.courierName});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SoftCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.pickupPartnerLabel, style: AppTextStyles.caption),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              const IconTile(icon: Icons.local_shipping_outlined, size: 40),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(courierName ?? l10n.pickupPartnerFallback, style: AppTextStyles.label),
                    Text(l10n.pickupPartnerFeatures, style: AppTextStyles.hint),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
