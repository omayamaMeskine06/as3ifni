import 'package:flutter/material.dart';
import 'models/quiz_category.dart';
import '../presentation/widgets/quiz_colors.dart';

const List<QuizCategory> categories=[
    
    QuizCategory(title:'General First Aid',icon: Icons.favorite_border,color: QuizzColors.pink),
    QuizCategory(title:'Emergency Situations',icon: Icons.notifications_active_outlined,color: QuizzColors.mint),
    QuizCategory(title:'Burns & Injuries',icon: Icons.local_fire_department_outlined,color: QuizzColors.cream),
    QuizCategory(title:'CPR & Choking',icon: Icons.monitor_heart_outlined,color: QuizzColors.lavender),
    QuizCategory(title:'Fire Safety',icon: Icons.shield_outlined,color: QuizzColors.pink),
    QuizCategory(title:'Public Safety',icon: Icons.groups_outlined,color: QuizzColors.mint),
];