
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
class SirenWarningNotice extends StatelessWidget {
  const SirenWarningNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 44,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF2D6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.warning_amber_outlined,
            size: 18,
            color: Color(0xFF8A5A00),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Protect your hearing',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF7A5200),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  'Hold the device away from your ears when the siren is active.',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 7.5,
                    fontWeight: FontWeight.w400,
                    color: const Color(0xFF8A6A1F),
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
