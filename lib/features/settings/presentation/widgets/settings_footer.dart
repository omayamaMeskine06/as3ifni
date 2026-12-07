import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsFooter extends StatelessWidget {
  const SettingsFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          Image.asset(
            'assets/icons/as3ifni_logo_transparent.png',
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
              color: const Color(0xFF1B1F3B),
            ),
          ),

          const SizedBox(height: 4),

          Text(
            'Version 1.0.0 · Built for safer communities',
            textAlign: TextAlign.center,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 6.5,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF8C90A6),
            ),
          ),
        ],
      ),
    );
  }
}