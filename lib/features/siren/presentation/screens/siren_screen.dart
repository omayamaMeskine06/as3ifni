
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:audioplayers/audioplayers.dart';

import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/core/theme/app_palette.dart';

import '../widgets/siren_hero.dart';
import '../widgets/siren_status_pill.dart';
import '../widgets/siren_volume_card.dart';
import '../widgets/siren_action_button.dart';
import '../widgets/siren_warning_notice.dart';

class SirenScreen extends StatefulWidget {
  const SirenScreen({super.key});

  @override
  State<SirenScreen> createState() => _SirenScreenState();
}

class _SirenScreenState extends State<SirenScreen> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  bool _isActive = false;
  double _volume = 1.0;

  Future<void> _startSiren() async {
    final l10n = AppLocalizations.of(context)!;

    try {
      await _audioPlayer.setReleaseMode(ReleaseMode.loop);
      await _audioPlayer.setVolume(_volume);

      await _audioPlayer.play(
        AssetSource('audio/emergency_siren.wav'),
      );

      if (mounted) {
        setState(() {
          _isActive = true;
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(l10n.siren_activation),
        ),
      );
    }
  }

  Future<void> _stopSiren() async {
    await _audioPlayer.stop();

    if (mounted) {
      setState(() {
        _isActive = false;
      });
    }
  }

  Future<void> _toggleSiren() async {
    if (_isActive) {
      await _stopSiren();
    } else {
      await _startSiren();
    }
  }

  Future<void> _changeVolume(double value) async {
    setState(() {
      _volume = value;
    });

    await _audioPlayer.setVolume(value);
  }

  @override
  void dispose() {
    _audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.home_siren,
            ),

            const SizedBox(height: 30),

            const SirenHero(),

            const SizedBox(height: 8),

            SirenStatusPill(
              isActive: _isActive,
            ),

            const SizedBox(height: 14),

            Text(
              _isActive
                  ? l10n.siren_helpFindYou
                  : l10n.siren_attractAttention,
              textAlign: TextAlign.center,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 22,
                fontWeight: FontWeight.w500,
                color: context.text,
              ),
            ),

            const SizedBox(height: 10),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                _isActive
                    ? l10n.siren_activeDescription
                    : l10n.siren_inactiveDescription,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 9.5,
                  fontWeight: FontWeight.w400,
                  color: context.muted,
                ),
              ),
            ),

            if (_isActive) ...[
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: SirenVolumeCard(
                  volume: _volume,
                  onVolumeChanged: _changeVolume,
                ),
              ),
              const SizedBox(height: 12),
            ] else ...[
              const SizedBox(height: 26),
            ],

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: SirenActionButton(
                isActive: _isActive,
                onPressed: _toggleSiren,
              ),
            ),

            SizedBox(height: _isActive ? 12 : 6),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: SirenWarningNotice(),
            ),
          ],
        ),
      ),
    );
  }
}
