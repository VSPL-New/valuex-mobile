import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:valuex_mobile/core/network/api_error.dart';
import 'package:valuex_mobile/features/order/domain/entities/delivery_reschedule.dart';
import 'package:valuex_mobile/features/order/domain/entities/pickup.dart';
import 'package:valuex_mobile/features/order/domain/entities/tracking.dart';
import 'package:valuex_mobile/features/order/domain/repositories/delivery_reschedule_repository.dart';
import 'package:valuex_mobile/features/order/presentation/providers/delivery_reschedule_providers.dart';

ApiError _error(String code, {ApiErrorType type = ApiErrorType.business}) =>
    ApiError(type: type, message: code, code: code);

class _FakeRepository implements DeliveryRescheduleRepository {
  ApiError? loadError;
  ApiError? submitError;
  final List<DeliveryRescheduleRequest> requests = [];

  @override
  Future<DeliveryRescheduleOptions> options(String orderId) async {
    if (loadError != null) throw loadError!;
    return DeliveryRescheduleOptions(orderId: orderId, attempts: 1, dates: [DateTime(2026, 12, 2)]);
  }

  @override
  Future<OrderTracking> reschedule(String orderId, DeliveryRescheduleRequest request) async {
    requests.add(request);
    if (submitError != null) throw submitError!;
    return OrderTracking(orderId: orderId, eta: request.date);
  }
}

void main() {
  late _FakeRepository repository;
  late ProviderContainer container;

  DeliveryRescheduleController controller() =>
      container.read(deliveryRescheduleControllerProvider('o1').notifier);

  DeliveryRescheduleState state() => container.read(deliveryRescheduleControllerProvider('o1'));

  setUp(() {
    repository = _FakeRepository();
    container = ProviderContainer(
        overrides: [deliveryRescheduleRepositoryProvider.overrideWithValue(repository)]);
    container.listen(deliveryRescheduleControllerProvider('o1'), (previous, next) {});
  });
  tearDown(() => container.dispose());

  test('loads the options and lets the buyer choose a date and a slot', () async {
    expect(state().isLoading, isTrue);

    await controller().load();
    expect(state().options?.attempts, 1);
    expect(state().canSubmit, isFalse);

    controller().selectDate(DateTime(2026, 12, 2));
    expect(state().canSubmit, isFalse);
    controller().selectSlot(PickupSlotCode.morning);
    expect(state().canSubmit, isTrue);
  });

  test('keeps a load failure as the error', () async {
    repository.loadError = _error('ERROR_ORDER_NOT_FOUND');

    await controller().load();

    expect(state().isLoading, isFalse);
    expect((state().error as ApiError).code, 'ERROR_ORDER_NOT_FOUND');
  });

  test('sends nothing before a date and a slot are chosen', () async {
    await controller().load();

    expect(await controller().submit(), isNull);
    expect(repository.requests, isEmpty);
  });

  test('sends the choice with only the corrections given, trimmed', () async {
    await controller().load();
    controller()
      ..selectDate(DateTime(2026, 12, 2))
      ..selectSlot(PickupSlotCode.evening);

    final error = await controller().submit(phone: ' ', addressLine2: ' Flat 9 ', landmark: null);

    expect(error, isNull);
    final request = repository.requests.single;
    expect(request.slot, PickupSlotCode.evening);
    expect(request.phone, isNull);
    expect(request.addressLine2, 'Flat 9');
    expect(request.landmark, isNull);
    expect(state().rescheduled?.eta, DateTime(2026, 12, 2));
    expect(state().isSubmitting, isFalse);
  });

  test('keeps a refusal that ends the reschedule as the screen state', () async {
    for (final code in [RescheduleErrors.notAllowed, RescheduleErrors.maxAttemptsReached]) {
      repository.submitError = _error(code);
      await controller().load();
      controller()
        ..selectDate(DateTime(2026, 12, 2))
        ..selectSlot(PickupSlotCode.morning);

      final error = await controller().submit();

      expect(error?.code, code);
      expect((state().error as ApiError).code, code);
    }
  });

  test('lets the buyer try again after the courier refuses the date', () async {
    repository.submitError = _error(RescheduleErrors.invalidTime, type: ApiErrorType.validation);
    await controller().load();
    controller()
      ..selectDate(DateTime(2026, 12, 2))
      ..selectSlot(PickupSlotCode.morning);

    final error = await controller().submit();

    expect(error?.code, RescheduleErrors.invalidTime);
    expect(state().error, isNull);
    expect(state().canSubmit, isTrue);
  });
}
