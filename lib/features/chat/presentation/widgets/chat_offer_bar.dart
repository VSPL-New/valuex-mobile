import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../listing_view/presentation/providers/listing_view_providers.dart';
import '../../../negotiation/presentation/offer_sheet.dart';
import '../providers/chat_offer_provider.dart';
import '../providers/chat_thread_controller.dart';

/// Lets the buyer make an offer without leaving the conversation (US-017): "Make an Offer" when the
/// listing takes offers and the buyer has none open, "View offer" when one is open, nothing when
/// the server says offers are not possible. The offer then shows in the thread as a card.
class ChatOfferBar extends ConsumerWidget {
  final String threadId;
  final String listingId;

  const ChatOfferBar({super.key, required this.threadId, required this.listingId});

  Future<void> _makeOffer(BuildContext context, WidgetRef ref, num price) async {
    final made = await showOfferSheet(context, listingId: listingId, askingPrice: price);
    if (made == null) return;
    ref.invalidate(publicListingProvider(listingId));
    await ref.read(chatThreadControllerProvider(threadId).notifier).refresh();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listing = ref.watch(chatOfferListingProvider(listingId)).value;
    if (listing == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final open = listing.negotiationId;
    final price = listing.price;
    final VoidCallback onPressed;
    final String label;
    if (open != null) {
      label = l10n.listingViewViewOffer;
      onPressed = () => unawaited(context.push(RouteNames.negotiation(open)));
    } else if (listing.capabilities.offer.available && price != null) {
      label = l10n.previewMakeOffer;
      onPressed = () => unawaited(_makeOffer(context, ref, price));
    } else {
      return const SizedBox.shrink();
    }
    return Container(
      color: AppColors.brandSurface,
      padding: const EdgeInsetsDirectional.fromSTEB(AppSpacing.md, AppSpacing.xs, AppSpacing.md, 0),
      alignment: AlignmentDirectional.centerStart,
      child: ActionChip(
        avatar: const Icon(Icons.local_offer_outlined, size: 16),
        label: Text(label),
        onPressed: onPressed,
      ),
    );
  }
}
