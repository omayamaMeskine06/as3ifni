import 'package:flutter/material.dart';

import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/core/widgets/bottom_navigation.dart';
import 'package:as3ifni/features/contacts/data/contacts_service.dart';

import '../widgets/settings_header.dart';
import '../widgets/settings_section.dart';
import '../widgets/settings_row.dart';
import '../widgets/settings_appearance_switch.dart';
import '../widgets/settings_footer.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final ContactsService _contactsService = ContactsService();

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
      final contacts = await _contactsService.getContacts();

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

  String get _trustedContactsSubtitle {
    if (_isLoadingContacts) {
      return 'Loading contacts...';
    }

    if (_contactsLoadFailed) {
      return 'Could not load contacts';
    }

    if (_trustedContactsCount == 1) {
      return '1 contact saved';
    }

    return '$_trustedContactsCount contacts saved';
  }

  Future<void> _openTrustedContacts() async {
    await Navigator.pushNamed(context, '/contacts');

    if (!mounted) return;

    await _loadTrustedContactsCount();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const AppTopBar(title: 'Settings', showBackButton: false),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 26, 16, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SettingsHeader(),

                    const SizedBox(height: 26),

                    SettingsSection(
                      title: 'PREFERENCES',
                      rows: [
                        SettingsRow(
                          icon: Icons.translate,
                          title: 'Language',
                          subtitle: 'English',
                          onTap: () {
                            Navigator.pushNamed(context, '/language');
                          },
                        ),
                        SettingsRow(
                          icon: Icons.wb_sunny_outlined,
                          title: 'Appearance',
                          subtitle: 'Light mode',
                          trailing: const SettingsAppearanceSwitch(),
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    SettingsSection(
                      title: 'EMERGENCY & OFFLINE',
                      rows: [
                        SettingsRow(
                          icon: Icons.people_outline,
                          title: 'Trusted contacts',
                          subtitle: _trustedContactsSubtitle,
                          onTap: _openTrustedContacts,
                        ),
                        SettingsRow(
                          icon: Icons.download_outlined,
                          title: 'Offline content',
                          subtitle: '15 guides downloaded',
                          onTap: () {
                            Navigator.pushNamed(context, '/offline-content');
                          },
                        ),
                      ],
                    ),

                    const SizedBox(height: 22),

                    SettingsSection(
                      title: 'INFORMATION',
                      rows: [
                        SettingsRow(
                          icon: Icons.shield_outlined,
                          title: 'Privacy & permissions',
                          subtitle: 'Your data and controls',
                          onTap: () {
                            Navigator.pushNamed(
                              context,
                              '/privacy-permissions',
                            );
                          },
                        ),
                        SettingsRow(
                          icon: Icons.info_outline,
                          title: 'About As3ifni',
                          subtitle: 'Mission, version and credits',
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
