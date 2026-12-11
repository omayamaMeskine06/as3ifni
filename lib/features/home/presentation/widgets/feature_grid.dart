import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'feature_card.dart';

class FeatureGrid extends StatelessWidget {
  const FeatureGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    Color cardBackground(Color iconColor, Color lightColor) {
      return isDark
          ? Color.alphaBlend(
              iconColor.withValues(alpha: 0.12),
              context.card,
            )
          : lightColor;
    }

    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),

      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 8,
      ),

      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.2,

      children: [
        // First Aid
        FeatureCard(
          icon: Icons.favorite_border_rounded,
          title: l10n.home_firstAid,
          subtitle: l10n.home_firstAidSubtitle,
          backgroundColor: cardBackground(
            const Color(0xFFE66B78),
            const Color(0xFFFFF0F0),
          ),
          iconColor: const Color(0xFFE66B78),
          onTap: () {
            Navigator.pushNamed(context, '/first-aid');
          },
        ),

        // Quizzes
        FeatureCard(
          icon: Icons.quiz_outlined,
          title: l10n.home_quizzes,
          subtitle: l10n.home_quizzesSubtitle,
          backgroundColor: cardBackground(
            const Color(0xFFE5A33D),
            const Color(0xFFFFF6E8),
          ),
          iconColor: const Color(0xFFE5A33D),
          onTap: () {
            Navigator.pushNamed(context, '/quiz');
          },
        ),

        // Emergency Numbers
        FeatureCard(
          icon: Icons.phone_in_talk_outlined,
          title: l10n.home_emergencyNumbers,
          subtitle: l10n.home_emergencyNumbersSubtitle,
          backgroundColor: cardBackground(
            const Color(0xFF5488D8),
            const Color(0xFFEDF4FF),
          ),
          iconColor: const Color(0xFF5488D8),
          onTap: () {
            Navigator.pushNamed(context, '/emergency');
          },
        ),

        // Trusted Contacts
        FeatureCard(
          icon: Icons.people_outline_rounded,
          title: l10n.home_trustedContacts,
          subtitle: l10n.home_trustedContactsSubtitle,
          backgroundColor: cardBackground(
            const Color(0xFF45A995),
            const Color(0xFFEAF8F5),
          ),
          iconColor: const Color(0xFF45A995),
          onTap: () {
            Navigator.pushNamed(context, '/contacts');
          },
        ),
      ],
    );
  }
}
