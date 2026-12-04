import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/realtime/realtime_providers.dart';
import '../../../../core/utils/provider_retry.dart';
import '../../../listing_view/domain/public_listing.dart';
import '../../../listing_view/presentation/providers/listing_view_providers.dart';

/// The listing of a conversation as the buyer sees it now (what offers it takes and the buyer's
/// open negotiation), read again when an offer or agreement on it changes.
final chatOfferListingProvider = FutureProvider.autoDispose.family<PublicListing, String>(
  (ref, listingId) {
    final events = ref.watch(negotiationEventsProvider).listen((event) {
      if (event.data['listingId'] == listingId) ref.invalidate(publicListingProvider(listingId));
    });
    ref.onDispose(events.cancel);
    return ref.watch(publicListingProvider(listingId).future);
  },
  retry: noAutoRetry,
);
