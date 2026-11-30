import '../../../../l10n/app_localizations.dart';
import '../../domain/entities/tracking.dart';

/// The step's text on the timeline (US-029 acceptance criteria wording).
String checkpointLabel(AppLocalizations l10n, TrackingCheckpointCode code) {
  return switch (code) {
    TrackingCheckpointCode.pickedUp => l10n.trackingStepPickedUp,
    TrackingCheckpointCode.atHub => l10n.trackingStepAtHub,
    TrackingCheckpointCode.inTransit => l10n.trackingStepInTransit,
    TrackingCheckpointCode.delayed => l10n.trackingStepDelayed,
    TrackingCheckpointCode.outForDelivery => l10n.trackingStepOutForDelivery,
    TrackingCheckpointCode.deliveryFailed => l10n.trackingStepDeliveryFailed,
    TrackingCheckpointCode.delivered => l10n.trackingStepDelivered,
    TrackingCheckpointCode.returning => l10n.trackingStepReturning,
    TrackingCheckpointCode.lost => l10n.trackingStepLost,
  };
}

/// The buyer's status on the header chip (Sprint 5 LLD H.1).
String buyerStatusLabel(AppLocalizations l10n, BuyerOrderStatus status) {
  return switch (status) {
    BuyerOrderStatus.awaitingPickup => l10n.trackingStatusAwaitingPickup,
    BuyerOrderStatus.pendingPickupPayment => l10n.trackingStatusPendingPickupPayment,
    BuyerOrderStatus.pickedUp => l10n.trackingStatusPickedUp,
    BuyerOrderStatus.inTransit => l10n.trackingStatusInTransit,
    BuyerOrderStatus.outForDelivery => l10n.trackingStatusOutForDelivery,
    BuyerOrderStatus.delivered => l10n.trackingStatusDelivered,
    BuyerOrderStatus.completed => l10n.trackingStatusCompleted,
    BuyerOrderStatus.cancelled => l10n.trackingStatusCancelled,
    BuyerOrderStatus.returned => l10n.trackingStatusReturn,
    BuyerOrderStatus.dispute => l10n.trackingStatusDispute,
  };
}

/// The exception banner's text, or null when the flag is not one this app knows.
String? exceptionText(AppLocalizations l10n, String? exception) {
  return switch (exception) {
    TrackingCodes.shipmentException => l10n.trackingExceptionBanner,
    TrackingCodes.itemLost => l10n.trackingLostBanner,
    _ => null,
  };
}
