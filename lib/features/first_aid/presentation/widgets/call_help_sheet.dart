import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/features/contacts/data/models/contact.dart';
import 'package:as3ifni/features/contacts/logic/contacts_cubit.dart';
import 'package:as3ifni/features/emergency/presentation/widgets/emergency_numbers_section.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';

/// Bottom sheet opened by the "Call help" button of a guide.
/// It shows the emergency numbers (teammate's widget) and the trusted
/// contacts (teammate's ContactsCubit). Nothing is saved or changed here.
Future<void> showCallHelpSheet(BuildContext context) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: context.bg,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    // The cubit loads the contacts as soon as it is created,
    // and is closed automatically when the sheet closes.
    builder: (_) => BlocProvider(
      create: (_) => ContactsCubit(),
      child: const _CallHelpSheet(),
    ),
  );
}

class _CallHelpSheet extends StatelessWidget {
  const _CallHelpSheet();

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      padding: const EdgeInsetsDirectional.fromSTEB(16, 12, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: context.border,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(t.firstAid_callSheetTitle,
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: context.text)),
          const SizedBox(height: 16),

          // 1. Emergency services (teammate's widget, with its own call buttons)
          _SectionLabel(t.firstAid_callEmergencyServices),
          const EmergencyNumbersSection(),
          const SizedBox(height: 20),

          // 2. Trusted contacts (teammate's cubit)
          _SectionLabel(t.home_trustedContacts),
          BlocBuilder<ContactsCubit, Map<String, dynamic>>(
            builder: (context, state) {
              final status = state['status'] as String;
              final contacts = (state['data'] as List).cast<Contact>();

              if (status == 'loading') {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 20),
                  child: Center(child: CircularProgressIndicator()),
                );
              }
              if (status == 'error') {
                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(t.firstAid_callLoadError,
                      style: TextStyle(color: context.muted)),
                );
              }
              if (contacts.isEmpty) {
                return _EmptyContacts();
              }
              return Column(
                children: [
                  for (final c in contacts)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: _ContactRow(contact: c),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  final String text;
  const _SectionLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(text,
          style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: context.muted)),
    );
  }
}

class _EmptyContacts extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final navigator = Navigator.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.border),
      ),
      child: Column(
        children: [
          Text(t.firstAid_callNoContacts,
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: context.muted)),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () {
              navigator.pop(); // close the sheet
              navigator.pushNamed('/contacts'); // teammate's screen
            },
            child: Text(t.firstAid_callAddContacts),
          ),
        ],
      ),
    );
  }
}

class _ContactRow extends StatelessWidget {
  final Contact contact;
  const _ContactRow({required this.contact});

  Future<void> _dial(BuildContext context) async {
    // Taken before the await, so no context is used after the sheet closes.
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    final errorText = AppLocalizations.of(context)!.firstAid_callError;

    Future<void> fail() async {
      navigator.pop(); // close the sheet so the message is visible
      messenger.showSnackBar(SnackBar(content: Text(errorText)));
    }

    try {
      final ok = await launchUrl(
        Uri(scheme: 'tel', path: contact.phone),
        mode: LaunchMode.externalApplication,
      );
      if (!ok) await fail();
    } catch (_) {
      await fail();
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final name = contact.name.trim();
    final initial =
        name.isEmpty ? '?' : String.fromCharCode(name.runes.first);

    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(13, 12, 13, 12),
      decoration: BoxDecoration(
        color: context.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: context.border),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFF1B7F76).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(initial,
                style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1B7F76))),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w700,
                        color: context.text)),
                const SizedBox(height: 2),
                // Phone numbers always read left to right, even in Arabic.
                Text(contact.phone,
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.start,
                    style: TextStyle(fontSize: 12, color: context.muted)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Tooltip(
            message: t.common_call,
            child: Material(
              color: const Color(0xFFE5384B),
              borderRadius: BorderRadius.circular(12),
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _dial(context),
                child: const SizedBox(
                  width: 44,
                  height: 40,
                  child: Icon(Icons.call, color: Colors.white, size: 20),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}