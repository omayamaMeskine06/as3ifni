
import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

// Two ways to say something went well or badly, written once.
// Called as MySnackBar.success(context, message) from anywhere.
class MySnackBar extends SnackBar {
  const MySnackBar({super.key, required super.content});

  static void success(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 2),
    bool clearOtherSnackBarsBeforeShow = true,
  }) {
    _show(
      context,
      message,
      greenButtonColor,
      duration,
      clearOtherSnackBarsBeforeShow,
    );
  }

  // Errors stay longer: the user has to read them, not just notice them.
  static void error(
    BuildContext context,
    String message, {
    Duration duration = const Duration(seconds: 6),
    bool clearOtherSnackBarsBeforeShow = true,
  }) {
    _show(
      context,
      message,
      redButtonColor,
      duration,
      clearOtherSnackBarsBeforeShow,
    );
  }

  static void _show(
    BuildContext context,
    String message,
    Color background,
    Duration duration,
    bool clearFirst,
  ) {
    final messenger = ScaffoldMessenger.maybeOf(context);
    if (messenger == null || message.isEmpty) {
      return;
    }

    if (clearFirst) {
      messenger.clearSnackBars();
    }

    messenger.showSnackBar(
      SnackBar(
        backgroundColor: background,
        content: Text(
          message,
          style: TextStyle(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.black
                : Colors.white,
          ),
        ),
        duration: duration,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
