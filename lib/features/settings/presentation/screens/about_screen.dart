import 'package:flutter/material.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  static const Color _backgroundColor = Color(0xFFF6F7FB);
  static const Color _titleColor = Color(0xFF1B1F3B);
  static const Color _grayText = Color(0xFF8C90A6);
  static const Color _tealText = Color(0xFF0F7F73);
  static const Color _mintCard = Color(0xFFE3F4F1);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: _backgroundColor,
        // Keep the PreferredSize wrapper. AppTopBar stays unchanged.
        appBar: const PreferredSize(
          preferredSize: Size.fromHeight(64),
          child: AppTopBar(title: 'About As3ifni'),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 27, 20, 32),
          child: Column(
            children: [
              _buildLogo(),
              const SizedBox(height: 14),
              _buildNameAndVersion(),
              const SizedBox(height: 22),
              _buildDescription(),
              const SizedBox(height: 24),
              _buildMissionCard(),
              const SizedBox(height: 28),
              _buildAcknowledgments(),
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

  Widget _buildNameAndVersion() {
    return Column(
      children: const [
        Text(
          'As3ifni',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w500,
            color: _titleColor,
          ),
        ),
        SizedBox(height: 8),
        Text(
          'أسعفني · Version 1.0.0',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 8,
            fontWeight: FontWeight.w400,
            color: _grayText,
          ),
        ),
      ],
    );
  }

  Widget _buildDescription() {
    return const Padding(
      padding: EdgeInsets.symmetric(horizontal: 8),
      child: Text(
        'As3ifni helps people act with greater confidence during emergencies '
        'through clear guidance, local contacts and accessible public-safety '
        'information.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 9.5,
          fontWeight: FontWeight.w400,
          height: 1.65,
          color: _grayText,
        ),
      ),
    );
  }

  Widget _buildMissionCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 22),
      decoration: BoxDecoration(
        color: _mintCard,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Text(
        'Our mission is to make the first moments of an '
        'emergency less confusing for everyone.',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w700,
          height: 1.5,
          color: _tealText,
        ),
      ),
    );
  }

  Widget _buildAcknowledgments() {
    return Column(
      children: const [
        Text(
          'Acknowledgments',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w400,
            color: _titleColor,
          ),
        ),
        SizedBox(height: 12),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'Medical guidance must be reviewed by qualified first-aid '
            'professionals before publication. Emergency service information '
            'should be verified with official Algerian sources.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 8.5,
              fontWeight: FontWeight.w400,
              height: 1.65,
              color: _grayText,
            ),
          ),
        ),
      ],
    );
  }
}