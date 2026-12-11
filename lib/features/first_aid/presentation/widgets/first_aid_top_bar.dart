
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:flutter/material.dart';
import '../../../../core/widgets/app_top_bar.dart';


class FirstAidTopBar extends StatelessWidget {
  final String title;
  const FirstAidTopBar({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AppTopBar(
          title: title,
          onBack: () {
            final nav = Navigator.of(context);
            if (nav.canPop()) {
              nav.pop();
            } else {
              nav.pushReplacementNamed('/');
            }
          },
        ),
        // The divider follows the theme (light or dark).
        Divider(height: 1, thickness: 1, color: context.border),
      ],
    );
  }
}
