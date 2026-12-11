
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:as3ifni/core/theme/app_palette.dart';

class SirenVolumeCard extends StatelessWidget {
  final double volume;
  final ValueChanged<double> onVolumeChanged;

  const SirenVolumeCard({
    super.key,
    required this.volume,
    required this.onVolumeChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: context.border,
        ),
        boxShadow: [
          BoxShadow(
            color: context.text.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(
            Icons.volume_up_outlined,
            size: 18,
            color: context.text,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 4,
                thumbShape: const RoundSliderThumbShape(
                  enabledThumbRadius: 5,
                ),
                overlayShape: const RoundSliderOverlayShape(
                  overlayRadius: 10,
                ),
                activeTrackColor: const Color(0xFFE5384B),
                inactiveTrackColor: context.border,
                thumbColor: const Color(0xFFE5384B),
                overlayColor: const Color(0x33E5384B),
              ),
              child: Slider(
                value: volume,
                min: 0,
                max: 1,
                onChanged: onVolumeChanged,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Text(
            '${(volume * 100).round()}%',
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8,
              fontWeight: FontWeight.w700,
              color: context.text,
            ),
          ),
        ],
      ),
    );
  }
}
