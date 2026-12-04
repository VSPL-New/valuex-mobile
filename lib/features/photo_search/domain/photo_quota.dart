/// What is left of photo search today. [limit] and [remainingToday] are null for an unlimited plan.
class PhotoQuota {
  final int? limit;
  final int? remainingToday;

  const PhotoQuota({this.limit, this.remainingToday});

  bool get isUnlimited => limit == null;

  factory PhotoQuota.fromJson(Map<String, dynamic> json) => PhotoQuota(
        limit: (json['limit'] as num?)?.toInt(),
        remainingToday: (json['remainingToday'] as num?)?.toInt(),
      );
}
