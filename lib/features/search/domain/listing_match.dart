/// The label of a photo match (US-040).
enum MatchLabel {
  best,
  good,
  partial;

  static MatchLabel fromApi(String? value) => switch (value) {
        'BEST_MATCH' => MatchLabel.best,
        'PARTIAL_MATCH' => MatchLabel.partial,
        _ => MatchLabel.good,
      };
}

/// How well a listing fits what the photo showed, as a whole percentage.
class ListingMatch {
  final int percent;
  final MatchLabel label;

  const ListingMatch({required this.percent, required this.label});

  static ListingMatch? tryParse(Object? json) {
    if (json is! Map<String, dynamic>) return null;
    final percent = json['percent'];
    if (percent is! num) return null;
    return ListingMatch(
        percent: percent.toInt(), label: MatchLabel.fromApi(json['label'] as String?));
  }
}
