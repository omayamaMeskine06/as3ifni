
import 'package:flutter/material.dart';

import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:as3ifni/features/sos/presentation/widgets/sos_status_row.dart';

class SosStatusCard extends StatelessWidget {
  const SosStatusCard({
    super.key,
    required this.locationSubtitle,
    required this.contactsSubtitle,
    required this.smsSubtitle,
    this.onSmsTap,
    this.locationActionLabel,
    this.onLocationAction,
  });

  final String locationSubtitle;
  final String contactsSubtitle;
  final String smsSubtitle;
  final VoidCallback? onSmsTap;
  final String? locationActionLabel;
  final VoidCallback? onLocationAction;

  static const Color red = Color(0xFFE5384B);
  static const Color teal = Color(0xFF1A9A8F);

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: context.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: context.text.withValues(alpha: 0.05),
            blurRadius: 16,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onSmsTap,
              borderRadius: BorderRadius.circular(14),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark
                      ? red.withValues(alpha: 0.10)
                      : const Color(0xFFFFF0F2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: isDark
                        ? red.withValues(alpha: 0.30)
                        : const Color(0xFFF9D4DA),
                    width: 1,
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: red,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.message_rounded,
                            color: Colors.white,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.sos_sendEmergencySms,
                                style: TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: context.text,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                smsSubtitle,
                                style: TextStyle(
                                  fontSize: 9,
                                  color: context.muted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: const BoxDecoration(
                            color: red,
                            shape: BoxShape.circle,
                          ),
                          alignment: Alignment.center,
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: Colors.white,
                            size: 17,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(
                          Icons.info_outline,
                          size: 12,
                          color: Color(0xFFC83245),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          l10n.sos_reviewBeforeSending,
                          style: const TextStyle(
                            fontSize: 8,
                            color: Color(0xFFC83245),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          const _StatusDivider(),

          SosStatusRow(
            icon: Icons.location_on_outlined,
            iconColor: teal,
            iconBackground: isDark
                ? teal.withValues(alpha: 0.16)
                : const Color(0xFFE3F4F1),
            title: l10n.sos_currentLocation,
            subtitle: locationSubtitle,
          ),

          if (locationActionLabel != null && onLocationAction != null)
            Padding(
              padding: const EdgeInsets.only(
                left: 40,
                top: 4,
                bottom: 8,
              ),
              child: Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: onLocationAction,
                  style: TextButton.styleFrom(
                    foregroundColor: isDark
                        ? const Color(0xFF55CFC2)
                        : teal,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    textStyle: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: Text(locationActionLabel!),
                ),
              ),
            ),

          const _StatusDivider(),

          SosStatusRow(
            icon: Icons.people_outline,
            iconColor: teal,
            iconBackground: isDark
                ? teal.withValues(alpha: 0.16)
                : const Color(0xFFE3F4F1),
            title: l10n.sos_trustedContacts,
            subtitle: contactsSubtitle,
          ),
        ],
      ),
    );
  }
}

class _StatusDivider extends StatelessWidget {
  const _StatusDivider();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 40),
      child: Divider(
        height: 1,
        thickness: 1,
        color: context.border,
      ),
    );
  }
}
