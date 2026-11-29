import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/order/domain/entities/incoming_order.dart';
import 'package:valuex_mobile/features/order/domain/entities/pickup.dart';
import 'package:valuex_mobile/features/order/domain/repositories/seller_order_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/pickup_providers.dart';
import 'package:valuex_mobile/features/order/presentation/providers/seller_order_providers.dart';

class _MockRepository extends Mock implements SellerOrderRepository {}

final _order = IncomingOrder(
  id: 'o1',
  orderNumber: 'VX-1',
  bucket: FulfilmentBucket.packing,
  orderState: 'SELLER_PROOF_UPLOADED',
  placedAt: DateTime(2026, 11, 28),
  amount: 55000,
  title: 'iPhone 15 Pro Max',
);

final _today = DateTime(2026, 11, 29);
final _tomorrow = DateTime(2026, 11, 30);

const _slots = [
  PickupSlotOption(code: PickupSlotCode.morning, from: '10:00', to: '13:00'),
  PickupSlotOption(code: PickupSlotCode.afternoon, from: '13:00', to: '16:00'),
  PickupSlotOption(code: PickupSlotCode.evening, from: '16:00', to: '19:00'),
];

const _home = PickupAddressOption(
    id: 'home',
    line1: '12 MG Road',
    city: 'Pune',
    state: 'Maharashtra',
    pincode: '411001',
    preselected: true,
    consentRequired: false);
const _shop = PickupAddressOption(
    id: 'shop', line1: '4 FC Road', city: 'Pune', state: 'Maharashtra', pincode: '411004');
const _half = PickupAddressOption(
    id: 'half',
    line1: '1 Lane',
    city: '',
    state: 'Maharashtra',
    pincode: '411002',
    complete: false);

PickupOptions _options(
        {PickupMode mode = PickupMode.schedule, List<PickupAddressOption>? addresses}) =>
    PickupOptions(
      order: _order,
      mode: mode,
      dates: [
        PickupDateOption(date: _today, openSlots: const [PickupSlotCode.evening]),
        PickupDateOption(date: _tomorrow, openSlots: PickupSlotCode.values),
      ],
      slots: _slots,
      addresses:
          addresses ?? (mode == PickupMode.schedule ? const [_shop, _home, _half] : const []),
      courierName: 'Delhivery',
      reschedulesLeft: 2,
    );

const _booked = PickupSchedule(state: 'PICKUP_SCHEDULED', courierName: 'Delhivery', awb: 'AWB9');
const _arranging = PickupSchedule(state: 'SHIPPING_PARTNER_SELECTION');
const _offline = ApiError(type: ApiErrorType.network, message: 'offline');

void main() {
  late _MockRepository repository;
  late ProviderContainer container;
  final provider = pickupControllerProvider('o1');

  PickupController controller() => container.read(provider.notifier);
  PickupState state() => container.read(provider);

  setUpAll(() {
    registerFallbackValue(PickupSlotCode.morning);
    registerFallbackValue(DateTime(2026));
  });

  setUp(() {
    repository = _MockRepository();
    container = ProviderContainer(overrides: [
      sellerOrderRepositoryProvider.overrideWithValue(repository),
      pickupPollIntervalProvider.overrideWithValue(Duration.zero),
    ]);
    container.listen(provider, (_, __) {});
    addTearDown(container.dispose);
    when(() => repository.pickupOptions('o1')).thenAnswer((_) async => _options());
    when(() => repository.schedulePickup('o1',
        date: any(named: 'date'),
        slot: any(named: 'slot'),
        addressId: any(named: 'addressId'),
        consent: any(named: 'consent'))).thenAnswer((_) async => _order);
    when(() =>
            repository.reschedulePickup('o1', date: any(named: 'date'), slot: any(named: 'slot')))
        .thenAnswer((_) async => _order);
    when(() => repository.pickupSchedule('o1')).thenAnswer((_) async => _booked);
  });

  Future<void> choose({String address = 'home'}) async {
    await controller().load();
    controller()
      ..selectDate(_tomorrow)
      ..selectSlot(PickupSlotCode.morning)
      ..selectAddress(address)
      ..setAvailable(true);
  }

  test('loads the options with the first date and the preselected address', () async {
    await controller().load();

    expect(state().isLoading, isFalse);
    expect(state().date, _today);
    expect(state().slot, isNull);
    expect(state().addressId, 'home');
    expect(state().openSlots, [PickupSlotCode.evening]);
    expect(state().consentNeeded, isFalse);
    expect(state().canConfirm, isFalse);
  });

  test('a load failure is kept for the retry view', () async {
    when(() => repository.pickupOptions('o1')).thenThrow(_offline);

    await controller().load();

    expect(state().error, _offline);
    expect(state().options, isNull);
  });

  test('changing the date drops a slot that is closed on it', () async {
    await controller().load();
    controller()
      ..selectDate(_tomorrow)
      ..selectSlot(PickupSlotCode.morning)
      ..selectDate(_today);

    expect(state().slot, isNull);

    controller()
      ..selectSlot(PickupSlotCode.evening)
      ..selectDate(_tomorrow);
    expect(state().slot, PickupSlotCode.evening);
  });

  test('confirming needs an open slot, a complete address, availability and consent when new',
      () async {
    await choose(address: 'shop');
    expect(state().consentNeeded, isTrue);
    expect(state().canConfirm, isFalse);

    controller().setConsent(true);
    expect(state().canConfirm, isTrue);

    controller().selectAddress('half');
    expect(state().canConfirm, isFalse);

    controller()
      ..selectAddress('home')
      ..setAvailable(false);
    expect(state().canConfirm, isFalse);
    controller().setAvailable(true);
    expect(state().canConfirm, isTrue);
  });

  test('schedules, follows the booking and shows the booked pickup', () async {
    // Given
    await choose(address: 'shop');
    controller().setConsent(true);
    var looks = 0;
    when(() => repository.pickupSchedule('o1'))
        .thenAnswer((_) async => looks++ < 2 ? _arranging : _booked);

    // When
    final error = await controller().confirm();

    // Then
    expect(error, isNull);
    verify(() => repository.schedulePickup('o1',
        date: _tomorrow, slot: PickupSlotCode.morning, addressId: 'shop', consent: true)).called(1);
    expect(state().phase, PickupPhase.booked);
    expect(state().schedule!.awb, 'AWB9');
    verify(() => repository.pickupSchedule('o1')).called(3);
  });

  test('a booking that fails is shown with its error, and Try again goes back to choosing',
      () async {
    await choose();
    when(() => repository.pickupSchedule('o1')).thenAnswer((_) async => const PickupSchedule(
        state: 'SHIPPING_REQUIRED', bookingError: 'ERROR_NO_LOGISTICS_AVAILABLE'));

    await controller().confirm();
    expect(state().phase, PickupPhase.failed);
    expect(state().schedule!.bookingError, 'ERROR_NO_LOGISTICS_AVAILABLE');

    await controller().tryAgain();
    expect(state().phase, PickupPhase.choosing);
    verify(() => repository.pickupOptions('o1')).called(2);
  });

  test('keeps arranging for a minute at most, then promises to notify', () async {
    await choose();
    when(() => repository.pickupSchedule('o1')).thenAnswer((_) async => _arranging);

    await controller().confirm();

    expect(state().phase, PickupPhase.stillArranging);
    verify(() => repository.pickupSchedule('o1')).called(PickupController.maxPolls);
  });

  test('a look that fails is skipped, not fatal', () async {
    await choose();
    var looks = 0;
    when(() => repository.pickupSchedule('o1')).thenAnswer((_) async {
      if (looks++ == 0) throw _offline;
      return _booked;
    });

    await controller().confirm();

    expect(state().phase, PickupPhase.booked);
  });

  test('reschedules a booked pickup with only the date and slot', () async {
    when(() => repository.pickupOptions('o1'))
        .thenAnswer((_) async => _options(mode: PickupMode.reschedule));
    await controller().load();
    controller()
      ..selectDate(_tomorrow)
      ..selectSlot(PickupSlotCode.evening)
      ..setAvailable(true);
    expect(state().rescheduling, isTrue);
    expect(state().canConfirm, isTrue);

    await controller().confirm();

    verify(() => repository.reschedulePickup('o1', date: _tomorrow, slot: PickupSlotCode.evening))
        .called(1);
    expect(state().phase, PickupPhase.booked);
  });

  test('a new date the courier refused leaves the booked pickup and shows the failure', () async {
    when(() => repository.pickupOptions('o1'))
        .thenAnswer((_) async => _options(mode: PickupMode.reschedule));
    when(() => repository.pickupSchedule('o1')).thenAnswer((_) async =>
        const PickupSchedule(state: 'PICKUP_SCHEDULED', bookingError: 'ERROR_INVALID_TIMESLOT'));
    await controller().load();
    controller()
      ..selectDate(_tomorrow)
      ..selectSlot(PickupSlotCode.evening)
      ..setAvailable(true);

    await controller().confirm();

    expect(state().phase, PickupPhase.failed);
  });

  test('a refused slot reloads the options and goes back to choosing', () async {
    await choose();
    const refused = ApiError(
        type: ApiErrorType.validation,
        message: 'Selected time slot unavailable',
        code: 'ERROR_INVALID_TIMESLOT');
    when(() => repository.schedulePickup('o1',
        date: any(named: 'date'),
        slot: any(named: 'slot'),
        addressId: any(named: 'addressId'),
        consent: any(named: 'consent'))).thenThrow(refused);

    final error = await controller().confirm();

    expect(error, refused);
    expect(state().phase, PickupPhase.choosing);
    verify(() => repository.pickupOptions('o1')).called(2);
    verifyNever(() => repository.pickupSchedule('o1'));
  });

  test('another refusal goes back to choosing without reloading', () async {
    await choose();
    const refused = ApiError(
        type: ApiErrorType.business, message: 'No service', code: 'ERROR_NO_LOGISTICS_AVAILABLE');
    when(() => repository.schedulePickup('o1',
        date: any(named: 'date'),
        slot: any(named: 'slot'),
        addressId: any(named: 'addressId'),
        consent: any(named: 'consent'))).thenThrow(refused);

    expect(await controller().confirm(), refused);
    expect(state().phase, PickupPhase.choosing);
    verify(() => repository.pickupOptions('o1')).called(1);
  });

  test('confirming while not ready does nothing', () async {
    await controller().load();

    expect(await controller().confirm(), isNull);
    verifyNever(() => repository.schedulePickup(any(),
        date: any(named: 'date'),
        slot: any(named: 'slot'),
        addressId: any(named: 'addressId'),
        consent: any(named: 'consent')));
  });

  test('a new address is selected after reloading, and the kept choices stay', () async {
    await choose();
    when(() => repository.pickupOptions('o1')).thenAnswer((_) async => _options(addresses: const [
          _home,
          PickupAddressOption(
              id: 'new',
              line1: '9 New Road',
              city: 'Pune',
              state: 'Maharashtra',
              pincode: '411005'),
        ]));

    await controller().load(selectAddressId: 'new');

    expect(state().addressId, 'new');
    expect(state().date, _tomorrow);
    expect(state().slot, PickupSlotCode.morning);
    expect(state().available, isTrue);
    expect(state().consent, isFalse);
    expect(state().consentNeeded, isTrue);
  });
}
