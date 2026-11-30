import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/config/app_config.dart';
import '../../../../core/network/api_client.dart';
import '../../../../core/network/api_error.dart';
import '../../../listing/data/listing_repository.dart';
import '../../../listing/data/photo_source.dart';
import '../../../listing/domain/listing_photo.dart';
import '../../../profile/data/profile_repository.dart';
import '../../data/mock_receipt_repository.dart';
import '../../data/receipt_repository_impl.dart';
import '../../domain/entities/receipt.dart';
import '../../domain/repositories/receipt_repository.dart';
import 'packing_providers.dart';

/// The backend, or a sample delivered order when the app runs with `SELLER_ORDERS=mock`.
final receiptRepositoryProvider = Provider<ReceiptRepository>((ref) {
  if (ref.watch(appConfigProvider).useMockSellerOrders) return MockReceiptRepository();
  return ReceiptRepositoryImpl(
    ref.watch(apiClientProvider),
    ref.watch(listingRepositoryProvider),
  );
});

/// A photo picked on this device that is uploading, or failed and can be retried. Its bytes stay
/// here until the server has attached it, so a retry never asks for the photo again.
class PendingReceiptPhoto {
  final int localId;
  final ReceiptProofKind kind;
  final Uint8List bytes;
  final String fileName;
  final PhotoInspection inspection;

  /// Already in storage; a retry only attaches it.
  final String? mediaId;
  final bool failed;

  const PendingReceiptPhoto({
    required this.localId,
    required this.kind,
    required this.bytes,
    required this.fileName,
    required this.inspection,
    this.mediaId,
    this.failed = false,
  });

  PendingReceiptPhoto copyWith({String? mediaId, bool? failed}) => PendingReceiptPhoto(
        localId: localId,
        kind: kind,
        bytes: bytes,
        fileName: fileName,
        inspection: inspection,
        mediaId: mediaId ?? this.mediaId,
        failed: failed ?? this.failed,
      );
}

class ReceiptState {
  final ReceiptView? view;
  final bool isLoading;
  final Object? error;
  final List<PendingReceiptPhoto> pending;

  /// The confirmation is on its way to the server (US-031).
  final bool isConfirming;

  /// The buyer confirmed on this screen just now: the thank-you line shows (US-031).
  final bool justConfirmed;

  const ReceiptState({
    this.view,
    this.isLoading = true,
    this.error,
    this.pending = const [],
    this.isConfirming = false,
    this.justConfirmed = false,
  });

  ReceiptRules get rules => view?.rules ?? const ReceiptRules();

  /// Photos of [kind] attached, uploading or failed.
  int count(ReceiptProofKind kind) =>
      (view?.of(kind).length ?? 0) + pending.where((p) => p.kind == kind).length;

  /// Attached photos of both kinds: the "n/3 photos uploaded" counter.
  int get uploaded => view?.proofs.length ?? 0;

  bool canAdd(ReceiptProofKind kind) => (view?.isOpen ?? false) && count(kind) < rules.max(kind);

  List<PendingReceiptPhoto> pendingOf(ReceiptProofKind kind) => [
        ...pending.where((p) => p.kind == kind),
      ];

  ReceiptState copyWith({
    ReceiptView? view,
    bool? isLoading,
    Object? error,
    bool clearError = false,
    List<PendingReceiptPhoto>? pending,
    bool? isConfirming,
    bool? justConfirmed,
  }) {
    return ReceiptState(
      view: view ?? this.view,
      isLoading: isLoading ?? this.isLoading,
      error: clearError ? null : (error ?? this.error),
      pending: pending ?? this.pending,
      isConfirming: isConfirming ?? this.isConfirming,
      justConfirmed: justConfirmed ?? this.justConfirmed,
    );
  }
}

/// Confirm Delivery (US-030, Sprint 6 LLD I.5) for one order: photos are optional; each uploads
/// and is attached on its own, so a poor network loses nothing and the buyer can still confirm.
/// Confirming (US-031) is one-time; each attempt has its own idempotency key, kept for a retry
/// after a lost connection so the server answers it once.
class ReceiptController extends Notifier<ReceiptState> {
  final String orderId;
  final String Function() _newKey;
  int _nextLocalId = 0;
  String? _confirmKey;
  bool _keepKey = false;

  ReceiptController(this.orderId, {String Function()? newKey})
      : _newKey = newKey ?? const Uuid().v4;

  ReceiptRepository get _repository => ref.read(receiptRepositoryProvider);

  @override
  ReceiptState build() => const ReceiptState();

  Future<void> load() async {
    state = state.copyWith(isLoading: true, clearError: true);
    try {
      final view = await _repository.receipt(orderId);
      if (!ref.mounted) return;
      state = state.copyWith(view: view, isLoading: false);
    } on ApiError catch (error) {
      if (ref.mounted) state = state.copyWith(isLoading: false, error: error);
    }
  }

  /// Adds a picked photo of [kind] and uploads it. Returns why it was not added, or null. A photo
  /// smaller than the minimum or a full slot is refused here, before any upload.
  Future<ApiError?> addPhoto(
    ReceiptProofKind kind,
    PickedPhoto photo,
    PhotoInspection inspection,
  ) async {
    if (!state.canAdd(kind)) return _local(PackingErrors.proofLimit);
    final minPixels = state.rules.minPixels;
    if (inspection.width < minPixels || inspection.height < minPixels) {
      return _local(PackingErrors.qualityLow);
    }
    final pending = PendingReceiptPhoto(
      localId: _nextLocalId++,
      kind: kind,
      bytes: photo.bytes,
      fileName: photo.name,
      inspection: inspection,
    );
    state = state.copyWith(pending: [...state.pending, pending]);
    return _send(pending);
  }

  /// Tries a failed photo again.
  Future<ApiError?> retry(int localId) async {
    final pending = _pending(localId);
    if (pending == null || !pending.failed) return null;
    _replace(pending.copyWith(failed: false));
    return _send(pending);
  }

  /// Drops a failed photo that was never attached.
  void discard(int localId) {
    state = state.copyWith(
      pending: [...state.pending.where((p) => p.localId != localId)],
    );
  }

  /// Removes an attached draft photo; null when it worked.
  Future<ApiError?> remove(String proofId) async {
    final view = state.view;
    if (view == null) return null;
    try {
      await _repository.removeProof(orderId, proofId);
      if (!ref.mounted) return null;
      state = state.copyWith(
        view: view.copyWith(
          proofs: [...view.proofs.where((p) => p.id != proofId)],
        ),
      );
      return null;
    } on ApiError catch (error) {
      return error;
    }
  }

  /// The confirmation dialog opened: a new attempt gets a new key, unless the last one was lost on
  /// the way and may have reached the server.
  void beginConfirm() {
    if (!_keepKey || _confirmKey == null) _confirmKey = _newKey();
    _keepKey = false;
  }

  /// Confirms the item and completes the order (US-031). Returns why it did not, or null. An order
  /// already completed (elsewhere, or by the 7-day auto-confirmation) is reloaded.
  Future<ApiError?> confirm() async {
    final key = _confirmKey ??= _newKey();
    state = state.copyWith(isConfirming: true);
    try {
      final view = await _repository.confirm(orderId, key);
      if (!ref.mounted) return null;
      state = state.copyWith(view: view, isConfirming: false, justConfirmed: true);
      return null;
    } on ApiError catch (error) {
      if (!ref.mounted) return error;
      state = state.copyWith(isConfirming: false);
      _keepKey = _retryable(error);
      if (error.code == ReceiptErrors.alreadyConfirmed) unawaited(load());
      return error;
    }
  }

  Future<ApiError?> _send(PendingReceiptPhoto pending) async {
    try {
      var mediaId = pending.mediaId;
      if (mediaId == null) {
        final owner = await ref.read(userProfileProvider.future);
        mediaId = await _repository.uploadReceiptPhoto(
          ownerId: owner.userId,
          fileName: pending.fileName,
          contentType: pending.inspection.contentType,
          bytes: pending.bytes,
          width: pending.inspection.width,
          height: pending.inspection.height,
        );
        if (!ref.mounted) return null;
        _replace(pending.copyWith(mediaId: mediaId));
      }
      final proof = await _repository.attachProof(
        orderId,
        mediaId,
        pending.kind,
      );
      if (!ref.mounted) return null;
      final view = state.view!;
      state = state.copyWith(
        view: view.copyWith(
          proofs: [...view.proofs.where((p) => p.id != proof.id), proof],
        ),
        pending: [...state.pending.where((p) => p.localId != pending.localId)],
      );
      return null;
    } on ApiError catch (error) {
      if (!ref.mounted) return error;
      if (_retryable(error)) {
        final current = _pending(pending.localId);
        if (current != null) _replace(current.copyWith(failed: true));
        return _local(PackingErrors.uploadFailed);
      }
      discard(pending.localId);
      return error;
    }
  }

  /// A failed connection or server can be retried; a refusal (too small, full, order moved on)
  /// cannot.
  static bool _retryable(ApiError error) =>
      error.code == null ||
      error.type == ApiErrorType.network ||
      error.type == ApiErrorType.timeout ||
      error.type == ApiErrorType.server;

  PendingReceiptPhoto? _pending(int localId) =>
      state.pending.where((p) => p.localId == localId).firstOrNull;

  void _replace(PendingReceiptPhoto photo) {
    state = state.copyWith(
      pending: [
        for (final p in state.pending) p.localId == photo.localId ? photo : p,
      ],
    );
  }

  static ApiError _local(String code) =>
      ApiError(type: ApiErrorType.validation, message: code, code: code);
}

final receiptControllerProvider = NotifierProvider.autoDispose
    .family<ReceiptController, ReceiptState, String>(ReceiptController.new);
