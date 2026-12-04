import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../search/presentation/widgets/listing_grid_sliver.dart';
import '../../domain/photo_chip.dart';
import '../photo_search_messages.dart';
import '../providers/photo_search_controller.dart';
import '../providers/photo_search_state.dart';
import 'photo_banners.dart';
import 'photo_chip_sheets.dart';
import 'photo_chips.dart';
import 'photo_header.dart';
import 'photo_message_view.dart';

/// The results of a photo search (frames 06, 11 and 12): what was read from the photo, anything
/// worth knowing, and the listings in the server's order with more on scroll.
class PhotoResultsView extends ConsumerWidget {
  /// More is requested when this close to the end of the list.
  static const double _loadMoreDistance = 600;

  /// Keeps the last card clear of the floating camera button.
  static const double _bottomSpace = 96;

  final PhotoResults results;
  final VoidCallback onBack;

  const PhotoResultsView({super.key, required this.results, required this.onBack});

  Future<void> _apply(BuildContext context, WidgetRef ref, PhotoChipEdit edit) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final error = await ref.read(photoSearchControllerProvider.notifier).editChips(edit);
    if (error == null) return;
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(photoErrorText(l10n, error))));
  }

  Future<void> _edit(BuildContext context, WidgetRef ref, PhotoChip chip) async {
    final edit = await showPhotoChipSheet(context, chip: chip, category: results.result.category);
    if (edit != null && context.mounted) await _apply(context, ref, edit);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(photoSearchControllerProvider.notifier);
    final result = results.result;
    final empty = result.items.isEmpty && !result.hasNext;

    Widget box(Widget child) => SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md),
          sliver: SliverToBoxAdapter(child: child),
        );

    return Scaffold(
      floatingActionButton: empty
          ? null
          : FloatingActionButton(
              tooltip: l10n.photoSearchNewPhoto,
              backgroundColor: AppColors.brandPrimary,
              foregroundColor: AppColors.brandOnPrimary,
              onPressed: controller.reset,
              child: const Icon(Icons.photo_camera_outlined),
            ),
      body: SafeArea(
        child: Column(
          children: [
            PhotoHeader(onBack: onBack, title: l10n.photoSearchResultsTitle),
            if (results.isUpdating)
              LinearProgressIndicator(semanticsLabel: l10n.photoSearchUpdating),
            Expanded(
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.metrics.axis == Axis.vertical &&
                      notification.metrics.extentAfter < _loadMoreDistance) {
                    controller.loadMore();
                  }
                  return false;
                },
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    if (!empty)
                      box(Semantics(
                        liveRegion: true,
                        child: PhotoBanner(l10n.photoSearchFound(result.totalItems)),
                      )),
                    if (result.chips.isNotEmpty)
                      box(Padding(
                        padding: const EdgeInsets.only(bottom: AppSpacing.md),
                        child: PhotoChips(
                          chips: result.chips,
                          enabled: !results.isUpdating,
                          onEdit: (chip) => _edit(context, ref, chip),
                          onRemove: (chip) => _apply(context, ref, PhotoChipEdit.remove(chip.id)),
                        ),
                      )),
                    for (final banner in photoBanners(l10n, result)) box(banner),
                    if (empty)
                      box(_noResults(context, ref))
                    else
                      ListingGridSliver(items: result.items),
                    if (results.isLoadingMore)
                      box(const Padding(
                        padding: EdgeInsets.all(AppSpacing.md),
                        child: Center(child: CircularProgressIndicator()),
                      )),
                    if (results.loadMoreFailed)
                      box(Center(
                        child: TextButton(
                          style: TextButton.styleFrom(
                            minimumSize:
                                const Size(AppSizes.minTouchTarget, AppSizes.minTouchTarget),
                          ),
                          onPressed: controller.loadMore,
                          child: Text(l10n.searchLoadMoreFailed, textAlign: TextAlign.center),
                        ),
                      )),
                    const SliverToBoxAdapter(child: SizedBox(height: _bottomSpace)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _noResults(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return PhotoMessageView(
      icon: Icons.photo_camera_outlined,
      title: l10n.photoSearchNoResultsTitle,
      body: results.result.isPropertyPhoto
          ? l10n.photoSearchPropertyBody
          : l10n.photoSearchNoResultsBody,
      actions: [
        PhotoAction(
          l10n.photoSearchTakeAnother,
          ref.read(photoSearchControllerProvider.notifier).reset,
          icon: Icons.photo_camera_outlined,
        ),
        PhotoAction(l10n.photoSearchBrowseCategories, () => browseCategories(context)),
        PhotoAction(l10n.photoSearchWithWords, () => searchWithWords(context)),
      ],
    );
  }
}
