import 'dart:typed_data';

import '../entities/receipt.dart';

/// The buyer's Confirm Delivery screen (US-030, Sprint 6 LLD I.3).
abstract class ReceiptRepository {
  Future<ReceiptView> receipt(String orderId);

  /// Uploads a receipt photo to storage and returns its media id.
  Future<String> uploadReceiptPhoto({
    required String ownerId,
    required String fileName,
    required String contentType,
    required Uint8List bytes,
    required int width,
    required int height,
  });

  /// Attaches an uploaded photo as a draft; the same photo again returns the same draft.
  Future<ReceiptProof> attachProof(
    String orderId,
    String mediaId,
    ReceiptProofKind kind,
  );

  /// Removes a draft photo; a photo already gone is not an error.
  Future<void> removeProof(String orderId, String proofId);

  /// Confirms the item arrived in good condition and completes the order (US-031, one-time). The
  /// same [idempotencyKey] again answers with the completed order.
  Future<ReceiptView> confirm(String orderId, String idempotencyKey);
}
