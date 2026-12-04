import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../domain/photo_chip.dart';
import '../domain/photo_quota.dart';
import '../domain/photo_search_result.dart';

/// The buyer's city and state, sent only to put nearby listings first among equal matches.
typedef NearPlace = ({String? city, String? state});

/// Photo search (US-039, US-040). The photo goes up once; paging and chip edits use the search id.
class PhotoSearchRepository {
  static const int pageSize = 20;

  final ApiClient _client;

  PhotoSearchRepository(this._client);

  /// Sends the photo and returns the first page. [onProgress] gets the share uploaded, 0 to 1.
  Future<PhotoSearchResult> start(
    Uint8List photo, {
    NearPlace? near,
    void Function(double progress)? onProgress,
    CancelToken? cancelToken,
  }) =>
      _client.post(
        ApiConstants.photoSearch,
        // The server reads the type from the bytes and never uses the file name.
        data: FormData.fromMap({'image': MultipartFile.fromBytes(photo, filename: 'photo.jpg')}),
        queryParameters: _query(near),
        receiveTimeout: ApiConstants.photoSearchTimeout,
        cancelToken: cancelToken,
        onSendProgress: (sent, total) {
          if (total > 0) onProgress?.call(sent / total);
        },
        parse: _parse,
      );

  /// A page of a search already made; it uses no quota.
  Future<PhotoSearchResult> page(String searchId, {int page = 0, NearPlace? near}) => _client.get(
        ApiConstants.photoSearchResults(searchId),
        queryParameters: {..._query(near), 'page': page},
        parse: _parse,
      );

  /// Searches again with the corrected chips and returns the first page.
  Future<PhotoSearchResult> editChips(String searchId, PhotoChipEdit edit, {NearPlace? near}) =>
      _client.put(
        ApiConstants.photoSearchChips(searchId),
        data: edit.toJson(),
        queryParameters: _query(near),
        parse: _parse,
      );

  Future<PhotoQuota> quota() => _client.get(
        ApiConstants.photoSearchQuota,
        parse: (json) => PhotoQuota.fromJson(json as Map<String, dynamic>),
      );

  Map<String, dynamic> _query(NearPlace? near) => {
        if (near?.city case final city? when city.isNotEmpty) 'nearCity': city,
        if (near?.state case final state? when state.isNotEmpty) 'nearState': state,
        'size': pageSize,
      };

  static PhotoSearchResult _parse(Object? json) =>
      PhotoSearchResult.fromJson(json as Map<String, dynamic>);
}

final photoSearchRepositoryProvider = Provider<PhotoSearchRepository>(
  (ref) => PhotoSearchRepository(ref.watch(apiClientProvider)),
);
