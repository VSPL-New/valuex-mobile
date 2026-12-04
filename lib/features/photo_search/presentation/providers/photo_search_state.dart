import '../../../listing/data/photo_source.dart';
import '../../domain/photo_search_result.dart';

/// Where the buyer is in a photo search. The photo is held in memory only.
sealed class PhotoSearchState {
  const PhotoSearchState();
}

/// Nothing picked yet.
class PhotoLanding extends PhotoSearchState {
  const PhotoLanding();
}

/// A photo is shown for Retake or Use photo; nothing has been counted.
class PhotoPreview extends PhotoSearchState {
  final PickedPhoto photo;

  const PhotoPreview(this.photo);
}

/// The photo is on its way; once uploaded the server reads it.
class PhotoSending extends PhotoSearchState {
  final PickedPhoto photo;
  final double progress;

  const PhotoSending(this.photo, [this.progress = 0]);

  bool get isAnalysing => progress >= 1;
}

class PhotoResults extends PhotoSearchState {
  final PhotoSearchResult result;

  /// A chip edit is running; the old results stay in place under it.
  final bool isUpdating;
  final bool isLoadingMore;
  final bool loadMoreFailed;

  const PhotoResults(
    this.result, {
    this.isUpdating = false,
    this.isLoadingMore = false,
    this.loadMoreFailed = false,
  });
}

/// The search could not be made. [photo] is kept when sending it again can help.
class PhotoFailed extends PhotoSearchState {
  final Object error;
  final PickedPhoto? photo;

  const PhotoFailed(this.error, [this.photo]);
}

/// The system refused the camera or the photo library.
class PhotoDenied extends PhotoSearchState {
  final PhotoSourceKind source;

  const PhotoDenied(this.source);
}
