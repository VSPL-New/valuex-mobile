import 'package:intl/intl.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../home/domain/entities/listing.dart';
import '../../../home/presentation/home_labels.dart';
import '../../domain/entities/order_detail.dart';

/// The label of a progress step (Make "Order Details", plan G3).
String orderStepLabel(AppLocalizations l10n, OrderStep step) {
  return switch (step) {
    OrderStep.ordered => l10n.orderStepOrdered,
    OrderStep.shipped => l10n.orderStepShipped,
    OrderStep.inTransit => l10n.orderStepInTransit,
    OrderStep.delivered => l10n.orderStepDelivered,
    OrderStep.readyForPickup => l10n.orderStepReadyForPickup,
    OrderStep.collected => l10n.orderStepCollected,
    OrderStep.completed => l10n.orderStepCompleted,
  };
}

/// "Arriving today", "Arriving tomorrow" or "Arriving 3 May": the estimate is a date only (plan G6).
String arrivingText(AppLocalizations l10n, String locale, DateTime eta, DateTime now) {
  final days = DateTime(eta.year, eta.month, eta.day)
      .difference(DateTime(now.year, now.month, now.day))
      .inDays;
  if (days <= 0) return l10n.orderArrivingToday;
  if (days == 1) return l10n.orderArrivingTomorrow;
  return l10n.orderArrivingOn(DateFormat.MMMd(locale).format(eta));
}

/// "PRE-OWNED · LIKE NEW", or null when the condition is unknown (plan G7). New items say only
/// their condition.
String? conditionLine(AppLocalizations l10n, String? code) {
  final condition = conditionFromApi(code);
  if (condition == null) return null;
  final label = conditionLabel(l10n, condition);
  final text = condition == ListingCondition.newItem ? label : '${l10n.orderPreOwned} · $label';
  return text.toUpperCase();
}

/// A short date and time, for example "28 Nov, 11:40 AM".
String orderDateTime(String locale, DateTime at) =>
    DateFormat('d MMM, h:mm a', locale).format(at.toLocal());

/// A date, for example "1 Dec 2026".
String orderDate(String locale, DateTime at) => DateFormat('d MMM y', locale).format(at.toLocal());
