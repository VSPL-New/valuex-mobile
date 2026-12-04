import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/utils/provider_retry.dart';
import '../../../listing/data/listing_repository.dart';
import '../../../listing/data/photo_source.dart';
import '../../../listing/domain/listing_schema.dart';
import '../../data/photo_search_repository.dart';
import '../../domain/photo_quota.dart';
import '../../domain/photo_search_failure.dart';

/// Camera and gallery for photo search: a small picture, and no copy left on the phone.
final photoSearchSourceProvider = Provider<PhotoSource>(
  (ref) => DevicePhotoSource(
    null,
    PhotoSearchRules.uploadSide,
    PhotoSearchRules.uploadQuality,
    true,
  ),
);

/// What is left today, shown before a search. A failure just leaves the line out.
final photoQuotaProvider = FutureProvider.autoDispose<PhotoQuota>(
  (ref) => ref.watch(photoSearchRepositoryProvider).quota(),
  retry: noAutoRetry,
);

/// The values a buyer can pick for one attribute chip of a leaf category; empty for free text.
final photoAttributeOptionsProvider =
    FutureProvider.autoDispose.family<List<SchemaOption>, ({String category, String key})>(
  (ref, query) async {
    final schema = await ref.watch(listingRepositoryProvider).listingSchema(query.category);
    return schema.field(query.key)?.options ?? const [];
  },
  retry: noAutoRetry,
);
