
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SettingsRow extends StatelessWidget {
  const SettingsRow({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;

  static const Color _teal = Color(0xFF1A9A8F);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final navy = isDark
        ? const Color(0xFFF3F4F6)
        : const Color(0xFF1B1F3B);

    final grey = isDark
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF8C90A6);

    final iconBackground = isDark
        ? const Color(0xFF374151)
        : const Color(0xFFEEF1F6);

    final chevronColor = isDark
        ? const Color(0xFF9CA3AF)
        : const Color(0xFF9AA0B5);

    return SizedBox(
      height: 52,
      child: InkWell(
        onTap: onTap,
        child: Row(
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: iconBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                size: 16,
                color: _teal,
              ),
            ),

            const SizedBox(width: 12),

            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                      color: navy,
                    ),
                  ),

                  const SizedBox(height: 2),

                  Text(
                    subtitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 7,
                      fontWeight: FontWeight.w400,
                      color: grey,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 8),

            trailing ??
                Icon(
                  Icons.chevron_right,
                  size: 17,
                  color: chevronColor,
                ),
          ],
        ),
      ),
    );
  }
}
