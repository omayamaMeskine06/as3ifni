import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/widgets/app_top_bar.dart';
import 'package:as3ifni/core/localization/generated/app_localizations.dart';

class OfflineContentScreen extends StatelessWidget {
  const OfflineContentScreen({super.key});

  static const Color _teal = Color(0xFF1A9A8F);
  static const Color _navy = Color(0xFF1B1F3B);
  static const Color _grey = Color(0xFF8C90A6);
  static const Color _background = Color(0xFFF6F7FB);
  static const Color _storageCard = Color(0xFF1B2540);
  static const Color _mintTile = Color(0xFFE3F4F1);
  static const Color _actionTile = Color(0xFFEEF0F6);
  static const Color _border = Color(0xFFEEF0F6);

  // Purely visual fill of the storage bar (matches the design).
  // TODO: Replace with the real used-storage fraction when available.
  static const double _storageFraction = 0.17;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final guides = [
      _GuideInfo(
        title: l10n.aid_bleeding,
        description: l10n.aid_bleedingDescription,
        icon: Icons.water_drop_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_burns,
        description: l10n.aid_burnsDescription,
        icon: Icons.local_fire_department_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_choking,
        description: l10n.aid_chokingDescription,
        icon: Icons.air,
      ),
      _GuideInfo(
        title: l10n.aid_fractures,
        description: l10n.aid_fracturesDescription,
        icon: Icons.personal_injury_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_fainting,
        description: l10n.aid_faintingDescription,
        icon: Icons.accessibility_new,
      ),
      _GuideInfo(
        title: l10n.aid_heartAttack,
        description: l10n.aid_heartAttackDescription,
        icon: Icons.favorite_border,
      ),
      _GuideInfo(
        title: l10n.aid_seizures,
        description: l10n.aid_seizuresDescription,
        icon: Icons.health_and_safety_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_wounds,
        description: l10n.aid_woundsDescription,
        icon: Icons.healing_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_poisoning,
        description: l10n.aid_poisoningDescription,
        icon: Icons.science_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_allergicReactions,
        description: l10n.aid_allergicReactionsDescription,
        icon: Icons.warning_amber_rounded,
      ),
      _GuideInfo(
        title: l10n.aid_drowning,
        description: l10n.aid_drowningDescription,
        icon: Icons.pool_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_electricShock,
        description: l10n.aid_electricShockDescription,
        icon: Icons.electric_bolt_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_heatstroke,
        description: l10n.aid_heatstrokeDescription,
        icon: Icons.thermostat_outlined,
      ),
      _GuideInfo(
        title: l10n.aid_hypothermia,
        description: l10n.aid_hypothermiaDescription,
        icon: Icons.ac_unit,
      ),
      _GuideInfo(
        title: l10n.aid_cpr,
        description: l10n.aid_cprDescription,
        icon: Icons.favorite,
      ),
    ];

    return SafeArea(
      child: Scaffold(
        backgroundColor: _background,
        body: SafeArea(
          child: Column(
            children: [
              AppTopBar(
                title: l10n.offline_title,
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(19, 28, 19, 30),
                  children: [
                    // Intro
                    Text(
                      l10n.offline_eyebrow,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 8,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                        color: _teal,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      l10n.offline_title,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: _navy,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      l10n.offline_description,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: _grey,
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Storage summary card
                    _buildStorageCard(
                      l10n: l10n,
                      guideCount: guides.length,
                    ),

                    const SizedBox(height: 18),

                    // Downloaded guides heading
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          l10n.offline_downloaded,
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: _navy,
                          ),
                        ),
                        Text(
                          l10n.offline_itemsCount(guides.length),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 7,
                            fontWeight: FontWeight.w500,
                            color: _grey,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Guide cards (one card per guide)
                    for (final guide in guides) ...[
                      _buildGuideCard(guide),
                      const SizedBox(height: 8),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStorageCard({
    required AppLocalizations l10n,
    required int guideCount,
  }) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: _storageCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.cloud_done_outlined,
                color: Colors.white,
                size: 22,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l10n.offline_storage,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l10n.offline_updatedReady,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 6.5,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.6),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: _storageFraction,
              minHeight: 4,
              backgroundColor: Colors.white.withValues(alpha: 0.15),
              valueColor: const AlwaysStoppedAnimation<Color>(_teal),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            l10n.offline_availableCount(guideCount),
            style: GoogleFonts.plusJakartaSans(
              fontSize: 6.5,
              fontWeight: FontWeight.w500,
              color: Colors.white.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGuideCard(_GuideInfo guide) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: _border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: BoxDecoration(
              color: _mintTile,
              borderRadius: BorderRadius.circular(9),
            ),
            child: Icon(
              guide.icon,
              size: 15,
              color: _teal,
            ),
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  guide.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                    color: _navy,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  guide.description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 6.5,
                    fontWeight: FontWeight.w400,
                    color: _grey,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // TODO: Connect deletion to the First Aid guide storage
          // when the First Aid implementation is merged.
          InkWell(
            onTap: () {
              // TODO: Delete the locally stored guide.
            },
            borderRadius: BorderRadius.circular(8),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: _actionTile,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(
                Icons.delete_outline,
                color: _grey,
                size: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GuideInfo {
  const _GuideInfo({
    required this.title,
    required this.description,
    required this.icon,
  });

  final String title;
  final String description;
  final IconData icon;
}