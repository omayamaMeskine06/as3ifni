
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class SirenStatusPill extends StatelessWidget {
  final bool isActive;

  const SirenStatusPill({
    super.key,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final color = isActive
        ? const Color(0xFFE5384B)
        : context.muted;

    final backgroundColor = isActive
        ? (isDark
            ? const Color(0xFF492B34)
            : const Color(0xFFFDE3E6))
        : (isDark
            ? context.card
            : const Color(0xFFECEEF4));

    final textColor = isActive
        ? const Color(0xFFE5384B)
        : context.text;

    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            isActive ? l10n.siren_active : l10n.siren_ready,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 7.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: textColor,
            ),
          ),
        ],
      ),
    );
  }
}
