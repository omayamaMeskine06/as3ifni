
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsHeader extends StatelessWidget {
  const SettingsHeader({super.key});

  static const Color _teal = Color(0xFF1A9A8F);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final navy = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1B1F3B);

    final grey = isDark
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF6B7089);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'YOUR EXPERIENCE',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 8.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: _teal,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Settings',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 28,
            fontWeight: FontWeight.w500,
            color: navy,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Manage language, appearance, emergency data and offline access.',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11.5,
            fontWeight: FontWeight.w400,
            height: 1.45,
            color: grey,
          ),
        ),
      ],
    );
  }
}
