/// One thing the photo was read as, shown to the buyer and editable.
class PhotoChip {
  final String id;
  final bool isCategory;

  /// The attribute key such as `brand`; `category` for the category chip.
  final String key;

  /// The name of the field, such as "Brand"; the category chip repeats its value.
  final String label;
  final String value;

  /// The category or option code; null when the value is only used as words.
  final String? valueCode;

  /// The AI is unsure of this value, so it is shown with a question mark.
  final bool weak;

  const PhotoChip({
    required this.id,
    required this.isCategory,
    required this.key,
    required this.label,
    required this.value,
    this.valueCode,
    this.weak = false,
  });

  factory PhotoChip.fromJson(Map<String, dynamic> json) => PhotoChip(
        id: json['id'] as String,
        isCategory: json['kind'] == 'CATEGORY',
        key: json['key'] as String,
        label: json['label'] as String? ?? json['key'] as String,
        value: json['value'] as String,
        valueCode: json['valueCode'] as String?,
        weak: json['weak'] as bool? ?? false,
      );
}

/// A category the photo could be, with how sure the AI is (0 to 1).
class PhotoCategoryChoice {
  final String code;
  final String name;
  final double confidence;

  const PhotoCategoryChoice({required this.code, required this.name, required this.confidence});

  factory PhotoCategoryChoice.fromJson(Map<String, dynamic> json) => PhotoCategoryChoice(
        code: json['code'] as String,
        name: json['name'] as String,
        confidence: (json['confidence'] as num?)?.toDouble() ?? 0,
      );
}

/// The category searched and the others the photo could be.
class PhotoCategory extends PhotoCategoryChoice {
  final List<PhotoCategoryChoice> alternatives;

  const PhotoCategory({
    required super.code,
    required super.name,
    required super.confidence,
    this.alternatives = const [],
  });

  factory PhotoCategory.fromJson(Map<String, dynamic> json) {
    final choice = PhotoCategoryChoice.fromJson(json);
    return PhotoCategory(
      code: choice.code,
      name: choice.name,
      confidence: choice.confidence,
      alternatives: [
        for (final other in json['alternatives'] as List<dynamic>? ?? const [])
          PhotoCategoryChoice.fromJson(other as Map<String, dynamic>),
      ],
    );
  }
}

/// The buyer's correction to the chips: a new category, chips taken away or attribute values.
class PhotoChipEdit {
  final String? categoryCode;
  final List<String> removeChipIds;

  /// Attribute key to option code.
  final Map<String, String> attributes;

  const PhotoChipEdit.category(String code)
      : categoryCode = code,
        removeChipIds = const [],
        attributes = const {};

  PhotoChipEdit.remove(String chipId)
      : categoryCode = null,
        removeChipIds = [chipId],
        attributes = const {};

  PhotoChipEdit.attribute(String key, String valueCode)
      : categoryCode = null,
        removeChipIds = const [],
        attributes = {key: valueCode};

  Map<String, dynamic> toJson() => {
        if (categoryCode != null) 'categoryCode': categoryCode,
        if (removeChipIds.isNotEmpty) 'removeChipIds': removeChipIds,
        if (attributes.isNotEmpty)
          'attributes': [
            for (final entry in attributes.entries) {'key': entry.key, 'valueCode': entry.value},
          ],
      };
}
