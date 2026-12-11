
import 'package:flutter/material.dart';

import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/core/widgets/confirmation_dialog.dart';
import 'package:as3ifni/core/theme/app_palette.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

import 'package:as3ifni/features/contacts/data/models/contact.dart';
import 'package:as3ifni/features/contacts/data/contacts_service.dart';
import 'package:as3ifni/core/models/return_result.dart';

import '../widgets/contacts_header.dart';
import '../widgets/contact_card.dart';
import '../widgets/contact_form_dialog.dart';
import '../widgets/add_contact_button.dart';

class ContactsScreen extends StatefulWidget {
  const ContactsScreen({super.key});

  @override
  State<ContactsScreen> createState() => _ContactsScreenState();
}

class _ContactsScreenState extends State<ContactsScreen> {
  final ContactsService _contactsService = ContactsService();

  List<Contact> _contacts = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadContacts();
  }

  Future<void> _loadContacts() async {
    final l10n = AppLocalizations.of(context)!;

    try {
      final contacts = await _contactsService.getContacts();

      if (!mounted) return;

      setState(() {
        _contacts = contacts;
      });
    } catch (e) {
      if (mounted) {
        _showMessage(l10n.contacts_load_failed);
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  Future<void> _addContact() async {
    final l10n = AppLocalizations.of(context)!;

    final Contact? newContact = await showDialog<Contact>(
      context: context,
      builder: (context) => const ContactFormDialog(),
    );

    if (newContact == null) return;
    if (!mounted) return;

    final duplicate = _contacts.any(
      (contact) => contact.phone == newContact.phone,
    );

    if (duplicate) {
      _showMessage(l10n.contacts_duplicate_phone);
      return;
    }

    await _saveContacts([..._contacts, newContact]);
  }

  Future<void> _editContact(int index) async {
    final l10n = AppLocalizations.of(context)!;

    final Contact? editedContact = await showDialog<Contact>(
      context: context,
      builder: (context) => ContactFormDialog(
        contact: _contacts[index],
      ),
    );

    if (editedContact == null) return;
    if (!mounted) return;

    final duplicate = _contacts.asMap().entries.any(
      (entry) =>
          entry.key != index &&
          entry.value.phone == editedContact.phone,
    );

    if (duplicate) {
      _showMessage(l10n.contacts_duplicate_phone);
      return;
    }

    final updatedContacts = [..._contacts];
    updatedContacts[index] = editedContact;

    await _saveContacts(updatedContacts);
  }

  Future<void> _deleteContact(int index) async {
    final l10n = AppLocalizations.of(context)!;
    final contact = _contacts[index];

    await showDialog<void>(
      context: context,
      builder: (dialogContext) {
        return MyConfirmationDialog(
          dialogType: 'delete',
          title: l10n.contacts_remove_title,
          message: l10n.contacts_remove_message(contact.name),
          confirmLabel: l10n.contacts_remove_confirm,
          cancelLabel: l10n.contacts_cancel,
          onConfirm: () async {
            final updatedContacts = [..._contacts];
            updatedContacts.removeAt(index);

            try {
              await _contactsService.saveContacts(updatedContacts);

              if (!mounted) {
                return ReturnResult(
                  state: false,
                  message: l10n.contacts_remove_failed,
                );
              }

              setState(() {
                _contacts = updatedContacts;
              });

              return ReturnResult(
                state: true,
                message: l10n.contacts_removed_successfully,
              );
            } catch (e) {
              return ReturnResult(
                state: false,
                message: l10n.contacts_remove_failed,
              );
            }
          },
        );
      },
    );
  }

  Future<void> _saveContacts(List<Contact> contacts) async {
    final l10n = AppLocalizations.of(context)!;

    try {
      await _contactsService.saveContacts(contacts);

      if (!mounted) return;

      setState(() {
        _contacts = contacts;
      });
    } catch (e) {
      if (mounted) {
        _showMessage(l10n.contacts_save_failed);
      }
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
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
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(
                        16,
                        24,
                        16,
                        20,
                      ),
                      children: [
                        const TrustedContactsHeader(),

                        const SizedBox(height: 20),

                        if (_contacts.isEmpty)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              vertical: 30,
                            ),
                            child: Center(
                              child: Text(
                                l10n.contacts_empty,
                                style: TextStyle(
                                  color: context.muted,
                                ),
                              ),
                            ),
                          )
                        else
                          ...List.generate(_contacts.length, (index) {
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: ContactCard(
                                contact: _contacts[index],
                                onEdit: () => _editContact(index),
                                onDelete: () => _deleteContact(index),
                              ),
                            );
                          }),
                      ],
                    ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
              child: AddContactButton(
                onPressed: _addContact,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
