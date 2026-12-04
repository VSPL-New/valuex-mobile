import 'package:flutter/material.dart';
import 'photo_header.dart';

/// A plain page with the photo search header and centred, scrolling content.
class PhotoPage extends StatelessWidget {
  final VoidCallback onBack;
  final String? title;
  final Widget child;

  const PhotoPage({super.key, required this.onBack, required this.child, this.title});

  @override
  Widget build(BuildContext context) => SafeArea(
        child: Column(
          children: [
            PhotoHeader(onBack: onBack, title: title),
            Expanded(child: Center(child: SingleChildScrollView(child: child))),
          ],
        ),
      );
}
