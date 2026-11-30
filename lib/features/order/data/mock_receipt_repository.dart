import 'dart:typed_data';

import '../domain/entities/receipt.dart';
import '../domain/repositories/receipt_repository.dart';

/// A delivered order waiting for the buyer, for demos and QA with `SELLER_ORDERS=mock` (US-030):
/// delivered today, to confirm within 7 days, no photos yet. Photos and the confirmation (US-031)
/// are kept in memory.
class MockReceiptRepository implements ReceiptRepository {
  final DateTime Function() _now;
  final List<ReceiptProof> _proofs = [];
  int _next = 0;
  bool _completed = false;

  MockReceiptRepository({DateTime Function()? now}) : _now = now ?? DateTime.now;

  @override
  Future<ReceiptView> receipt(String orderId) async => ReceiptView(
        orderId: orderId,
        orderNumber: 'VX-261127-000123',
        itemTitle: 'MacBook Pro 14"',
        itemAmount: 120000,
        confirmBy: _now().add(const Duration(days: 7)),
        proofs: List.unmodifiable(_proofs),
        actions: _completed
            ? const [ReceiptActions.rateSeller]
            : const [
                ReceiptActions.confirmReceipt,
                ReceiptActions.reportProblem,
              ],
      );

  /// Completes the sample order (US-031); confirming again answers the same.
  @override
  Future<ReceiptView> confirm(String orderId, String idempotencyKey) async {
    _completed = true;
    return receipt(orderId);
  }

  @override
  Future<String> uploadReceiptPhoto({
    required String ownerId,
    required String fileName,
    required String contentType,
    required Uint8List bytes,
    required int width,
    required int height,
  }) async =>
      'mock-media-${_next++}';

  @override
  Future<ReceiptProof> attachProof(
    String orderId,
    String mediaId,
    ReceiptProofKind kind,
  ) async {
    final proof = ReceiptProof(
      id: 'proof-$mediaId',
      kind: kind,
      uploadedAt: _now(),
    );
    _proofs.add(proof);
    return proof;
  }

  @override
  Future<void> removeProof(String orderId, String proofId) async =>
      _proofs.removeWhere((proof) => proof.id == proofId);
}
