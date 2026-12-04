import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/home/presentation/providers/home_providers.dart';
import 'package:valuex_mobile/features/listing/data/photo_source.dart';
import 'package:valuex_mobile/features/listing/data/temporary_file.dart';
import 'package:valuex_mobile/features/listing/domain/listing_photo.dart';
import 'package:valuex_mobile/features/photo_search/data/photo_search_repository.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_chip.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_search_failure.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_search_result.dart';
import 'package:valuex_mobile/features/photo_search/presentation/providers/photo_search_controller.dart';
import 'package:valuex_mobile/features/photo_search/presentation/providers/photo_search_providers.dart';
import 'package:valuex_mobile/features/photo_search/presentation/providers/photo_search_state.dart';

import '../../helpers/fake_location_service.dart';
import 'photo_search_helpers.dart';

class _MockPicker extends Mock implements ImagePicker {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockPhotoSearchRepository repository;
  late FakePhotoSource source;
  late ProviderContainer container;

  setUpAll(() {
    registerPhotoSearchFallbacks();
    registerFallbackValue(ImageSource.camera);
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    repository = MockPhotoSearchRepository();
    source = FakePhotoSource();
    container = ProviderContainer.test(overrides: [
      photoSearchRepositoryProvider.overrideWithValue(repository),
      photoSearchSourceProvider.overrideWithValue(source),
      locationServiceProvider.overrideWithValue(FakeLocationService()),
    ]);
    container.listen(photoSearchControllerProvider, (_, __) {});
  });

  PhotoSearchController controller() => container.read(photoSearchControllerProvider.notifier);
  PhotoSearchState state() => container.read(photoSearchControllerProvider);

  void answerStart(Future<PhotoSearchResult> Function(Invocation invocation) answer) =>
      when(() => repository.start(
            any(),
            near: any(named: 'near'),
            onProgress: any(named: 'onProgress'),
            cancelToken: any(named: 'cancelToken'),
          )).thenAnswer(answer);

  void answerPage(Future<PhotoSearchResult> Function(Invocation invocation) answer) => when(
        () => repository.page(any(), page: any(named: 'page'), near: any(named: 'near')),
      ).thenAnswer(answer);

  void answerEdit(Future<PhotoSearchResult> Function(Invocation invocation) answer) => when(
        () => repository.editChips(any(), any(), near: any(named: 'near')),
      ).thenAnswer(answer);

  Future<void> searched(PhotoSearchResult found) async {
    answerStart((_) async => found);
    await controller().pick(PhotoSourceKind.camera);
    await controller().send();
  }

  String? failureCode() => ((state() as PhotoFailed).error as ApiError).code;

  group('picking', () {
    test('shows the preview, and cancelling the picker changes nothing', () async {
      source.photos = [];
      await controller().pick(PhotoSourceKind.gallery);
      expect(state(), isA<PhotoLanding>());

      source.photos = [PickedPhoto(name: 'a.jpg', bytes: tinyPng)];
      await controller().pick(PhotoSourceKind.gallery);
      await controller().retake();

      expect(state(), isA<PhotoPreview>());
      expect(source.picks.last, PhotoSourceKind.gallery);
    });

    test('refuses a photo that is too small before any upload', () async {
      source.inspection = const PhotoInspection(contentType: 'image/png', width: 100, height: 100);

      await controller().pick(PhotoSourceKind.camera);

      expect(failureCode(), PhotoSearchCodes.unclear);
      expect((state() as PhotoFailed).photo, isNull);
      verifyZeroInteractions(repository);
    });

    test('tells a refused permission apart from other failures', () async {
      source.failure = const PhotoAccessDeniedException(PhotoSourceKind.camera);
      await controller().pick(PhotoSourceKind.camera);
      expect((state() as PhotoDenied).source, PhotoSourceKind.camera);

      source.failure = PlatformException(code: 'boom');
      await controller().pick(PhotoSourceKind.camera);
      expect(state(), isA<PhotoFailed>());
    });
  });

  group('sending', () {
    test('follows the upload and shows the results', () async {
      final answer = Completer<PhotoSearchResult>();
      late void Function(double) progress;
      answerStart((invocation) {
        progress = invocation.namedArguments[#onProgress] as void Function(double);
        return answer.future;
      });
      await controller().pick(PhotoSourceKind.camera);

      final sending = controller().send();
      progress(0.5);
      expect((state() as PhotoSending).progress, 0.5);
      expect((state() as PhotoSending).isAnalysing, isFalse);
      progress(1);
      expect((state() as PhotoSending).isAnalysing, isTrue);
      answer.complete(result());
      await sending;

      expect(state(), isA<PhotoResults>());
    });

    test('does nothing without a photo', () async {
      await controller().send();
      controller().cancel();

      expect(state(), isA<PhotoLanding>());
      verifyZeroInteractions(repository);
    });

    test('keeps the photo after a failure so it can be sent again', () async {
      answerStart((_) async => throw apiError(PhotoSearchCodes.unavailable, 503));
      await controller().pick(PhotoSourceKind.camera);
      await controller().send();
      expect((state() as PhotoFailed).photo, isNotNull);

      answerStart((_) async => result());
      await controller().send();

      expect(state(), isA<PhotoResults>());
    });

    test('cancel abandons the upload and ignores its late answer', () async {
      final answer = Completer<PhotoSearchResult>();
      CancelToken? token;
      answerStart((invocation) {
        token = invocation.namedArguments[#cancelToken] as CancelToken;
        return answer.future;
      });
      await controller().pick(PhotoSourceKind.camera);
      final sending = controller().send();

      controller().cancel();
      answer.complete(result());
      await sending;

      expect(token!.isCancelled, isTrue);
      expect(state(), isA<PhotoPreview>());
    });

    test('ignores a late failure after going back to the start', () async {
      final answer = Completer<PhotoSearchResult>();
      answerStart((_) => answer.future);
      await controller().pick(PhotoSourceKind.camera);
      final sending = controller().send();

      controller().reset();
      answer.completeError(apiError(PhotoSearchCodes.unavailable));
      await sending;

      expect(state(), isA<PhotoLanding>());
    });
  });

  group('paging', () {
    test('adds the next page once while one is loading', () async {
      await searched(result(items: [itemJson('a')], hasNext: true));
      final answer = Completer<PhotoSearchResult>();
      answerPage((_) => answer.future);

      final first = controller().loadMore();
      final second = controller().loadMore();
      answer.complete(result(items: [itemJson('b')], page: 1));
      await Future.wait([first, second]);

      expect((state() as PhotoResults).result.items.map((item) => item.id), ['a', 'b']);
      verify(() => repository.page(any(), page: 1, near: any(named: 'near'))).called(1);
    });

    test('keeps what is shown after a failure, but not after the search expired', () async {
      await searched(result(hasNext: true));
      answerPage((_) async => throw apiError(PhotoSearchCodes.indexUnavailable, 503));
      await controller().loadMore();
      expect((state() as PhotoResults).loadMoreFailed, isTrue);

      answerPage((_) async => throw apiError(PhotoSearchCodes.expired, 410));
      await controller().loadMore();

      expect(failureCode(), PhotoSearchCodes.expired);
    });

    test('asks for nothing after the last page', () async {
      await searched(result());

      await controller().loadMore();

      verifyNever(
        () => repository.page(any(), page: any(named: 'page'), near: any(named: 'near')),
      );
    });
  });

  group('chip edits', () {
    test('replace the results and send no second photo', () async {
      await searched(result(items: [itemJson('a')]));
      final answer = Completer<PhotoSearchResult>();
      answerEdit((_) => answer.future);

      final editing = controller().editChips(PhotoChipEdit.remove('c2'));
      expect((state() as PhotoResults).isUpdating, isTrue);
      expect(await controller().editChips(PhotoChipEdit.remove('c1')), isNull);
      answer.complete(result(items: [itemJson('b')]));

      expect(await editing, isNull);
      expect((state() as PhotoResults).result.items.single.id, 'b');
    });

    test('keep the old results and return the reason when refused', () async {
      await searched(result(items: [itemJson('a')]));
      answerEdit((_) async => throw apiError(PhotoSearchCodes.invalidFilters));

      final error = await controller().editChips(PhotoChipEdit.remove('c1'));

      expect(error!.code, PhotoSearchCodes.invalidFilters);
      expect((state() as PhotoResults).result.items.single.id, 'a');
      expect((state() as PhotoResults).isUpdating, isFalse);
    });

    test('end the search when it is gone', () async {
      await searched(result());
      answerEdit((_) async => throw apiError(PhotoSearchCodes.notFound, 404));

      expect(await controller().editChips(PhotoChipEdit.remove('c1')), isNull);

      expect(failureCode(), PhotoSearchCodes.notFound);
    });

    test('are ignored after the buyer has left the results', () async {
      await searched(result());
      final answer = Completer<PhotoSearchResult>();
      answerEdit((_) => answer.future);
      final editing = controller().editChips(PhotoChipEdit.remove('c1'));

      controller().reset();
      answer.completeError(apiError(PhotoSearchCodes.invalidFilters));

      expect(await editing, isNull);
      expect(state(), isA<PhotoLanding>());
      expect(await controller().editChips(PhotoChipEdit.remove('c1')), isNull);
    });
  });

  group('device photo source', () {
    test('reads the picked photo and removes the temporary file', () async {
      final folder = Directory.systemTemp.createTempSync('photo-search');
      addTearDown(() => folder.deleteSync(recursive: true));
      final file = File('${folder.path}/a.jpg')..writeAsBytesSync(tinyPng);
      final picker = _MockPicker();
      when(() => picker.pickImage(
            source: any(named: 'source'),
            maxWidth: 1280,
            maxHeight: 1280,
            imageQuality: 80,
          )).thenAnswer((_) async => XFile(file.path));

      final picked =
          await DevicePhotoSource(picker, 1280, 80, true).pick(PhotoSourceKind.camera, limit: 1);

      expect(picked.single.bytes, tinyPng);
      expect(file.existsSync(), isFalse);
    });

    test('a temporary file that is already gone is not an error', () async {
      await expectLater(
          deleteTemporaryFile('${Directory.systemTemp.path}/no-such-photo'), completes);
    });

    test('is set up for a small upload that leaves nothing behind', () {
      final real = ProviderContainer.test().read(photoSearchSourceProvider) as DevicePhotoSource;

      expect(real.maxSide, 1280);
      expect(real.quality, 80);
      expect(real.discardFiles, isTrue);
    });
  });
}
