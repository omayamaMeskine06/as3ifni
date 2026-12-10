import 'package:flutter/material.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/core/theme/app_theme.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return SafeArea(
      child: Scaffold(
        backgroundColor: context.bg,
        // Keep the PreferredSize wrapper. AppTopBar stays unchanged.
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: AppTopBar(title: l10n.settings_about),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 27, 20, 32),
          child: Column(
            children: [
              _buildLogo(),
              const SizedBox(height: 14),
              _buildNameAndVersion(context, l10n),
              const SizedBox(height: 22),
              _buildDescription(context, l10n),
              const SizedBox(height: 24),
              _buildMissionCard(context, l10n),
              const SizedBox(height: 28),
              _buildAcknowledgments(context, l10n),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLogo() {
    return Image.asset(
      'assets/icons/as3ifni_logo_transparent.png',
      width: 108,
      height: 92,
      fit: BoxFit.contain,
    );
  }

  Widget _buildNameAndVersion(BuildContext context, AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.appName,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: context.text,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          l10n.about_version,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w400,
            color: context.muted,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription(BuildContext context, AppLocalizations l10n) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        l10n.about_description,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w400,
          height: 1.65,
          color: context.muted,
        ),
      ),
    );
  }

  Widget _buildMissionCard(BuildContext context, AppLocalizations l10n) {
    // Tinted card: its colours change in dark mode.
    final cardColor =
        context.isDark ? AppTheme.darkSurface : const Color(0xFFE3F4F1);
    final textColor =
        context.isDark ? AppTheme.secondaryTeal : const Color(0xFF0F7F73);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        l10n.about_mission,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          height: 1.5,
          color: textColor,
        ),
      ),
    );
  }

  Widget _buildAcknowledgments(BuildContext context, AppLocalizations l10n) {
    return Column(
      children: [
        Text(
          l10n.about_acknowledgments,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: context.text,
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            l10n.about_medicalReview,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 8.5,
              fontWeight: FontWeight.w400,
              height: 1.65,
              color: context.muted,
            ),
          ),
        ),
      ],
    );
  }
}