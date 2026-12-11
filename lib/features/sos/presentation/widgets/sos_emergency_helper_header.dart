
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class SosEmergencyHelpHeader extends StatelessWidget {
  const SosEmergencyHelpHeader({super.key});

  static const Color red = Color(0xFFE5384B);
  static const Color turquoise = Color(0xFF1A9A8F);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.sos_help_eyebrow,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: red,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                l10n.sos_call_emergency_services,
                maxLines: 1,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: context.text,
                ),
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: isDark
                ? turquoise.withValues(alpha: 0.16)
                : const Color(0xFFE3F4F1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            l10n.sos_offline,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: isDark ? const Color(0xFF55CFC2) : turquoise,
            ),
          ),
        ),
      ],
    );
  }
}
