import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_error.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../../listing/data/photo_source.dart';
import '../../data/photo_search_repository.dart';
import '../../domain/photo_chip.dart';
import '../../domain/photo_search_failure.dart';
import 'photo_search_providers.dart';
import 'photo_search_state.dart';

/// Runs one photo search from picking to paging. A newer action makes the answer of an older one
/// ignored.
class PhotoSearchController extends Notifier<PhotoSearchState> {
  int _request = 0;
  CancelToken? _upload;
  PhotoSourceKind _source = PhotoSourceKind.camera;

  PhotoSearchRepository get _repository => ref.read(photoSearchRepositoryProvider);

  @override
  PhotoSearchState build() {
    ref.onDispose(() => _upload?.cancel());
    return const PhotoLanding();
  }

  /// Opens the camera or gallery. Cancelling there leaves the screen as it was. An obvious
  /// problem with the photo is told at once, before any upload.
  Future<void> pick(PhotoSourceKind kind) async {
    final request = ++_request;
    _source = kind;
    final source = ref.read(photoSearchSourceProvider);
    try {
      final picked = await source.pick(kind, limit: 1);
      if (_isStale(request) || picked.isEmpty) return;
      final photo = picked.first;
      final inspection = await source.inspect(photo.bytes);
      if (_isStale(request)) return;
      final problem = PhotoSearchRules.violation(
        sizeBytes: photo.bytes.length,
        width: inspection?.width,
        height: inspection?.height,
      );
      state = problem == null
          ? PhotoPreview(photo)
          : PhotoFailed(ApiError(type: ApiErrorType.business, message: problem, code: problem));
    } on PhotoAccessDeniedException catch (denied) {
      if (!_isStale(request)) state = PhotoDenied(denied.source);
    } on Object catch (error) {
      if (!_isStale(request)) state = PhotoFailed(error);
    }
  }

  /// Picks again from where the previewed photo came.
  Future<void> retake() => pick(_source);

  /// Sends the previewed photo, or sends it again after a failure.
  Future<void> send() async {
    final photo = switch (state) {
      PhotoPreview(:final photo) => photo,
      PhotoFailed(:final photo?) => photo,
      _ => null,
    };
    if (photo == null) return;
    final request = ++_request;
    final upload = _upload = CancelToken();
    state = PhotoSending(photo);
    try {
      final result = await _repository.start(
        photo.bytes,
        near: _near,
        cancelToken: upload,
        onProgress: (progress) {
          if (!_isStale(request)) state = PhotoSending(photo, progress);
        },
      );
      if (_isStale(request)) return;
      state = PhotoResults(result);
    } on ApiError catch (error) {
      if (_isStale(request)) return;
      state = PhotoFailed(error, photo);
    }
    ref.invalidate(photoQuotaProvider);
  }

  /// Abandons the upload and goes back to the preview.
  void cancel() {
    final current = state;
    if (current is! PhotoSending) return;
    _request++;
    _upload?.cancel();
    state = PhotoPreview(current.photo);
    ref.invalidate(photoQuotaProvider);
  }

  /// Back to the start of photo search; the photo is dropped.
  void reset() {
    _request++;
    _upload?.cancel();
    state = const PhotoLanding();
  }

  /// Adds the next page below the current ones; a failure keeps what is shown.
  Future<void> loadMore() async {
    final current = state;
    if (current is! PhotoResults || !current.result.hasNext) return;
    if (current.isLoadingMore || current.isUpdating) return;
    final request = _request;
    final result = current.result;
    state = PhotoResults(result, isLoadingMore: true);
    try {
      final next = await _repository.page(result.searchId, page: result.page + 1, near: _near);
      if (_isStale(request)) return;
      state = PhotoResults(result.append(next));
    } on ApiError catch (error) {
      if (_isStale(request)) return;
      state = PhotoSearchCodes.gone.contains(error.code)
          ? PhotoFailed(error)
          : PhotoResults(result, loadMoreFailed: true);
    }
  }

  /// Searches again with a corrected chip. Returns the error to show over the unchanged results,
  /// or null when there is nothing to tell.
  Future<ApiError?> editChips(PhotoChipEdit edit) async {
    final current = state;
    if (current is! PhotoResults || current.isUpdating) return null;
    final request = ++_request;
    final result = current.result;
    state = PhotoResults(result, isUpdating: true);
    try {
      final changed = await _repository.editChips(result.searchId, edit, near: _near);
      if (!_isStale(request)) state = PhotoResults(changed);
      return null;
    } on ApiError catch (error) {
      if (_isStale(request)) return null;
      if (PhotoSearchCodes.gone.contains(error.code)) {
        state = PhotoFailed(error);
        return null;
      }
      state = PhotoResults(result);
      return error;
    }
  }

  bool _isStale(int request) => !ref.mounted || request != _request;

  NearPlace? get _near {
    final place = ref.read(homeLocationControllerProvider).value;
    if (place is! LocationKnown) return null;
    return (city: place.location.city, state: place.location.state);
  }
}

final photoSearchControllerProvider =
    NotifierProvider.autoDispose<PhotoSearchController, PhotoSearchState>(
  PhotoSearchController.new,
);
