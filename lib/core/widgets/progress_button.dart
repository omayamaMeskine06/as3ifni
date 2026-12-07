import 'package:flutter/material.dart';

import '../models/return_result.dart';
import '../theme/app_colors.dart';
import 'my_snackbar.dart';

// A button that: shows a spinner while its work runs, then reports the
// outcome in a snackbar. The caller only writes the work itself.
//
//   buttonType: 'action' (blue) | 'danger' (red) | 'silent' (no snackbar)
class MyProgressButton extends StatefulWidget {
  final String label;
  final String buttonType;
  final Future<ReturnResult> Function() onPressed;

  const MyProgressButton({
    super.key,
    this.buttonType = 'action',
    required this.label,
    required this.onPressed,
  });

  @override
  State<MyProgressButton> createState() => _MyProgressButtonState();
}

class _MyProgressButtonState extends State<MyProgressButton> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final Color accentColor =
        widget.buttonType == 'danger' ? redButtonColor : blueButtonColor;

    return FilledButton(
      // Null while loading, so a second tap cannot start the work twice.
      onPressed: isLoading ? null : handleProgressButtonPress,
      style: FilledButton.styleFrom(
        backgroundColor: accentColor,
        foregroundColor: Colors.white,
        disabledBackgroundColor: accentColor.withValues(alpha: 0.7),
        disabledForegroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        elevation: 0,
      ),
      child: isLoading
          ? const CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
              constraints: BoxConstraints(minHeight: 20, minWidth: 20),
            )
          : Text(
              widget.label,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
    );
  }

  Future<bool> handleProgressButtonPress() async {
    if (isLoading) {
      return false;
    }

    setState(() => isLoading = true);
    try {
      final ReturnResult result = await widget.onPressed();

      // The await above may have outlived this widget.
      if (!mounted) {
        return result.state;
      }
      if (widget.buttonType != 'silent' && result.message.isNotEmpty) {
        if (result.state) {
          MySnackBar.success(context, result.message);
        } else {
          MySnackBar.error(context, result.message);
        }
      }
    } catch (e) {
      if (mounted) {
        MySnackBar.error(context, e.toString());
      }
    }

    if (mounted) {
      setState(() => isLoading = false);
    }
    return true;
  }
}
