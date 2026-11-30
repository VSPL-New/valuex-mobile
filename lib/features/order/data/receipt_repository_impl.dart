import 'dart:typed_data';

import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../../listing/data/listing_repository.dart';
import '../domain/entities/receipt.dart';
import '../domain/repositories/receipt_repository.dart';
import 'evidence_upload.dart';

/// Calls the buyer's receipt endpoints (US-030, LLD I.3) and the confirmation (US-031, LLD J.2).
class ReceiptRepositoryImpl implements ReceiptRepository {
  final ApiClient _client;
  final ListingRepository _uploads;

  ReceiptRepositoryImpl(this._client, this._uploads);

  @override
  Future<ReceiptView> receipt(String orderId) => _client.get(
        ApiConstants.orderReceipt(orderId),
        parse: (data) => parseReceiptView(data as Map<String, dynamic>),
      );

  @override
  Future<String> uploadReceiptPhoto({
    required String ownerId,
    required String fileName,
    required String contentType,
    required Uint8List bytes,
    required int width,
    required int height,
  }) =>
      uploadEvidencePhoto(
        _client,
        _uploads,
        purpose: EvidencePurpose.receipt,
        ownerId: ownerId,
        fileName: fileName,
        contentType: contentType,
        bytes: bytes,
        width: width,
        height: height,
      );

  @override
  Future<ReceiptProof> attachProof(
    String orderId,
    String mediaId,
    ReceiptProofKind kind,
  ) =>
      _client.post(
        ApiConstants.orderReceiptProofs(orderId),
        data: {'mediaId': mediaId, 'kind': kind.wire},
        parse: (data) => parseReceiptProof(data as Map<String, dynamic>)!,
      );

  @override
  Future<void> removeProof(String orderId, String proofId) =>
      _client.delete<void>(ApiConstants.orderReceiptProof(orderId, proofId));

  @override
  Future<ReceiptView> confirm(String orderId, String idempotencyKey) => _client.post(
        ApiConstants.orderConfirmReceipt(orderId),
        data: const {'confirmed': true},
        headers: {'Idempotency-Key': idempotencyKey},
        parse: (data) => parseReceiptView(data as Map<String, dynamic>),
      );
}

/// Reads `GET /orders/{id}/receipt`. A photo of a kind this app does not know is left out, and so
/// is a seller photo without a link.
ReceiptView parseReceiptView(Map<String, dynamic> json) {
  final rules =
      json['rules'] is Map<String, dynamic> ? json['rules'] as Map<String, dynamic> : null;
  List<dynamic> list(String key) =>
      json[key] is List<dynamic> ? json[key] as List<dynamic> : const [];
  return ReceiptView(
    orderId: json['orderId'] as String? ?? '',
    orderNumber: json['orderNumber'] as String? ?? '',
    itemTitle: json['itemTitle'] as String?,
    itemAmount: num.tryParse('${json['itemAmount'] ?? ''}')?.toDouble() ?? 0,
    paidOnline: json['paymentOption'] != 'PAY_AT_PICKUP',
    confirmBy: DateTime.tryParse(json['confirmBy'] as String? ?? '')?.toLocal(),
    proofs: [
      for (final value in list('proofs'))
        if (value is Map<String, dynamic>)
          if (parseReceiptProof(value) case final proof?) proof,
    ],
    sellerPhotos: [
      for (final value in list('sellerProofs'))
        if (value is Map<String, dynamic> && value['url'] is String)
          SellerPackingPhoto(
            url: value['url'] as String,
            uploadedAt: _time(value['uploadedAt']),
          ),
    ],
    rules: rules == null
        ? const ReceiptRules()
        : ReceiptRules(
            packageMax: (rules['packageMax'] as num?)?.toInt() ?? 1,
            itemMax: (rules['itemMax'] as num?)?.toInt() ?? 2,
            minPixels: (rules['minPixels'] as num?)?.toInt() ?? 480,
          ),
    actions: [
      for (final action in list('actions'))
        if (action is String) action,
    ],
  );
}

/// One receipt photo; null for a kind this app does not know.
ReceiptProof? parseReceiptProof(Map<String, dynamic> json) {
  final kind = ReceiptProofKind.fromWire(json['kind']);
  if (kind == null) return null;
  return ReceiptProof(
    id: json['proofId'] as String,
    kind: kind,
    url: json['url'] as String?,
    uploadedAt: _time(json['uploadedAt']),
  );
}

DateTime _time(Object? value) =>
    DateTime.tryParse(value as String? ?? '')?.toLocal() ?? DateTime.now();
