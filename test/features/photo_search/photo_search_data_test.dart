import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/config/app_config.dart';
import 'package:valuex_mobile/core/network/api_client.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/photo_search/data/photo_search_repository.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_chip.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_search_failure.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_search_result.dart';
import 'package:valuex_mobile/features/search/domain/listing_match.dart';

import '../../helpers/fake_http_adapter.dart';
import '../../helpers/fake_secure_storage.dart';
import 'photo_search_helpers.dart';

final _config = AppConfig.parse(
  env: 'dev',
  apiBaseUrl: 'http://localhost:8080/api/v1',
  aadhaarFlow: 'sandbox',
);

PhotoSearchRepository _repository(FakeHttpAdapter adapter, [FakeSecureStorage? storage]) =>
    PhotoSearchRepository(
      ApiClient(storage ?? FakeSecureStorage(accessToken: 'a'), _config, adapter: adapter),
    );

void main() {
  group('models', () {
    test('read the contract response of the backend', () {
      final parsed = PhotoSearchResult.fromJson(contractJson());

      expect(parsed.searchId, '7d1f4a52-0c1e-4a7b-9a53-1b2f3c4d5e6f');
      expect(parsed.category!.name, 'Smartphones');
      expect(parsed.category!.alternatives.single.name, 'Feature Phones');
      expect(parsed.chips.map((chip) => chip.isCategory), [true, false]);
      expect(parsed.items.single.match!.percent, 91);
      expect(parsed.items.single.match!.label, MatchLabel.best);
      expect(parsed.totalItems, 1);
      expect(parsed.quota, isNull);
      expect(parsed.advisoryCode, isNull);
    });

    test('read notices, the quota and a removed category', () {
      final json = contractJson()
        ..['quota'] = {'limit': 10, 'remainingToday': 6}
        ..['advisory'] = {'code': 'NO_RESULTS_FOUND', 'message': 'Property search is by text'}
        ..['relaxation'] = {'level': 2, 'message': 'Showing similar items'}
        ..['warnings'] = ['MULTIPLE_ITEMS'];
      (json['interpretedAs'] as Map<String, dynamic>)['category'] = null;

      final parsed = PhotoSearchResult.fromJson(json);

      expect(parsed.quota!.remainingToday, 6);
      expect(parsed.quota!.isUnlimited, isFalse);
      expect(parsed.isPropertyPhoto, isTrue);
      expect(parsed.similarMessage, 'Showing similar items');
      expect(parsed.warnings, ['MULTIPLE_ITEMS']);
      expect(parsed.category, isNull);
    });

    test('the next page is added below without repeats and keeps the notices', () {
      final first = result(items: [itemJson('a'), itemJson('b')], hasNext: true, warnings: ['X']);
      final second = result(items: [itemJson('b'), itemJson('c')], page: 1);

      final both = first.append(second);

      expect(both.items.map((item) => item.id), ['a', 'b', 'c']);
      expect(both.page, 1);
      expect(both.hasNext, isFalse);
      expect(both.warnings, ['X']);
    });

    test('match labels', () {
      expect(MatchLabel.fromApi('PARTIAL_MATCH'), MatchLabel.partial);
      expect(MatchLabel.fromApi('GOOD_MATCH'), MatchLabel.good);
      expect(ListingMatch.tryParse(null), isNull);
      expect(ListingMatch.tryParse(<String, dynamic>{'label': 'BEST_MATCH'}), isNull);
    });

    test('chip edits send only what changes', () {
      expect(const PhotoChipEdit.category('CAT-0002').toJson(), {'categoryCode': 'CAT-0002'});
      expect(PhotoChipEdit.remove('c2').toJson(), {
        'removeChipIds': ['c2'],
      });
      expect(PhotoChipEdit.attribute('color', 'black').toJson(), {
        'attributes': [
          {'key': 'color', 'valueCode': 'black'},
        ],
      });
    });

    test('local checks refuse a large or small photo and leave the rest to the server', () {
      const limit = PhotoSearchRules.maxBytes;
      expect(PhotoSearchRules.violation(sizeBytes: limit, width: 480, height: 480), isNull);
      expect(PhotoSearchRules.violation(sizeBytes: limit + 1), PhotoSearchCodes.tooLarge);
      expect(
        PhotoSearchRules.violation(sizeBytes: 10, width: 479, height: 900),
        PhotoSearchCodes.unclear,
      );
      expect(
        PhotoSearchRules.violation(sizeBytes: 10, width: 900, height: 479),
        PhotoSearchCodes.unclear,
      );
      expect(PhotoSearchRules.violation(sizeBytes: 10), isNull);
    });
  });

  group('repository', () {
    test('uploads the photo as multipart with the place as a hint', () async {
      final adapter = FakeHttpAdapter((_) async => FakeHttpAdapter.ok(contractJson()));

      final found = await _repository(adapter).start(
        tinyPng,
        near: (city: 'Pune', state: 'Maharashtra'),
      );

      final request = adapter.requests.single;
      expect(request.method, 'POST');
      expect(request.path, '/search/photo');
      expect(request.queryParameters, {'nearCity': 'Pune', 'nearState': 'Maharashtra', 'size': 20});
      final form = request.data as FormData;
      expect(form.files.single.key, 'image');
      expect(form.files.single.value.length, tinyPng.length);
      expect(request.receiveTimeout, const Duration(seconds: 45));
      expect(found.items, hasLength(1));
    });

    test('reports the share uploaded', () async {
      final adapter = FakeHttpAdapter((options) async {
        options.onSendProgress?.call(1, 4);
        options.onSendProgress?.call(1, 0);
        return FakeHttpAdapter.ok(contractJson());
      });
      final progress = <double>[];

      await _repository(adapter).start(Uint8List(4), onProgress: progress.add);

      expect(progress, [0.25]);
    });

    test('sends the photo again after the session is renewed', () async {
      final adapter = FakeHttpAdapter((options) async {
        if (options.path.contains('refresh')) {
          return FakeHttpAdapter.ok({'accessToken': 'new', 'refreshToken': 'r2'});
        }
        return options.headers['Authorization'] == 'Bearer new'
            ? FakeHttpAdapter.ok(contractJson())
            : FakeHttpAdapter.error(401, 'TOKEN_EXPIRED', 'expired');
      });
      final storage = FakeSecureStorage(accessToken: 'old', refreshToken: 'r1');

      final found = await _repository(adapter, storage).start(tinyPng);

      expect(found.items, hasLength(1));
      expect(adapter.count('/search/photo'), 2);
    });

    test('pages and edits chips by the search id', () async {
      final adapter = FakeHttpAdapter((_) async => FakeHttpAdapter.ok(contractJson()));
      final repository = _repository(adapter);

      await repository.page('s1', page: 2, near: (city: '', state: null));
      await repository.editChips('s1', PhotoChipEdit.remove('c2'));

      expect(adapter.requests.first.path, '/search/photo/s1');
      expect(adapter.requests.first.queryParameters, {'size': 20, 'page': 2});
      expect(adapter.requests.last.method, 'PUT');
      expect(adapter.requests.last.path, '/search/photo/s1/chips');
      expect(adapter.requests.last.data, {
        'removeChipIds': ['c2'],
      });
    });

    test('reads the quota and keeps the server code of a refusal', () async {
      final adapter = FakeHttpAdapter((options) async => options.path.endsWith('quota')
          ? FakeHttpAdapter.ok({'limit': null, 'remainingToday': null, 'status': 'ACTIVE'})
          : FakeHttpAdapter.error(403, 'ERROR_PREMIUM_REQUIRED', 'Upgrade'));
      final repository = _repository(adapter);

      expect((await repository.quota()).isUnlimited, isTrue);
      await expectLater(
        repository.page('s1'),
        throwsA(isA<ApiError>().having((e) => e.code, 'code', 'ERROR_PREMIUM_REQUIRED')),
      );
    });
  });
}
