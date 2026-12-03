import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/network/api_error.dart';
import '../../../../core/network/api_error_messages.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import '../../../../core/widgets/brand_gradient_button.dart';
import '../../../../core/widgets/error_view.dart';
import '../../../../core/widgets/loading_indicator.dart';
import '../../../../core/widgets/square_back_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/delivery_reschedule.dart';
import '../../domain/entities/pickup.dart';
import '../../domain/entities/tracking.dart';
import '../pickup/widgets/pickup_choice_cards.dart';
import '../providers/delivery_reschedule_providers.dart';
import '../tracking/tracking_screen.dart';

/// Reschedule Delivery (US-032, Sprint 6 LLD H.7), opened from the failed-delivery notification and
/// from tracking. Shows the courier's reason, "Attempt n of 3" as a progress bar, the final-attempt
/// warning, the 7 offered days and the slots (a preferred time, plan G8), and the corrections the
/// buyer may make (address line 2, landmark, phone; city and pincode cannot change). After the
/// window closes the courier tries again on its own, and the screen says so.
class RescheduleDeliveryScreen extends ConsumerStatefulWidget {
  final String orderId;

  const RescheduleDeliveryScreen({super.key, required this.orderId});

  @override
  ConsumerState<RescheduleDeliveryScreen> createState() => _RescheduleDeliveryScreenState();
}

class _RescheduleDeliveryScreenState extends ConsumerState<RescheduleDeliveryScreen> {
  final _phone = TextEditingController();
  final _line2 = TextEditingController();
  final _landmark = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  NotifierProvider<DeliveryRescheduleController, DeliveryRescheduleState> get _provider =>
      deliveryRescheduleControllerProvider(widget.orderId);

  DeliveryRescheduleController get _controller => ref.read(_provider.notifier);

  @override
  void initState() {
    super.initState();
    Future.microtask(_controller.load);
  }

  @override
  void dispose() {
    _phone.dispose();
    _line2.dispose();
    _landmark.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? true)) return;
    final error = await _controller.submit(
      phone: _phone.text,
      addressLine2: _line2.text,
      landmark: _landmark.text,
    );
    if (error == null || !mounted) return;
    final l10n = AppLocalizations.of(context);
    final message = switch (error.code) {
      RescheduleErrors.invalidTime => l10n.rescheduleErrorInvalidTime,
      RescheduleErrors.logisticsUnavailable => l10n.rescheduleErrorUnavailable,
      // The screen itself now explains these two.
      RescheduleErrors.notAllowed || RescheduleErrors.maxAttemptsReached => null,
      _ => apiErrorMessage(l10n, error),
    };
    if (message != null) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(message)));
    }
  }

  void _back() => context.canPop() ? context.pop() : context.go(RouteNames.home);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(_provider);
    final options = state.options;
    final header = _Header(orderNumber: options?.orderNumber, onBack: _back);
    final Widget body;
    if (state.rescheduled case final tracking?) {
      body = _Padded(
        children: [_DoneCard(tracking: tracking, orderId: widget.orderId)],
      );
    } else if (_endedMessage(l10n, state.error) case final ended?) {
      body = _Padded(
        children: [
          TrackingBanner(text: ended, icon: Icons.info_outline, error: false),
          const SizedBox(height: AppSpacing.md),
          OutlinedButton(
            onPressed: () => context.go(RouteNames.orderTracking(widget.orderId)),
            child: Text(l10n.rescheduleTrackOrder),
          ),
        ],
      );
    } else if (options == null) {
      body = state.error != null
          ? ErrorView(
              message: _loadError(l10n, state.error),
              onRetry: _controller.load,
            )
          : const Center(child: LoadingIndicator());
    } else {
      body = Form(
        key: _formKey,
        child: _Padded(children: _content(l10n, state, options)),
      );
    }
    return Scaffold(
      backgroundColor: AppColors.brandBackground,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          header,
          Expanded(child: body),
        ],
      ),
    );
  }

  /// The window closed (the courier will try again by itself) or the last attempt failed.
  static String? _endedMessage(AppLocalizations l10n, Object? error) => switch (error) {
        ApiError(code: RescheduleErrors.notAllowed) => l10n.rescheduleClosed,
        ApiError(code: RescheduleErrors.maxAttemptsReached) => l10n.rescheduleMaxAttempts,
        _ => null,
      };

  static String _loadError(AppLocalizations l10n, Object? error) => switch (error) {
        ApiError(code: RescheduleErrors.notFound) => l10n.rescheduleNotFound,
        _ => l10n.rescheduleLoadFailed,
      };

  List<Widget> _content(
    AppLocalizations l10n,
    DeliveryRescheduleState state,
    DeliveryRescheduleOptions options,
  ) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final when = [
      PickupSectionTitle(
        icon: Icons.calendar_today,
        color: AppColors.brandPrimary,
        title: l10n.rescheduleSelectDate,
      ),
      PickupDateChips(
        dates: [
          for (final date in options.dates)
            PickupDateOption(date: date, openSlots: PickupSlotCode.values),
        ],
        selected: state.date,
        onSelected: _controller.selectDate,
      ),
      const SizedBox(height: AppSpacing.lg),
      PickupSectionTitle(
        icon: Icons.schedule,
        color: AppColors.brandAccent,
        title: l10n.rescheduleSelectSlot,
      ),
      Text(l10n.rescheduleSlotHint, style: AppTextStyles.hint),
      const SizedBox(height: AppSpacing.sm),
      PickupSlotGrid(
        slots: options.slots,
        open: PickupSlotCode.values,
        selected: state.slot,
        onSelected: _controller.selectSlot,
      ),
      const SizedBox(height: AppSpacing.lg),
    ];
    final address = [
      _AddressSection(
        options: options,
        phone: _phone,
        line2: _line2,
        landmark: _landmark,
      ),
      const SizedBox(height: AppSpacing.lg),
    ];
    return [
      _AttemptCard(options: options),
      if (options.finalAttempt) ...[
        const SizedBox(height: AppSpacing.sm),
        TrackingBanner(
          text: l10n.rescheduleFinalAttempt,
          icon: Icons.warning_amber_rounded,
          error: true,
        ),
      ],
      if (options.respondBy case final respondBy?) ...[
        const SizedBox(height: AppSpacing.sm),
        Text(
          l10n.rescheduleRespondBy(
            DateFormat('d MMM, h:mm a', locale).format(respondBy),
          ),
          style: AppTextStyles.hint,
        ),
      ],
      const SizedBox(height: AppSpacing.lg),
      // An address problem puts the address first (LLD H.6).
      if (options.addressFirst) ...[
        ...address,
        ...when,
      ] else ...[
        ...when,
        ...address,
      ],
      BrandGradientButton(
        key: const ValueKey('reschedule-confirm'),
        label: l10n.rescheduleConfirm,
        isLoading: state.isSubmitting,
        onPressed: state.canSubmit ? () => unawaited(_submit()) : null,
      ),
    ];
  }
}

class _Padded extends StatelessWidget {
  final List<Widget> children;

  const _Padded({required this.children});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(AppSpacing.md),
      children: children,
    );
  }
}

/// The courier's reason and "Attempt n of 3" as a progress bar (Flutter notes).
class _AttemptCard extends StatelessWidget {
  final DeliveryRescheduleOptions options;

  const _AttemptCard({required this.options});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final attempt = l10n.trackingAttempt(options.attempts, options.maxAttempts);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.brandSurface,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.brandBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              reasonText(l10n, options.reason),
              style: AppTextStyles.sectionTitle,
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              attempt,
              style: AppTextStyles.label.copyWith(color: AppColors.brandError),
            ),
            const SizedBox(height: AppSpacing.xs),
            Semantics(
              container: true,
              label: attempt,
              excludeSemantics: true,
              child: LinearProgressIndicator(
                value: options.maxAttempts == 0 ? 0 : options.attempts / options.maxAttempts,
                minHeight: 8,
                borderRadius: BorderRadius.circular(AppRadius.sm),
                color: AppColors.brandError,
                backgroundColor: AppColors.brandErrorTint,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The courier's reason in the app's language.
String reasonText(AppLocalizations l10n, DeliveryFailureReason reason) => switch (reason) {
      DeliveryFailureReason.buyerUnavailable => l10n.rescheduleReasonUnavailable,
      DeliveryFailureReason.addressIssue => l10n.rescheduleReasonAddress,
      DeliveryFailureReason.refused => l10n.rescheduleReasonRefused,
      DeliveryFailureReason.other => l10n.rescheduleReasonOther,
    };

/// The delivery address (read only, except line 2 and the landmark) and the phone.
class _AddressSection extends StatelessWidget {
  final DeliveryRescheduleOptions options;
  final TextEditingController phone;
  final TextEditingController line2;
  final TextEditingController landmark;

  const _AddressSection({
    required this.options,
    required this.phone,
    required this.line2,
    required this.landmark,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final address = options.address;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        PickupSectionTitle(
          icon: Icons.location_on_outlined,
          color: AppColors.brandPrimary,
          title: l10n.rescheduleAddressTitle,
        ),
        if (address != null) ...[
          Text(
            [
              address.line1,
              address.city,
              address.pincode,
            ].where((part) => part.isNotEmpty).join(', '),
            style: AppTextStyles.body,
          ),
          const SizedBox(height: AppSpacing.xs),
        ],
        Text(l10n.rescheduleAddressLocked, style: AppTextStyles.hint),
        const SizedBox(height: AppSpacing.sm),
        TextFormField(
          key: const ValueKey('reschedule-line2'),
          controller: line2,
          maxLength: 100,
          decoration: InputDecoration(
            labelText: l10n.rescheduleLine2,
            hintText: address?.line2,
          ),
        ),
        TextFormField(
          key: const ValueKey('reschedule-landmark'),
          controller: landmark,
          maxLength: 100,
          decoration: InputDecoration(labelText: l10n.rescheduleLandmark),
        ),
        TextFormField(
          key: const ValueKey('reschedule-phone'),
          controller: phone,
          keyboardType: TextInputType.phone,
          inputFormatters: [FilteringTextInputFormatter.digitsOnly],
          maxLength: 10,
          decoration: InputDecoration(
            labelText: l10n.reschedulePhone,
            hintText: options.maskedPhone,
          ),
          validator: (value) {
            final text = value?.trim() ?? '';
            return text.isEmpty || RegExp(r'^[6-9]\d{9}$').hasMatch(text)
                ? null
                : l10n.reschedulePhoneInvalid;
          },
        ),
      ],
    );
  }
}

/// The courier accepted the new date: the updated estimate (AC3).
class _DoneCard extends StatelessWidget {
  final OrderTracking tracking;
  final String orderId;

  const _DoneCard({required this.tracking, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final eta = tracking.eta;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const Icon(
          Icons.event_available,
          size: 56,
          color: AppColors.brandSuccess,
        ),
        const SizedBox(height: AppSpacing.sm),
        Semantics(
          header: true,
          liveRegion: true,
          child: Text(
            l10n.rescheduleDoneTitle,
            textAlign: TextAlign.center,
            style: AppTextStyles.heading2,
          ),
        ),
        if (eta != null)
          Text(
            l10n.rescheduleDoneEta(DateFormat.yMMMEd(locale).format(eta)),
            textAlign: TextAlign.center,
            style: AppTextStyles.body,
          ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(48)),
          onPressed: () => context.go(RouteNames.orderTracking(orderId)),
          child: Text(l10n.rescheduleTrackOrder),
        ),
      ],
    );
  }
}

class _Header extends StatelessWidget {
  final String? orderNumber;
  final VoidCallback onBack;

  const _Header({required this.orderNumber, required this.onBack});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final number = orderNumber ?? '';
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
                child: Text(
                  l10n.rescheduleTitle,
                  style: AppTextStyles.heading2,
                ),
              ),
              if (number.isNotEmpty)
                Text(
                  l10n.trackingOrderNumber(number),
                  style: AppTextStyles.hint,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
