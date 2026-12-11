
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class SettingsFooter extends StatelessWidget {
  const SettingsFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Center(
      child: Column(
        children: [
          Image.asset(
            isDark
                ? 'assets/icons/as3ifni_dark_transparent.png'
                : 'assets/icons/as3ifni_logo_transparent.png',
            width: 50,
            height: 50,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 4),
          Text(
            'As3ifni',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: context.text,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            l10n.settings_version,
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 6.5,
              fontWeight: FontWeight.w400,
              color: context.muted,
            ),
          ),
        ],
      ),
    );
  }
}
