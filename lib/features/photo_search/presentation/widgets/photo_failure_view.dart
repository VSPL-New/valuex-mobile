import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/network/api_error.dart';
import '../../../../core/push/push_providers.dart';
import '../../../../core/routing/route_names.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../listing/data/photo_source.dart';
import '../../domain/photo_search_failure.dart';
import '../photo_search_messages.dart';
import '../providers/photo_search_controller.dart';
import '../providers/photo_search_state.dart';
import 'photo_message_view.dart';
import 'photo_page.dart';
import 'photo_paywall_view.dart';

/// The screen for a search that could not be made. Every case offers a way on.
class PhotoFailureView extends ConsumerWidget {
  final PhotoFailed failure;
  final VoidCallback onBack;

  const PhotoFailureView({super.key, required this.failure, required this.onBack});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final error = failure.error;
    final code = error is ApiError ? error.code : null;
    if (PhotoSearchCodes.paywall.contains(code)) {
      return PhotoPaywallView(
        code: code!,
        onBack: onBack,
        onPlans: () => context.push(RouteNames.premiumPlans),
      );
    }
    return PhotoPage(onBack: onBack, child: _message(context, ref, code));
  }

  Widget _message(BuildContext context, WidgetRef ref, String? code) {
    final l10n = AppLocalizations.of(context);
    final controller = ref.read(photoSearchControllerProvider.notifier);
    void camera() => controller.pick(PhotoSourceKind.camera);
    void gallery() => controller.pick(PhotoSourceKind.gallery);
    final chooseAnother = PhotoAction(
      l10n.photoSearchChooseAnother,
      gallery,
      icon: Icons.photo_library_outlined,
    );
    final takeNew = PhotoAction(
      l10n.photoSearchTakeNew,
      camera,
      icon: Icons.photo_camera_outlined,
    );
    final fromGallery = PhotoAction(
      l10n.photoSearchChooseGallery,
      gallery,
      icon: Icons.photo_library_outlined,
    );
    final words = PhotoAction(
      l10n.photoSearchWithWords,
      () => searchWithWords(context),
      icon: Icons.search_rounded,
    );
    final retry = PhotoAction(
      l10n.photoSearchTryAgain,
      failure.photo == null ? controller.reset : controller.send,
    );

    return switch (code) {
      PhotoSearchCodes.tooLarge => PhotoMessageView(
          icon: Icons.photo_size_select_large_rounded,
          title: l10n.photoSearchTooLargeTitle,
          body: l10n.photoSearchTooLargeBody,
          actions: [chooseAnother, takeNew],
        ),
      PhotoSearchCodes.invalidImage => PhotoMessageView(
          icon: Icons.broken_image_outlined,
          title: l10n.photoSearchInvalidTitle,
          actions: [chooseAnother, takeNew],
        ),
      PhotoSearchCodes.unclear => PhotoMessageView(
          icon: Icons.error_outline_rounded,
          title: l10n.photoSearchUnclearTitle,
          tips: [l10n.photoSearchTipLight, l10n.photoSearchTipFrame, l10n.photoSearchTipSteady],
          note: l10n.photoSearchNotCharged,
          actions: [
            PhotoAction(l10n.photoSearchRetakePhoto, camera, icon: Icons.photo_camera_outlined),
            fromGallery,
          ],
        ),
      PhotoSearchCodes.inappropriate => PhotoMessageView(
          icon: Icons.block_rounded,
          title: l10n.photoSearchInappropriateTitle,
          body: l10n.photoSearchInappropriateBody,
          note: l10n.photoSearchCharged,
          actions: [
            chooseAnother,
            PhotoAction(l10n.photoSearchBrowseCategories, () => browseCategories(context)),
          ],
        ),
      PhotoSearchCodes.unavailable || PhotoSearchCodes.indexUnavailable => PhotoMessageView(
          icon: Icons.cloud_off_rounded,
          title: l10n.photoSearchUnavailableTitle,
          note: l10n.photoSearchNotCharged,
          actions: [words, retry],
        ),
      PhotoSearchCodes.notFound || PhotoSearchCodes.expired => PhotoMessageView(
          icon: Icons.history_rounded,
          title: l10n.photoSearchExpiredTitle,
          actions: [
            PhotoAction(l10n.photoSearchTakeAnother, camera, icon: Icons.photo_camera_outlined),
            fromGallery,
          ],
        ),
      PhotoSearchCodes.accountNotActive => PhotoMessageView(
          icon: Icons.person_off_outlined,
          title: l10n.photoSearchInactiveTitle,
          actions: [PhotoAction(l10n.photoSearchGoHome, () => context.go(RouteNames.home))],
        ),
      _ => PhotoMessageView(
          icon: Icons.error_outline_rounded,
          title: photoErrorText(l10n, failure.error),
          actions: [retry, words],
        ),
    };
  }
}

/// The screen for a refused camera or photo library: the settings, or the other source (frame 18).
class PhotoDeniedView extends ConsumerWidget {
  final PhotoSourceKind source;
  final VoidCallback onBack;

  const PhotoDeniedView({super.key, required this.source, required this.onBack});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final camera = source == PhotoSourceKind.camera;
    final controller = ref.read(photoSearchControllerProvider.notifier);
    return PhotoPage(
      onBack: onBack,
      child: PhotoMessageView(
        icon: camera ? Icons.no_photography_outlined : Icons.image_not_supported_outlined,
        title: camera ? l10n.photoSearchCameraDeniedTitle : l10n.photoSearchGalleryDeniedTitle,
        body: camera ? l10n.photoSearchCameraDeniedBody : l10n.photoSearchGalleryDeniedBody,
        actions: [
          PhotoAction(l10n.photoSearchOpenSettings, () => ref.read(appSettingsOpenerProvider)()),
          PhotoAction(
            camera ? l10n.photoSearchChooseGallery : l10n.photoSearchUseCamera,
            () => controller.pick(camera ? PhotoSourceKind.gallery : PhotoSourceKind.camera),
            icon: camera ? Icons.photo_library_outlined : Icons.photo_camera_outlined,
          ),
        ],
      ),
    );
  }
}
