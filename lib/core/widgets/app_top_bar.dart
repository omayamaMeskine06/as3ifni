import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:as3ifni/core/theme/app_palette.dart';

class AppTopBar extends StatelessWidget {
  const AppTopBar({
    super.key,
    required this.title,
    this.onBack,
    this.onMenu,
    this.showBackButton = true,
  });

  final String title;
  final VoidCallback? onBack;
  final VoidCallback? onMenu;
  final bool showBackButton;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 64,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          children: [
            if (showBackButton)
              _TopBarButton(
                icon: Icons.arrow_back,
                onTap: onBack ?? () => Navigator.maybePop(context),
              )
            else
              const SizedBox(width: 42),

            const Spacer(),

            SizedBox(
              width: 190,
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.visible,
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: context.text,
                ),
              ),
            ),

            const Spacer(),

            _TopBarButton(
              icon: Icons.menu,
              onTap: onMenu,
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBarButton extends StatelessWidget {
  const _TopBarButton({
    required this.icon,
    this.onTap,
  });

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: context.card,
      elevation: 2,
      shadowColor: const Color(0xFF1B1F3B).withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          width: 42,
          height: 42,
          child: Icon(
            icon,
            size: 20,
            color: context.text,
           
          ),
        ),
      ),
    );
  }
}