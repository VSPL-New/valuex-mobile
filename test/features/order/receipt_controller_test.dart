import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/auth/domain/entities/account_status.dart';
import 'package:valuex_mobile/features/auth/domain/entities/user_profile.dart';
import 'package:valuex_mobile/features/listing/data/photo_source.dart';
import 'package:valuex_mobile/features/listing/domain/listing_photo.dart';
import 'package:valuex_mobile/features/order/data/mock_receipt_repository.dart';
import 'package:valuex_mobile/features/order/data/receipt_repository_impl.dart';
import 'package:valuex_mobile/features/order/domain/entities/receipt.dart';
import 'package:valuex_mobile/features/order/domain/repositories/receipt_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/packing_providers.dart';
import 'package:valuex_mobile/features/order/presentation/providers/receipt_providers.dart';
import 'package:valuex_mobile/features/profile/data/profile_repository.dart';

class _MockRepository extends Mock implements ReceiptRepository {}

const _open = ReceiptView(
  orderId: 'o1',
  orderNumber: 'VX-1',
  itemTitle: 'MacBook Pro 14"',
  itemAmount: 120000,
  actions: [ReceiptActions.confirmReceipt, ReceiptActions.reportProblem],
);
final _bytes = Uint8List.fromList([1, 2, 3]);
final _photo = PickedPhoto(name: 'a.jpg', bytes: _bytes);
const _good = PhotoInspection(contentType: 'image/jpeg', width: 1200, height: 900);
const _offline = ApiError(type: ApiErrorType.network, message: 'offline');

ReceiptProof _proof(String id, ReceiptProofKind kind) =>
    ReceiptProof(id: id, kind: kind, uploadedAt: DateTime(2026, 11, 30));

void main() {
  late _MockRepository repository;
  late ProviderContainer container;
  final provider = receiptControllerProvider('o1');

  ReceiptController controller() => container.read(provider.notifier);
  ReceiptState state() => container.read(provider);

  setUpAll(() {
    registerFallbackValue(ReceiptProofKind.itemReceived);
    registerFallbackValue(Uint8List(0));
  });

  setUp(() {
    repository = _MockRepository();
    container = ProviderContainer(overrides: [
      receiptRepositoryProvider.overrideWithValue(repository),
      userProfileProvider.overrideWith((ref) async => const UserProfile(
          userId: 'buyer-1', status: AccountStatus.active, aadhaarVerified: true)),
    ]);
    container.listen(provider, (_, __) {});
    addTearDown(container.dispose);
    when(() => repository.receipt('o1')).thenAnswer((_) async => _open);
    when(() => repository.uploadReceiptPhoto(
          ownerId: any(named: 'ownerId'),
          fileName: any(named: 'fileName'),
          contentType: any(named: 'contentType'),
          bytes: any(named: 'bytes'),
          width: any(named: 'width'),
          height: any(named: 'height'),
        )).thenAnswer((_) async => 'media-1');
    var next = 0;
    when(() => repository.attachProof('o1', any(), any())).thenAnswer(
        (call) async => _proof('p${next++}', call.positionalArguments[2] as ReceiptProofKind));
  });

  test('loads the view, or keeps the error to show Retry', () async {
    expect(state().isLoading, isTrue);
    expect(state().rules.total, 3);
    await controller().load();
    expect(state().view!.itemTitle, 'MacBook Pro 14"');
    expect(state().uploaded, 0);
    expect(state().canAdd(ReceiptProofKind.packageReceived), isTrue);

    when(() => repository.receipt('o1')).thenThrow(_offline);
    await controller().load();
    expect(state().error, _offline);
    expect(state().view, isNotNull);
  });

  test('uploads as the signed-in buyer and attaches each photo to its slot kind', () async {
    await controller().load();

    expect(await controller().addPhoto(ReceiptProofKind.packageReceived, _photo, _good), isNull);
    expect(await controller().addPhoto(ReceiptProofKind.itemReceived, _photo, _good), isNull);

    expect(state().pending, isEmpty);
    expect(state().uploaded, 2);
    expect(state().view!.of(ReceiptProofKind.packageReceived), hasLength(1));
    expect(state().canAdd(ReceiptProofKind.packageReceived), isFalse);
    expect(state().canAdd(ReceiptProofKind.itemReceived), isTrue);
    verify(() => repository.uploadReceiptPhoto(
          ownerId: 'buyer-1',
          fileName: 'a.jpg',
          contentType: 'image/jpeg',
          bytes: _bytes,
          width: 1200,
          height: 900,
        )).called(2);
    verify(() => repository.attachProof('o1', 'media-1', ReceiptProofKind.packageReceived))
        .called(1);
  });

  test('refuses a small photo and a full slot before uploading', () async {
    await controller().load();
    const small = PhotoInspection(contentType: 'image/jpeg', width: 479, height: 900);

    final low = await controller().addPhoto(ReceiptProofKind.itemReceived, _photo, small);
    await controller().addPhoto(ReceiptProofKind.packageReceived, _photo, _good);
    final full = await controller().addPhoto(ReceiptProofKind.packageReceived, _photo, _good);

    expect(low?.code, PackingErrors.qualityLow);
    expect(full?.code, PackingErrors.proofLimit);
    verify(() => repository.attachProof('o1', any(), any())).called(1);
  });

  test('adds nothing once the order is confirmed', () async {
    when(() => repository.receipt('o1')).thenAnswer((_) async =>
        const ReceiptView(orderId: 'o1', orderNumber: 'VX-1', itemAmount: 1, actions: []));
    await controller().load();

    final error = await controller().addPhoto(ReceiptProofKind.itemReceived, _photo, _good);

    expect(error?.code, PackingErrors.proofLimit);
    expect(state().canAdd(ReceiptProofKind.itemReceived), isFalse);
  });

  test('keeps a photo that failed on the network and retries only the attach', () async {
    await controller().load();
    when(() => repository.attachProof('o1', 'media-1', ReceiptProofKind.itemReceived))
        .thenThrow(_offline);

    final error = await controller().addPhoto(ReceiptProofKind.itemReceived, _photo, _good);

    expect(error?.code, PackingErrors.uploadFailed);
    final failed = state().pending.single;
    expect(failed.failed, isTrue);
    expect(failed.mediaId, 'media-1');
    expect(state().count(ReceiptProofKind.itemReceived), 1);
    expect(state().pendingOf(ReceiptProofKind.itemReceived), hasLength(1));

    when(() => repository.attachProof('o1', 'media-1', ReceiptProofKind.itemReceived))
        .thenAnswer((_) async => _proof('p1', ReceiptProofKind.itemReceived));
    expect(await controller().retry(failed.localId), isNull);
    expect(await controller().retry(failed.localId), isNull);

    expect(state().pending, isEmpty);
    expect(state().view!.proofs.single.id, 'p1');
    verify(() => repository.uploadReceiptPhoto(
          ownerId: any(named: 'ownerId'),
          fileName: any(named: 'fileName'),
          contentType: any(named: 'contentType'),
          bytes: any(named: 'bytes'),
          width: any(named: 'width'),
          height: any(named: 'height'),
        )).called(1);
  });

  test('drops a photo the server refuses and can drop a failed one', () async {
    await controller().load();
    when(() => repository.attachProof('o1', any(), any())).thenThrow(const ApiError(
        type: ApiErrorType.business, message: 'moved', code: PackingErrors.actionNotAllowed));

    final error = await controller().addPhoto(ReceiptProofKind.itemReceived, _photo, _good);

    expect(error?.code, PackingErrors.actionNotAllowed);
    expect(state().pending, isEmpty);

    when(() => repository.attachProof('o1', any(), any())).thenThrow(_offline);
    await controller().addPhoto(ReceiptProofKind.itemReceived, _photo, _good);
    controller().discard(state().pending.single.localId);
    expect(state().pending, isEmpty);
  });

  test('removes an attached draft, and reports a failed removal', () async {
    when(() => repository.receipt('o1')).thenAnswer(
        (_) async => _open.copyWith(proofs: [_proof('p1', ReceiptProofKind.itemReceived)]));
    await controller().load();
    when(() => repository.removeProof('o1', 'p1')).thenThrow(_offline);
    expect(await controller().remove('p1'), _offline);
    expect(state().view!.proofs, hasLength(1));

    when(() => repository.removeProof('o1', 'p1')).thenAnswer((_) async {});
    expect(await controller().remove('p1'), isNull);
    expect(state().view!.proofs, isEmpty);
  });

  test('removing before the screen has loaded does nothing', () async {
    expect(await controller().remove('p1'), isNull);
    verifyNever(() => repository.removeProof(any(), any()));
  });

  group('confirm (US-031)', () {
    const completed = ReceiptView(
      orderId: 'o1',
      orderNumber: 'VX-1',
      itemAmount: 120000,
      actions: [ReceiptActions.rateSeller],
    );
    const already = ApiError(
      type: ApiErrorType.business,
      message: 'Item already confirmed',
      code: ReceiptErrors.alreadyConfirmed,
    );
    const dispute = ApiError(
      type: ApiErrorType.business,
      message: 'Cannot release payment during active dispute',
      code: ReceiptErrors.disputePending,
    );
    final keys = <String>[];

    setUp(() {
      keys.clear();
      when(() => repository.confirm('o1', any())).thenAnswer((call) async {
        keys.add(call.positionalArguments[1] as String);
        return completed;
      });
    });

    test('completes the order and shows the thank-you view', () async {
      await controller().load();
      controller().beginConfirm();

      final error = await controller().confirm();

      expect(error, isNull);
      expect(state().view!.isOpen, isFalse);
      expect(state().view!.canRate, isTrue);
      expect(state().justConfirmed, isTrue);
      expect(state().isConfirming, isFalse);
      expect(keys.single, isNotEmpty);
    });

    test('reuses the key after a lost connection and takes a new one for a new attempt', () async {
      await controller().load();
      var calls = 0;
      when(() => repository.confirm('o1', any())).thenAnswer((call) async {
        keys.add(call.positionalArguments[1] as String);
        if (calls++ == 0) throw _offline;
        throw dispute;
      });

      controller().beginConfirm();
      expect(await controller().confirm(), _offline);
      controller().beginConfirm();
      expect(await controller().confirm(), dispute);
      controller().beginConfirm();
      await controller().confirm();

      expect(keys[0], keys[1]);
      expect(keys[2], isNot(keys[1]));
      expect(state().isConfirming, isFalse);
      expect(state().justConfirmed, isFalse);
    });

    test('reloads when the order was already confirmed elsewhere', () async {
      await controller().load();
      when(() => repository.confirm('o1', any())).thenThrow(already);
      when(() => repository.receipt('o1')).thenAnswer((_) async => completed);

      final error = await controller().confirm();
      await pumpEventQueue();

      expect(error, already);
      expect(state().view!.canRate, isTrue);
      expect(state().justConfirmed, isFalse);
    });

    test('the sample repository completes the sample order', () async {
      final sample = MockReceiptRepository();
      expect((await sample.receipt('o1')).isOpen, isTrue);

      final view = await sample.confirm('o1', 'key');

      expect(view.isOpen, isFalse);
      expect(view.canRate, isTrue);
      expect((await sample.receipt('o1')).canRate, isTrue);
    });
  });

  test('picks the sample repository in mock mode and the backend otherwise', () {
    final mock = ProviderContainer(overrides: [
      appConfigProvider.overrideWithValue(AppConfig.parse(
          env: 'dev',
          apiBaseUrl: 'http://localhost/api/v1',
          aadhaarFlow: 'sandbox',
          sellerOrders: 'mock')),
    ]);
    final real = ProviderContainer(overrides: [
      appConfigProvider.overrideWithValue(AppConfig.parse(
          env: 'dev', apiBaseUrl: 'http://localhost/api/v1', aadhaarFlow: 'sandbox')),
    ]);
    addTearDown(mock.dispose);
    addTearDown(real.dispose);

    expect(mock.read(receiptRepositoryProvider), isA<MockReceiptRepository>());
    expect(real.read(receiptRepositoryProvider), isA<ReceiptRepositoryImpl>());
  });
}
