import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import '../../../core/network/api_error.dart';
import '../../../core/network/api_error_messages.dart';
import '../../../core/routing/route_names.dart';
import '../../../l10n/app_localizations.dart';
import '../../search/presentation/search_routes.dart';
import '../domain/photo_search_failure.dart';

/// Words for a failure that has no screen of its own.
String photoErrorText(AppLocalizations l10n, Object error) {
  if (error is ApiError) {
    if (error.code == PhotoSearchCodes.rateLimit || error.statusCode == 429) {
      return l10n.searchErrorRateLimit;
    }
    if (error.code == PhotoSearchCodes.invalidFilters) return l10n.photoSearchEditRefused;
    if (error.code == PhotoSearchCodes.indexUnavailable) return l10n.searchErrorUnavailable;
  }
  return apiErrorMessage(l10n, error);
}

/// Leaves photo search for the text search, with the cursor in the field.
void searchWithWords(BuildContext context) => context.pushReplacement(searchLocation(focus: true));

/// Leaves photo search for the category browser.
void browseCategories(BuildContext context) => context.pushReplacement(RouteNames.searchCategories);
