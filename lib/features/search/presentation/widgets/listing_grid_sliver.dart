import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../core/theme/spacing.dart';
import '../../../home/presentation/widgets/listing_card.dart';
import '../../domain/search_listing.dart';
import '../search_labels.dart';

/// Result cards two to a row, in the order given. A tap opens the listing.
class ListingGridSliver extends StatelessWidget {
  final List<SearchListing> items;

  const ListingGridSliver({super.key, required this.items});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
          childCount: (items.length + 1) ~/ 2,
          (context, row) {
            final second = row * 2 + 1 < items.length ? items[row * 2 + 1] : null;
            return Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.md - 4),
              child: IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(child: _card(context, items[row * 2])),
                    const SizedBox(width: AppSpacing.md - 4),
                    Expanded(
                      child: second == null ? const SizedBox.shrink() : _card(context, second),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _card(BuildContext context, SearchListing listing) => ListingCard(
        listing: listing.toCardListing(),
        onTap: () => context.push(RouteNames.listingView(listing.id)),
      );
}
