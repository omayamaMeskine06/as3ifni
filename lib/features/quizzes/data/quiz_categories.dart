import 'package:flutter/material.dart';
import 'models/quiz_category.dart';
import 'package:as3ifni/core/theme/feature_palette.dart';
const List<QuizCategory> categories = [
  QuizCategory(
    title: 'General First Aid',
    icon: Icons.favorite_border,
    color: FeaturePalette.firstAidBackground,
  ),
  QuizCategory(
    title: 'Emergency Situations',
    icon: Icons.notifications_active_outlined,
    color: FeaturePalette.emergencyBackground,
  ),
  QuizCategory(
    title: 'Burns & Injuries',
    icon: Icons.local_fire_department_outlined,
    color: FeaturePalette.quizBackground,
  ),
  QuizCategory(
    title: 'CPR & Choking',
    icon: Icons.monitor_heart_outlined,
    color: FeaturePalette.contactsBackground,
  ),
  QuizCategory(
    title: 'Fire Safety',
    icon: Icons.shield_outlined,
    color: FeaturePalette.firstAidBackground,
  ),
  QuizCategory(
    title: 'Public Safety',
    icon: Icons.groups_outlined,
    color: FeaturePalette.emergencyBackground,
  ),
];