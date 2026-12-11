
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class SirenWarningNotice extends StatelessWidget {
  const SirenWarningNotice({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: isDark
            ? const Color(0xFF40351F)
            : const Color(0xFFFFF2D6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(
            Icons.warning_amber_outlined,
            size: 18,
            color: isDark
                ? const Color(0xFFFFC65C)
                : const Color(0xFF8A5A00),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.siren_warning_title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: isDark
                        ? const Color(0xFFFFD88A)
                        : const Color(0xFF7A5200),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l10n.siren_warning_description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 7.5,
                    fontWeight: FontWeight.w400,
                    color: isDark
                        ? const Color(0xFFE5C98F)
                        : const Color(0xFF8A6A1F),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
