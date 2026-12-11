
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:as3ifni/core/theme/app_palette.dart';

import '../../../../core/widgets/app_top_bar.dart';
import '../widgets/emergency_numbers_section.dart';

class EmergencyNumScreen extends StatelessWidget {
  const EmergencyNumScreen({super.key});

  static const Color teal = Color(0xFF1A9A8F);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.home_emergencyNumbers,
            ),

            Divider(
              height: 1,
              thickness: 1,
              color: context.border,
            ),

            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(
                    18,
                    32,
                    18,
                    14,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(l10n, context, isDark),

                      const SizedBox(height: 36),

                      const EmergencyNumbersSection(),

                      const SizedBox(height: 14),

                      _buildNotice(l10n, context, isDark),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(
    AppLocalizations l10n,
    BuildContext context,
    bool isDark,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          l10n.numbers_eyebrow,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 9,
            fontWeight: FontWeight.w700,
            letterSpacing: 1.2,
            color: teal,
          ),
        ),

        const SizedBox(height: 6),

        SizedBox(
          width: double.infinity,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              l10n.numbers_title,
              maxLines: 1,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: context.text,
              ),
            ),
          ),
        ),

        const SizedBox(height: 6),

        Text(
          l10n.numbers_description,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: context.muted,
          ),
        ),

        const SizedBox(height: 14),

        Container(
          height: 26,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: isDark
                ? teal.withValues(alpha: 0.16)
                : const Color(0xFFE3F4F1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.wifi_off_rounded,
                size: 16,
                color: isDark
                    ? const Color(0xFF55CFC2)
                    : teal,
              ),

              const SizedBox(width: 8),

              Text(
                l10n.common_noInternet,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 9,
                  fontWeight: FontWeight.w600,
                  color: isDark
                      ? const Color(0xFF55CFC2)
                      : teal,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNotice(
    AppLocalizations l10n,
    BuildContext context,
    bool isDark,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark
            ? context.card
            : const Color(0xFFF0F1F6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.shield_outlined,
            size: 16,
            color: teal,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.numbers_beforePublication,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                    color: context.text,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  l10n.numbers_verificationNotice,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 7.5,
                    fontWeight: FontWeight.w400,
                    color: context.muted,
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
