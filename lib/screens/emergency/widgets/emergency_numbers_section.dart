
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:as3ifni/core/localization/generated/app_localizations.dart';

class EmergencyNumbersSection extends StatelessWidget {
  const EmergencyNumbersSection({super.key});

  static const Color navy = Color(0xFF1B1F3B);
  static const Color gray = Color(0xFF8C90A6);
  static const Color red = Color(0xFFE5384B);

 static const List<_EmergencyService> _services = [
    _EmergencyService(
      title: _policeTitle,
      description: _policeDescription,
      number: '1548',
      dialNumber: '1548',
      color: Color(0xFF2F4E9F),
      icon: Icons.shield_outlined,
    ),
    _EmergencyService(
      title: _civilProtectionTitle,
      description: _civilProtectionDescription,
      number: '14 / 1021',
      dialNumber: '14',
      color: red,
      icon: Icons.emergency_outlined,
    ),
    _EmergencyService(
      title: _gendarmerieTitle,
      description: _gendarmerieDescription,
      number: '1055',
      dialNumber: '1055',
      color: Color(0xFF1B7F76),
      icon: Icons.shield_outlined,
    ),
  ];

  static String _policeTitle(AppLocalizations l10n) =>
      l10n.service_police;

  static String _policeDescription(AppLocalizations l10n) =>
      l10n.service_policeNote;

  static String _civilProtectionTitle(AppLocalizations l10n) =>
      l10n.service_civilProtection;

  static String _civilProtectionDescription(AppLocalizations l10n) =>
      l10n.service_civilProtectionNote;

  static String _gendarmerieTitle(AppLocalizations l10n) =>
      l10n.service_gendarmerie;

  static String _gendarmerieDescription(AppLocalizations l10n) =>
      l10n.service_gendarmerieNote;

  Future<void> _callNumber(String number) async {
    final uri = Uri(
      scheme: 'tel',
      path: number,
    );

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched) {
        debugPrint('Could not open the dialer for $number');
      }
    } catch (e) {
      debugPrint('Error opening dialer: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        for (int i = 0; i < _services.length; i++) ...[
          _ServiceCard(
            service: _services[i],
            l10n: l10n,
            onCall: () => _callNumber(_services[i].dialNumber),
          ),
          if (i < _services.length - 1)
            const SizedBox(height: 14),
        ],
      ],
    );
  }
}

class _EmergencyService {
  final String Function(AppLocalizations) title;
  final String Function(AppLocalizations) description;
  final String number;
  final String dialNumber;
  final Color color;
  final IconData icon;

  const _EmergencyService({
    required this.title,
    required this.description,
    required this.number,
    required this.dialNumber,
    required this.color,
    required this.icon,
  });
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.service,
    required this.l10n,
    required this.onCall,
  });

  final _EmergencyService service;
  final AppLocalizations l10n;
  final VoidCallback onCall;

  static const Color navy = Color(0xFF1B1F3B);
  static const Color gray = Color(0xFF8C90A6);
  static const Color red = Color(0xFFE5384B);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 92,
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFEEF0F6),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1B1F3B).withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: service.color,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              service.icon,
              color: Colors.white,
              size: 22,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  service.title(l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: navy,
                  ),
                ),

                const SizedBox(height: 1),

                Text(
                  service.description(l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w400,
                    color: gray,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  service.number,
                  maxLines: 1,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: navy,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          SizedBox(
            width: 48,
            height: 28,
            child: ElevatedButton(
              onPressed: onCall,
              style: ElevatedButton.styleFrom(
                backgroundColor: red,
                foregroundColor: Colors.white,
                padding: EdgeInsets.zero,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.call,
                    size: 12,
                  ),

                  const SizedBox(width: 4),

                  Text(
                    l10n.common_call,
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 9,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
