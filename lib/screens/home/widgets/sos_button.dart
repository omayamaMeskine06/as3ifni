
import 'package:flutter/material.dart';

class SOSButton extends StatelessWidget {
  final bool hasFirstTap;
  final VoidCallback onTap;
  const SOSButton({super.key, 
  required this.hasFirstTap,
  required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 330,
      child: Center(
        child: SizedBox(
          width: 300,
          height: 300,
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Outer ring
              Container(
                width: 240,
                height: 240,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0x05E53945),
                  border: Border.all(
                    color: const Color(0x2CE53945),
                  ),
                ),
              ),

              // Middle ring
              Container(
                width: 216,
                height: 2,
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

              // Main SOS button
               GestureDetector(
                onTap:onTap,
                child: Container(
                  width: 196,
                  height: 196,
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
                      width: 9,
                    ),
                    boxShadow: const [
                      // Soft red shadow underneath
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
                        // Subtle surface shine and darker lower shading
                        DecoratedBox(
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
                
                        // Soft warm reflection near the top
                        DecoratedBox(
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
                
                        // SOS text
                        Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children:  [
                            Text(
                              'SOS',
                              style: TextStyle(
                                fontSize: 44,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                                letterSpacing: 1,
                                height: 1,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              hasFirstTap
                                ? 'TAP ONCE MORE'
                                : 'DOUBLE TAP TO ACTIVATE',
                              style: TextStyle(
                                fontSize: 9,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                                letterSpacing: 0.35,
                              ),
                            ),
                          ],
                        ),
                      ],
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
