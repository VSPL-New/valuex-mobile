import 'dart:typed_data';

import '../../../core/constants/api_constants.dart';
import '../../../core/network/api_client.dart';
import '../../listing/data/listing_repository.dart';

/// Upload purposes of the order's proof photos (LLD D.2, I.2).
abstract final class EvidencePurpose {
  static const String packing = 'SELLER_PRE_SHIPMENT_EVIDENCE';
  static const String receipt = 'BUYER_DELIVERY_EVIDENCE';
}

/// Uploads one private proof photo (packing, US-026, or receipt, US-030): asks for an upload
/// ticket, sends the bytes to storage and completes the upload. Returns the media id.
Future<String> uploadEvidencePhoto(
  ApiClient client,
  ListingRepository uploads, {
  required String purpose,
  required String ownerId,
  required String fileName,
  required String contentType,
  required Uint8List bytes,
  required int width,
  required int height,
}) async {
  final ticket = await client.post<UploadTicket>(
    ApiConstants.mediaUploads,
    data: {
      'purpose': purpose,
      'ownerType': 'USER',
      'ownerId': ownerId,
      'fileName': fileName,
      'contentType': contentType,
      'sizeBytes': bytes.length,
    },
    parse: (json) {
      final map = json as Map<String, dynamic>;
      return UploadTicket(
        mediaId: map['mediaId'] as String,
        uploadUrl: map['uploadUrl'] as String,
      );
    },
  );
  await uploads.uploadBytes(ticket.uploadUrl, bytes, contentType);
  await uploads.completeUpload(
    mediaId: ticket.mediaId,
    contentType: contentType,
    sizeBytes: bytes.length,
    width: width,
    height: height,
  );
  return ticket.mediaId;
}
