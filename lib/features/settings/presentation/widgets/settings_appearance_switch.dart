
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/features/settings/logic/theme_cubit.dart';

class SettingsAppearanceSwitch extends StatelessWidget {
  const SettingsAppearanceSwitch({super.key});

  @override
  Widget build(BuildContext context) {
   return BlocBuilder<ThemeCubit, ThemeMode>(
  builder: (context, themeMode) {
    final isDark = themeMode == ThemeMode.dark;

    return GestureDetector(
      onTap: () {
        context.read<ThemeCubit>().setDark(!isDark);
      },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 34,
            height: 18,
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFFE53945)
                  : const Color(0xFFD5D8E0),
              borderRadius: BorderRadius.circular(20),
            ),
            padding: const EdgeInsets.all(2),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 200),
              alignment:
                  isDark ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.12),
                      blurRadius: 3,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
