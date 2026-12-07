
import 'package:flutter/material.dart';
import 'package:as3ifni/core/widgets/app_top_bar.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

import 'package:as3ifni/features/contacts/data/models/contact.dart';
import 'package:as3ifni/features/contacts/data/contacts_service.dart';
import 'package:google_fonts/google_fonts.dart';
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
    try {
      final contacts = await _contactsService.getContacts();

      if (!mounted) return;

      setState(() {
        _contacts = contacts;
      });
    } catch (e) {
      if (mounted) {
        _showMessage('Could not load contacts.');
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
      _showMessage('This phone number is already saved.');
      return;
    }

    await _saveContacts([..._contacts, newContact]);
  }

  Future<void> _editContact(int index) async {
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
      _showMessage('This phone number is already saved.');
      return;
    }

    final updatedContacts = [..._contacts];
    updatedContacts[index] = editedContact;

    await _saveContacts(updatedContacts);
  }


Future<void> _deleteContact(int index) async {
  final contact = _contacts[index];

  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return Dialog(
        backgroundColor: Colors.white,
        elevation: 0,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Delete icon
              Container(
                width: 58,
                height: 58,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFE9EB),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.delete_outline_rounded,
                  size: 28,
                  color: Color(0xFFEF3340),
                ),
              ),

              const SizedBox(height: 17),

              // Title
              Text(
                'Remove contact?',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF172B4D),
                ),
              ),

              const SizedBox(height: 8),

              // Description
              Text(
                'Are you sure you want to remove ${contact.name} from your trusted contacts?',
                textAlign: TextAlign.center,
                style: GoogleFonts.plusJakartaSans(
                  fontSize: 11,
                  height: 1.6,
                  color: const Color(0xFF8490A3),
                ),
              ),

              const SizedBox(height: 24),

              // Confirm delete
              SizedBox(
                width: double.infinity,
                height: 44,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(dialogContext, true);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFEF3340),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Remove contact',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 9),

              // Cancel
              SizedBox(
                width: double.infinity,
                height: 42,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(dialogContext, false);
                  },
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF8490A3),
                    backgroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: const BorderSide(
                        color: Color(0xFFE8EAF0),
                      ),
                    ),
                  ),
                  child: Text(
                    'Cancel',
                    style: GoogleFonts.plusJakartaSans(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );

  if (confirmed != true || !mounted) return;

  final updatedContacts = [..._contacts];
  updatedContacts.removeAt(index);

  await _saveContacts(updatedContacts);
}


  Future<void> _saveContacts(List<Contact> contacts) async {
    try {
      await _contactsService.saveContacts(contacts);

      if (!mounted) return;

      setState(() {
        _contacts = contacts;
      });
    } catch (e) {
      if (mounted) {
        _showMessage('Could not save contacts.');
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
      backgroundColor: const Color(0xFFF6F7FB),
      body: SafeArea(
        child: Column(
          children: [
            AppTopBar(
              title: l10n.home_trustedContacts,
            ),

            const Divider(
              height: 1,
              thickness: 1,
              color: Color(0xFFE9EAF2),
            ),

            Expanded(
              child: _isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : ListView(
                      padding: const EdgeInsets.fromLTRB(
                        16, 24, 16, 20,
                      ),
                      children: [
                        const TrustedContactsHeader(),

                        const SizedBox(height: 20),

                        if (_contacts.isEmpty)
                          const Padding(
                            padding: EdgeInsets.symmetric(vertical: 30),
                            child: Center(
                              child: Text('No contacts added yet.'),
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
