import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/network/api_error.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/theme/colors.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../core/widgets/app_text_field.dart';
import '../../../core/widgets/brand_gradient_button.dart';
import '../../../core/widgets/field_error.dart';
import '../../../core/widgets/soft_card.dart';
import '../../../l10n/app_localizations.dart';
import '../../home/presentation/providers/home_providers.dart';
import '../../home/presentation/widgets/location_prompt.dart';
import '../../home/presentation/widgets/location_sheet.dart';
import '../../home/presentation/widgets/saved_location_dialog.dart';
import '../data/photo_source.dart';
import '../domain/listing_details.dart';
import '../domain/listing_photo.dart';
import '../domain/listing_schema.dart';
import '../domain/plan_selection.dart';
import '../domain/restricted_check.dart';
import 'category_picker_screen.dart';
import 'listing_error_messages.dart';
import 'providers/item_details_controller.dart';
import 'providers/create_listing_controller.dart';
import 'providers/live_photos_controller.dart';
import 'widgets/live_photos_section.dart';
import 'widgets/option_chip.dart';
import 'widgets/remoderation_sheet.dart';
import 'widgets/restricted_item_dialogs.dart';
import 'widgets/schema_field_input.dart';
import 'widgets/sell_step_header.dart';

/// Sell step 2 of 4 (Figma Make: CreateListingScreen, "details" step, with the price block of the
/// "price" step merged in): title and category first, then the form that category asks for
/// (US-006), location and price. Empty when AI is off; prefilled and editable when AI filled it
/// (US-114).
class ItemDetailsScreen extends ConsumerStatefulWidget {
  final ItemDetailsArgs args;

  const ItemDetailsScreen({super.key, required this.args});

  @override
  ConsumerState<ItemDetailsScreen> createState() => _ItemDetailsScreenState();
}

class _ItemDetailsScreenState extends ConsumerState<ItemDetailsScreen> {
  late final TextEditingController _title;
  late final TextEditingController _description;
  late final TextEditingController _conditionNotes;
  late final TextEditingController _price;
  late final TextEditingController _quantity;
  late final TextEditingController _packageWeight;
  late final TextEditingController _packageLength;
  late final TextEditingController _packageBreadth;
  late final TextEditingController _packageHeight;

  ItemDetailsController get _controller =>
      ref.read(itemDetailsControllerProvider(widget.args).notifier);

  @override
  void initState() {
    super.initState();
    final draft = ref.read(itemDetailsControllerProvider(widget.args)).draft;
    _title = TextEditingController(text: draft.title);
    _description = TextEditingController(text: draft.description);
    _conditionNotes = TextEditingController(text: draft.conditionNotes);
    _price = TextEditingController(text: draft.price);
    _quantity = TextEditingController(text: draft.quantity);
    _packageWeight = TextEditingController(text: draft.packageWeightKg);
    _packageLength = TextEditingController(text: draft.packageLengthCm);
    _packageBreadth = TextEditingController(text: draft.packageBreadthCm);
    _packageHeight = TextEditingController(text: draft.packageHeightCm);
  }

  @override
  void dispose() {
    _title.dispose();
    _description.dispose();
    _conditionNotes.dispose();
    _price.dispose();
    _quantity.dispose();
    _packageWeight.dispose();
    _packageLength.dispose();
    _packageBreadth.dispose();
    _packageHeight.dispose();
    super.dispose();
  }

  Future<void> _chooseCategory() async {
    final current = ref.read(itemDetailsControllerProvider(widget.args)).draft.categoryCode;
    final code = await pickCategory(context, selectedCode: current);
    if (code != null && code != current) await _controller.selectCategory(code);
  }

  Future<void> _continue() async {
    final result = await _controller.save();
    if (!mounted) return;
    if (result.saved) {
      await _checkRestricted();
      return;
    }
    _showError(result.error);
  }

  /// US-010: saves an edit of a live listing. A major edit is answered with the reasons first;
  /// it is saved, and the listing sent back to review, only once the seller confirms.
  Future<void> _saveLive({bool confirm = false}) async {
    final photos = ref.read(livePhotosControllerProvider(widget.args));
    final result = await _controller.saveLive(
      addMediaIds: photos.addedMediaIds,
      removeImageIds: photos.removedImageIds,
      confirm: confirm,
    );
    if (!mounted) return;
    final l10n = AppLocalizations.of(context);
    if (result.saved) {
      _showMessage(confirm ? l10n.itemEditSentForReview : l10n.itemEditSaved);
      context.pop();
      return;
    }
    final error = result.error;
    if (error is ApiError && error.code == 'ERROR_REMODERATION_CONFIRMATION_REQUIRED') {
      final agreed = await showRemoderationSheet(
        context,
        parseRemoderationReasons(error.details['reasons']),
      );
      if (agreed && mounted) await _saveLive(confirm: true);
      return;
    }
    _showError(error);
  }

  Future<void> _addPhotos(PhotoSourceKind kind) async {
    final notice =
        await ref.read(livePhotosControllerProvider(widget.args).notifier).addPhotos(kind);
    if (notice == null || !mounted) return;
    _showMessage(listingNoticeMessage(AppLocalizations.of(context), notice));
  }

  Future<void> _chooseSource() async {
    final l10n = AppLocalizations.of(context);
    final kind = await showModalBottomSheet<PhotoSourceKind>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.photo_camera_outlined),
              title: Text(l10n.sellTakePhoto),
              onTap: () => Navigator.pop(context, PhotoSourceKind.camera),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined),
              title: Text(l10n.sellChooseFromGallery),
              onTap: () => Navigator.pop(context, PhotoSourceKind.gallery),
            ),
          ],
        ),
      ),
    );
    if (kind != null) await _addPhotos(kind);
  }

  /// US-007: the plan page opens only when the item passes the restricted items policy.
  Future<void> _checkRestricted() async {
    final outcome = await _controller.checkRestricted();
    if (!mounted) return;
    final check = outcome.check;
    if (check == null) {
      _showError(outcome.error);
      return;
    }
    switch (check.result) {
      case RestrictedResult.safe:
        await _afterRestrictedCheck();
      case RestrictedResult.complianceRequired:
        final agreed = await showComplianceDialog(context, check);
        if (!agreed || !mounted) return;
        final error = await _controller.acceptCompliance(check);
        if (!mounted) return;
        if (error == null) {
          await _afterRestrictedCheck();
        } else {
          _showError(error);
        }
      case RestrictedResult.restricted || RestrictedResult.severeViolation:
        final appealed = await showBlockedDialog(
          context,
          check,
          onAppeal: (reason) => _controller.appealRestricted(check, reason),
        );
        if (appealed && mounted) _showMessage(AppLocalizations.of(context).restrictedAppealSent);
      case RestrictedResult.unclear:
        _showMessage(AppLocalizations.of(context).restrictedErrorUnderReview);
    }
  }

  void _showError(Object? error) {
    if (error == null) return;
    _showMessage(listingErrorMessage(AppLocalizations.of(context), error));
  }

  /// A new listing goes on to plan selection; one that needed changes goes back to review without
  /// a new payment (US-115).
  Future<void> _afterRestrictedCheck() async {
    if (!widget.args.isRevision) {
      unawaited(context.push(RouteNames.sellPlan, extra: _planArgs()));
      return;
    }
    final error = await _controller.resubmit();
    if (!mounted) return;
    if (error != null) {
      _showError(error);
      return;
    }
    unawaited(context.push(RouteNames.sellSubmitted, extra: widget.args.listingId));
  }

  /// The draft and what the plan and review pages repeat back to the seller.
  PlanArgs _planArgs() {
    final state = ref.read(itemDetailsControllerProvider(widget.args));
    final draft = state.draft;
    final photos = ref.read(createListingControllerProvider);
    final photo = photos.listingId == widget.args.listingId
        ? photos.photos.where((photo) => photo.status == PhotoStatus.ready).firstOrNull
        : null;
    final location = ref.read(homeLocationControllerProvider).value;
    return PlanArgs(
      listingId: widget.args.listingId,
      summary: ListingSummary(
        title: draft.title,
        categoryPath: state.category?.path.map((item) => item.name).join(' > ') ?? '',
        price: draft.price,
        description: draft.description,
        thumbnailBytes: photo?.bytes,
        conditionLabel: state.schema?.common.conditionVisible == true && draft.condition != null
            ? listingConditionLabel(AppLocalizations.of(context), draft.condition!)
            : '',
        city: location is LocationKnown ? location.location.city : '',
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(itemDetailsControllerProvider(widget.args));
    final live = widget.args.isLive;
    final photos = live ? ref.watch(livePhotosControllerProvider(widget.args)) : null;
    final hints = state.visibleHints.toSet();
    final schema = state.schema;
    final ready = state.schemaStatus == SchemaStatus.ready && schema != null;
    final canSave = live
        ? state.canContinue && photos!.hasEnoughPhotos && !photos.hasPending && !photos.hasFailed
        : state.canContinue;

    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SellStepHeader(
            step: 1,
            showProgress: !live,
            title: live ? l10n.itemEditTitle : l10n.itemDetailsTitle,
            subtitle: live ? l10n.itemEditSubtitle : l10n.itemDetailsSubtitleManual,
            aiNotice: state.aiFilled ? l10n.itemDetailsAiBanner : null,
            onBack: () => context.canPop() ? context.pop() : context.go(RouteNames.sell),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(AppSpacing.md),
              children: [
                SoftCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _Section(
                        label: l10n.itemTitleLabel,
                        icon: Icons.edit_outlined,
                        isField: true,
                        aiGenerated: state.isAiGenerated(DetailsField.title),
                        child: AppTextField(
                          controller: _title,
                          hint: l10n.itemTitleHint,
                          maxLength: ListingDetailsRules.maxTitle,
                          onChanged: _controller.setTitle,
                        ),
                      ),
                      _Hint(show: hints.contains(DetailsField.title), text: l10n.itemTitleRequired),
                      const SizedBox(height: AppSpacing.md),
                      _Section(
                        label: l10n.itemCategoryLabel,
                        icon: Icons.grid_view_rounded,
                        aiGenerated: state.isAiGenerated(DetailsField.category),
                        child: _CategoryRow(state: state, onTap: _chooseCategory, locked: live),
                      ),
                      _Hint(
                          show: hints.contains(DetailsField.category),
                          text: l10n.itemCategoryRequired),
                    ],
                  ),
                ),
                if (photos != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  LivePhotosSection(
                    state: photos,
                    onAdd: () => unawaited(_chooseSource()),
                    onRemove: (photo) => ref
                        .read(livePhotosControllerProvider(widget.args).notifier)
                        .remove(photo.localId),
                    onRetry: (photo) => unawaited(ref
                        .read(livePhotosControllerProvider(widget.args).notifier)
                        .retry(photo.localId)),
                  ),
                ],
                if (state.schemaStatus == SchemaStatus.loading)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.md),
                    child: Semantics(label: l10n.loading, child: const LinearProgressIndicator()),
                  ),
                if (state.schemaStatus == SchemaStatus.failed)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.md),
                    child: _SchemaFailed(
                      error: state.schemaError,
                      onRetry: () => unawaited(_controller.retryCategory()),
                    ),
                  ),
                if (ready) ..._form(l10n, state, schema, hints),
              ],
            ),
          ),
          DecoratedBox(
            decoration: const BoxDecoration(
              border: Border(top: BorderSide(color: AppColors.brandBorder)),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(
                    AppSpacing.md, AppSpacing.sm, AppSpacing.md, AppSpacing.md),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (!state.draft.isValid(schema) || !ready) ...[
                      Text(l10n.itemFillMissing,
                          style: AppTextStyles.hint, textAlign: TextAlign.center),
                      const SizedBox(height: AppSpacing.sm),
                    ],
                    BrandGradientButton(
                      label: live
                          ? l10n.itemSaveChanges
                          : widget.args.isRevision
                              ? l10n.itemResubmitForReview
                              : l10n.itemChooseListingPlan,
                      trailingIcon: live ? null : Icons.chevron_right_rounded,
                      isLoading: state.isSaving,
                      onPressed: canSave ? () => unawaited(live ? _saveLive() : _continue()) : null,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// The packed weight and size a courier needs (US-122), asked only for a category that can be
  /// delivered. Stacked, so the fields stay readable on a narrow screen with large text.
  List<Widget> _packageFields(AppLocalizations l10n, Set<DetailsField> hints) {
    const decimal = TextInputType.numberWithOptions(decimal: true);
    final allowed = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
    return [
      _Section(
        label: l10n.itemPackageHeading,
        icon: Icons.inventory_2_outlined,
        child: Text(l10n.itemPackageHelp, style: AppTextStyles.hint),
      ),
      const SizedBox(height: AppSpacing.sm),
      AppTextField(
        controller: _packageWeight,
        label: l10n.itemPackageWeightLabel,
        keyboardType: decimal,
        inputFormatters: allowed,
        onChanged: _controller.setPackageWeight,
      ),
      _Hint(show: hints.contains(DetailsField.packageWeight), text: l10n.itemPackageWeightInvalid),
      const SizedBox(height: AppSpacing.sm),
      AppTextField(
        controller: _packageLength,
        label: l10n.itemPackageLengthLabel,
        keyboardType: decimal,
        inputFormatters: allowed,
        onChanged: _controller.setPackageLength,
      ),
      const SizedBox(height: AppSpacing.sm),
      AppTextField(
        controller: _packageBreadth,
        label: l10n.itemPackageBreadthLabel,
        keyboardType: decimal,
        inputFormatters: allowed,
        onChanged: _controller.setPackageBreadth,
      ),
      const SizedBox(height: AppSpacing.sm),
      AppTextField(
        controller: _packageHeight,
        label: l10n.itemPackageHeightLabel,
        keyboardType: decimal,
        inputFormatters: allowed,
        onChanged: _controller.setPackageHeight,
      ),
      _Hint(show: hints.contains(DetailsField.packageSize), text: l10n.itemPackageSizeInvalid),
    ];
  }

  /// Everything below the category once its form is known.
  List<Widget> _form(
    AppLocalizations l10n,
    ItemDetailsState state,
    ListingSchema schema,
    Set<DetailsField> hints,
  ) {
    final draft = state.draft;
    final common = schema.common;
    final attributeHints = state.visibleAttributeHints;
    final shown = [
      for (final field in schema.fields)
        if (!field.isMore && schema.isRequired(field, draft.attributes)) field,
    ];
    final optional = [
      for (final field in schema.fields)
        if (field.isMore || !schema.isRequired(field, draft.attributes)) field,
    ];

    Widget attribute(SchemaField field) => _AttributeField(
          key: ValueKey('${schema.category.code}:${field.key}'),
          field: field,
          value: draft.attributes[field.key],
          required: schema.isRequired(field, draft.attributes),
          showHint: attributeHints.contains(field.key),
          aiGenerated: state.isAiAttribute(field.key),
          verify: state.needsVerification(field.key),
          onChanged: (value) => _controller.setAttribute(field.key, value),
        );

    return [
      const SizedBox(height: AppSpacing.md),
      SoftCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (common.conditionVisible) ...[
              _Section(
                label: l10n.itemConditionLabel,
                icon: Icons.verified_outlined,
                aiGenerated: state.isAiGenerated(DetailsField.condition),
                child: Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: 0,
                  children: [
                    for (final condition in ListingCondition.values)
                      OptionChip(
                        label: listingConditionLabel(l10n, condition),
                        selected: draft.condition == condition,
                        tone: OptionChipTone.success,
                        onTap: () => _controller.setCondition(condition),
                      ),
                  ],
                ),
              ),
              _Hint(show: hints.contains(DetailsField.condition), text: l10n.itemConditionRequired),
              const SizedBox(height: AppSpacing.md),
              _Section(
                label: l10n.itemConditionNotesLabel,
                icon: Icons.build_outlined,
                isField: true,
                aiGenerated: state.isAiGenerated(DetailsField.conditionNotes),
                child: AppTextField(
                  controller: _conditionNotes,
                  hint: l10n.itemConditionNotesHint,
                  maxLines: 2,
                  maxLength: ListingDetailsRules.maxConditionNotes,
                  keyboardType: TextInputType.multiline,
                  onChanged: _controller.setConditionNotes,
                ),
              ),
              _Hint(
                  show: hints.contains(DetailsField.conditionNotes),
                  text: l10n.itemConditionNotesRequired),
              const SizedBox(height: AppSpacing.md),
            ],
            _Section(
              label: l10n.itemDescriptionLabel,
              icon: Icons.notes_rounded,
              isField: true,
              aiGenerated: state.isAiGenerated(DetailsField.description),
              child: AppTextField(
                controller: _description,
                hint: l10n.itemDescriptionHint,
                maxLines: 4,
                maxLength: ListingDetailsRules.maxDescription,
                keyboardType: TextInputType.multiline,
                onChanged: _controller.setDescription,
              ),
            ),
            _Hint(
                show: hints.contains(DetailsField.description), text: l10n.itemDescriptionRequired),
          ],
        ),
      ),
      if (shown.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.md),
        SoftCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Semantics(
                header: true,
                child: Text(l10n.itemAboutTitle.toUpperCase(),
                    style: AppTextStyles.label
                        .copyWith(color: AppColors.brandForeground, letterSpacing: 0.8)),
              ),
              const SizedBox(height: AppSpacing.md),
              for (final field in shown) attribute(field),
            ],
          ),
        ),
      ],
      if (optional.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.md),
        SoftCard(
          child: _Collapsible(
            key: ValueKey(schema.category.code),
            title: l10n.itemMoreDetails,
            subtitle: l10n.itemMoreDetailsHint,
            children: [for (final field in optional) attribute(field)],
          ),
        ),
      ],
      const SizedBox(height: AppSpacing.md),
      SoftCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Section(
              label: l10n.itemLocationLabel,
              icon: Icons.place_outlined,
              child: const _LocationRow(),
            ),
            if (!common.priceDerived) ...[
              const SizedBox(height: AppSpacing.md),
              _Section(
                label: l10n.itemPriceLabel,
                icon: Icons.currency_rupee_rounded,
                isField: true,
                child: AppTextField(
                  controller: _price,
                  prefixText: '₹ ',
                  prefixStyle: _priceStyle.copyWith(color: AppColors.brandLink),
                  textStyle: _priceStyle,
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md, vertical: AppSpacing.md),
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                  onChanged: _controller.setPrice,
                ),
              ),
              _Hint(show: hints.contains(DetailsField.price), text: l10n.itemPriceInvalid),
            ],
            if (common.negotiableVisible) ...[
              const SizedBox(height: AppSpacing.md),
              _Section(
                label: l10n.itemNegotiableLabel,
                icon: Icons.handshake_outlined,
                child: Wrap(
                  spacing: AppSpacing.sm,
                  children: [
                    OptionChip(
                      label: l10n.itemYes,
                      selected: draft.negotiable == true,
                      onTap: () => _controller.setNegotiable(true),
                    ),
                    OptionChip(
                      label: l10n.itemNo,
                      selected: draft.negotiable == false,
                      onTap: () => _controller.setNegotiable(false),
                    ),
                  ],
                ),
              ),
              _Hint(
                  show: hints.contains(DetailsField.negotiable), text: l10n.itemNegotiableRequired),
              const SizedBox(height: AppSpacing.md),
              _Section(
                label: l10n.itemBuyNowLabel,
                icon: Icons.shopping_bag_outlined,
                isField: true,
                child: MergeSemantics(
                  child: Row(
                    children: [
                      Expanded(child: Text(l10n.itemBuyNowHelp, style: AppTextStyles.hint)),
                      Switch(
                        value: draft.buyNowEnabled,
                        onChanged: _controller.setBuyNowEnabled,
                      ),
                    ],
                  ),
                ),
              ),
              _Hint(
                  show: hints.contains(DetailsField.purchaseOption),
                  text: l10n.itemPurchaseOptionRequired),
              const SizedBox(height: AppSpacing.md),
              _Section(
                label: l10n.itemPayAtPickupLabel,
                icon: Icons.handshake_outlined,
                isField: true,
                child: MergeSemantics(
                  child: Row(
                    children: [
                      Expanded(child: Text(l10n.itemPayAtPickupHelp, style: AppTextStyles.hint)),
                      Switch(
                        value: draft.payAtPickupEnabled,
                        onChanged: _controller.setPayAtPickupEnabled,
                      ),
                    ],
                  ),
                ),
              ),
            ],
            if (common.quantityVisible) ...[
              const SizedBox(height: AppSpacing.md),
              _Section(
                label: l10n.itemQuantityLabel,
                icon: Icons.numbers_rounded,
                isField: true,
                child: AppTextField(
                  controller: _quantity,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  onChanged: _controller.setQuantity,
                ),
              ),
              _Hint(show: hints.contains(DetailsField.quantity), text: l10n.itemQuantityInvalid),
            ],
            if (schema.deliveryEligible) ...[
              const SizedBox(height: AppSpacing.md),
              ..._packageFields(l10n, hints),
            ],
            const SizedBox(height: AppSpacing.sm),
            _InfoCard.note(text: l10n.itemPriceNote),
          ],
        ),
      ),
    ];
  }
}

String listingConditionLabel(AppLocalizations l10n, ListingCondition condition) {
  return switch (condition) {
    ListingCondition.brandNew => l10n.itemConditionNew,
    ListingCondition.likeNew => l10n.itemConditionLikeNew,
    ListingCondition.good => l10n.itemConditionGood,
    ListingCondition.fair => l10n.itemConditionFair,
    ListingCondition.poor => l10n.itemConditionPoor,
  };
}

/// Price typed large and bold, like the Figma Make price block.
final TextStyle _priceStyle = AppTextStyles.input.copyWith(
  fontSize: 24,
  height: 32 / 24,
  fontWeight: FontWeight.w700,
);

/// Upper-case label with a small icon tile above a control (Figma Make labels). Text fields are
/// named for screen readers by the field itself; other groups use it as a heading.
class _Section extends StatelessWidget {
  final String label;
  final IconData icon;
  final Widget child;
  final bool isField;
  final bool aiGenerated;

  const _Section({
    required this.label,
    required this.icon,
    required this.child,
    this.isField = false,
    this.aiGenerated = false,
  });

  @override
  Widget build(BuildContext context) {
    final text = Text(
      label.toUpperCase(),
      style: AppTextStyles.label.copyWith(color: AppColors.brandForeground, letterSpacing: 0.8),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            IconTile(icon: icon, size: 28),
            const SizedBox(width: AppSpacing.sm),
            Flexible(
                child:
                    isField ? ExcludeSemantics(child: text) : Semantics(header: true, child: text)),
            _AiMark(show: aiGenerated),
          ],
        ),
        const SizedBox(height: AppSpacing.sm),
        isField ? Semantics(label: label, child: child) : child,
      ],
    );
  }
}

/// Sparkle beside the label of a field that still holds what AI suggested; hover, tap or long
/// press shows "AI generated". It goes away as soon as the seller edits that field.
class _AiMark extends StatelessWidget {
  final bool show;

  const _AiMark({required this.show});

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox.shrink();
    return Tooltip(
      message: AppLocalizations.of(context).itemAiGenerated,
      triggerMode: TooltipTriggerMode.tap,
      child: const Padding(
        padding: EdgeInsets.all(AppSpacing.sm),
        child: Icon(Icons.auto_awesome, size: 16, color: AppColors.brandLink),
      ),
    );
  }
}

/// "Please verify" under an AI value that AI was less sure about; an icon and words, not only
/// colour, and it goes away once the seller edits the value.
class _VerifyHint extends StatelessWidget {
  final bool show;

  const _VerifyHint({required this.show});

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: Row(
        children: [
          const ExcludeSemantics(
            child: Icon(Icons.info_outline_rounded, size: 16, color: AppColors.brandForeground),
          ),
          const SizedBox(width: AppSpacing.xs),
          Text(
            AppLocalizations.of(context).itemPleaseVerify,
            style: AppTextStyles.hint.copyWith(color: AppColors.brandForeground),
          ),
        ],
      ),
    );
  }
}

/// The reason a field is not valid yet, shown only once the seller has worked on it.
class _Hint extends StatelessWidget {
  final bool show;
  final String text;

  const _Hint({required this.show, required this.text});

  @override
  Widget build(BuildContext context) {
    if (!show) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs),
      child: FieldError(text: text),
    );
  }
}

/// Tinted message card: the amber price note.
class _InfoCard extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final Color fill;
  final Color border;
  final TextStyle style;
  final String text;

  const _InfoCard({
    required this.icon,
    required this.iconColor,
    required this.fill,
    required this.border,
    required this.style,
    required this.text,
  });

  factory _InfoCard.note({required String text}) => _InfoCard(
        icon: Icons.schedule_rounded,
        iconColor: AppColors.sellSparkle,
        fill: AppColors.sellNoteTint,
        border: AppColors.sellNoteBorder,
        style: AppTextStyles.bodySecondary,
        text: text,
      );

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: fill,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: border),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ExcludeSemantics(child: Icon(icon, size: 20, color: iconColor)),
            const SizedBox(width: AppSpacing.sm),
            Expanded(child: Text(text, style: style)),
          ],
        ),
      ),
    );
  }
}

/// The chosen category with its path and a button to change it, or a button to choose one. On a
/// live listing the category is [locked]: it is shown with the reason, without a button.
class _CategoryRow extends StatelessWidget {
  final ItemDetailsState state;
  final VoidCallback onTap;
  final bool locked;

  const _CategoryRow({required this.state, required this.onTap, this.locked = false});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final category = state.category;
    if (category == null) {
      return Align(
        alignment: AlignmentDirectional.centerStart,
        child: OutlinedButton.icon(
          onPressed: onTap,
          icon: const Icon(Icons.search_rounded),
          label: Text(l10n.itemCategoryChoose),
        ),
      );
    }
    final row = DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.brandSurfaceTint,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.brandControlBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(category.name, style: AppTextStyles.cardTitle),
                  if (category.parentsLabel.isNotEmpty)
                    Text(category.parentsLabel, style: AppTextStyles.hint),
                ],
              ),
            ),
            if (locked)
              const ExcludeSemantics(
                child: Icon(Icons.lock_outline_rounded, size: 20, color: AppColors.brandMutedText),
              )
            else
              TextButton(onPressed: onTap, child: Text(l10n.itemCategoryChange)),
          ],
        ),
      ),
    );
    if (!locked) return row;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        row,
        const SizedBox(height: AppSpacing.xs),
        Text(l10n.itemCategoryLocked, style: AppTextStyles.hint),
      ],
    );
  }
}

/// A heading that shows or hides the fields below it. Built on a plain gesture rather than an
/// expansion tile, whose list tile would sit under the card's background.
class _Collapsible extends StatefulWidget {
  final String title;
  final String subtitle;
  final List<Widget> children;

  const _Collapsible({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
  });

  @override
  State<_Collapsible> createState() => _CollapsibleState();
}

class _CollapsibleState extends State<_Collapsible> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          button: true,
          expanded: _open,
          label: widget.title,
          excludeSemantics: true,
          onTap: () => setState(() => _open = !_open),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => setState(() => _open = !_open),
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: AppSizes.minTouchTarget),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.title.toUpperCase(),
                            style: AppTextStyles.label
                                .copyWith(color: AppColors.brandForeground, letterSpacing: 0.8)),
                        Text(widget.subtitle, style: AppTextStyles.hint),
                      ],
                    ),
                  ),
                  Icon(
                    _open ? Icons.expand_less_rounded : Icons.expand_more_rounded,
                    color: AppColors.brandForeground,
                  ),
                ],
              ),
            ),
          ),
        ),
        if (_open) ...[
          const SizedBox(height: AppSpacing.sm),
          ...widget.children,
        ],
      ],
    );
  }
}

/// Shown when the form for the chosen category could not be loaded.
class _SchemaFailed extends StatelessWidget {
  final Object? error;
  final VoidCallback onRetry;

  const _SchemaFailed({required this.error, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final failure = error;
    final specific = listingCodeMessage(l10n, failure is ApiError ? failure.code : null);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldError(text: specific ?? l10n.itemSchemaFailed),
        TextButton(onPressed: onRetry, child: Text(l10n.commonRetry)),
      ],
    );
  }
}

/// One category-specific question: its label, the input for its type and why it is not valid.
class _AttributeField extends StatelessWidget {
  final SchemaField field;
  final Object? value;
  final bool required;
  final bool showHint;

  /// The value still is what AI suggested.
  final bool aiGenerated;

  /// AI was less sure about this value; the seller is asked to check it.
  final bool verify;
  final ValueChanged<Object?> onChanged;

  const _AttributeField({
    super.key,
    required this.field,
    required this.value,
    required this.required,
    required this.showHint,
    required this.aiGenerated,
    required this.verify,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final unit = field.unit;
    final label = unit == null || unit.isEmpty ? field.label : '${field.label} ($unit)';
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Flexible(
                child: Semantics(
                  header: true,
                  child: Text(
                    required ? '$label *' : label,
                    style: AppTextStyles.label.copyWith(color: AppColors.brandForeground),
                  ),
                ),
              ),
              _AiMark(show: aiGenerated),
            ],
          ),
          const SizedBox(height: AppSpacing.xs),
          SchemaFieldInput(field: field, value: value, onChanged: onChanged),
          _VerifyHint(show: verify),
          _Hint(
            show: showHint,
            text: isBlankValue(value)
                ? l10n.itemFieldRequired(field.label)
                : l10n.itemFieldInvalid(field.label),
          ),
        ],
      ),
    );
  }
}

/// The place chosen on Home (area and city, never coordinates). When none is known yet, the same
/// prompt and actions as Home are offered.
class _LocationRow extends ConsumerWidget {
  const _LocationRow();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final state = ref.watch(homeLocationControllerProvider).value;
    final controller = ref.read(homeLocationControllerProvider.notifier);

    if (state is LocationNeeded) {
      return LocationPrompt(
        need: state.reason,
        onUseLocation: controller.useDeviceLocation,
        onOpenSettings: controller.openSettings,
        onUseSaved: () => showSavedLocationDialog(context),
      );
    }
    if (state is! LocationKnown) {
      return Semantics(label: l10n.loading, child: const LinearProgressIndicator());
    }
    final place = state.location;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.brandSurfaceTint,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.brandControlBorder),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.xs),
        child: Row(
          children: [
            const ExcludeSemantics(
              child: Icon(Icons.location_on_outlined, color: AppColors.brandPrimary),
            ),
            const SizedBox(width: AppSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(place.title, style: AppTextStyles.cardTitle),
                  Text(place.subtitle, style: AppTextStyles.hint),
                ],
              ),
            ),
            TextButton(
              onPressed: () => showLocationSheet(context),
              child: Text(l10n.itemLocationChange),
            ),
          ],
        ),
      ),
    );
  }
}
