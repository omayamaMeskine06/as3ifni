import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum GuideCategory { urgent, injury, basics }


class GuideAssets {
  static const String baseDir =
      'assets/images/guide_storyset_132_images_newVersion/guide_storyset';

  static List<String>? _loaded;

  static final Future<List<String>> ready = _load();

  static List<String>? get loadedOrNull => _loaded;

  static Future<List<String>> _load() async {
    final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
    final all = manifest
        .listAssets()
        .where((p) => p.startsWith(baseDir) && p.endsWith('.png'))
        .toList();
    all.sort();
    _loaded = all;
    return all;
  }

  /// Returns the first PNG in [folder] whose file name starts with [prefix].
  static String? find(String folder, String prefix) {
    final all = _loaded;
    if (all == null) return null;
    final dir = '$baseDir/$folder/';
    for (final path in all) {
      if (path.startsWith(dir) && path.substring(dir.length).startsWith(prefix)) {
        return path;
      }
    }
    return null;
  }
}

class GuideStep {
  final String title;
  final String instruction;
  final String? importantNote;
  final String? whatNotToDo;
  final String? image; // filename prefix inside the guide's imageFolder

  const GuideStep({
    required this.title,
    required this.instruction,
    this.importantNote,
    this.whatNotToDo,
    this.image,
  });
}

class FirstAidGuide {
  final String id;
  final String title;
  final String description;
  final GuideCategory category;
  final IconData icon;
  final Color color;
  final bool isHighPriority;
  final String? imageFolder; 
  final List<GuideStep> steps;
   final String? coverImage;

  const FirstAidGuide({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.icon,
    required this.color,
    required this.steps,
    this.isHighPriority = false,
    this.imageFolder,
    this.coverImage,
   
  });

  /// First step that has an image (used as the card thumbnail).
  
    GuideStep? get coverStep {
    if (coverImage != null) {
      return GuideStep(title: '', instruction: '', image: coverImage);
    }
    for (final s in steps) {
      if (s.image != null) return s;
    }
    return null;
  }


  String? imagePathFor(GuideStep step) {

  final img = step.image;
    if (img == null) return null;
    if (img.startsWith('assets/')) return img;
    if (imageFolder == null) return null;
    return GuideAssets.find(imageFolder!, img);

}}