import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:as3ifni/l10n/generated/app_localizations.dart';

import '../../../core/models/return_result.dart';
import '../data/contacts_db.dart';
import '../data/models/contact.dart';

// State is a plain Map (same pattern as the teacher's ProfilesCubit):
//   'status'  -> 'loading' | 'done' | 'error'
//   'data'    -> List<Contact>
//   'message' -> unused: the screen shows a translated text for 'error'
//
// Messages are never written here. The screen passes its AppLocalizations
// (l10n) to save() and remove(), so every message follows the language.
class ContactsCubit extends Cubit<Map<String, dynamic>> {
  ContactsCubit()
      : super({'status': 'loading', 'data': <Contact>[], 'message': ''}) {
    load();
  }

  final _db = ContactsDB.instance;

  // The phone is saved as +213 followed by 9 digits.
  static final RegExp _phonePattern = RegExp(r'^\+213\d{9}$');

  List<Contact> get contacts => List<Contact>.from(state['data'] as List);

  Future<void> load() async {
    emit({'status': 'loading', 'data': <Contact>[], 'message': ''});
    try {
      final rows = await _db.getRecords(orderBy: 'name COLLATE NOCASE ASC');
      final list = rows.map(Contact.fromMap).toList();
      emit({'status': 'done', 'data': list, 'message': ''});
    } catch (_) {
      emit({'status': 'error', 'data': <Contact>[], 'message': ''});
    }
  }

  // One method for both cases: a contact with an id is an update.
  // The rules are checked here too, not only in the form.
  Future<ReturnResult> save(Contact contact, AppLocalizations l10n) async {
    final name = contact.name.trim();
    if (name.isEmpty) {
      return ReturnResult(state: false, message: l10n.contacts_nameRequired);
    }
    if (!_phonePattern.hasMatch(contact.phone)) {
      return ReturnResult(state: false, message: l10n.contacts_phoneInvalid);
    }

    final duplicate = contacts.any(
      (c) => c.phone == contact.phone && c.id != contact.id,
    );
    if (duplicate) {
      return ReturnResult(state: false, message: l10n.contacts_duplicate);
    }

    try {
      final record =
          Contact(id: contact.id, name: name, phone: contact.phone).toMap();
      final id = contact.id;
      final rows = id == null
          ? await _db.insertRecord(record)
          : await _db.updateRecord(id, record);
      await load();
      return ReturnResult(
        state: rows > 0,
        message: rows > 0 ? l10n.contacts_saved : l10n.contacts_saveFailed,
      );
    } catch (_) {
      return ReturnResult(state: false, message: l10n.contacts_saveFailed);
    }
  }

  Future<ReturnResult> remove(int id, AppLocalizations l10n) async {
    try {
      final rows = await _db.deleteRecord(id);
      await load();
      return ReturnResult(
        state: rows > 0,
        message: rows > 0 ? l10n.contacts_removed : l10n.contacts_removeFailed,
      );
    } catch (_) {
      return ReturnResult(state: false, message: l10n.contacts_removeFailed);
    }
  }
}