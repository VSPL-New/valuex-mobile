import 'dart:async';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/core/routing/route_names.dart';
import 'package:valuex_mobile/core/theme/app_theme.dart';
import 'package:valuex_mobile/core/widgets/square_back_button.dart';
import 'package:valuex_mobile/features/auth/domain/entities/account_status.dart';
import 'package:valuex_mobile/features/auth/domain/entities/user_profile.dart';
import 'package:valuex_mobile/features/listing/data/photo_source.dart';
import 'package:valuex_mobile/features/listing/domain/listing_photo.dart';
import 'package:valuex_mobile/features/order/data/mock_receipt_repository.dart';
import 'package:valuex_mobile/features/order/domain/entities/receipt.dart';
import 'package:valuex_mobile/features/order/domain/repositories/receipt_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/receipt_providers.dart';
import 'package:valuex_mobile/features/order/presentation/receipt/receipt_screen.dart';
import 'package:valuex_mobile/features/profile/data/profile_repository.dart';
import 'package:valuex_mobile/l10n/app_localizations.dart';

class _MockRepository extends Mock implements ReceiptRepository {}

/// Gives one photo per pick, of the size the test sets; or refuses access.
class _FakePhotoSource implements PhotoSource {
  int width = 1200;
  bool denied = false;
  bool unreadable = false;

  @override
  Future<List<PickedPhoto>> pick(PhotoSourceKind kind, {required int limit}) async {
    if (denied) throw PhotoAccessDeniedException(kind);
    return [
      PickedPhoto(name: 'a.jpg', bytes: Uint8List.fromList([1, 2, 3]))
    ];
  }

  @override
  Future<PhotoInspection?> inspect(Uint8List bytes) async =>
      unreadable ? null : PhotoInspection(contentType: 'image/jpeg', width: width, height: 900);
}

ReceiptView _view({
  List<String> actions = const [ReceiptActions.confirmReceipt, ReceiptActions.reportProblem],
  bool paidOnline = true,
  List<ReceiptProof> proofs = const [],
  List<SellerPackingPhoto> sellerPhotos = const [],
}) =>
    ReceiptView(
      orderId: 'o1',
      orderNumber: 'ORD12344',
      itemTitle: 'MacBook Pro 14"',
      itemAmount: 120000,
      paidOnline: paidOnline,
      confirmBy: DateTime(2026, 12, 7),
      proofs: proofs,
      sellerPhotos: sellerPhotos,
      actions: actions,
    );

void main() {
  late _FakePhotoSource photos;

  setUpAll(() {
    registerFallbackValue(Uint8List(0));
    registerFallbackValue(ReceiptProofKind.itemReceived);
  });

  setUp(() => photos = _FakePhotoSource());

  Future<void> pump(WidgetTester tester,
      {ReceiptRepository? repo,
      Locale locale = const Locale('en'),
      double textScale = 1,
      double width = 1080}) async {
    tester.view.physicalSize = Size(width, 9000);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    final router = GoRouter(
      initialLocation: '/start',
      routes: [
        GoRoute(
          path: '/start',
          builder: (context, state) => Scaffold(
            body: Builder(
              builder: (context) => TextButton(
                onPressed: () => context.push(RouteNames.orderReceipt('o1')),
                child: const Text('open'),
              ),
            ),
          ),
        ),
        GoRoute(
          path: RouteNames.orderReceiptPattern,
          builder: (context, state) => ReceiptScreen(orderId: state.pathParameters['orderId']!),
        ),
      ],
    );
    await tester.pumpWidget(ProviderScope(
      overrides: [
        receiptRepositoryProvider.overrideWithValue(repo ?? MockReceiptRepository()),
        photoSourceProvider.overrideWithValue(photos),
        userProfileProvider.overrideWith((ref) async => const UserProfile(
            userId: 'buyer-1', status: AccountStatus.active, aadhaarVerified: true)),
      ],
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  Future<void> addTo(WidgetTester tester, int slot) async {
    final tile = find.byKey(ValueKey('receipt-slot-$slot'));
    await tester.ensureVisible(tile);
    await tester.tap(tile);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Take a photo'));
    await tester.pumpAndSettle();
  }

  _MockRepository mockRepo(ReceiptView view) {
    final repo = _MockRepository();
    when(() => repo.receipt('o1')).thenAnswer((_) async => view);
    when(() => repo.uploadReceiptPhoto(
          ownerId: any(named: 'ownerId'),
          fileName: any(named: 'fileName'),
          contentType: any(named: 'contentType'),
          bytes: any(named: 'bytes'),
          width: any(named: 'width'),
          height: any(named: 'height'),
        )).thenAnswer((_) async => 'media-1');
    return repo;
  }

  testWidgets('shows the Make layout with three empty slots and the confirm button enabled',
      (tester) async {
    await pump(tester);

    expect(find.text('Confirm Delivery'), findsOneWidget);
    expect(find.text('Upload proof images'), findsOneWidget);
    expect(find.text('Order ID: VX-261127-000123'), findsOneWidget);
    expect(find.text('MacBook Pro 14"'), findsOneWidget);
    expect(find.byKey(const ValueKey('receipt-confirm-by')), findsOneWidget);
    expect(find.text('Upload Package & Item Photos'), findsOneWidget);
    expect(find.text('Photo of sealed package'), findsOneWidget);
    expect(find.text('Close-up of item condition'), findsOneWidget);
    expect(find.text('Photo 1'), findsOneWidget);
    expect(find.text('Photo 3'), findsOneWidget);
    expect(find.text('0/3 photos uploaded'), findsOneWidget);
    expect(find.byKey(const ValueKey('receipt-escrow-line')), findsOneWidget);
    expect(find.text('Item doesn\'t match? File a dispute before confirming'), findsOneWidget);
    expect(find.byKey(const ValueKey('receipt-seller-photos')), findsNothing);

    // Photos are optional (plan G13): the button works at 0/3 and opens the confirmation (US-031).
    final confirm = find.byKey(const ValueKey('receipt-confirm'));
    await tester.ensureVisible(confirm);
    expect(tester.widget<FilledButton>(confirm).onPressed, isNotNull);
    await tester.tap(confirm);
    await tester.pumpAndSettle();
    expect(find.byKey(const ValueKey('confirm-receipt-step-1')), findsOneWidget);
  });

  group('confirm (US-031)', () {
    Future<void> openDialog(WidgetTester tester) async {
      final confirm = find.byKey(const ValueKey('receipt-confirm'));
      await tester.ensureVisible(confirm);
      await tester.tap(confirm);
      await tester.pumpAndSettle();
    }

    Future<void> goThrough(WidgetTester tester) async {
      await openDialog(tester);
      await tester.tap(find.byKey(const ValueKey('confirm-receipt-continue')));
      await tester.pumpAndSettle();
      await tester.tap(find.byKey(const ValueKey('confirm-receipt-send')));
      await tester.pumpAndSettle();
    }

    testWidgets('asks twice, warns it cannot be undone, then shows the thank-you and rating card',
        (tester) async {
      await pump(tester);

      await openDialog(tester);
      expect(find.text('Confirm item received in good condition?'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('confirm-receipt-continue')));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('confirm-receipt-step-2')), findsOneWidget);
      expect(find.text('Once confirmed, you cannot dispute quality'), findsOneWidget);
      expect(
        find.text(
            'The payment will be released from escrow to the seller and the order will be completed.'),
        findsOneWidget,
      );
      await tester.tap(find.byKey(const ValueKey('confirm-receipt-send')));
      await tester.pumpAndSettle();

      expect(find.byType(AlertDialog), findsNothing);
      expect(find.text('Thanks! The seller will be paid'), findsOneWidget);
      expect(find.byKey(const ValueKey('receipt-confirm')), findsNothing);
      expect(find.byKey(const ValueKey('receipt-report-problem')), findsNothing);
      final rate = find.byKey(const ValueKey('receipt-rate-seller'));
      await tester.ensureVisible(rate);
      await tester.tap(rate);
      await tester.pump();
      expect(find.byType(SnackBar), findsOneWidget);
    });

    testWidgets('Cancel and Back leave the order as it is', (tester) async {
      final repo = mockRepo(_view());
      await pump(tester, repo: repo);

      await openDialog(tester);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();
      expect(find.byType(AlertDialog), findsNothing);

      await openDialog(tester);
      await tester.tap(find.byKey(const ValueKey('confirm-receipt-continue')));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Back'));
      await tester.pumpAndSettle();
      expect(find.byKey(const ValueKey('confirm-receipt-step-1')), findsOneWidget);
      await tester.tap(find.text('Cancel'));
      await tester.pumpAndSettle();

      verifyNever(() => repo.confirm(any(), any()));
      expect(find.byKey(const ValueKey('receipt-confirm')), findsOneWidget);
    });

    testWidgets('shows a spinner while sending and says the Pay at Pickup thank-you',
        (tester) async {
      final repo = mockRepo(_view(paidOnline: false));
      final done = Completer<ReceiptView>();
      when(() => repo.confirm('o1', any())).thenAnswer((_) => done.future);
      await pump(tester, repo: repo);

      await openDialog(tester);
      await tester.tap(find.byKey(const ValueKey('confirm-receipt-continue')));
      await tester.pumpAndSettle();
      expect(find.text('The order will be completed.'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('confirm-receipt-send')));
      await tester.pump();
      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(
          tester.widget<FilledButton>(find.byKey(const ValueKey('confirm-receipt-send'))).onPressed,
          isNull);

      done.complete(_view(paidOnline: false, actions: const [ReceiptActions.rateSeller]));
      await tester.pumpAndSettle();
      expect(find.text('Thanks! The order is complete'), findsOneWidget);
    });

    testWidgets('says the item is already confirmed and reloads', (tester) async {
      final repo = mockRepo(_view());
      when(() => repo.confirm('o1', any())).thenAnswer((_) async {
        when(() => repo.receipt('o1'))
            .thenAnswer((_) async => _view(actions: const [ReceiptActions.rateSeller]));
        throw const ApiError(
            type: ApiErrorType.business,
            message: 'Item already confirmed',
            code: ReceiptErrors.alreadyConfirmed);
      });
      await pump(tester, repo: repo);

      await goThrough(tester);

      expect(find.text('Item already confirmed'), findsOneWidget);
      expect(find.text('Delivery confirmed'), findsOneWidget);
      expect(find.byKey(const ValueKey('receipt-rate-seller')), findsOneWidget);
    });

    testWidgets('says a dispute or hold stops the payment, and other errors as usual',
        (tester) async {
      final repo = mockRepo(_view());
      when(() => repo.confirm('o1', any())).thenThrow(const ApiError(
          type: ApiErrorType.business, message: 'x', code: ReceiptErrors.disputePending));
      await pump(tester, repo: repo);

      await goThrough(tester);
      expect(find.text('Cannot release payment during active dispute'), findsOneWidget);
      expect(find.byKey(const ValueKey('receipt-confirm')), findsOneWidget);

      when(() => repo.confirm('o1', any())).thenThrow(
          const ApiError(type: ApiErrorType.business, message: 'x', code: 'ERROR_ORDER_NOT_FOUND'));
      await goThrough(tester);
      expect(find.text('This order was not found'), findsOneWidget);
    });

    testWidgets('the dialog fits 320 px with 200 % text in Hindi', (tester) async {
      await pump(tester, locale: const Locale('hi'), textScale: 2, width: 960);

      await openDialog(tester);
      expect(find.text('क्या सामान अच्छी हालत में मिल गया है?'), findsOneWidget);
      await tester.tap(find.byKey(const ValueKey('confirm-receipt-continue')));
      await tester.pumpAndSettle();
      expect(find.text('पुष्टि के बाद आप गुणवत्ता पर विवाद नहीं कर सकते'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  });

  testWidgets('adds a package photo to slot 1 and item photos to slots 2 and 3', (tester) async {
    await pump(tester);

    await addTo(tester, 1);
    expect(find.text('1/3 photos uploaded'), findsOneWidget);
    await addTo(tester, 2);
    await addTo(tester, 3);

    expect(find.text('3/3 photos uploaded'), findsOneWidget);
    expect(find.byKey(const ValueKey('receipt-slot-1')), findsNothing);
    expect(find.byTooltip('Remove photo'), findsNWidgets(3));

    await tester.tap(find.byTooltip('Remove photo').first);
    await tester.pumpAndSettle();
    expect(find.text('2/3 photos uploaded'), findsOneWidget);
  });

  testWidgets('sends the slot kind to the server', (tester) async {
    final repo = mockRepo(_view());
    when(() => repo.attachProof('o1', 'media-1', any())).thenAnswer((call) async => ReceiptProof(
        id: 'p1',
        kind: call.positionalArguments[2] as ReceiptProofKind,
        uploadedAt: DateTime(2026, 11, 30, 10)));
    await pump(tester, repo: repo);

    await addTo(tester, 1);

    verify(() => repo.attachProof('o1', 'media-1', ReceiptProofKind.packageReceived)).called(1);
  });

  testWidgets('says the buyer can still confirm when an upload fails, and retries it',
      (tester) async {
    final repo = mockRepo(_view());
    when(() => repo.attachProof('o1', 'media-1', any()))
        .thenThrow(const ApiError(type: ApiErrorType.network, message: 'offline'));
    await pump(tester, repo: repo);

    await addTo(tester, 2);

    expect(find.text('Failed to upload images. You can still confirm'), findsOneWidget);
    when(() => repo.attachProof('o1', 'media-1', any())).thenAnswer((_) async => ReceiptProof(
        id: 'p1', kind: ReceiptProofKind.itemReceived, uploadedAt: DateTime(2026, 11, 30)));
    await tester.tap(find.bySemanticsLabel('Upload failed. Tap to try again'));
    await tester.pumpAndSettle();
    expect(find.text('1/3 photos uploaded'), findsOneWidget);
  });

  testWidgets('refuses a small or unreadable photo and a denied camera before uploading',
      (tester) async {
    await pump(tester);

    photos.width = 300;
    await addTo(tester, 1);
    expect(find.text('Image quality low. Upload clearer photo'), findsOneWidget);

    photos.unreadable = true;
    await addTo(tester, 1);
    expect(find.text('This photo can\'t be used. Choose another'), findsOneWidget);

    photos.denied = true;
    await addTo(tester, 1);
    expect(find.textContaining('Allow access to your camera'), findsOneWidget);
    expect(find.text('0/3 photos uploaded'), findsOneWidget);
  });

  testWidgets('reloads and says so when the order was confirmed meanwhile', (tester) async {
    final repo = mockRepo(_view());
    when(() => repo.attachProof('o1', 'media-1', any())).thenThrow(const ApiError(
        type: ApiErrorType.business, message: 'moved', code: 'ERROR_ORDER_ACTION_NOT_ALLOWED'));
    await pump(tester, repo: repo);

    await addTo(tester, 1);

    expect(find.text('This order is already confirmed'), findsOneWidget);
    verify(() => repo.receipt('o1')).called(2);
  });

  testWidgets('shows the seller photos on request and hides the escrow line for Pay at Pickup',
      (tester) async {
    await pump(tester,
        repo: mockRepo(_view(paidOnline: false, sellerPhotos: [
          SellerPackingPhoto(url: '', uploadedAt: DateTime(2026, 11, 28)),
        ])));

    expect(find.byKey(const ValueKey('receipt-escrow-line')), findsNothing);
    expect(find.text('Confirm Item Received'), findsOneWidget);
    final sellerPhotos = find.text("Seller's packing photos (1)");
    await tester.ensureVisible(sellerPhotos);
    await tester.tap(sellerPhotos);
    await tester.pumpAndSettle();
    expect(find.bySemanticsLabel("Seller's packing photo 1 of 1"), findsOneWidget);
  });

  testWidgets('opens Report a problem as coming soon', (tester) async {
    await pump(tester);

    final report = find.byKey(const ValueKey('receipt-report-problem'));
    await tester.ensureVisible(report);
    await tester.tap(report);
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('is read-only once the order is completed', (tester) async {
    await pump(tester,
        repo: mockRepo(_view(actions: const [], proofs: [
          ReceiptProof(
              id: 'p1', kind: ReceiptProofKind.packageReceived, uploadedAt: DateTime(2026, 11, 30)),
        ])));

    expect(find.byKey(const ValueKey('receipt-completed')), findsOneWidget);
    expect(find.byKey(const ValueKey('receipt-confirm')), findsNothing);
    expect(find.byKey(const ValueKey('receipt-report-problem')), findsNothing);
    expect(find.byKey(const ValueKey('receipt-confirm-by')), findsNothing);
    expect(find.byTooltip('Remove photo'), findsNothing);
    await tester.tap(find.byKey(const ValueKey('receipt-slot-2')));
    await tester.pumpAndSettle();
    expect(find.text('Take a photo'), findsNothing);
  });

  testWidgets('shows why the screen cannot open, and retries', (tester) async {
    final repo = _MockRepository();
    when(() => repo.receipt('o1')).thenThrow(const ApiError(
        type: ApiErrorType.business, message: 'x', code: 'ERROR_ORDER_ACTION_NOT_ALLOWED'));
    await pump(tester, repo: repo);
    expect(find.text('You can add photos once your item is delivered'), findsOneWidget);

    when(() => repo.receipt('o1')).thenThrow(
        const ApiError(type: ApiErrorType.validation, message: 'x', code: 'ERROR_ORDER_NOT_FOUND'));
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text('This order was not found'), findsOneWidget);

    when(() => repo.receipt('o1'))
        .thenThrow(const ApiError(type: ApiErrorType.network, message: 'offline'));
    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(find.text("Couldn't load this order. Try again"), findsOneWidget);
  });

  testWidgets('back returns to where the screen was opened from', (tester) async {
    await pump(tester);

    await tester.tap(find.byType(SquareBackButton));
    await tester.pumpAndSettle();

    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('fits 320 px with 200 % text in Hindi', (tester) async {
    await pump(tester, locale: const Locale('hi'), textScale: 2, width: 960);

    expect(find.text('डिलीवरी की पुष्टि करें'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
