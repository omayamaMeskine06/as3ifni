import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class TrustedContactsHeader extends StatelessWidget {
  const TrustedContactsHeader({super.key});

  // Brand teal: the same in light and dark mode.
  static const Color teal = Color(0xFF1A9A8F);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Small label: no letter spacing in Arabic (it breaks joined letters).
        Text(
          l10n.contacts_stored_device,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 8,
            fontWeight: FontWeight.w700,
            letterSpacing: isArabic ? 0 : 1,
            color: teal,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.contacts_trusted_circle,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: context.text,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          l10n.contacts_sos_description,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            color: context.muted,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: context.isDark
                ? const Color(0xFF193B38)
                : const Color(0xFFE3F4F1),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.shield_outlined,
                size: 13,
                color: teal,
              ),
              const SizedBox(width: 6),
              Text(
                l10n.contacts_private_storage,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 8,
                  fontWeight: FontWeight.w600,
                  color: teal,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}