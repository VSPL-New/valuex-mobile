import 'dart:typed_data';

import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_client.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/listing/data/listing_repository.dart';
import 'package:valuex_mobile/features/order/data/mock_receipt_repository.dart';
import 'package:valuex_mobile/features/order/data/receipt_repository_impl.dart';
import 'package:valuex_mobile/features/order/domain/entities/receipt.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_secure_storage.dart';

class _MockListingRepository extends Mock implements ListingRepository {}

const _view = {
  'orderId': 'order-1',
  'orderNumber': 'VX-261130-000123',
  'itemTitle': 'MacBook Pro 14"',
  'itemAmount': 120000.00,
  'deliveryMode': 'DELIVERY',
  'paymentOption': 'PAY_NOW',
  'confirmBy': '2026-12-07T10:00:00Z',
  'proofs': [
    {
      'proofId': 'p1',
      'kind': 'PACKAGE_RECEIVED',
      'url': 'https://r2/p1',
      'uploadedAt': '2026-11-30T10:05:00Z',
      'submitted': false,
    },
    {'proofId': 'p2', 'kind': 'ITEM_RECEIVED', 'uploadedAt': '2026-11-30T10:06:00Z'},
    {'proofId': 'p3', 'kind': 'ITEM_CONDITION', 'uploadedAt': '2026-11-30T10:07:00Z'},
    'not a proof',
  ],
  'sellerProofs': [
    {'kind': 'PACKAGE_SEALED', 'url': 'https://r2/s1', 'uploadedAt': '2026-11-28T09:00:00Z'},
    {'kind': 'ITEM_CONDITION', 'uploadedAt': '2026-11-28T09:01:00Z'},
  ],
  'rules': {'packageMax': 2, 'itemMax': 4, 'minPixels': 600},
  'actions': ['CONFIRM_RECEIPT', 'REPORT_PROBLEM', 7],
};

void main() {
  group('backend repository', () {
    late FakeHttpAdapter adapter;
    late _MockListingRepository uploads;
    late ReceiptRepositoryImpl repository;

    setUpAll(() => registerFallbackValue(Uint8List(0)));

    setUp(() {
      adapter = FakeHttpAdapter((request) async => switch (request.path) {
            '/orders/order-1/receipt' => FakeHttpAdapter.ok(_view),
            '/orders/order-2/receipt' => FakeHttpAdapter.ok({
                'orderId': 'order-2',
                'orderNumber': 'VX-2',
                'itemAmount': '500.00',
                'paymentOption': 'PAY_AT_PICKUP',
              }),
            '/media/uploads' =>
              FakeHttpAdapter.ok({'mediaId': 'media-1', 'uploadUrl': 'https://storage/put'}),
            '/orders/order-1/receipt/proofs' => FakeHttpAdapter.json(201, {
                'success': true,
                'data': {
                  'proofId': 'p9',
                  'kind': 'ITEM_RECEIVED',
                  'uploadedAt': '2026-11-30T10:10:00Z',
                  'submitted': false,
                },
              }),
            '/orders/order-1/receipt/proofs/p1' => FakeHttpAdapter.json(204, ''),
            '/orders/order-1/confirm-receipt' => FakeHttpAdapter.ok({
                ..._view,
                'actions': ['RATE_SELLER'],
              }),
            '/orders/order-3/confirm-receipt' =>
              FakeHttpAdapter.error(409, 'ERROR_ALREADY_CONFIRMED', 'Item already confirmed'),
            _ => FakeHttpAdapter.error(
                409, 'ERROR_ORDER_ACTION_NOT_ALLOWED', 'Photos can be added only after delivery'),
          });
      final client = ApiClient(
        FakeSecureStorage(accessToken: 'access', refreshToken: 'refresh'),
        AppConfig.parse(env: 'dev', apiBaseUrl: 'http://localhost/api/v1', aadhaarFlow: 'sandbox'),
        adapter: adapter,
      );
      addTearDown(client.dispose);
      uploads = _MockListingRepository();
      repository = ReceiptRepositoryImpl(client, uploads);
    });

    test('reads the screen, leaving out unknown photo kinds and seller photos without a link',
        () async {
      final view = await repository.receipt('order-1');

      expect(view.orderNumber, 'VX-261130-000123');
      expect(view.itemTitle, 'MacBook Pro 14"');
      expect(view.itemAmount, 120000);
      expect(view.paidOnline, isTrue);
      expect(view.confirmBy, DateTime.utc(2026, 12, 7, 10).toLocal());
      expect(view.proofs.map((p) => p.id), ['p1', 'p2']);
      expect(view.proofs.first.url, 'https://r2/p1');
      expect(view.proofs.last.url, isNull);
      expect(view.of(ReceiptProofKind.itemReceived).single.id, 'p2');
      expect(view.sellerPhotos.single.url, 'https://r2/s1');
      expect(view.rules.max(ReceiptProofKind.packageReceived), 2);
      expect(view.rules.max(ReceiptProofKind.itemReceived), 4);
      expect(view.rules.total, 6);
      expect(view.rules.minPixels, 600);
      expect(view.actions, [ReceiptActions.confirmReceipt, ReceiptActions.reportProblem]);
      expect(view.isOpen, isTrue);
    });

    test('uses the default rules, no photos and no escrow line for Pay at Pickup', () async {
      final view = await repository.receipt('order-2');

      expect(view.itemTitle, isNull);
      expect(view.itemAmount, 500);
      expect(view.paidOnline, isFalse);
      expect(view.confirmBy, isNull);
      expect(view.proofs, isEmpty);
      expect(view.sellerPhotos, isEmpty);
      expect(view.rules.packageMax, 1);
      expect(view.rules.itemMax, 2);
      expect(view.rules.minPixels, 480);
      expect(view.isOpen, isFalse);
    });

    test('uploads a receipt photo as private buyer evidence and completes the upload', () async {
      final bytes = Uint8List.fromList([1, 2, 3]);
      when(() => uploads.uploadBytes(any(), any(), any())).thenAnswer((_) async {});
      when(() => uploads.completeUpload(
            mediaId: any(named: 'mediaId'),
            contentType: any(named: 'contentType'),
            sizeBytes: any(named: 'sizeBytes'),
            width: any(named: 'width'),
            height: any(named: 'height'),
          )).thenAnswer((_) async {});

      final mediaId = await repository.uploadReceiptPhoto(
        ownerId: 'buyer-1',
        fileName: 'box.jpg',
        contentType: 'image/jpeg',
        bytes: bytes,
        width: 1200,
        height: 900,
      );

      expect(mediaId, 'media-1');
      expect(adapter.requests.single.data, {
        'purpose': 'BUYER_DELIVERY_EVIDENCE',
        'ownerType': 'USER',
        'ownerId': 'buyer-1',
        'fileName': 'box.jpg',
        'contentType': 'image/jpeg',
        'sizeBytes': 3,
      });
      verify(() => uploads.uploadBytes('https://storage/put', bytes, 'image/jpeg')).called(1);
      verify(() => uploads.completeUpload(
          mediaId: 'media-1', contentType: 'image/jpeg', sizeBytes: 3, width: 1200, height: 900));
    });

    test('attaches and removes with the server shapes', () async {
      final proof =
          await repository.attachProof('order-1', 'media-1', ReceiptProofKind.itemReceived);
      await repository.removeProof('order-1', 'p1');

      expect(proof.id, 'p9');
      expect(proof.kind, ReceiptProofKind.itemReceived);
      expect(proof.uploadedAt, DateTime.utc(2026, 11, 30, 10, 10).toLocal());
      expect(adapter.requests[0].data, {'mediaId': 'media-1', 'kind': 'ITEM_RECEIVED'});
      expect(adapter.requests[1].method, 'DELETE');
    });

    test('confirms with the idempotency key and reads the completed order (US-031)', () async {
      final view = await repository.confirm('order-1', 'key-1');

      final request = adapter.requests.single;
      expect(request.method, 'POST');
      expect(request.data, {'confirmed': true});
      expect(request.headers['Idempotency-Key'], 'key-1');
      expect(view.isOpen, isFalse);
      expect(view.canRate, isTrue);
      await expectLater(
        repository.confirm('order-3', 'key-2'),
        throwsA(isA<ApiError>().having((e) => e.code, 'code', ReceiptErrors.alreadyConfirmed)),
      );
    });

    test('passes on the server refusal with its code', () async {
      await expectLater(
        repository.receipt('order-9'),
        throwsA(isA<ApiError>().having((e) => e.code, 'code', 'ERROR_ORDER_ACTION_NOT_ALLOWED')),
      );
    });
  });

  test('the sample repository keeps photos in memory for the delivered sample order', () async {
    final repository = MockReceiptRepository(now: () => DateTime(2026, 11, 30));
    final mediaId = await repository.uploadReceiptPhoto(
      ownerId: 'me',
      fileName: 'a.jpg',
      contentType: 'image/jpeg',
      bytes: Uint8List(0),
      width: 1200,
      height: 900,
    );
    final proof = await repository.attachProof('mock-1', mediaId, ReceiptProofKind.packageReceived);

    var view = await repository.receipt('mock-1');
    expect(view.isOpen, isTrue);
    expect(view.confirmBy, DateTime(2026, 12, 7));
    expect(view.proofs.single.id, proof.id);

    await repository.removeProof('mock-1', proof.id);
    view = await repository.receipt('mock-1');
    expect(view.proofs, isEmpty);
  });
}
