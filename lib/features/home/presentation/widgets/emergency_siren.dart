import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:flutter/material.dart';
import 'package:as3ifni/features/siren/presentation/screens/siren_screen.dart';
class EmergencySiren extends StatelessWidget {
  const EmergencySiren({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.fromLTRB(20, 13, 20, 28),
      child: Material(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: ()  {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const SirenScreen(),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x0C253853),
                  blurRadius: 24,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                // Siren icon
                Container(
                  width: 45,
                  height: 45,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFE7E9),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.campaign_outlined,
                    size: 24,
                    color: Color(0xFFE53945),
                  ),
                ),

                const SizedBox(width: 12),

                // Text
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Emergency siren',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF17243A),
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Attract attention nearby',
                        style: TextStyle(
                          fontSize: 10,
                          color: Color(0xFF6D7788),
                        ),
                      ),
                    ],
                  ),
                ),

                // Chevron
                const Icon(
                  Icons.chevron_right,
                  size: 20,
                  color: Color(0xFF6D7788),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
