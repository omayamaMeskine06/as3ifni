
import 'package:flutter/material.dart';

import 'package:as3ifni/widgets/app_top_bar.dart';
import 'package:as3ifni/widgets/bottom_navigation.dart';
import 'widgets/settings_header.dart';
import 'widgets/settings_section.dart';
import 'widgets/settings_row.dart';
import 'widgets/settings_appearance_switch.dart';
import 'widgets/settings_footer.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            const AppTopBar(title: 'Settings'),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  26,
                  16,
                  32,
                ),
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
                          onTap: () {},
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
                          subtitle: '2 contacts saved',
                          onTap: () {},
                        ),
                        SettingsRow(
                          icon: Icons.download_outlined,
                          title: 'Offline content',
                          subtitle: '6 guides downloaded',
                          onTap: () {},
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
                          onTap: () {},
                        ),
                        SettingsRow(
                          icon: Icons.info_outline,
                          title: 'About As3ifni',
                          subtitle: 'Mission, version and credits',
                          onTap: () {},
                        ),
                        SettingsRow(
                          icon: Icons.public_outlined,
                          title: 'Admin dashboard',
                          subtitle: 'Content management preview',
                          onTap: () {},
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
              // First Aid — connect when its screen is ready.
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
