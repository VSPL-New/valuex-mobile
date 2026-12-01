import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/network/api_error.dart';
import '../../../home/presentation/providers/home_providers.dart';
import '../../data/listing_repository.dart';
import '../../domain/category.dart';
import '../../domain/existing_listing.dart';
import '../../domain/listing_details.dart';
import '../../domain/listing_schema.dart';
import '../../domain/restricted_check.dart';

/// What the Item Details page is opened with: the draft, and what AI suggested if it did. A listing
/// the seller already created (opened from a notification, US-115) comes as [existing].
class ItemDetailsArgs {
  final String listingId;
  final AiSuggestion? suggestion;
  final ExistingListing? existing;

  const ItemDetailsArgs({required this.listingId, this.suggestion, this.existing});

  /// A listing that needs changes is resubmitted for review, not sent to plan selection again.
  bool get isRevision => existing?.status == 'REVISION_REQUIRED';

  /// A published listing being edited in place (US-010): no steps, no AI, no plan; its category is
  /// locked and its photos change on this page.
  bool get isLive => existing?.status == 'PUBLISHED';

  @override
  bool operator ==(Object other) =>
      other is ItemDetailsArgs &&
      other.listingId == listingId &&
      other.suggestion?.id == suggestion?.id &&
      other.existing?.status == existing?.status;

  @override
  int get hashCode => Object.hash(listingId, suggestion?.id, existing?.status);
}

/// Where the form for the chosen category is: nothing chosen yet, loading, ready, or failed.
enum SchemaStatus { none, loading, ready, failed }

class ItemDetailsState {
  final ListingDetailsDraft draft;

  /// The chosen category with its path; null until one is chosen.
  final CategoryRef? category;
  final SchemaStatus schemaStatus;
  final ListingSchema? schema;
  final Object? schemaError;

  /// Common fields the seller has edited; hints are only shown for these.
  final Set<DetailsField> touched;

  /// Category-specific keys the seller has edited.
  final Set<String> touchedAttributes;
  final bool aiFilled;
  final bool isSaving;

  /// What AI suggested, as first shown; null when AI did not fill the page.
  final ListingDetailsDraft? suggested;

  /// Attribute keys AI was less sure about.
  final Set<String> verifyKeys;

  const ItemDetailsState({
    this.draft = const ListingDetailsDraft(),
    this.category,
    this.schemaStatus = SchemaStatus.none,
    this.schema,
    this.schemaError,
    this.touched = const {},
    this.touchedAttributes = const {},
    this.aiFilled = false,
    this.isSaving = false,
    this.suggested,
    this.verifyKeys = const {},
  });

  bool get canContinue => schemaStatus == SchemaStatus.ready && draft.isValid(schema) && !isSaving;

  /// True while a category-specific value still holds what AI suggested; editing it clears this.
  bool isAiAttribute(String key) {
    final ai = suggested;
    if (ai == null || touchedAttributes.contains(key)) return false;
    return ai.attributes.containsKey(key) && draft.attributes.containsKey(key);
  }

  /// An AI-filled value the seller is asked to check, until they edit it.
  bool needsVerification(String key) => verifyKeys.contains(key) && isAiAttribute(key);

  /// True while a field still holds exactly what AI suggested for it; editing it clears this.
  bool isAiGenerated(DetailsField field) {
    final ai = suggested;
    if (ai == null) return false;
    return switch (field) {
      DetailsField.title => ai.title.isNotEmpty && draft.title.trim() == ai.title.trim(),
      DetailsField.category => ai.categoryCode != null && draft.categoryCode == ai.categoryCode,
      DetailsField.condition => ai.condition != null && draft.condition == ai.condition,
      DetailsField.conditionNotes =>
        ai.conditionNotes.isNotEmpty && draft.conditionNotes.trim() == ai.conditionNotes.trim(),
      DetailsField.description =>
        ai.description.isNotEmpty && draft.description.trim() == ai.description.trim(),
      _ => false,
    };
  }

  /// Invalid common fields the seller has already worked on.
  List<DetailsField> get visibleHints => [
        for (final field in draft.invalidFields(schema))
          if (touched.contains(field)) field,
      ];

  /// Invalid category-specific keys the seller has already worked on.
  Set<String> get visibleAttributeHints =>
      draft.invalidAttributes(schema).toSet().intersection(touchedAttributes);

  ItemDetailsState copyWith({
    ListingDetailsDraft? draft,
    CategoryRef? category,
    SchemaStatus? schemaStatus,
    ListingSchema? schema,
    Object? schemaError,
    bool clearSchemaError = false,
    Set<DetailsField>? touched,
    Set<String>? touchedAttributes,
    bool? isSaving,
  }) {
    return ItemDetailsState(
      draft: draft ?? this.draft,
      category: category ?? this.category,
      schemaStatus: schemaStatus ?? this.schemaStatus,
      schema: schema ?? this.schema,
      schemaError: clearSchemaError ? null : (schemaError ?? this.schemaError),
      touched: touched ?? this.touched,
      touchedAttributes: touchedAttributes ?? this.touchedAttributes,
      aiFilled: aiFilled,
      isSaving: isSaving ?? this.isSaving,
      suggested: suggested,
      verifyKeys: verifyKeys,
    );
  }
}

/// US-114 and US-006: holds what the seller types, files the draft under a category, loads the
/// form that category asks for, saves it, and reports what the seller did with AI suggestions.
class ItemDetailsController extends Notifier<ItemDetailsState> {
  final ItemDetailsArgs args;

  ItemDetailsController(this.args);

  int _categoryRequest = 0;

  /// True once the seller picked another category than the one the listing already has.
  bool _categoryChanged = false;

  ListingRepository get _repository => ref.read(listingRepositoryProvider);

  @override
  ItemDetailsState build() {
    final existing = args.existing;
    if (existing != null) {
      final existingCode = existing.draft.categoryCode;
      if (existingCode != null) Future.microtask(() => _loadExistingForm(existingCode));
      return ItemDetailsState(
        draft: existing.draft,
        category: existing.category,
        schemaStatus: existingCode == null ? SchemaStatus.none : SchemaStatus.loading,
      );
    }
    final suggestion = args.suggestion;
    final code = suggestion?.categoryCode;
    if (code != null) Future.microtask(() => selectCategory(code));
    return ItemDetailsState(
      draft: suggestion?.asDraft ?? const ListingDetailsDraft(),
      aiFilled: suggestion != null,
      suggested: suggestion?.asDraft,
      verifyKeys: suggestion?.verifyKeys ?? const {},
    );
  }

  void setTitle(String value) => _edit(DetailsField.title, (d) => d.copyWith(title: value));

  void setCondition(ListingCondition condition) =>
      _edit(DetailsField.condition, (d) => d.copyWith(condition: condition));

  void setConditionNotes(String value) =>
      _edit(DetailsField.conditionNotes, (d) => d.copyWith(conditionNotes: value));

  void setDescription(String value) =>
      _edit(DetailsField.description, (d) => d.copyWith(description: value));

  void setPrice(String value) => _edit(DetailsField.price, (d) => d.copyWith(price: value));

  void setNegotiable(bool value) =>
      _edit(DetailsField.negotiable, (d) => d.copyWith(negotiable: value));

  /// The seller turns Buy Now on or off (US-068); the page checks that Buy Now or offers stay on.
  void setBuyNowEnabled(bool value) =>
      _edit(DetailsField.purchaseOption, (d) => d.copyWith(buyNowEnabled: value));

  /// The seller lets buyers who collect the item pay at pickup (US-022); it has nothing to validate.
  void setPayAtPickupEnabled(bool value) =>
      _edit(DetailsField.purchaseOption, (d) => d.copyWith(payAtPickupEnabled: value));

  void setQuantity(String value) =>
      _edit(DetailsField.quantity, (d) => d.copyWith(quantity: value));

  /// The packed weight and size a courier needs (US-122).
  void setPackageWeight(String value) =>
      _edit(DetailsField.packageWeight, (d) => d.copyWith(packageWeightKg: value));

  void setPackageLength(String value) =>
      _edit(DetailsField.packageSize, (d) => d.copyWith(packageLengthCm: value));

  void setPackageBreadth(String value) =>
      _edit(DetailsField.packageSize, (d) => d.copyWith(packageBreadthCm: value));

  void setPackageHeight(String value) =>
      _edit(DetailsField.packageSize, (d) => d.copyWith(packageHeightCm: value));

  /// Sets, or with a blank value clears, one category-specific value.
  void setAttribute(String key, Object? value) {
    final attributes = {...state.draft.attributes};
    if (isBlankValue(value)) {
      attributes.remove(key);
    } else {
      attributes[key] = value;
    }
    state = state.copyWith(
      draft: state.draft.copyWith(attributes: attributes),
      touchedAttributes: {...state.touchedAttributes, key},
    );
  }

  /// Files the draft under the leaf [code] and loads its form. Values the new form does not ask
  /// are dropped, and fields that repeat the category name are filled in.
  Future<void> selectCategory(String code) async {
    final request = ++_categoryRequest;
    _categoryChanged = true;
    state = state.copyWith(
      draft: state.draft.copyWith(categoryCode: code),
      schemaStatus: SchemaStatus.loading,
      clearSchemaError: true,
      touched: {...state.touched, DetailsField.category},
    );
    try {
      await _repository.setCategory(args.listingId, code);
      final schema = await _repository.listingSchema(code);
      if (!ref.mounted || request != _categoryRequest) return;
      state = state.copyWith(
        draft: state.draft.copyWith(attributes: _fitToSchema(state.draft.attributes, schema)),
        category: schema.category,
        schema: schema,
        schemaStatus: SchemaStatus.ready,
      );
    } on ApiError catch (error) {
      if (!ref.mounted || request != _categoryRequest) return;
      state = state.copyWith(schemaStatus: SchemaStatus.failed, schemaError: error);
    }
  }

  /// Tries the current category again after a failure.
  Future<void> retryCategory() async {
    final code = state.draft.categoryCode;
    if (code == null) return;
    if (!_categoryChanged && code == args.existing?.draft.categoryCode) {
      await _loadExistingForm(code);
    } else {
      await selectCategory(code);
    }
  }

  /// Loads the form of the category the listing already has; the category is not filed again.
  Future<void> _loadExistingForm(String code) async {
    final request = ++_categoryRequest;
    state = state.copyWith(schemaStatus: SchemaStatus.loading, clearSchemaError: true);
    try {
      final schema = await _repository.listingSchema(code);
      if (!ref.mounted || request != _categoryRequest) return;
      state = state.copyWith(
        draft: state.draft.copyWith(attributes: _typedForForm(state.draft.attributes, schema)),
        category: schema.category,
        schema: schema,
        schemaStatus: SchemaStatus.ready,
      );
    } on ApiError catch (error) {
      if (!ref.mounted || request != _categoryRequest) return;
      state = state.copyWith(schemaStatus: SchemaStatus.failed, schemaError: error);
    }
  }

  /// The server returns numbers as numbers; the form keeps them as typed text.
  Map<String, Object?> _typedForForm(Map<String, Object?> stored, ListingSchema schema) {
    final numberKeys = {
      for (final field in schema.fields)
        if (field.type.isNumber) field.key,
    };
    return {
      for (final entry in stored.entries)
        entry.key: numberKeys.contains(entry.key) && entry.value is num
            ? _numberText(entry.value! as num)
            : entry.value,
    };
  }

  static String _numberText(num value) =>
      value == value.roundToDouble() ? value.toInt().toString() : value.toString();

  /// Sends a listing that needed changes back to review (no new payment); null when it was sent.
  Future<Object?> resubmit() async {
    state = state.copyWith(isSaving: true);
    try {
      await _repository.resubmitForReview(args.listingId);
      return null;
    } on ApiError catch (error) {
      return error;
    } finally {
      if (ref.mounted) state = state.copyWith(isSaving: false);
    }
  }

  /// Saves the details; returns the error when the server refused them.
  Future<({bool saved, Object? error})> save() async {
    final schema = state.schema;
    if (schema == null || !state.canContinue) return (saved: false, error: null);
    state = state.copyWith(isSaving: true);
    final draft = state.draft.copyWith(locationState: _state(), locationArea: _area());
    try {
      await _repository.saveDetails(
        args.listingId,
        draft,
        schema,
        city: _city() ?? args.existing?.city,
      );
      await _sendFeedback(draft);
      return (saved: true, error: null);
    } on ApiError catch (error) {
      return (saved: false, error: error);
    } finally {
      if (ref.mounted) state = state.copyWith(isSaving: false);
    }
  }

  /// Saves an edit of a live listing with its photo changes (US-010). A major edit comes back as
  /// the error `ERROR_REMODERATION_CONFIRMATION_REQUIRED` and nothing is saved; send it again with
  /// [confirm] once the seller agreed.
  Future<({bool saved, Object? error})> saveLive({
    List<String> addMediaIds = const [],
    Set<String> removeImageIds = const {},
    bool confirm = false,
  }) async {
    final schema = state.schema;
    if (schema == null || !state.canContinue) return (saved: false, error: null);
    state = state.copyWith(isSaving: true);
    try {
      await _repository.editLiveListing(
        args.listingId,
        state.draft.copyWith(locationState: _state(), locationArea: _area()),
        schema,
        // Keeps the stored city when the place chosen on Home is not known.
        city: _city() ?? args.existing?.city,
        addMediaIds: addMediaIds,
        removeImageIds: [...removeImageIds],
        confirmRemoderation: confirm,
      );
      return (saved: true, error: null);
    } on ApiError catch (error) {
      return (saved: false, error: error);
    } finally {
      if (ref.mounted) state = state.copyWith(isSaving: false);
    }
  }

  /// Checks the saved draft against the restricted items policy (US-007); the error is returned
  /// when the check could not be made.
  Future<({RestrictedCheck? check, Object? error})> checkRestricted() async {
    state = state.copyWith(isSaving: true);
    try {
      return (check: await _repository.checkRestrictedItems(args.listingId), error: null);
    } on ApiError catch (error) {
      return (check: null, error: error);
    } finally {
      if (ref.mounted) state = state.copyWith(isSaving: false);
    }
  }

  /// "Agree & Continue" for every row the check showed; null when it was recorded.
  Future<Object?> acceptCompliance(RestrictedCheck check) async {
    try {
      await _repository.acceptCompliance(args.listingId, check.checkId, check.policyCodes);
      return null;
    } on ApiError catch (error) {
      return error;
    }
  }

  /// Sends the appeal of a blocked check; null when it was sent.
  Future<Object?> appealRestricted(RestrictedCheck check, String reason) async {
    try {
      await _repository.appealRestricted(args.listingId, check.checkId, reason);
      return null;
    } on ApiError catch (error) {
      return error;
    }
  }

  Map<String, Object?> _fitToSchema(Map<String, Object?> current, ListingSchema schema) {
    final keys = schema.keys;
    final fitted = {
      for (final entry in current.entries)
        if (keys.contains(entry.key)) entry.key: entry.value,
    };
    for (final field in schema.fields) {
      final prefill = field.prefillOption;
      if (prefill != null && isBlankValue(fitted[field.key])) fitted[field.key] = prefill;
    }
    return fitted;
  }

  /// Only the area, city and state of the place chosen on Home are sent; never coordinates.
  String? _city() {
    final location = ref.read(homeLocationControllerProvider).value;
    return location is LocationKnown ? location.location.city : null;
  }

  String? _state() {
    final location = ref.read(homeLocationControllerProvider).value;
    return location is LocationKnown ? location.location.state : null;
  }

  String? _area() {
    final location = ref.read(homeLocationControllerProvider).value;
    return location is LocationKnown ? location.location.area ?? '' : null;
  }

  Future<void> _sendFeedback(ListingDetailsDraft draft) async {
    final suggestion = args.suggestion;
    if (suggestion == null) return;
    final feedback = suggestionFeedback(suggestion, draft);
    if (feedback.isEmpty) return;
    try {
      await _repository.sendSuggestionFeedback(args.listingId, suggestion.id, feedback);
    } on ApiError {
      // Feedback is only for improving AI; it never blocks the seller.
    }
  }

  void _edit(DetailsField field, ListingDetailsDraft Function(ListingDetailsDraft) change) {
    state = state.copyWith(draft: change(state.draft), touched: {...state.touched, field});
  }
}

final itemDetailsControllerProvider = NotifierProvider.autoDispose
    .family<ItemDetailsController, ItemDetailsState, ItemDetailsArgs>(ItemDetailsController.new);
