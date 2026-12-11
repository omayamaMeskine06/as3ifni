import 'package:flutter/material.dart';
import '../../../../core/widgets/app_top_bar.dart';

/// The team's AppTopBar + a safe back button: if there is no page to go
/// back to, it goes to Home instead of doing nothing.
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
        const Divider(height: 1, thickness: 1, color: Color(0xFFE9EAF2)),
      ],
    );
  }
}