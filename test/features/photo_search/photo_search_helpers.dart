import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/listing/data/listing_repository.dart';
import 'package:valuex_mobile/features/listing/data/photo_source.dart';
import 'package:valuex_mobile/features/listing/domain/listing_photo.dart';
import 'package:valuex_mobile/features/photo_search/data/photo_search_repository.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_chip.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_search_result.dart';

class MockPhotoSearchRepository extends Mock implements PhotoSearchRepository {}

class MockListingRepository extends Mock implements ListingRepository {}

/// A 1x1 PNG, so previews have something to draw.
final Uint8List tinyPng = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
);

/// Camera and gallery as the test sets them.
class FakePhotoSource implements PhotoSource {
  List<PickedPhoto> photos = [PickedPhoto(name: 'a.jpg', bytes: tinyPng)];
  PhotoInspection? inspection =
      const PhotoInspection(contentType: 'image/png', width: 1280, height: 960);

  /// Thrown by the next picks when set.
  Object? failure;
  final List<PhotoSourceKind> picks = [];

  @override
  Future<List<PickedPhoto>> pick(PhotoSourceKind kind, {required int limit}) async {
    picks.add(kind);
    if (failure case final failure?) throw failure;
    return photos;
  }

  @override
  Future<PhotoInspection?> inspect(Uint8List bytes) async => inspection;
}

/// The filtered response the backend tests keep as the contract (US-041).
Map<String, dynamic> contractJson() => jsonDecode(
      File('test/fixtures/photo_search_filtered_response.json').readAsStringSync(),
    ) as Map<String, dynamic>;

Map<String, dynamic> itemJson(String id, {int percent = 91, String label = 'BEST_MATCH'}) => {
      'listingId': id,
      'title': 'Phone $id',
      'price': 100,
      'city': 'Pune',
      'condition': 'GOOD',
      'match': {'percent': percent, 'label': label},
    };

/// A response like the contract with the parts a test cares about replaced.
PhotoSearchResult result({
  List<Map<String, dynamic>>? items,
  int page = 0,
  bool hasNext = false,
  List<String> warnings = const [],
  Map<String, String>? advisory,
  String? similar,
  List<Map<String, dynamic>>? chips,
  bool category = true,
}) {
  final json = contractJson();
  final interpreted = json['interpretedAs'] as Map<String, dynamic>;
  if (chips != null) interpreted['chips'] = chips;
  if (!category) interpreted['category'] = null;
  if (items != null) {
    json['items'] = items;
    json['totalItems'] = items.length;
  }
  json
    ..['page'] = page
    ..['hasNext'] = hasNext
    ..['warnings'] = warnings
    ..['advisory'] = advisory
    ..['relaxation'] = {'level': similar == null ? 0 : 2, 'message': similar};
  return PhotoSearchResult.fromJson(json);
}

ApiError apiError(String code, [int status = 400]) =>
    ApiError(type: ApiErrorType.business, message: code, code: code, statusCode: status);

void registerPhotoSearchFallbacks() {
  registerFallbackValue(Uint8List(0));
  registerFallbackValue(const PhotoChipEdit.category('CAT-0001'));
}
