
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TrustedContactsHeader extends StatelessWidget {
  const TrustedContactsHeader({super.key});

  static const Color navy = Color(0xFF1B1F3B);
  static const Color gray = Color(0xFF8C90A6);
  static const Color teal = Color(0xFF1A9A8F);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'STORED ON THIS DEVICE',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 8,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
            color: teal,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'Your trusted circle',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: navy,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'These people receive your SOS message and available location.',
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            color: gray,
          ),
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 10,
            vertical: 7,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFE3F4F1),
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
                'Private and locally stored',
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
