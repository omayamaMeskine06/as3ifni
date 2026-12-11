
import 'package:flutter/material.dart';


class SirenHero extends StatelessWidget {
  const SirenHero({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final circleColor = isDark
        ? const Color(0xFF65313B)
        : const Color(0xFFF8D9DE);

    final backgroundColor = isDark
        ? const Color(0xFF492B34)
        : const Color(0xFFFFE1E4);

    return SizedBox(
      width: 190,
      height: 190,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            width: 190,
            height: 190,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: circleColor,
                width: 1,
              ),
            ),
          ),
          Container(
            width: 146,
            height: 146,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: circleColor,
                width: 1,
              ),
            ),
          ),
          Transform.rotate(
            angle: -0.087,
            child: Container(
              width: 104,
              height: 104,
              decoration: BoxDecoration(
                color: backgroundColor,
                borderRadius: BorderRadius.circular(32),
              ),
              child: const Center(
                child: CustomPaint(
                  size: Size(48, 48),
                  painter: _SirenIconPainter(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SirenIconPainter extends CustomPainter {
  const _SirenIconPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFE5384B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final path = Path();

    // Siren body
    path.moveTo(12, 34);
    path.lineTo(36, 34);
    path.lineTo(33, 29);
    path.lineTo(31, 18);
    path.quadraticBezierTo(24, 7, 17, 18);
    path.lineTo(15, 29);
    path.close();

    canvas.drawPath(path, paint);

    // Base
    canvas.drawLine(
      const Offset(10, 38),
      const Offset(38, 38),
      paint,
    );

    // Light rays
    canvas.drawLine(
      const Offset(24, 2),
      const Offset(24, 7),
      paint,
    );
    canvas.drawLine(
      const Offset(8, 10),
      const Offset(12, 14),
      paint,
    );
    canvas.drawLine(
      const Offset(40, 10),
      const Offset(36, 14),
      paint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
