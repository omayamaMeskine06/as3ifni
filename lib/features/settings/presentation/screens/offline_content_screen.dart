import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/features/first_aid/data/first_aid_data.dart';
import 'package:as3ifni/features/first_aid/data/first_aid_translations_ar.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class OfflineContentScreen extends StatelessWidget {
  const OfflineContentScreen({super.key});

  static const Color _teal = Color(0xFF1A9A8F);
  static const Color _storageCard = Color(0xFF1B2540);

  // Purely visual fill of the storage bar (matches the design).
  static const double _storageFraction = 0.17;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';

    // The full list of guides available in the app: always in sync with
    // the First Aid feature, because it is the same source.
    final guides = firstAidGuides;

    return SafeArea(
      child: Scaffold(
        backgroundColor: context.bg,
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
                        letterSpacing: isArabic ? 0 : 1.2,
                        color: _teal,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      l10n.offline_title,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 22,
                        fontWeight: FontWeight.w500,
                        color: context.text,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      l10n.offline_description,
                      style: GoogleFonts.plusJakartaSans(
                        fontSize: 11,
                        fontWeight: FontWeight.w400,
                        color: context.muted,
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
                            color: context.text,
                          ),
                        ),
                        Text(
                          l10n.offline_itemsCount(guides.length),
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 7,
                            fontWeight: FontWeight.w500,
                            color: context.muted,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // One card per guide
                    for (final guide in guides) ...[
                      _buildGuideCard(
                        context,
                        title: (isArabic ? guideTextsAr[guide.id]?.title : null) ??
                            guide.title,
                        description:
                            (isArabic ? guideTextsAr[guide.id]?.description : null) ??
                                guide.description,
                      ),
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

  Widget _buildGuideCard(
    BuildContext context, {
    required String title,
    required String description,
  }) {
    final isDark = context.isDark;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 11),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: context.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.10 : 0.03),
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
              color: isDark ? const Color(0xFF193B38) : const Color(0xFFE3F4F1),
              borderRadius: BorderRadius.circular(9),
            ),
            child: const Icon(
              Icons.medical_services_outlined,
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
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 8.5,
                    fontWeight: FontWeight.w700,
                    color: context.text,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  description,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.plusJakartaSans(
                    fontSize: 6.5,
                    fontWeight: FontWeight.w400,
                    color: context.muted,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          // The guides are bundled in the app: available offline, not removable.
          const Icon(
            Icons.check_circle_outline,
            color: _teal,
            size: 16,
          ),
        ],
      ),
    );
  }
}