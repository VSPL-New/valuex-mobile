/// The two kinds of photo the buyer adds after delivery (US-030, plan G12).
enum ReceiptProofKind {
  /// The package as received: Make's slot "Photo 1".
  packageReceived('PACKAGE_RECEIVED'),

  /// The item after opening: Make's slots "Photo 2" and "Photo 3".
  itemReceived('ITEM_RECEIVED');

  final String wire;

  const ReceiptProofKind(this.wire);

  static ReceiptProofKind? fromWire(Object? value) =>
      values.where((kind) => kind.wire == value).firstOrNull;
}

/// What the buyer can do on the Confirm Delivery screen (LLD I.3).
abstract final class ReceiptActions {
  static const String confirmReceipt = 'CONFIRM_RECEIPT';
  static const String reportProblem = 'REPORT_PROBLEM';

  /// A completed order: the buyer may rate the seller (US-031; ratings come in Sprint 8).
  static const String rateSeller = 'RATE_SELLER';
}

/// Why the server refused the confirmation (US-031, Sprint 6 LLD 0.4).
abstract final class ReceiptErrors {
  /// The order is already completed (by the buyer elsewhere, or auto-confirmed).
  static const String alreadyConfirmed = 'ERROR_ALREADY_CONFIRMED';

  /// A dispute or an admin hold on the payment.
  static const String disputePending = 'ERROR_DISPUTE_PENDING';
}

/// One photo the server has attached. [url] is a short-lived link, null when the server could not
/// make one just now; [uploadedAt] is the server's time ("images timestamped").
class ReceiptProof {
  final String id;
  final ReceiptProofKind kind;
  final String? url;
  final DateTime uploadedAt;

  const ReceiptProof({
    required this.id,
    required this.kind,
    this.url,
    required this.uploadedAt,
  });
}

/// One of the seller's packing photos, shown for comparison.
class SellerPackingPhoto {
  final String url;
  final DateTime uploadedAt;

  const SellerPackingPhoto({required this.url, required this.uploadedAt});
}

/// The most photos per kind and the clear-photo minimum, set by Admin (plan G12).
class ReceiptRules {
  final int packageMax;
  final int itemMax;
  final int minPixels;

  const ReceiptRules({
    this.packageMax = 1,
    this.itemMax = 2,
    this.minPixels = 480,
  });

  int max(ReceiptProofKind kind) => kind == ReceiptProofKind.packageReceived ? packageMax : itemMax;

  int get total => packageMax + itemMax;
}

/// Everything the Confirm Delivery screen shows (US-030, LLD I.3).
class ReceiptView {
  final String orderId;
  final String orderNumber;
  final String? itemTitle;
  final double itemAmount;

  /// Online payment held in escrow; false for Pay at Pickup, which has no escrow line.
  final bool paidOnline;
  final DateTime? confirmBy;
  final List<ReceiptProof> proofs;
  final List<SellerPackingPhoto> sellerPhotos;
  final ReceiptRules rules;
  final List<String> actions;

  const ReceiptView({
    required this.orderId,
    required this.orderNumber,
    this.itemTitle,
    required this.itemAmount,
    this.paidOnline = true,
    this.confirmBy,
    this.proofs = const [],
    this.sellerPhotos = const [],
    this.rules = const ReceiptRules(),
    this.actions = const [],
  });

  /// Still waiting for the buyer; once completed the screen is read-only.
  bool get isOpen => actions.contains(ReceiptActions.confirmReceipt);

  /// Completed: the rating card shows (US-031).
  bool get canRate => actions.contains(ReceiptActions.rateSeller);

  List<ReceiptProof> of(ReceiptProofKind kind) => [
        for (final proof in proofs)
          if (proof.kind == kind) proof,
      ];

  ReceiptView copyWith({List<ReceiptProof>? proofs}) => ReceiptView(
        orderId: orderId,
        orderNumber: orderNumber,
        itemTitle: itemTitle,
        itemAmount: itemAmount,
        paidOnline: paidOnline,
        confirmBy: confirmBy,
        proofs: proofs ?? this.proofs,
        sellerPhotos: sellerPhotos,
        rules: rules,
        actions: actions,
      );
}
