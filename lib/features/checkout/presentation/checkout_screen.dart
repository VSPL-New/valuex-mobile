import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/network/api_error.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/widgets/brand_gradient_button.dart';
import '../../../core/widgets/error_view.dart';
import '../../../core/widgets/loading_indicator.dart';
import '../../../core/widgets/square_back_button.dart';
import '../../../l10n/app_localizations.dart';
import '../../cart/domain/cart.dart';
import '../../cart/presentation/cart_error_messages.dart';
import '../../cart/presentation/providers/cart_providers.dart';
import 'checkout_error_messages.dart';
import 'providers/checkout_notifier.dart';
import 'widgets/checkout_line_tile.dart';
import 'widgets/checkout_pay_view.dart';
import 'widgets/checkout_review_view.dart';

/// Checkout (US-021, Sprint 5 LLD E.7). Step one reviews the chosen cart lines and, once the buyer
/// ticks the terms and continues, starts the checkout. Step two shows the server's summary with the
/// 15-minute countdown and pays through the gateway. A paid checkout opens the order confirmation; an
/// expired or cancelled one says the cart is still saved.
class CheckoutScreen extends ConsumerStatefulWidget {
  final CheckoutArgs args;

  const CheckoutScreen({super.key, required this.args});

  /// The screen for a route: `/checkout/new?items=a,b` reviews those cart lines, `/checkout/<id>` shows
  /// a started checkout. Keyed by what it works on, so a replacement by another checkout (resume) gets
  /// a fresh state.
  factory CheckoutScreen.fromRoute({required String checkoutId, String? items}) {
    final args = checkoutId == RouteNames.checkoutNewId
        ? CheckoutArgs.review(items == null || items.isEmpty ? const [] : items.split(','))
        : CheckoutArgs.started(checkoutId);
    return CheckoutScreen(key: ValueKey(args), args: args);
  }

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  bool _terms = false;

  CheckoutArgs get _args => widget.args;

  CheckoutNotifier get _notifier => ref.read(checkoutProvider(_args).notifier);

  @override
  void initState() {
    super.initState();
    if (_args.checkoutId != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) unawaited(_notifier.load());
      });
    }
  }

  void _toCart() => context.go(RouteNames.cart);

  void _back() => context.canPop() ? context.pop() : context.go(RouteNames.cart);

  void _onChange(CheckoutState? previous, CheckoutState next) {
    if (next.end == CheckoutEnd.paid && previous?.end != CheckoutEnd.paid) {
      context.pushReplacement(RouteNames.checkoutConfirmation(next.checkout!.checkoutId));
    } else if (next.end == CheckoutEnd.cancelled && previous?.end != CheckoutEnd.cancelled) {
      _toCart();
    }
    final error = next.error;
    if (error != null && error != previous?.error && _args.checkoutId == null) {
      // The cart may have moved on (price, shipping, availability): read it again.
      unawaited(ref.read(cartProvider.notifier).refreshQuietly());
    }
  }

  Future<void> _chooseDelivery(CartLine line) async {
    await context.push(RouteNames.cartDelivery(line.itemId));
    if (mounted) unawaited(ref.read(cartProvider.notifier).refreshQuietly());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    ref.listen<CheckoutState>(checkoutProvider(_args), _onChange);
    final state = ref.watch(checkoutProvider(_args));
    return Scaffold(
      backgroundColor: AppColors.brandBackground,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Header(title: l10n.checkoutTitle, onBack: _back),
          Expanded(child: _body(context, l10n, state)),
        ],
      ),
    );
  }

  Widget _body(BuildContext context, AppLocalizations l10n, CheckoutState state) {
    final checkout = state.checkout;
    if (state.end == CheckoutEnd.timedOut) {
      return _EndView(
        title: l10n.checkoutTimedOutTitle,
        message: l10n.checkoutErrorTimeout,
        button: l10n.checkoutBackToCart,
        onPressed: _toCart,
      );
    }
    if (state.end == CheckoutEnd.closed) {
      return _EndView(
        title: l10n.checkoutClosedTitle,
        message: l10n.checkoutErrorClosed,
        button: l10n.checkoutBackToCart,
        onPressed: _toCart,
      );
    }
    if (state.end != null) return const LoadingIndicator();
    if (checkout != null) {
      return CheckoutPayView(
        checkout: checkout,
        state: state,
        onPay: () =>
            unawaited(checkout.isPickupOnly ? _notifier.confirm() : _notifier.pay(context)),
        onCheckAgain: () => unawaited(_notifier.load()),
        onCancel: () => unawaited(_notifier.cancel()),
        onDeadline: () => unawaited(_notifier.deadlineReached()),
      );
    }
    if (_args.checkoutId != null) {
      final error = state.error;
      if (error == null || state.loading) return const LoadingIndicator();
      return ErrorView(
        message: error is ApiError && error.code != null
            ? checkoutErrorMessage(l10n, error)
            : l10n.checkoutLoadFailed,
        onRetry: () => unawaited(_notifier.load()),
      );
    }
    return _review(context, l10n, state);
  }

  Widget _review(BuildContext context, AppLocalizations l10n, CheckoutState state) {
    final cart = ref.watch(cartProvider);
    final data = cart.value;
    if (data == null) {
      return cart.hasError
          ? ErrorView(
              message: cartErrorMessage(l10n, cart.error!),
              onRetry: () => ref.invalidate(cartProvider),
            )
          : const LoadingIndicator();
    }
    final lines = _selected(data, l10n);
    if (lines.isEmpty) {
      return _EndView(
        title: l10n.checkoutEmptyTitle,
        message: l10n.checkoutEmptyBody,
        button: l10n.checkoutBackToCart,
        onPressed: _toCart,
      );
    }
    final allReady = lines.every((entry) => entry.line.readyForCheckout);
    return CheckoutReviewView(
      lines: lines,
      termsAccepted: _terms,
      onTerms: (value) => setState(() => _terms = value),
      busy: state.isBusy,
      onContinue: _terms && allReady && !state.isBusy
          ? () => unawaited(_notifier.start(termsAccepted: _terms))
          : null,
      onChooseDelivery: (line) => unawaited(_chooseDelivery(line)),
      notices: [
        if (state.inProgressId != null)
          _inProgressNotice(l10n, state.inProgressId!, state.isBusy)
        else if (state.error != null)
          CheckoutNotice(message: checkoutErrorMessage(l10n, state.error!)),
      ],
    );
  }

  Widget _inProgressNotice(AppLocalizations l10n, String checkoutId, bool busy) {
    return CheckoutNotice(
      message: '${l10n.checkoutInProgressTitle}. ${l10n.checkoutInProgressBody}',
      actions: [
        TextButton(
          onPressed: busy ? null : () => context.pushReplacement(RouteNames.checkout(checkoutId)),
          child: Text(l10n.checkoutResume),
        ),
        TextButton(
          onPressed:
              busy ? null : () => unawaited(_notifier.cancelInProgress(termsAccepted: _terms)),
          child: Text(l10n.checkoutCancelAndContinue),
        ),
      ],
    );
  }

  /// The lines the buyer chose for this checkout; with no ids, every line that can be bought.
  List<ReviewLine> _selected(CartData data, AppLocalizations l10n) {
    final ids = _args.itemIds;
    return [
      for (final group in data.groups)
        for (final line in group.items)
          if (ids.isEmpty ? line.status.payable : ids.contains(line.itemId))
            (line: line, seller: group.sellerName ?? l10n.cartSellerFallback),
    ];
  }
}

class _Header extends StatelessWidget {
  final String title;
  final VoidCallback onBack;

  const _Header({required this.title, required this.onBack});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(color: AppColors.brandSurface),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              SquareBackButton(onPressed: onBack),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Semantics(
                  header: true,
                  child: Text(title, style: AppTextStyles.heading2),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// A checkout that cannot go on: what happened, that the cart is still saved, and the way back to it.
class _EndView extends StatelessWidget {
  final String title;
  final String message;
  final String button;
  final VoidCallback onPressed;

  const _EndView({
    required this.title,
    required this.message,
    required this.button,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Column(
        children: [
          const SizedBox(height: AppSpacing.xl),
          const ExcludeSemantics(
            child: Icon(Icons.schedule, size: 48, color: AppColors.brandMutedText),
          ),
          const SizedBox(height: AppSpacing.md),
          Semantics(
            header: true,
            liveRegion: true,
            child: Text(title, style: AppTextStyles.sectionTitle, textAlign: TextAlign.center),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(message, style: AppTextStyles.hint, textAlign: TextAlign.center),
          const SizedBox(height: AppSpacing.lg),
          BrandGradientButton(label: button, onPressed: onPressed),
        ],
      ),
    );
  }
}
