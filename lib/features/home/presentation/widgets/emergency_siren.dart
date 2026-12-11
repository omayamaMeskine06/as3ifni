
import 'package:flutter/material.dart';

import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/features/siren/presentation/screens/siren_screen.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class EmergencySiren extends StatelessWidget {
  const EmergencySiren({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final l10n = AppLocalizations.of(context)!;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(20, 13, 20, 28),
      child: Material(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SirenScreen(),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: isDark
                      ? Colors.black.withValues(alpha: 0.12)
                      : const Color(0x0C253853),
                  blurRadius: 24,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                // Siren icon
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xFFE53945).withValues(alpha: 0.15)
                        : const Color(0xFFFFE7E9),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.campaign_outlined,
                    size: 24,
                    color: Color(0xFFE53945),
                  ),
                ),

                const SizedBox(width: 12),

                // Text
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.siren_card_title,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: context.text,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        l10n.siren_card_subtitle,
                        style: TextStyle(
                          fontSize: 10,
                          color: context.muted,
                        ),
                      ),
                    ],
                  ),
                ),

                // Chevron
                Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: context.muted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
