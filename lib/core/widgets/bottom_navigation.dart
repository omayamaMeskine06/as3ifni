
import 'package:flutter/material.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

import '../theme/app_palette.dart';

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const BottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const Color _activeColor = Color(0xFFE53945);

  static const List<IconData> _icons = [
    Icons.home_outlined,
    Icons.volunteer_activism_outlined,
    Icons.newspaper_outlined,
    Icons.settings_outlined,
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final labels = [
     l10n.nav_home,
    l10n.nav_firstAid,
    l10n.nav_news,
    l10n.nav_settings,
    ];

    return Container(
      decoration: BoxDecoration(
        color: context.card,
        border: Border(
          top: BorderSide(
            color: context.border,
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 68,
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 6,
            ),
            child: Row(
              children: List.generate(_icons.length, (index) {
                final isSelected = currentIndex == index;

                return Expanded(
                  child: GestureDetector(
                    onTap: () => onTap(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: isSelected
                            ? _activeColor.withValues(alpha: 0.08)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            _icons[index],
                            size: 21,
                            color: isSelected
                                ? _activeColor
                                : context.muted,
                          ),
                          const SizedBox(height: 5),
                          Text(
                            labels[index],
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                              color: isSelected
                                  ? _activeColor
                                  : context.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    );
  }
}
