import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/core/push/push_providers.dart';
import 'package:valuex_mobile/core/routing/app_router.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/features/auth/domain/entities/account_status.dart';
import 'package:valuex_mobile/features/home/presentation/widgets/match_badge.dart';
import 'package:valuex_mobile/features/listing/data/listing_repository.dart';
import 'package:valuex_mobile/features/listing/data/photo_source.dart';
import 'package:valuex_mobile/features/listing/domain/category.dart';
import 'package:valuex_mobile/features/listing/domain/listing_photo.dart';
import 'package:valuex_mobile/features/listing/domain/listing_schema.dart';
import 'package:valuex_mobile/features/listing/presentation/category_picker_screen.dart';
import 'package:valuex_mobile/features/listing/presentation/providers/category_providers.dart';
import 'package:valuex_mobile/features/photo_search/data/photo_search_repository.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_chip.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_quota.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_search_failure.dart';
import 'package:valuex_mobile/features/photo_search/domain/photo_search_result.dart';
import 'package:valuex_mobile/features/photo_search/presentation/providers/photo_search_providers.dart';
import 'package:valuex_mobile/features/photo_search/presentation/widgets/photo_paywall_view.dart';

import '../../helpers/accessibility.dart';
import '../../helpers/app_harness.dart';
import '../../helpers/fonts.dart';
import 'photo_search_helpers.dart';

const _chips = [
  {
    'id': 'c1',
    'kind': 'CATEGORY',
    'key': 'category',
    'label': 'Smartphones',
    'value': 'Smartphones',
    'valueCode': 'CAT-0001',
  },
  {
    'id': 'c2',
    'kind': 'ATTRIBUTE',
    'key': 'color',
    'label': 'Colour',
    'value': 'Blue',
    'valueCode': 'blue',
  },
  {
    'id': 'c3',
    'kind': 'ATTRIBUTE',
    'key': 'model',
    'label': 'Model',
    'value': 'iPhone 14',
    'weak': true,
  },
];

const _schema = ListingSchema(
  category: CategoryRef(code: 'CAT-0001', name: 'Smartphones'),
  profileCode: 'p',
  group: 'GOODS',
  common: CommonFields(),
  fields: [
    SchemaField(
      key: 'color',
      label: 'Colour',
      type: FieldType.option,
      options: [
        SchemaOption(code: 'blue', label: 'Blue'),
        SchemaOption(code: 'black', label: 'Black'),
      ],
    ),
  ],
);

void main() {
  late MockPhotoSearchRepository repository;
  late MockListingRepository listings;
  late FakePhotoSource source;
  late int settingsOpened;

  setUpAll(() async {
    registerPhotoSearchFallbacks();
    await loadBrandFonts();
  });

  setUp(() {
    repository = MockPhotoSearchRepository();
    listings = MockListingRepository();
    source = FakePhotoSource();
    settingsOpened = 0;
    when(() => repository.quota())
        .thenAnswer((_) async => const PhotoQuota(limit: 10, remainingToday: 6));
    when(() => listings.listingSchema(any())).thenAnswer((_) async => _schema);
  });

  void answerStart(Future<PhotoSearchResult> Function() answer) => when(() => repository.start(
        any(),
        near: any(named: 'near'),
        onProgress: any(named: 'onProgress'),
        cancelToken: any(named: 'cancelToken'),
      )).thenAnswer((_) => answer());

  void answerEdit(Future<PhotoSearchResult> Function() answer) => when(
        () => repository.editChips(any(), any(), near: any(named: 'near')),
      ).thenAnswer((_) => answer());

  Future<AppHarness> open(WidgetTester tester, {String location = RouteNames.photoSearch}) async {
    final harness = AppHarness(tester, extraOverrides: [
      photoSearchRepositoryProvider.overrideWithValue(repository),
      photoSearchSourceProvider.overrideWithValue(source),
      listingRepositoryProvider.overrideWithValue(listings),
      appSettingsOpenerProvider.overrideWithValue(() async {
        settingsOpened++;
        return true;
      }),
      categoryChildrenProvider((parentCode: null, scope: CategoryScope.popular))
          .overrideWith((_) async => const [
                CategoryNode(code: 'L1', name: 'Mobiles', level: 1, hasChildren: false),
                CategoryNode(code: 'RE', name: 'Real Estate', level: 1, hasChildren: true),
              ]),
    ]);
    harness.signedInAs(AccountStatus.active);
    await harness.launch(location: location);
    return harness;
  }

  Future<void> tap(WidgetTester tester, AppHarness harness, Finder finder) async {
    await tester.ensureVisible(finder.first);
    await tester.pump();
    await tester.tap(finder.first);
    await harness.settle();
  }

  Future<AppHarness> search(WidgetTester tester, PhotoSearchResult found) async {
    answerStart(() async => found);
    final harness = await open(tester);
    await tap(tester, harness, find.text('Use Camera'));
    await tap(tester, harness, find.text('Use photo'));
    return harness;
  }

  Future<AppHarness> fail(WidgetTester tester, String code) async {
    answerStart(() async => throw apiError(code));
    final harness = await open(tester);
    await tap(tester, harness, find.text('Choose from Gallery'));
    await tap(tester, harness, find.text('Use photo'));
    return harness;
  }

  String location(AppHarness harness) =>
      harness.container.read(appRouterProvider).routerDelegate.currentConfiguration.uri.path;

  testWidgets('the landing page shows the plan badge and what is left today', (tester) async {
    final harness = await open(tester);

    expect(find.text('AI Photo Search'), findsOneWidget);
    expect(find.text('Premium'), findsOneWidget);
    expect(find.text('6 photo searches left today'), findsOneWidget);
    expect(find.text('Ranked by match score'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('an unlimited plan shows neither badge nor count', (tester) async {
    when(() => repository.quota()).thenAnswer((_) async => const PhotoQuota());
    final harness = await open(tester);

    expect(find.text('Premium'), findsNothing);
    expect(find.textContaining('left today'), findsNothing);
    await harness.dispose();
  });

  testWidgets('preview offers Retake and Use photo, and back returns to the start', (tester) async {
    final harness = await open(tester);
    await tap(tester, harness, find.text('Use Camera'));
    expect(find.text('Preview'), findsOneWidget);

    await tap(tester, harness, find.text('Retake'));
    expect(source.picks, [PhotoSourceKind.camera, PhotoSourceKind.camera]);

    await tap(tester, harness, find.byTooltip('Back'));
    expect(find.text('Find Similar Items'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('shows upload progress, then analysing, and can be cancelled', (tester) async {
    final answer = Completer<PhotoSearchResult>();
    late void Function(double) progress;
    when(() => repository.start(
          any(),
          near: any(named: 'near'),
          onProgress: any(named: 'onProgress'),
          cancelToken: any(named: 'cancelToken'),
        )).thenAnswer((invocation) {
      progress = invocation.namedArguments[#onProgress] as void Function(double);
      return answer.future;
    });
    final harness = await open(tester);
    await tap(tester, harness, find.text('Use Camera'));
    await tap(tester, harness, find.text('Use photo'));

    progress(0.62);
    await tester.pump();
    expect(find.text('Uploading photo…'), findsOneWidget);
    expect(find.text('62%'), findsOneWidget);
    progress(1);
    await tester.pump();
    expect(find.text('Looking at your photo…'), findsOneWidget);

    await tap(tester, harness, find.text('Cancel'));
    expect(find.text('Preview'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('shows the results in the server order with their match', (tester) async {
    final handle = tester.ensureSemantics();
    final harness = await search(
      tester,
      result(
        chips: _chips,
        items: [itemJson('b', percent: 91), itemJson('a', percent: 72, label: 'GOOD_MATCH')],
        warnings: ['MULTIPLE_ITEMS', 'SCREENSHOT', 'CHIPS_DROPPED'],
      ),
    );

    expect(find.text('Found 2 similar items'), findsOneWidget);
    expect(find.text('iPhone 14 ?'), findsOneWidget);
    expect(find.textContaining('We searched for the main item'), findsOneWidget);
    expect(find.textContaining('looks like a screenshot'), findsOneWidget);
    expect(find.textContaining('did not fit the new category'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Phone b'), 200,
        scrollable: find.byType(Scrollable).first);
    expect(tester.getTopLeft(find.text('Phone b')).dx,
        lessThan(tester.getTopLeft(find.text('Phone a')).dx));
    expect(find.text('91% match'), findsOneWidget);
    expect(find.text('Best match'), findsOneWidget);
    expect(find.byType(MatchBadge), findsNWidgets(2));
    expect(find.bySemanticsLabel(RegExp('Phone b, 91 percent match, Best match')), findsOneWidget);
    handle.dispose();
    await harness.dispose();
  });

  testWidgets('labels partial matches and explains them', (tester) async {
    final harness = await search(
      tester,
      result(
        items: [itemJson('a', percent: 52, label: 'PARTIAL_MATCH')],
        advisory: {'code': 'NO_HIGH_MATCHES', 'message': 'x'},
        warnings: ['WARNING_LOW_CONFIDENCE'],
        similar: 'Showing similar items',
      ),
    );

    expect(find.text('No close matches found. Showing similar categories'), findsOneWidget);
    expect(find.text('Results have a low match. Refine your search'), findsOneWidget);
    expect(find.text('Showing similar items'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Partial match'), 200,
        scrollable: find.byType(Scrollable).first);
    expect(find.text('52% match'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('loads the next page on scroll and offers a retry when it fails', (tester) async {
    when(() => repository.page(any(), page: any(named: 'page'), near: any(named: 'near')))
        .thenAnswer((_) async => throw apiError(PhotoSearchCodes.indexUnavailable, 503));
    final harness = await search(
      tester,
      result(items: [for (var i = 0; i < 6; i++) itemJson('$i')], hasNext: true),
    );

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -2000));
    await harness.settle();
    await tester.drag(find.byType(CustomScrollView), const Offset(0, -500));
    await harness.settle();

    expect(find.text('Unable to load more items. Tap to try again'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('the camera button starts a new photo search', (tester) async {
    final harness = await search(tester, result());

    await tap(tester, harness, find.byTooltip('New photo search'));

    expect(find.text('Find Similar Items'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('a chip can be removed by name', (tester) async {
    answerEdit(() async => result(chips: [_chips.first]));
    final harness = await search(tester, result(chips: _chips));

    await tap(tester, harness, find.byTooltip('Remove Colour Blue'));

    final sent = verify(
      () => repository.editChips(any(), captureAny(), near: any(named: 'near')),
    ).captured.single as PhotoChipEdit;
    expect(sent.removeChipIds, ['c2']);
    expect(find.text('Blue'), findsNothing);
    await harness.dispose();
  });

  testWidgets('a refused edit keeps the results and says why', (tester) async {
    answerEdit(() async => throw apiError(PhotoSearchCodes.invalidFilters));
    final harness = await search(tester, result(chips: _chips));

    await tap(tester, harness, find.byTooltip('Remove Category Smartphones'));

    expect(find.text('This change cannot be searched. Try another value'), findsOneWidget);
    expect(find.text('Smartphones'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('the category sheet searches again with another candidate', (tester) async {
    answerEdit(() async => result());
    final harness = await search(tester, result(chips: _chips));

    await tap(tester, harness, find.text('Smartphones'));
    expect(find.text('What are you looking for?'), findsOneWidget);
    expect(find.text('93% sure'), findsOneWidget);
    await tap(tester, harness, find.text('Feature Phones'));
    await tap(tester, harness, find.text('Search again'));

    final sent = verify(
      () => repository.editChips(any(), captureAny(), near: any(named: 'near')),
    ).captured.single as PhotoChipEdit;
    expect(sent.categoryCode, 'CAT-0002');
    await harness.dispose();
  });

  testWidgets('any other category is picked from the goods categories', (tester) async {
    answerEdit(() async => result());
    final harness = await search(tester, result(chips: _chips));

    await tap(tester, harness, find.text('Smartphones'));
    await tap(tester, harness, find.text('Choose another category…'));
    expect(find.byType(CategoryPickerScreen), findsOneWidget);
    expect(find.text('Real Estate'), findsNothing);
    await tap(tester, harness, find.text('Mobiles'));

    final sent = verify(
      () => repository.editChips(any(), captureAny(), near: any(named: 'near')),
    ).captured.single as PhotoChipEdit;
    expect(sent.categoryCode, 'L1');
    await harness.dispose();
  });

  testWidgets('an attribute is corrected from the category values', (tester) async {
    answerEdit(() async => result());
    final harness = await search(tester, result(chips: _chips));

    await tap(tester, harness, find.text('Blue'));
    expect(find.textContaining('We read this as Blue'), findsOneWidget);
    await tap(tester, harness, find.widgetWithText(ChoiceChip, 'Black'));
    await tap(tester, harness, find.text('Apply'));

    final sent = verify(
      () => repository.editChips(any(), captureAny(), near: any(named: 'near')),
    ).captured.single as PhotoChipEdit;
    expect(sent.attributes, {'color': 'black'});
    await harness.dispose();
  });

  testWidgets('free text can only be removed, and failed values can be retried', (tester) async {
    answerEdit(() async => result());
    final harness = await search(tester, result(chips: _chips));

    await tap(tester, harness, find.text('iPhone 14 ?'));
    expect(find.textContaining('no other values'), findsOneWidget);
    await tap(tester, harness, find.text('Remove this chip'));
    verify(() => repository.editChips(any(), any(), near: any(named: 'near'))).called(1);

    when(() => listings.listingSchema(any())).thenAnswer((_) async => throw apiError('ERROR', 500));
    await tap(tester, harness, find.text('Smartphones'));
    await tester.tapAt(const Offset(10, 10));
    await harness.settle();
    await harness.dispose();
  });

  testWidgets('without a category an attribute can only be removed', (tester) async {
    final harness = await search(tester, result(chips: [_chips[1]], category: false));

    await tap(tester, harness, find.text('Blue'));

    expect(find.textContaining('no other values'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('values that cannot be loaded offer a retry', (tester) async {
    when(() => listings.listingSchema(any())).thenAnswer((_) async => throw apiError('ERROR', 500));
    final harness = await search(tester, result(chips: _chips));

    await tap(tester, harness, find.text('Blue'));
    expect(find.text('The values could not be loaded. Try again'), findsOneWidget);
    await tap(tester, harness, find.text('Retry'));

    verify(() => listings.listingSchema('CAT-0001')).called(2);
    await harness.dispose();
  });

  testWidgets('no results offers three ways on', (tester) async {
    final harness = await search(
      tester,
      result(items: [], advisory: {'code': 'NO_RESULTS_FOUND', 'message': 'x'}),
    );

    expect(find.text('No similar items found'), findsOneWidget);
    expect(find.text('Take another photo'), findsOneWidget);
    expect(find.text('Browse categories'), findsOneWidget);
    await tap(tester, harness, find.text('Search with words'));

    expect(location(harness), RouteNames.search);
    expect(tester.widget<TextField>(find.byType(TextField)).autofocus, isTrue);
    await harness.dispose();
  });

  testWidgets('a property photo points to text search', (tester) async {
    final harness = await search(
      tester,
      result(
        items: [],
        advisory: {'code': 'NO_RESULTS_FOUND', 'message': PhotoNotices.propertyMessage},
      ),
    );

    expect(find.text('Property search is by text'), findsOneWidget);
    await tap(tester, harness, find.text('Browse categories'));
    expect(location(harness), RouteNames.searchCategories);
    await harness.dispose();
  });

  final failures = <String, List<String>>{
    PhotoSearchCodes.unclear: [
      'Image quality too low. Try a clearer photo',
      'This did not use a photo search',
      'Retake photo',
      'Choose from Gallery',
    ],
    PhotoSearchCodes.tooLarge: [
      'Image size must be under 10MB',
      'Choose another photo',
      'Take a new photo',
    ],
    PhotoSearchCodes.invalidImage: ['This file is not a valid photo', 'Choose another photo'],
    PhotoSearchCodes.inappropriate: [
      'Image violates content policy',
      'This search counted toward today’s limit',
      'Browse categories',
    ],
    PhotoSearchCodes.unavailable: [
      'Photo search is temporarily unavailable. Try keyword search.',
      'Search with words',
      'Try again',
    ],
    PhotoSearchCodes.expired: [
      'This search has expired. Take the photo again.',
      'Take another photo',
    ],
    PhotoSearchCodes.accountNotActive: [
      'Your account cannot use photo search right now',
      'Go to Home',
    ],
    PhotoSearchCodes.rateLimit: [
      'Too many searches. Wait a moment and try again',
      'Try again',
    ],
    PhotoSearchCodes.premiumRequired: [
      'Upgrade to Premium to use photo search',
      'Upgrade to Premium',
      'Maybe later',
    ],
    PhotoSearchCodes.dailyLimit: [
      'Daily photo search limit reached. Upgrade for more',
      'Your searches reset at midnight IST',
    ],
    PhotoSearchCodes.subscriptionExpired: [
      'Your subscription has expired. Renew to continue',
      'Renew plan',
    ],
  };

  for (final entry in failures.entries) {
    testWidgets('${entry.key} has its own screen', (tester) async {
      final handle = tester.ensureSemantics();
      final harness = await fail(tester, entry.key);

      for (final text in entry.value) {
        expect(find.text(text), findsWidgets, reason: text);
      }
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      handle.dispose();
      await harness.dispose();
    });
  }

  testWidgets('offline offers to send the same photo again', (tester) async {
    answerStart(() async => throw const ApiError(type: ApiErrorType.network, message: 'x'));
    final harness = await open(tester);
    await tap(tester, harness, find.text('Use Camera'));
    await tap(tester, harness, find.text('Use photo'));
    expect(find.textContaining('connect'), findsWidgets);

    answerStart(() async => result());
    await tap(tester, harness, find.text('Try again'));

    expect(find.text('Found 1 similar item'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('the paywall leads to the plans placeholder and back', (tester) async {
    final harness = await fail(tester, PhotoSearchCodes.premiumRequired);

    await tap(tester, harness, find.widgetWithText(ElevatedButton, 'Upgrade to Premium'));
    expect(find.text('Premium plans are coming soon.'), findsOneWidget);
    await tap(tester, harness, find.byTooltip('Back').last);
    expect(find.byType(PhotoPaywallView), findsOneWidget);
    await tap(tester, harness, find.text('Maybe later'));

    expect(find.text('Find Similar Items'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('an unclear photo can be replaced from the camera', (tester) async {
    final harness = await fail(tester, PhotoSearchCodes.unclear);

    await tap(tester, harness, find.text('Retake photo'));

    expect(source.picks.last, PhotoSourceKind.camera);
    expect(find.text('Preview'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('a refused camera offers the settings or the gallery', (tester) async {
    source.failure = const PhotoAccessDeniedException(PhotoSourceKind.camera);
    final harness = await open(tester);
    await tap(tester, harness, find.text('Use Camera'));
    expect(find.text('Allow camera access'), findsOneWidget);

    await tap(tester, harness, find.text('Open settings'));
    expect(settingsOpened, 1);
    source.failure = null;
    await tap(tester, harness, find.text('Choose from Gallery'));

    expect(source.picks.last, PhotoSourceKind.gallery);
    expect(find.text('Preview'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('a refused gallery offers the camera', (tester) async {
    source.failure = const PhotoAccessDeniedException(PhotoSourceKind.gallery);
    final harness = await open(tester);
    await tap(tester, harness, find.text('Choose from Gallery'));
    expect(find.text('Allow photo access'), findsOneWidget);

    source.failure = null;
    await tap(tester, harness, find.text('Use Camera'));

    expect(find.text('Preview'), findsOneWidget);
    await harness.dispose();
  });

  testWidgets('a small photo is refused without an upload', (tester) async {
    source.inspection = const PhotoInspection(contentType: 'image/png', width: 10, height: 10);
    final harness = await open(tester);

    await tap(tester, harness, find.text('Use Camera'));

    expect(find.text('Image quality too low. Try a clearer photo'), findsOneWidget);
    await harness.dispose();
  });

  for (final entry in {'Home': RouteNames.home, 'Search': RouteNames.search}.entries) {
    testWidgets('the camera on ${entry.key} opens photo search', (tester) async {
      final harness = await open(tester, location: entry.value);

      await tap(
        tester,
        harness,
        entry.key == 'Home'
            ? find.bySemanticsLabel('Search with a photo')
            : find.byTooltip('Search with a photo'),
      );

      expect(find.text('Find Similar Items'), findsOneWidget);
      await harness.dispose();
    });
  }

  testWidgets('results are usable in Hindi at 200 percent text', (tester) async {
    tester.platformDispatcher.localeTestValue = const Locale('hi');
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearAllTestValues);
    final handle = tester.ensureSemantics();
    answerStart(() async => result(chips: _chips, warnings: ['MULTIPLE_ITEMS']));
    final harness = await open(tester);
    await tap(tester, harness, find.text('कैमरा इस्तेमाल करें'));
    await tap(tester, harness, find.text('यह फ़ोटो लें'));

    expect(find.text('खोज के नतीजे'), findsOneWidget);
    expect(tester.takeException(), isNull);
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    handle.dispose();
    await harness.dispose();
  });

  testWidgets('the system back button steps back through the search, then leaves', (tester) async {
    final answer = Completer<PhotoSearchResult>();
    answerStart(() => answer.future);
    final harness = await open(tester, location: RouteNames.home);
    await tap(tester, harness, find.bySemanticsLabel('Search with a photo'));
    await tap(tester, harness, find.text('Use Camera'));
    await tap(tester, harness, find.text('Use photo'));

    Future<void> back() async {
      await tester.binding.handlePopRoute();
      await harness.settle();
    }

    await back();
    expect(find.text('Preview'), findsOneWidget);
    await back();
    expect(find.text('Find Similar Items'), findsOneWidget);
    await back();
    expect(location(harness), RouteNames.home);
    await harness.dispose();
  });

  testWidgets('back from a directly opened photo search goes Home', (tester) async {
    final harness = await open(tester);

    await tap(tester, harness, find.byTooltip('Back'));

    expect(location(harness), RouteNames.home);
    await harness.dispose();
  });

  testWidgets('the results meet the accessibility guidelines', (tester) async {
    final handle = tester.ensureSemantics();
    final harness = await search(tester, result(chips: _chips));

    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrast));
    handle.dispose();
    await harness.dispose();
  });
}
