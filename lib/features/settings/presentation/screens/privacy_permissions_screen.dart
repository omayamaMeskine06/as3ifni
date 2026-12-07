import 'package:flutter/material.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:google_fonts/google_fonts.dart';

class PrivacyPermissionsScreen extends StatelessWidget {
  const PrivacyPermissionsScreen({super.key});

  static const Color _eyebrowColor = Color(0xFF1A9A8F);
  static const Color _buttonColor = Color(0xFFEF3340);
  static const Color _textColor = Color(0xFF1B1F3B);
  static const Color _secondaryTextColor = Color(0xFF8C90A6);
  static const Color _backgroundColor = Color(0xFFF6F7FB);

  void _showPermissionMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Device permissions integration will be available later.',
        ),
        behavior: SnackBarBehavior.floating,
      ),
    );

    // TODO: Open Android device/app permissions settings.
    // This will be implemented when native permission handling is added.
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: _backgroundColor,
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(64),
          child: AppTopBar(title: 'Privacy & Permissions'),
        ),
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 28, 18, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CLEAR, RESPECTFUL CONTROLS',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.2,
                    color: _eyebrowColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Your privacy matters',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: _textColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'You stay in control of saved contacts, location and permissions.',
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: _secondaryTextColor,
                  ),
                ),
                const SizedBox(height: 18),
                const _PrivacyInfoCard(
                  icon: Icons.people_outline_rounded,
                  title: 'Trusted contacts',
                  description:
                      'Names and phone numbers remain stored locally on your device.',
                ),
                const SizedBox(height: 10),
                const _PrivacyInfoCard(
                  icon: Icons.location_on_outlined,
                  title: 'Location access',
                  description:
                      'Location is requested during SOS so it can be included when available.',
                ),
                const SizedBox(height: 10),
                const _PrivacyInfoCard(
                  icon: Icons.smartphone_rounded,
                  title: 'Emergency messages',
                  description:
                      'Direct SMS depends on Android permissions. iOS may open the system composer.',
                ),
                const SizedBox(height: 10),
                const _PrivacyInfoCard(
                  icon: Icons.shield_outlined,
                  title: 'Data sharing',
                  description:
                      'Only the information shown in the emergency message is shared with selected contacts.',
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: ElevatedButton(
                    onPressed: () => _showPermissionMessage(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _buttonColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Text(
                      'Open device permissions',
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 9.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PrivacyInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _PrivacyInfoCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  static const Color _iconColor = Color(0xFF1A9A8F);
  static const Color _tileColor = Color(0xFFE3F4F1);
  static const Color _textColor = Color(0xFF1B1F3B);
  static const Color _secondaryTextColor = Color(0xFF8C90A6);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFEEF0F6), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 12,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: _tileColor,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(icon, color: _iconColor, size: 17),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                    color: _textColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 7.5,
                    height: 1.5,
                    fontWeight: FontWeight.w400,
                    color: _secondaryTextColor,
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