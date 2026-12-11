
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/l10n/generated/app_localizations.dart';

class SirenActionButton extends StatelessWidget {
  final bool isActive;
  final VoidCallback onPressed;

  const SirenActionButton({
    super.key,
    required this.isActive,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final buttonColor = isActive
        ? (isDark ? Colors.white : const Color(0xFF1B2540))
        : const Color(0xFFE5384B);

    final foregroundColor = isActive && isDark
        ? const Color(0xFF1B2540)
        : Colors.white;

    return SizedBox(
      width: double.infinity,
      height: isActive ? 44 : 38,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: buttonColor,
          foregroundColor: foregroundColor,
          elevation: isActive ? 0 : 4,
          shadowColor: const Color(0x40E5384B),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(
              isActive ? 16 : 14,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isActive ? Icons.close : Icons.volume_up_outlined,
              size: 16,
            ),
            const SizedBox(width: 6),
            Text(
              isActive ? l10n.siren_stop : l10n.siren_start,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
