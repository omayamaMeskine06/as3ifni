
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
class SosEmergencyHelpHeader extends StatelessWidget {
  const SosEmergencyHelpHeader({super.key});

  static const Color navy = Color(0xFF1B1F3B);
  static const Color red = Color(0xFFE5384B);

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'NEED IMMEDIATE HELP?',
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 8,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                  color: red,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                'Call emergency services',
                maxLines: 1,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                  color: navy,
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
            color: const Color(0xFFE3F4F1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            'OFFLINE',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.5,
              color: const Color(0xFF1A9A8F),
            ),
          ),
        ),
      ],
    );
  }
}
