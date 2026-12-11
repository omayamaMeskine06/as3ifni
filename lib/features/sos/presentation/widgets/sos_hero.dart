
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class SosHero extends StatelessWidget {
  const SosHero({super.key});

  static const Color red = Color(0xFFE5384B);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Column(
      children: [
        const _StatusHeroCircle(),

        const SizedBox(height: 10),

        Text(
          l10n.sos_hero_status,
          textAlign: TextAlign.center,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 8,
            fontWeight: FontWeight.w700,
            letterSpacing: 1,
            color: red,
          ),
        ),

        const SizedBox(height: 18),

        Text(
          l10n.sos_hero_title,
          textAlign: TextAlign.center,
          maxLines: 1,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: context.text,
          ),
        ),

        const SizedBox(height: 8),

        Text(
          l10n.sos_hero_description,
          textAlign: TextAlign.center,
          maxLines: 1,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 10,
            fontWeight: FontWeight.w400,
            color: context.muted,
          ),
        ),
      ],
    );
  }
}

class _StatusHeroCircle extends StatelessWidget {
  const _StatusHeroCircle();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 190,
      height: 190,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer halo
          Container(
            width: 180,
            height: 180,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0x05E53945),
              border: Border.all(
                color: const Color(0x2CE53945),
              ),
            ),
          ),

          // Middle halo
          Container(
            width: 148,
            height: 148,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0x0BE53945),
              border: Border.all(
                color: const Color(0x1AE53945),
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x22E53945),
                  blurRadius: 28,
                  spreadRadius: -4,
                ),
              ],
            ),
          ),

          // Main SOS circle
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF34A56),
                  Color(0xFFD82634),
                ],
              ),
              border: Border.all(
                color: const Color(0x66FFE1E3),
                width: 6,
              ),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x45E53945),
                  blurRadius: 34,
                  offset: Offset(0, 24),
                ),
                BoxShadow(
                  color: Color(0x45E53945),
                  blurRadius: 18,
                  offset: Offset(0, 7),
                ),
              ],
            ),
            child: ClipOval(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0x30FFB0B5),
                          Color(0x08F34A56),
                          Color(0x00D82634),
                          Color(0x35A81725),
                        ],
                        stops: [0.0, 0.35, 0.65, 1.0],
                      ),
                    ),
                  ),

                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment(-0.45, -0.75),
                        radius: 0.9,
                        colors: [
                          Color(0x25FFE1E3),
                          Color(0x00FFE1E3),
                        ],
                      ),
                    ),
                  ),

                  const Center(
                    child: Text(
                      'SOS',
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 1,
                        height: 1,
                      ),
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
