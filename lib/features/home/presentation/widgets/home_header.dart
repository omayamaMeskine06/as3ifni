
import 'package:flutter/material.dart';
import 'package:as3ifni/core/theme/app_palette.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(
        left: 20,
        right: 20,
        top: 16,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Logo
          Image.asset(
            'assets/images/as3ifni_symbol_only.png',
            width: 45,
            height: 45,
            fit: BoxFit.contain,
          ),

          const SizedBox(width: 8),

          // Brand name
          Image.asset(
            Theme.of(context).brightness == Brightness.dark
                ? 'assets/images/as3ifni_dark_mode_text.png'
                : 'assets/images/logo_text_only.png',
            height: 35,
            fit: BoxFit.contain,
          ),

          const Spacer(),

          // Notifications
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: context.card,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF1D2A3A).withValues(alpha: 0.06),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(14),
                onTap: () {
                  // Notifications action will be implemented later.
                },
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Icon(
                      Icons.notifications_none,
                      size: 21,
                      color: context.text,
                    ),
                    Positioned(
                      top: 8,
                      right: 9,
                      child: Container(
                        width: 11,
                        height: 11,
                        decoration: BoxDecoration(
                          color: context.card,
                          shape: BoxShape.circle,
                        ),
                        alignment: Alignment.center,
                        child: Container(
                          width: 7,
                          height: 7,
                          decoration: const BoxDecoration(
                            color: Color(0xFFE53945),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
