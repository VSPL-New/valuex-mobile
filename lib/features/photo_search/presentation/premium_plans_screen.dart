import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../core/routing/route_names.dart';
import '../../../core/theme/spacing.dart';
import '../../../core/theme/text_styles.dart';
import '../../../l10n/app_localizations.dart';
import 'widgets/photo_page.dart';

/// Stands in for the premium plans screen until US-038 is built.
class PremiumPlansScreen extends StatelessWidget {
  const PremiumPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: PhotoPage(
        title: l10n.premiumPlansTitle,
        onBack: () => context.canPop() ? context.pop() : context.go(RouteNames.home),
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child:
              Text(l10n.premiumPlansBody, style: AppTextStyles.body, textAlign: TextAlign.center),
        ),
      ),
    );
  }
}
