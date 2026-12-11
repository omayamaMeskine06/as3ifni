import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/core/widgets/confirmation_dialog.dart';
import 'package:as3ifni/core/widgets/my_snackbar.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

import 'package:as3ifni/features/contacts/data/models/contact.dart';
import 'package:as3ifni/features/contacts/logic/contacts_cubit.dart';
import 'package:as3ifni/core/models/return_result.dart';

import '../widgets/contacts_header.dart';
import '../widgets/contact_card.dart';
import '../widgets/contact_form_dialog.dart';
import '../widgets/add_contact_button.dart';

class ContactsScreen extends StatelessWidget {
  const ContactsScreen({super.key});

  // Green message for success, red for failure.
  void _report(BuildContext context, ReturnResult result) {
    if (result.state) {
      MySnackBar.success(context, result.message);
    } else {
      MySnackBar.error(context, result.message);
    }
  }

  Future<void> _addContact(BuildContext context) async {
    final cubit = context.read<ContactsCubit>();
    final l10n = AppLocalizations.of(context)!;

    final Contact? newContact = await showDialog<Contact>(
      context: context,
      builder: (_) => const ContactFormDialog(),
    );
    if (newContact == null || !context.mounted) return;

    final result = await cubit.save(newContact, l10n);
    if (!context.mounted) return;
    _report(context, result);
  }

  Future<void> _editContact(BuildContext context, Contact contact) async {
    final cubit = context.read<ContactsCubit>();
    final l10n = AppLocalizations.of(context)!;

    final Contact? edited = await showDialog<Contact>(
      context: context,
      builder: (_) => ContactFormDialog(contact: contact),
    );
    if (edited == null || !context.mounted) return;

    // The form returns name and phone only: keep the id so it is an update.
    final result = await cubit.save(
      Contact(id: contact.id, name: edited.name, phone: edited.phone),
      l10n,
    );
    if (!context.mounted) return;
    _report(context, result);
  }

  Future<void> _deleteContact(BuildContext context, Contact contact) async {
    final cubit = context.read<ContactsCubit>();
    final l10n = AppLocalizations.of(context)!;
    ReturnResult? result;

    await showDialog<void>(
      context: context,
      builder: (_) => MyConfirmationDialog(
        dialogType: 'delete',
        title: l10n.contacts_remove_title,
        message: l10n.contacts_remove_message(contact.name),
        confirmLabel: l10n.contacts_remove_confirm,
        cancelLabel: l10n.contacts_cancel,
        onConfirm: () async {
          result = await cubit.remove(contact.id!, l10n);
          return result!;
        },
      ),
    );

    // The dialog is closed by now, so this screen shows the message.
    if (!context.mounted || result == null) return;
    _report(context, result!);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.home_trustedContacts,
            ),

            Divider(
              height: 1,
              thickness: 1,
              color: context.border,
            ),

            Expanded(
              child: BlocBuilder<ContactsCubit, Map<String, dynamic>>(
                builder: (context, state) {
                  final status = state['status'] as String;

                  if (status == 'loading') {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  if (status == 'error') {
                    return Center(
                      child: Text(
                        l10n.contacts_load_failed,
                        style: TextStyle(color: context.muted),
                      ),
                    );
                  }

                  final contacts = (state['data'] as List).cast<Contact>();

                  return ListView(
                    padding: const EdgeInsets.fromLTRB(16, 24, 16, 20),
                    children: [
                      const TrustedContactsHeader(),

                      const SizedBox(height: 20),

                      if (contacts.isEmpty)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 30),
                          child: Center(
                            child: Text(
                              l10n.contacts_empty,
                              style: TextStyle(color: context.muted),
                            ),
                          ),
                        )
                      else
                        ...contacts.map(
                          (contact) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: ContactCard(
                              contact: contact,
                              onEdit: () => _editContact(context, contact),
                              onDelete: () => _deleteContact(context, contact),
                            ),
                          ),
                        ),
                    ],
                  );
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: AddContactButton(
                onPressed: () => _addContact(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}