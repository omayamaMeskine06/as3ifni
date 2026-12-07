
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:as3ifni/features/contacts/data/models/contact.dart';

class ContactsService {
  static const String _storageKey = 'contacts';

  Future<List<Contact>> getContacts() async {
    final prefs = await SharedPreferences.getInstance();

    final savedContacts = prefs.getStringList(_storageKey) ?? [];

    return savedContacts.map((contact) {
      return Contact.fromJson(
        jsonDecode(contact) as Map<String, dynamic>,
      );
    }).toList();
  }

  Future<void> saveContacts(List<Contact> contacts) async {
    final prefs = await SharedPreferences.getInstance();

    final savedContacts = contacts.map((contact) {
      return jsonEncode(contact.toJson());
    }).toList();

    await prefs.setStringList(_storageKey, savedContacts);
  }
}
