
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsSection extends StatelessWidget {
  const SettingsSection({
    super.key,
    required this.title,
    required this.rows,
  });

  final String title;
  final List<Widget> rows;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final borderColor = isDark
        ? const Color(0xFF374151)
        : const Color(0xFFEEF0F6);

    final labelColor = isDark
        ? const Color(0xFFB8C0D0)
        : const Color(0xFF4A4F6A);

    final cardColor = isDark
        ? const Color(0xFF1F2937)
        : Colors.white;

    final shadowColor = isDark
        ? Colors.black.withValues(alpha: 0.12)
        : const Color(0xFF1B1F3B).withValues(alpha: 0.04);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 7.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
            color: labelColor,
          ),
        ),
        const SizedBox(height: 9),
        Container(
          decoration: BoxDecoration(
            color: cardColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: borderColor,
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                blurRadius: 14,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: Column(
            children: [
              for (int i = 0; i < rows.length; i++) ...[
                rows[i],
                if (i != rows.length - 1)
                  Divider(
                    height: 1,
                    thickness: 1,
                    color: borderColor,
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
