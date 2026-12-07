import 'package:flutter/material.dart';

import '../models/return_result.dart';
import '../theme/app_colors.dart';
import 'progress_button.dart';

// One pop-up for every "are you sure?" in the app.
// The confirm button is a MyProgressButton, so the dialog keeps the spinner
// and the snackbar for free.
//
//   dialogType: 'confirm' (blue) | 'delete' / 'danger' (red)
class MyConfirmationDialog extends StatelessWidget {
  final String title;
  final String message;
  final String dialogType;
  final String confirmLabel;
  final String cancelLabel;
  final Future<ReturnResult> Function() onConfirm;
  final Function()? onClose;

  const MyConfirmationDialog({
    super.key,
    this.dialogType = 'confirm',
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.cancelLabel,
    required this.onConfirm,
    this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final bool isDanger = dialogType == 'delete' || dialogType == 'danger';
    final Color accentColor = isDanger ? redButtonColor : blueButtonColor;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 8,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Title bar, coloured by the kind of action being confirmed.
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: accentColor,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isDanger ? Icons.warning_amber_rounded : Icons.help_outline,
                  color: Colors.white,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Text(message, style: const TextStyle(fontSize: 15)),
          ),

          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () async {
                    if (onClose != null) {
                      await onClose!();
                    }
                    if (context.mounted && Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    }
                  },
                  style: TextButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 12,
                    ),
                  ),
                  child: Text(
                    cancelLabel,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                MyProgressButton(
                  buttonType: isDanger ? 'danger' : 'action',
                  label: confirmLabel,
                  onPressed: () async {
                    final result = await onConfirm();
                    // Close the dialog first; the snackbar belongs to the
                    // screen underneath, which outlives it.
                    if (context.mounted && Navigator.of(context).canPop()) {
                      Navigator.of(context).pop();
                    }
                    return result;
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
