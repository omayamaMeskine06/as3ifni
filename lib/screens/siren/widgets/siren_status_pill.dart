
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SirenStatusPill extends StatelessWidget {
  final bool isActive;

  const SirenStatusPill({
    super.key,
    required this.isActive,
  });

  @override
  Widget build(BuildContext context) {
    final color = isActive
        ? const Color(0xFFE5384B)
        : const Color(0xFF8C90A6);

    return Container(
      height: 20,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: isActive
            ? const Color(0xFFFDE3E6)
            : const Color(0xFFECEEF4),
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
            isActive ? 'SIREN ACTIVE' : 'READY',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 7.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: isActive
                  ? const Color(0xFFE5384B)
                  : const Color(0xFF1B1F3B),
            ),
          ),
        ],
      ),
    );
  }
}
