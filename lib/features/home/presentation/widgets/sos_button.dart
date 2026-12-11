
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

class SOSButton extends StatefulWidget {
  final bool hasFirstTap;
  final VoidCallback onTap;

  const SOSButton({
    super.key,
    required this.hasFirstTap,
    required this.onTap,
  });

  @override
  State<SOSButton> createState() => _SOSButtonState();
}

class _SOSButtonState extends State<SOSButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  late final AnimationController _rotationController;

  @override
  void initState() {
    super.initState();

    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  void _setPressed(bool value) {
    if (_isPressed != value) {
      setState(() {
        _isPressed = value;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final backgroundColor = Theme.of(context).scaffoldBackgroundColor;

    return SizedBox(
      height: 330,
      child: Center(
        child: SizedBox(
          width: 260,
          height: 260,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer soft glow ring
              Container(
                width: 244,
                height: 244,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0x18F34A56),
                    width: 1,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x0CF34A56),
                      blurRadius: 22,
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ),

              // Inner soft ring
              Container(
                width: 225,
                height: 225,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0x05F34A56),
                  border: Border.all(
                    color: const Color(0x18F34A56),
                    width: 1,
                  ),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x12F34A56),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
              ),

              // Metallic outer ring — dark mode only
              if (isDark)
                Container(
                  width: 208,
                  height: 208,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xFFB8B0B5),
                        Color(0xFF77737D),
                        Color(0xFFD0C4C8),
                        Color(0xFF77737D),
                      ],
                      stops: [0.0, 0.35, 0.65, 1.0],
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 198,
                      height: 198,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: backgroundColor,
                      ),
                    ),
                  ),
                ),

              // Rotating dashed circular outline
              AnimatedBuilder(
                animation: _rotationController,
                builder: (context, child) {
                  return Transform.rotate(
                    angle: _rotationController.value * 2 * math.pi,
                    child: child,
                  );
                },
                child: const CustomPaint(
                  size: Size(188, 188),
                  painter: _DashedCirclePainter(),
                ),
              ),

              // Main SOS button
              GestureDetector(
                onTapDown: (_) => _setPressed(true),
                onTapUp: (_) => _setPressed(false),
                onTapCancel: () => _setPressed(false),
                onTap: widget.onTap,
                child: AnimatedScale(
                  scale: _isPressed ? 0.97 : 1.0,
                  duration: const Duration(milliseconds: 120),
                  curve: Curves.easeOut,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    curve: Curves.easeOut,
                    width: 170,
                    height: 170,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [
                          Color(0xFFF34A56),
                          Color(0xFFE93643),
                          Color(0xFFD82634),
                        ],
                        stops: [0.0, 0.48, 1.0],
                      ),
                      border: Border.all(
                        color: const Color(0x77FFE1E3),
                        width: 7,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0x55E53945),
                          blurRadius: _isPressed ? 42 : 30,
                          spreadRadius: _isPressed ? 5 : 1,
                          offset: Offset(0, _isPressed ? 18 : 12),
                        ),
                        BoxShadow(
                          color: const Color(0x35E53945),
                          blurRadius: _isPressed ? 20 : 14,
                          offset: Offset(0, _isPressed ? 8 : 5),
                        ),
                      ],
                    ),
                    child: ClipOval(
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          // Subtle diagonal highlight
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

                          // Soft top-left light reflection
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

                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'SOS',
                                style: TextStyle(
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                  letterSpacing: 1,
                                  height: 1,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                widget.hasFirstTap
                                    ? l10n.sos_tapOnceMore
                                    : l10n.sos_doubleTapToActivate,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 8,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white,
                                  letterSpacing: 0.2,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedCirclePainter extends CustomPainter {
  const _DashedCirclePainter();

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    final paint = Paint()
      ..color = const Color(0x55F34A56)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    const dashLength = 0.027;
    const gapLength = 0.035;

    for (double angle = 0;
        angle < math.pi * 2;
        angle += dashLength + gapLength) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        angle,
        dashLength,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _DashedCirclePainter oldDelegate) {
    return false;
  }
}
