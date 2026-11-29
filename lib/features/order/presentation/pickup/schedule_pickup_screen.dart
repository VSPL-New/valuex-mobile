import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../../core/network/api_error.dart';
import '../../../../core/network/api_error_messages.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/brand_gradient_button.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/square_back_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../address/presentation/widgets/address_form_sheet.dart';
import '../../domain/entities/pickup.dart';
import '../providers/pickup_providers.dart';
import 'widgets/pickup_address_sheet.dart';
import 'widgets/pickup_choice_cards.dart';
import 'widgets/pickup_result_view.dart';

/// Schedule Pickup (US-027, Sprint 6 LLD E.6, Figma Make `PickupScheduleScreen`), opened from
/// Schedule Pickup and Reschedule Pickup on Incoming Orders and right after packing. The seller
/// picks a date, a slot and (first time) an address, confirms being available and, for an address
/// never shared, agrees to share it with the courier. Pops `true` once the pickup was accepted.
class SchedulePickupScreen extends ConsumerStatefulWidget {
  final String orderId;

  const SchedulePickupScreen({super.key, required this.orderId});

  @override
  ConsumerState<SchedulePickupScreen> createState() => _SchedulePickupScreenState();
}

class _SchedulePickupScreenState extends ConsumerState<SchedulePickupScreen> {
  NotifierProvider<PickupController, PickupState> get _provider =>
      pickupControllerProvider(widget.orderId);

  PickupController get _controller => ref.read(_provider.notifier);

  @override
  void initState() {
    super.initState();
    Future.microtask(_controller.load);
  }

  Future<void> _changeAddress(PickupState state) async {
    final options = state.options;
    if (options == null) return;
    final choice = options.addresses.isEmpty
        ? const NewPickupAddress()
        : await showPickupAddressSheet(context,
            addresses: options.addresses, selectedId: state.addressId);
    if (!mounted || choice == null) return;
    switch (choice) {
      case SavedPickupAddress(:final id):
        _controller.selectAddress(id);
      case NewPickupAddress():
        await _addAddress(options.addresses.isNotEmpty);
    }
  }

  Future<void> _addAddress(bool hasSavedAddresses) async {
    final saved = await showAddressFormSheet(context, hasSavedAddresses: hasSavedAddresses);
    if (!mounted || saved == null) return;
    await _controller.load(selectAddressId: saved.id);
  }

  Future<void> _confirm() async {
    final error = await _controller.confirm();
    if (error == null || !mounted) return;
    final l10n = AppLocalizations.of(context);
    switch (error.code) {
      case PickupErrors.actionNotAllowed:
        // Another device scheduled it, or the order moved on: back to the refreshed list.
        _say(l10n.sellerOrdersActionNotAllowed);
        context.pop(false);
      case PickupErrors.invalidAddress:
        _say(l10n.pickupAddressIncomplete);
        await _addAddress(true);
      default:
        _say(_message(l10n, error));
    }
  }

  static String _message(AppLocalizations l10n, ApiError error) => switch (error.code) {
        PickupErrors.invalidTimeslot => l10n.pickupErrorInvalidTimeslot,
        PickupErrors.noLogistics => l10n.sellerOrdersNoLogistics,
        PickupErrors.maxReschedules => l10n.pickupErrorMaxReschedules,
        PickupErrors.imageRequired => l10n.packingErrorImageRequired,
        'ERROR_ORDER_NOT_FOUND' => l10n.sellerOrdersNotFound,
        _ => apiErrorMessage(l10n, error),
      };

  void _say(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(_provider);
    final options = state.options;
    if (state.phase.index >= PickupPhase.arranging.index) {
      return Scaffold(
        body: PickupResultView(
          phase: state.phase,
          schedule: state.schedule,
          rescheduling: state.rescheduling,
          onDone: () => context
              .pop(state.phase == PickupPhase.booked || state.phase == PickupPhase.stillArranging),
          onTryAgain: () => unawaited(_controller.tryAgain()),
        ),
      );
    }
    final header = _Header(rescheduling: state.rescheduling, onBack: () => context.pop(false));
    if (options == null) {
      return Scaffold(
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            header,
            Expanded(
              child: state.error != null
                  ? ErrorView(
                      message: state.error is ApiError
                          ? _loadMessage(l10n, state.error! as ApiError)
                          : l10n.pickupLoadFailed,
                      onRetry: _controller.load)
                  : const Center(child: LoadingIndicator()),
            ),
          ],
        ),
      );
    }
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(bottom: AppSpacing.md),
              children: [
                header,
                const SizedBox(height: AppSpacing.md),
                for (final child in _content(l10n, state, options))
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
                    child: child,
                  ),
              ],
            ),
          ),
          _BottomBar(
            enabled: state.canConfirm,
            isLoading: state.phase == PickupPhase.submitting,
            onConfirm: _confirm,
          ),
        ],
      ),
    );
  }

  /// Before packing, the options answer that photos are missing; anything else is a load failure.
  static String _loadMessage(AppLocalizations l10n, ApiError error) =>
      error.code == PickupErrors.imageRequired
          ? l10n.packingErrorImageRequired
          : l10n.pickupLoadFailed;

  List<Widget> _content(AppLocalizations l10n, PickupState state, PickupOptions options) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final address = state.rescheduling ? options.current?.address : state.address?.address;
    return [
      PickupAddressCard(
        address: address,
        incomplete: !state.rescheduling && state.address != null && !state.address!.complete,
        onChange: state.rescheduling ? null : () => unawaited(_changeAddress(state)),
      ),
      const SizedBox(height: AppSpacing.lg),
      PickupSectionTitle(
          icon: Icons.calendar_today_outlined,
          color: AppColors.brandPrimary,
          title: l10n.pickupSelectDate),
      PickupDateChips(
          dates: options.dates, selected: state.date, onSelected: _controller.selectDate),
      const SizedBox(height: AppSpacing.lg),
      PickupSectionTitle(
          icon: Icons.schedule, color: AppColors.brandAccent, title: l10n.pickupSelectSlot),
      PickupSlotGrid(
        slots: options.slots,
        open: state.openSlots,
        selected: state.slot,
        onSelected: _controller.selectSlot,
      ),
      const SizedBox(height: AppSpacing.lg),
      PickupPartnerCard(courierName: options.courierName),
      const SizedBox(height: AppSpacing.md),
      CheckboxListTile(
        value: state.available,
        onChanged: (value) => _controller.setAvailable(value ?? false),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: EdgeInsets.zero,
        title: Text(l10n.pickupAvailable, style: AppTextStyles.body),
      ),
      if (state.consentNeeded)
        CheckboxListTile(
          value: state.consent,
          onChanged: (value) => _controller.setConsent(value ?? false),
          controlAffinity: ListTileControlAffinity.leading,
          contentPadding: EdgeInsets.zero,
          title: Text(l10n.pickupConsent, style: AppTextStyles.body),
        ),
      if (!state.rescheduling && options.scheduleBy != null)
        Text(l10n.pickupScheduleBy(DateFormat.MMMd(locale).add_jm().format(options.scheduleBy!)),
            style: AppTextStyles.hint),
      if (state.rescheduling)
        Text(l10n.pickupReschedulesLeft(options.reschedulesLeft), style: AppTextStyles.hint),
    ];
  }
}

class _Header extends StatelessWidget {
  final bool rescheduling;
  final VoidCallback onBack;

  const _Header({required this.rescheduling, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DecoratedBox(
      decoration: const BoxDecoration(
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
                child: Text(rescheduling ? l10n.pickupRescheduleTitle : l10n.pickupTitle,
                    style: AppTextStyles.heading2),
              ),
              Text(l10n.pickupSubtitle, style: AppTextStyles.hint),
            ],
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  final bool enabled;
  final bool isLoading;
  final VoidCallback onConfirm;

  const _BottomBar({required this.enabled, required this.isLoading, required this.onConfirm});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppColors.brandDivider)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(AppSpacing.md, 12, AppSpacing.md, AppSpacing.md),
          child: BrandGradientButton(
            label: AppLocalizations.of(context).pickupConfirm,
            onPressed: enabled ? onConfirm : null,
            isLoading: isLoading,
            trailingIcon: Icons.chevron_right,
          ),
        ),
      ),
    );
  }
}
