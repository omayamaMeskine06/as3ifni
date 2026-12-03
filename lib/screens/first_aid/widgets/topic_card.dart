import 'package:flutter/material.dart';
import '../../../models/first_aid_guide.dart';
import '../first_aid_colors.dart';
import 'guide_image.dart';

class TopicCard extends StatelessWidget {
  final FirstAidGuide guide;
  final VoidCallback onTap;

  const TopicCard({super.key, required this.guide, required this.onTap});

  @override
  Widget build(BuildContext context) {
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
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(guide.icon, size: 20, color: guide.color),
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
              Text(guide.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: FirstAidColors.textDark)),
              const SizedBox(height: 2),
              Text(guide.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 11, color: FirstAidColors.textGrey)),
              const SizedBox(height: 6),
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Offline',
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