import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:as3ifni/core/theme/app_palette.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final isArabic =
        Localizations.localeOf(context).languageCode == 'ar';

    final fontFamily = isArabic
        ? GoogleFonts.notoSansArabic().fontFamily
        : GoogleFonts.dmSans().fontFamily;

    return Container(
      margin: const EdgeInsets.fromLTRB(20, 27, 20, 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Small introductory text
          Text(
            l10n.home_eyebrow,
            style: TextStyle(
              fontFamily: fontFamily,
              fontSize: 9,
              fontWeight: FontWeight.w800,
              letterSpacing: isArabic ? 0 : 1.55,
              color: const Color(0xFF159B96),
            ),
          ),

          const SizedBox(height: 11),

          // Main welcome heading
          SizedBox(
            width: 310,
            child: Text(
              l10n.home_greeting,
              style: TextStyle(
                fontFamily: fontFamily,
                fontSize: 28,
                fontWeight: FontWeight.w500,
                height: 1.02,
                letterSpacing: isArabic ? 0 : -1.25,
                color: context.text,
              ),
            ),
          ),

          const SizedBox(height: 9),

          // Welcome description
          Text(
            l10n.home_subtitle,
            style: TextStyle(
              fontFamily: fontFamily,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.55,
              color: context.muted,
            ),
          ),
        ],
      ),
    );
  }
}
