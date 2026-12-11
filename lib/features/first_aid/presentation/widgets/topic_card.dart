import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/models/first_aid_guide.dart';
import 'first_aid_colors.dart';
import 'guide_image.dart';
import '../../data/first_aid_translations_ar.dart';



class TopicCard extends StatelessWidget {
  final FirstAidGuide guide;
  final VoidCallback onTap;
  final bool completed; // true = show the Done tick

  const TopicCard({
    super.key,
    required this.guide,
    required this.onTap,
    this.completed = false,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final text = guide.textFor(Localizations.localeOf(context).languageCode);
    return Material(
      color: guide.color.withValues(alpha: 0.12),
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(guide.icon, size: 20, color: guide.color),
                  ),
                  const Spacer(),
                  if (completed)
                    const Icon(Icons.check_circle,
                        size: 22, color: greenButtonColor),
                ],
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Center(
                    child: GuideImage(
                      guide: guide,
                      step: guide.coverStep,
                      iconSize: 48,
                    ),
                  ),
                ),
              ),
              Text(text.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: FirstAidColors.textDark)),
              const SizedBox(height: 2),
              Text(text.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 11, color: FirstAidColors.textGrey)),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(t.firstAid_offline,
                      style: TextStyle(
                          fontSize: 11, color: FirstAidColors.teal)),
                  Icon(Icons.arrow_forward,
                      size: 16, color: FirstAidColors.teal),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}