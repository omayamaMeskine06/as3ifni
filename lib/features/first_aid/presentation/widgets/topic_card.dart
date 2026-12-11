import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/first_aid_translations_ar.dart';
import '../../data/models/first_aid_guide.dart';
import 'first_aid_colors.dart';
import 'guide_image.dart';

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

    // The tint of the guide color, mixed onto the page background.
    // A bit stronger in dark mode so the card does not disappear.
    final cardColor = Color.alphaBlend(
      guide.color.withValues(alpha: context.isDark ? 0.22 : 0.12),
      context.bg,
    );

    // The PNG pictures have a white background. In dark mode we give them
    // a small rounded white frame so they look intentional, not like a hole.
    final image = GuideImage(
      guide: guide,
      step: guide.coverStep,
      iconSize: 48,
    );

    return Material(
      color: cardColor,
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
                      color: context.card,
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
                    child: context.isDark
                        ? ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: ColoredBox(
                              color: Colors.white,
                              child: Padding(
                                padding: const EdgeInsets.all(4),
                                child: image,
                              ),
                            ),
                          )
                        : image,
                  ),
                ),
              ),
              Text(text.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: context.text)),
              const SizedBox(height: 2),
              Text(text.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 11, color: context.muted)),
              const SizedBox(height: 6),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(t.firstAid_offlineLabel,
                      style: const TextStyle(
                          fontSize: 11, color: FirstAidColors.teal)),
                  // arrow_forward flips by itself in Arabic (right-to-left).
                  const Icon(Icons.arrow_forward,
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
