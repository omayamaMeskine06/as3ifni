import 'package:flutter/material.dart';
import '../../data/models/first_aid_guide.dart';

/// Shows a step's illustration, or the guide icon if there is none.
class GuideImage extends StatelessWidget {
  final FirstAidGuide guide;
  final GuideStep? step;
  final double iconSize;

  const GuideImage({
    super.key,
    required this.guide,
    required this.step,
    this.iconSize = 72,
  });

  @override
  Widget build(BuildContext context) {
    final fallback = Icon(guide.icon, size: iconSize, color: guide.color);
    return FutureBuilder<List<String>>(
      future: GuideAssets.ready,
      initialData: GuideAssets.loadedOrNull,
      builder: (context, snapshot) {
        final s = step;
        final path = (snapshot.hasData && s != null)
            ? guide.imagePathFor(s)
            : null;
        if (path == null) return fallback;
        return Image.asset(
          path,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => fallback,
        );
      },
    );
  }
}