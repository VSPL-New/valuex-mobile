import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/route_names.dart';
import 'providers/photo_search_controller.dart';
import 'providers/photo_search_state.dart';
import 'widgets/photo_failure_view.dart';
import 'widgets/photo_preview_view.dart';
import 'widgets/photo_results_view.dart';
import 'widgets/photo_search_landing_view.dart';
import 'widgets/photo_sending_view.dart';

/// Search with a photo (US-039, US-040): one page that follows the search from picking the photo
/// to its results. Back steps to the previous stage before it leaves.
class PhotoSearchScreen extends ConsumerWidget {
  const PhotoSearchScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(photoSearchControllerProvider);
    final controller = ref.read(photoSearchControllerProvider.notifier);
    final atStart = state is PhotoLanding;

    void back() {
      switch (state) {
        case PhotoLanding():
          context.canPop() ? context.pop() : context.go(RouteNames.home);
        case PhotoSending():
          controller.cancel();
        default:
          controller.reset();
      }
    }

    return PopScope(
      canPop: atStart,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) back();
      },
      child: Scaffold(
        body: switch (state) {
          PhotoLanding() => PhotoSearchLandingView(onBack: back),
          PhotoPreview(:final photo) => PhotoPreviewView(
              photo: photo,
              onBack: back,
              onRetake: controller.retake,
              onUse: controller.send,
            ),
          PhotoSending() => PhotoSendingView(sending: state, onCancel: controller.cancel),
          PhotoResults() => PhotoResultsView(results: state, onBack: back),
          PhotoFailed() => PhotoFailureView(failure: state, onBack: back),
          PhotoDenied(:final source) => PhotoDeniedView(source: source, onBack: back),
        },
      ),
    );
  }
}
