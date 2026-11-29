import 'dart:typed_data';

import '../../../core/network/api_error.dart';
import '../domain/entities/incoming_order.dart';
import '../domain/entities/packing.dart';
import '../domain/entities/pickup.dart';
import '../domain/repositories/seller_order_repository.dart';

/// The four sample orders of the Figma Make `SellerIncomingOrdersScreen`, one per group, for demos
/// and QA before checkout creates real orders (US-112, `SELLER_ORDERS=mock`). Photos are left out
/// (the card shows its placeholder); Start Packing moves the sample order to Packing in memory,
/// packing photos (US-026) are kept in memory with the server's rules, without uploading, and a
/// scheduled pickup (US-027) is booked at once.
class MockSellerOrderRepository implements SellerOrderRepository {
  static const PackingRules _rules = PackingRules();

  final DateTime Function() _now;
  late final List<IncomingOrder> _orders = _samples(_now());
  final Map<String, List<OrderProof>> _proofs = {};
  int _nextId = 0;

  MockSellerOrderRepository({DateTime Function()? now}) : _now = now ?? DateTime.now;

  @override
  Future<PackingView> packing(String orderId) async => PackingView(
        order: _orders.firstWhere((o) => o.id == orderId),
        proofs: List.unmodifiable(_proofs[orderId] ?? const <OrderProof>[]),
        rules: _rules,
      );

  @override
  Future<String> uploadProofPhoto({
    required String ownerId,
    required String fileName,
    required String contentType,
    required Uint8List bytes,
    required int width,
    required int height,
  }) async {
    if (width < _rules.minPixels || height < _rules.minPixels) {
      throw const ApiError(
          type: ApiErrorType.validation, message: 'Image quality low', code: _lowQuality);
    }
    return 'mock-media-${_nextId++}';
  }

  @override
  Future<OrderProof> attachProof(String orderId, String mediaId, ProofKind kind) async {
    final proofs = _proofs.putIfAbsent(orderId, () => []);
    if (proofs.where((p) => p.kind == kind).length >= _rules.max(kind)) {
      throw const ApiError(
          type: ApiErrorType.validation, message: 'Section full', code: 'ERROR_PROOF_LIMIT');
    }
    final proof = OrderProof(id: 'proof-$mediaId', kind: kind, uploadedAt: _now());
    proofs.add(proof);
    return proof;
  }

  @override
  Future<void> removeProof(String orderId, String proofId) async =>
      _proofs[orderId]?.removeWhere((p) => p.id == proofId);

  @override
  Future<IncomingOrder> completePacking(String orderId, PackageSize size) async {
    final proofs = _proofs[orderId] ?? const <OrderProof>[];
    for (final kind in ProofKind.values) {
      if (proofs.where((p) => p.kind == kind).length < _rules.min(kind)) {
        throw const ApiError(
            type: ApiErrorType.validation, message: 'Photos missing', code: 'ERROR_IMAGE_REQUIRED');
      }
    }
    final index = _orders.indexWhere((o) => o.id == orderId);
    final order = _orders[index];
    final ready = IncomingOrder(
      id: order.id,
      orderNumber: order.orderNumber,
      bucket: FulfilmentBucket.packing,
      orderState: 'SELLER_PROOF_UPLOADED',
      placedAt: order.placedAt,
      amount: order.amount,
      title: order.title,
      buyerName: order.buyerName,
      actions: const [SellerOrderAction.schedulePickup],
    );
    _orders[index] = ready;
    return ready;
  }

  static const String _lowQuality = 'WARNING_IMAGE_QUALITY_LOW';

  static const List<PickupSlotOption> _slots = [
    PickupSlotOption(code: PickupSlotCode.morning, from: '10:00', to: '13:00'),
    PickupSlotOption(code: PickupSlotCode.afternoon, from: '13:00', to: '16:00'),
    PickupSlotOption(code: PickupSlotCode.evening, from: '16:00', to: '19:00'),
  ];

  static const List<PickupAddressOption> _addresses = [
    PickupAddressOption(
      id: 'mock-address-home',
      line1: '204, Anand Nagar, Andheri East',
      city: 'Mumbai',
      state: 'Maharashtra',
      pincode: '400069',
      isDefault: true,
      preselected: true,
    ),
    PickupAddressOption(
      id: 'mock-address-shop',
      line1: '12 Linking Road, Bandra West',
      city: 'Mumbai',
      state: 'Maharashtra',
      pincode: '400050',
    ),
  ];

  /// The sample order already in Scheduled has a booked pickup two days from now.
  late final Map<String, PickupSchedule> _schedules = {
    'mock-0999': _booked(_addresses.first, _day(2), PickupSlotCode.morning, 2),
  };

  @override
  Future<PickupOptions> pickupOptions(String orderId) async {
    final order = _orders.firstWhere((o) => o.id == orderId);
    final booked = _schedules[orderId];
    final rescheduling = booked != null;
    if (!rescheduling && order.orderState != 'SELLER_PROOF_UPLOADED') {
      throw const ApiError(
          type: ApiErrorType.validation, message: 'Pack first', code: 'ERROR_IMAGE_REQUIRED');
    }
    return PickupOptions(
      order: order,
      mode: rescheduling ? PickupMode.reschedule : PickupMode.schedule,
      dates: _dates(),
      slots: _slots,
      addresses: rescheduling ? const [] : _addresses,
      courierName: 'Mock Standard',
      scheduleBy: rescheduling ? null : order.placedAt.add(const Duration(hours: 48)),
      reschedulesLeft: booked?.reschedulesLeft ?? 2,
      current: booked,
    );
  }

  @override
  Future<IncomingOrder> schedulePickup(String orderId,
      {required DateTime date,
      required PickupSlotCode slot,
      required String addressId,
      required bool consent}) async {
    final address = _addresses.firstWhere((a) => a.id == addressId, orElse: () => _addresses.first);
    _schedules[orderId] = _booked(address, date, slot, 2);
    return _toScheduled(orderId);
  }

  @override
  Future<PickupSchedule> pickupSchedule(String orderId) async =>
      _schedules[orderId] ?? const PickupSchedule(state: 'SHIPPING_REQUIRED', reschedulesLeft: 2);

  @override
  Future<IncomingOrder> reschedulePickup(String orderId,
      {required DateTime date, required PickupSlotCode slot}) async {
    final booked = _schedules[orderId];
    if (booked == null || booked.reschedulesLeft == 0) {
      throw const ApiError(
          type: ApiErrorType.business,
          message: 'Limit reached',
          code: 'ERROR_MAX_PICKUP_RESCHEDULES');
    }
    final address = booked.address!;
    _schedules[orderId] = _booked(
        PickupAddressOption(
            id: 'kept',
            line1: address.line1,
            line2: address.line2,
            city: address.city,
            state: address.state,
            pincode: address.pincode),
        date,
        slot,
        booked.reschedulesLeft - 1);
    return _toScheduled(orderId);
  }

  IncomingOrder _toScheduled(String orderId) {
    final index = _orders.indexWhere((o) => o.id == orderId);
    final order = _orders[index];
    final left = _schedules[orderId]!.reschedulesLeft;
    final scheduled = IncomingOrder(
      id: order.id,
      orderNumber: order.orderNumber,
      bucket: FulfilmentBucket.scheduled,
      orderState: 'PICKUP_SCHEDULED',
      placedAt: order.placedAt,
      amount: order.amount,
      title: order.title,
      buyerName: order.buyerName,
      actions: [SellerOrderAction.viewSchedule, if (left > 0) SellerOrderAction.reschedulePickup],
    );
    _orders
      ..removeAt(index)
      ..insert(index, scheduled)
      ..sort((a, b) => a.bucket.index.compareTo(b.bucket.index));
    return scheduled;
  }

  PickupSchedule _booked(
          PickupAddressOption address, DateTime date, PickupSlotCode slot, int reschedulesLeft) =>
      PickupSchedule(
        state: 'PICKUP_SCHEDULED',
        date: DateTime(date.year, date.month, date.day),
        slot: _slots.firstWhere((s) => s.code == slot),
        address: address.address,
        courierName: 'Mock Standard',
        awb: 'MOCK-AWB-0042',
        reschedulesLeft: reschedulesLeft,
      );

  DateTime _day(int daysFromToday) {
    final now = _now();
    return DateTime(now.year, now.month, now.day + daysFromToday);
  }

  /// Today and the next seven days; a slot is open while it starts more than two hours away.
  List<PickupDateOption> _dates() {
    final earliest = _now().add(const Duration(hours: 2));
    return [
      for (var day = 0; day <= 7; day++)
        if (_open(_day(day), earliest) case final open when open.isNotEmpty)
          PickupDateOption(date: _day(day), openSlots: open),
    ];
  }

  static List<PickupSlotCode> _open(DateTime date, DateTime earliest) => [
        for (final slot in _slots)
          if (date.add(Duration(hours: int.parse(slot.from.substring(0, 2)))).isAfter(earliest))
            slot.code,
      ];

  @override
  Future<IncomingOrdersPage> orders(
      {int page = 0, int size = SellerOrderRepository.pageSize}) async {
    final start = page * size;
    final items = _orders.skip(start).take(size).toList();
    return IncomingOrdersPage(items: items, page: page, hasMore: start + size < _orders.length);
  }

  @override
  Future<OrdersSummary> summary() async {
    int count(FulfilmentBucket bucket) => _orders.where((o) => o.bucket == bucket).length;
    return OrdersSummary(
      total: _orders.length,
      newOrders: count(FulfilmentBucket.newOrder),
      packing: count(FulfilmentBucket.packing),
      scheduled: count(FulfilmentBucket.scheduled),
      shipped: count(FulfilmentBucket.shipped),
    );
  }

  @override
  Future<IncomingOrder> startPacking(String orderId) async {
    final index = _orders.indexWhere((o) => o.id == orderId);
    final order = _orders[index];
    if (order.bucket != FulfilmentBucket.newOrder) return order;
    final packing = IncomingOrder(
      id: order.id,
      orderNumber: order.orderNumber,
      bucket: FulfilmentBucket.packing,
      orderState: 'SELLER_PACKING_PENDING',
      placedAt: order.placedAt,
      amount: order.amount,
      title: order.title,
      buyerName: order.buyerName,
      actions: const [SellerOrderAction.continuePacking],
    );
    _orders
      ..removeAt(index)
      ..insert(index, packing)
      ..sort((a, b) => a.bucket.index.compareTo(b.bucket.index));
    return packing;
  }

  @override
  Future<IncomingOrder> markHandedOver(String orderId) async =>
      _orders.firstWhere((o) => o.id == orderId);

  static List<IncomingOrder> _samples(DateTime now) => [
        IncomingOrder(
          id: 'mock-1001',
          orderNumber: 'ORD-S-1001',
          bucket: FulfilmentBucket.newOrder,
          orderState: 'SHIPPING_MODE_SELECTED',
          tags: const [OrderTag.urgent],
          placedAt: now.subtract(const Duration(hours: 2)),
          amount: 42000,
          title: 'Vintage Leica M6 Film Camera',
          buyerName: 'Ananya Sharma',
          actions: const [SellerOrderAction.startPacking, SellerOrderAction.reject],
        ),
        IncomingOrder(
          id: 'mock-1000',
          orderNumber: 'ORD-S-1000',
          bucket: FulfilmentBucket.packing,
          orderState: 'SELLER_PACKING_PENDING',
          placedAt: now.subtract(const Duration(days: 1)),
          amount: 85000,
          title: 'Sony A7III Camera Body',
          buyerName: 'Rohan Mehta',
          actions: const [SellerOrderAction.continuePacking],
        ),
        IncomingOrder(
          id: 'mock-0999',
          orderNumber: 'ORD-S-0999',
          bucket: FulfilmentBucket.scheduled,
          orderState: 'PICKUP_SCHEDULED',
          placedAt: now.subtract(const Duration(days: 2)),
          amount: 18500,
          title: 'Mechanical Keyboard HHKB Pro 2',
          buyerName: 'Priya Iyer',
          actions: const [SellerOrderAction.viewSchedule, SellerOrderAction.reschedulePickup],
        ),
        IncomingOrder(
          id: 'mock-0998',
          orderNumber: 'ORD-S-0998',
          bucket: FulfilmentBucket.shipped,
          orderState: 'IN_TRANSIT',
          placedAt: now.subtract(const Duration(days: 3)),
          amount: 96000,
          title: 'iPad Pro 12.9" M2 (2024)',
          buyerName: 'Vikram Nair',
        ),
      ];
}
