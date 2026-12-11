
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/core/theme/app_theme.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class SettingsHeader extends StatelessWidget {
  const SettingsHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.settings_eyebrow,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 8.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: AppTheme.secondaryTeal,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          l10n.nav_settings,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 28,
            fontWeight: FontWeight.w500,
            color: context.text,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.settings_description,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11.5,
            fontWeight: FontWeight.w400,
            height: 1.45,
            color: context.muted,
          ),
        ),
      ],
    );
  }
}
