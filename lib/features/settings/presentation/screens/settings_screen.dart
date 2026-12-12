import 'package:flutter/material.dart';

import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/core/widgets/bottom_navigation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/contacts/logic/contacts_cubit.dart';

import '../widgets/settings_header.dart';
import '../widgets/settings_section.dart';
import '../widgets/settings_row.dart';
import '../widgets/settings_appearance_switch.dart';
import '../widgets/settings_footer.dart';

import 'package:as3ifni/features/settings/logic/settings_cubit.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int _trustedContactsCount = 0;
  bool _isLoadingContacts = true;
  bool _contactsLoadFailed = false;

  @override
  void initState() {
    super.initState();
    _loadTrustedContactsCount();
  }

  Future<void> _loadTrustedContactsCount() async {
    try {
      final contacts = await context.read<ContactsCubit>().fetch();

      if (!mounted) return;

      setState(() {
        _trustedContactsCount = contacts.length;
        _contactsLoadFailed = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _contactsLoadFailed = true;
      });
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingContacts = false;
        });
      }
    }
  }

  String _getTrustedContactsSubtitle(AppLocalizations l10n) {
    if (_isLoadingContacts) {
      return l10n.settings_contactsLoading;
    }

    if (_contactsLoadFailed) {
      return l10n.settings_contactsLoadFailed;
    }

    return l10n.settings_savedContacts(_trustedContactsCount);
  }

  Future<void> _openTrustedContacts() async {
    await Navigator.pushNamed(context, '/contacts');

    if (!mounted) return;

    setState(() {
      _isLoadingContacts = true;
    });

    await _loadTrustedContactsCount();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final offlineGuides = context.select<SettingsCubit, int>(
      (cubit) => (cubit.state['data'] as Map)['offlineGuides'] as int,
    );
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            AppTopBar(title: l10n.nav_settings, showBackButton: false),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 26, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SettingsHeader(),

                    const SizedBox(height: 26),

                    SettingsSection(
                      title: l10n.settings_preferences,
                      rows: [
                        SettingsRow(
                          icon: Icons.translate,
                          title: l10n.settings_language,
                          subtitle:
                              Localizations.localeOf(context).languageCode ==
                                  'ar'
                              ? l10n.language_arabic
                              : l10n.language_english,
                          onTap: () {
                            Navigator.pushNamed(context, '/language');
                          },
                        ),
                        SettingsRow(
                          icon: Icons.wb_sunny_outlined,
                          title: l10n.settings_appearance,
                          subtitle:
                              Theme.of(context).brightness == Brightness.dark
                              ? l10n.settings_darkMode
                              : l10n.settings_lightMode,
                          trailing: const SettingsAppearanceSwitch(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    SettingsSection(
                      title: l10n.settings_emergencyOffline,
                      rows: [
                        SettingsRow(
                          icon: Icons.people_outline,
                          title: l10n.privacy_trustedContacts,
                          subtitle: _getTrustedContactsSubtitle(l10n),
                          onTap: _openTrustedContacts,
                        ),
                        SettingsRow(
                          icon: Icons.download_outlined,
                          title: l10n.offline_title,
                          subtitle: l10n.settings_downloadedGuides(
                            offlineGuides,
                          ),
                          onTap: () {
                            Navigator.pushNamed(context, '/offline-content');
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    SettingsSection(
                      title: l10n.settings_information,
                      rows: [
                        SettingsRow(
                          icon: Icons.shield_outlined,
                          title: l10n.settings_privacyPermissions,
                          subtitle: l10n.settings_privacyDescription,
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/privacy-permissions',
                            );
                          },
                        ),
                        SettingsRow(
                          icon: Icons.info_outline,
                          title: l10n.settings_about,
                          subtitle: l10n.settings_aboutDescription,
                          onTap: () {
                            Navigator.pushNamed(context, '/about');
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 24),

                    const SettingsFooter(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavBar(
        currentIndex: 3,
        onTap: (index) {
          switch (index) {
            case 0:
              Navigator.pushReplacementNamed(context, '/');
              break;

            case 1:
              Navigator.pushReplacementNamed(context, '/first-aid');
              break;

            case 2:
              Navigator.pushReplacementNamed(context, '/news');
              break;

            case 3:
              break;
          }
        },
      ),
    );
  }
}
