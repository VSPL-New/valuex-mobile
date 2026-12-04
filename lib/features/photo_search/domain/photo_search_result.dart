import '../../search/domain/search_listing.dart';
import 'photo_chip.dart';
import 'photo_quota.dart';

/// Codes the server puts in `advisory` and `warnings` of a photo search (US-039, US-040).
class PhotoNotices {
  PhotoNotices._();

  static const String noResults = 'NO_RESULTS_FOUND';
  static const String noHighMatches = 'NO_HIGH_MATCHES';
  static const String lowConfidence = 'WARNING_LOW_CONFIDENCE';
  static const String multipleItems = 'MULTIPLE_ITEMS';
  static const String screenshot = 'SCREENSHOT';
  static const String chipsDropped = 'CHIPS_DROPPED';

  /// The advisory text of a photo of a property; its code is the same as any empty result.
  static const String propertyMessage = 'Property search is by text';
}

/// One page of a photo search with what the photo was read as. The items are already in order.
class PhotoSearchResult {
  final String searchId;

  /// The category searched; null once the buyer removed the category chip.
  final PhotoCategory? category;
  final List<PhotoChip> chips;
  final List<SearchListing> items;
  final int page;
  final int totalItems;
  final bool hasNext;

  /// The server's words when the results are only similar items; otherwise null.
  final String? similarMessage;
  final List<String> warnings;
  final String? advisoryCode;
  final String? advisoryMessage;

  /// Only a new search says what is left of today's quota.
  final PhotoQuota? quota;

  const PhotoSearchResult({
    required this.searchId,
    this.category,
    this.chips = const [],
    this.items = const [],
    this.page = 0,
    this.totalItems = 0,
    this.hasNext = false,
    this.similarMessage,
    this.warnings = const [],
    this.advisoryCode,
    this.advisoryMessage,
    this.quota,
  });

  bool get isPropertyPhoto => advisoryMessage == PhotoNotices.propertyMessage;

  /// This result with the items of the next page below its own; a listing already shown is not
  /// added again. The chips, warnings and advisory stay those of the first page.
  PhotoSearchResult append(PhotoSearchResult next) {
    final known = {for (final item in items) item.id};
    return PhotoSearchResult(
      searchId: searchId,
      category: category,
      chips: chips,
      items: [
        ...items,
        for (final item in next.items)
          if (!known.contains(item.id)) item,
      ],
      page: next.page,
      totalItems: next.totalItems,
      hasNext: next.hasNext,
      similarMessage: similarMessage,
      warnings: warnings,
      advisoryCode: advisoryCode,
      advisoryMessage: advisoryMessage,
      quota: quota,
    );
  }

  factory PhotoSearchResult.fromJson(Map<String, dynamic> json) {
    final interpreted = json['interpretedAs'] as Map<String, dynamic>? ?? const {};
    final category = interpreted['category'];
    final relaxation = json['relaxation'];
    final advisory = json['advisory'];
    final quota = json['quota'];
    return PhotoSearchResult(
      searchId: json['searchId'] as String,
      category: category is Map<String, dynamic> ? PhotoCategory.fromJson(category) : null,
      chips: [
        for (final chip in interpreted['chips'] as List<dynamic>? ?? const [])
          PhotoChip.fromJson(chip as Map<String, dynamic>),
      ],
      items: [
        for (final item in json['items'] as List<dynamic>? ?? const [])
          SearchListing.fromJson(item as Map<String, dynamic>),
      ],
      page: (json['page'] as num?)?.toInt() ?? 0,
      totalItems: (json['totalItems'] as num?)?.toInt() ?? 0,
      hasNext: json['hasNext'] as bool? ?? false,
      similarMessage: relaxation is Map<String, dynamic> ? relaxation['message'] as String? : null,
      warnings: [
        for (final warning in json['warnings'] as List<dynamic>? ?? const []) warning as String,
      ],
      advisoryCode: advisory is Map<String, dynamic> ? advisory['code'] as String? : null,
      advisoryMessage: advisory is Map<String, dynamic> ? advisory['message'] as String? : null,
      quota: quota is Map<String, dynamic> ? PhotoQuota.fromJson(quota) : null,
    );
  }
}
