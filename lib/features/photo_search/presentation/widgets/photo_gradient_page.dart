import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/gradients.dart';
import '../../../../core/theme/spacing.dart';
import '../../../../core/theme/text_styles.dart';
import 'photo_header.dart';

/// A full page on the brand gradient: the header, the [children] at the top and the [footer] at
/// the bottom. It scrolls when the text is large.
class PhotoGradientPage extends StatelessWidget {
  final VoidCallback onBack;
  final bool showPremium;
  final List<Widget> children;
  final List<Widget> footer;

  const PhotoGradientPage({
    super.key,
    required this.onBack,
    required this.children,
    this.footer = const [],
    this.showPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(gradient: AppGradients.brand),
      child: SafeArea(
        child: Column(
          children: [
            PhotoHeader(onBack: onBack, onDark: true, showPremium: showPremium),
            Expanded(
              child: LayoutBuilder(
                builder: (context, constraints) => SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.md),
                  child: ConstrainedBox(
                    constraints: BoxConstraints(
                      minHeight: constraints.maxHeight - AppSpacing.md * 2,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children),
                        Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: footer),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The main action on the gradient: a white button with blue words.
class PhotoLightButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;

  const PhotoLightButton({super.key, required this.label, required this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) => ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.brandSurface,
          foregroundColor: AppColors.brandLink,
          minimumSize: const Size.fromHeight(AppSizes.buttonMedium),
        ),
        icon: icon == null ? null : Icon(icon),
        label: Text(label, textAlign: TextAlign.center),
      );
}

/// A second action on a dark page: an outline with white words.
class PhotoOutlineButton extends StatelessWidget {
  final String label;
  final IconData? icon;
  final VoidCallback onPressed;

  const PhotoOutlineButton({super.key, required this.label, required this.onPressed, this.icon});

  @override
  Widget build(BuildContext context) => OutlinedButton.icon(
        onPressed: onPressed,
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.brandOnPrimary,
          side: const BorderSide(color: AppColors.brandOnPrimary),
          minimumSize: const Size.fromHeight(AppSizes.buttonMedium),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
        ),
        icon: icon == null ? null : Icon(icon),
        label: Text(label, textAlign: TextAlign.center),
      );
}

/// Centred white text on a dark page.
class PhotoGradientText extends StatelessWidget {
  final String text;
  final bool isHeading;

  const PhotoGradientText(this.text, {super.key, this.isHeading = false});

  @override
  Widget build(BuildContext context) => Text(
        text,
        textAlign: TextAlign.center,
        style: (isHeading ? AppTextStyles.heading2 : AppTextStyles.body)
            .copyWith(color: AppColors.brandOnPrimary),
      );
}
