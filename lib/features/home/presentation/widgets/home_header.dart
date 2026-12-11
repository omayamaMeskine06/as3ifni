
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

          // Preserve the original notification button space
          const SizedBox(width: 53),
        ],
      ),
    );
  }
}
