import 'dart:typed_data';

import 'package:flutter/material.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/theme/spacing.dart';

/// The picked photo, drawn from memory. One that cannot be drawn shows a neutral icon.
class PhotoThumbnail extends StatelessWidget {
  final Uint8List bytes;
  final String label;

  const PhotoThumbnail({super.key, required this.bytes, required this.label});

  @override
  Widget build(BuildContext context) => Semantics(
        image: true,
        label: label,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadius.xl),
          child: ColoredBox(
            color: AppColors.brandMuted,
            child: Image.memory(
              bytes,
              fit: BoxFit.contain,
              excludeFromSemantics: true,
              errorBuilder: (context, error, stack) => const Center(
                child: Icon(Icons.image_outlined, size: 64, color: AppColors.brandMutedText),
              ),
            ),
          ),
        ),
      );
}
