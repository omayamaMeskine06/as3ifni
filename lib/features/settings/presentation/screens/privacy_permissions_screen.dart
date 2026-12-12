import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/core/theme/app_theme.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/features/settings/logic/settings_cubit.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class PrivacyPermissionsScreen extends StatefulWidget {
  const PrivacyPermissionsScreen({super.key});

  @override
  State<PrivacyPermissionsScreen> createState() =>
      _PrivacyPermissionsScreenState();
}

class _PrivacyPermissionsScreenState extends State<PrivacyPermissionsScreen>
    with WidgetsBindingObserver {
  // Brand colours: the same in light and dark mode.
  static const Color _eyebrowColor = Color(0xFF1A9A8F);
  static const Color _buttonColor = Color(0xFFEF3340);

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    context.read<SettingsCubit>().checkPermissions();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  // The user may have changed a permission in the system settings.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      context.read<SettingsCubit>().checkPermissions();
    }
  }

  String _statusText(String location, AppLocalizations l10n) {
    switch (location) {
      case 'granted':
        return l10n.privacy_locationAllowed;
      case 'deniedForever':
        return l10n.sos_locationPermissionDeniedForever;
      case 'serviceOff':
        return l10n.sos_locationServiceDisabled;
      default:
        return l10n.sos_locationPermissionDenied;
    }
  }

  String _buttonLabel(String location, AppLocalizations l10n) {
    switch (location) {
      case 'denied':
        return l10n.privacy_allowLocation;
      case 'deniedForever':
        return l10n.sos_openAppSettings;
      case 'serviceOff':
        return l10n.sos_openLocationSettings;
      default:
        return l10n.privacy_openPermissions;
    }
  }

  Future<void> _onButtonPressed(String location) async {
    final cubit = context.read<SettingsCubit>();

    switch (location) {
      case 'denied':
        await cubit.requestLocation();
        break;
      case 'serviceOff':
        await cubit.openLocationSettings();
        break;
      default:
        await cubit.openAppSettings();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    // Arabic letters must stay connected, so no letter spacing in Arabic.
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    return SafeArea(
      child: Scaffold(
        backgroundColor: context.bg,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: AppTopBar(
            title: l10n.settings_privacyPermissions,
          ),
        ),
        body: SafeArea(
          top: false,
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(18, 28, 18, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.privacy_eyebrow,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 8,
                    fontWeight: FontWeight.w700,
                    letterSpacing: isArabic ? 0 : 1.2,
                    color: _eyebrowColor,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.privacy_title,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 22,
                    fontWeight: FontWeight.w500,
                    color: context.text,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.privacy_description,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 11,
                    fontWeight: FontWeight.w400,
                    color: context.muted,
                  ),
                ),
                const SizedBox(height: 18),
                _PrivacyInfoCard(
                  icon: Icons.people_outline_rounded,
                  title: l10n.privacy_trustedContacts,
                  description: l10n.privacy_trustedContactsDescription,
                ),
                const SizedBox(height: 10),
                _PrivacyInfoCard(
                  icon: Icons.location_on_outlined,
                  title: l10n.privacy_location,
                  description: l10n.privacy_locationDescription,
                ),
                const SizedBox(height: 10),
                _PrivacyInfoCard(
                  icon: Icons.smartphone_rounded,
                  title: l10n.privacy_emergencyMessages,
                  description: l10n.privacy_emergencyMessagesDescription,
                ),
                const SizedBox(height: 10),
                _PrivacyInfoCard(
                  icon: Icons.shield_outlined,
                  title: l10n.privacy_dataSharing,
                  description: l10n.privacy_dataSharingDescription,
                ),
                const SizedBox(height: 14),

                // Real permission state + the matching action.
                BlocBuilder<SettingsCubit, Map<String, dynamic>>(
                  builder: (context, state) {
                    final location =
                        (state['data'] as Map)['location'] as String;

                    return Column(
                      children: [
                        _PermissionStatus(
                          granted: location == 'granted',
                          text: _statusText(location, l10n),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          width: double.infinity,
                          height: 36,
                          child: ElevatedButton(
                            onPressed: () => _onButtonPressed(location),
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
                              _buttonLabel(location, l10n),
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 9.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _PermissionStatus extends StatelessWidget {
  final bool granted;
  final String text;

  const _PermissionStatus({required this.granted, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          granted ? Icons.check_circle_outline : Icons.warning_amber_rounded,
          size: 16,
          color: granted ? const Color(0xFF1A9A8F) : const Color(0xFFEF3340),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 9,
              fontWeight: FontWeight.w500,
              color: context.muted,
            ),
          ),
        ),
      ],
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

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;

    // Icon tile adapts to the current theme.
    final tileColor = isDark ? AppTheme.darkBorder : const Color(0xFFE3F4F1);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: context.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.10 : 0.03),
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
              color: tileColor,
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
                    color: context.text,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 7.5,
                    height: 1.5,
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