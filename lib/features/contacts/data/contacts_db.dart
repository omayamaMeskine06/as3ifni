import '../../../core/database/db_base.dart';

class ContactsDB extends DBBaseTable {
  ContactsDB._();
  static final ContactsDB instance = ContactsDB._();

  @override
  String get tableName => 'contacts';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS contacts (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      phone TEXT NOT NULL)
  ''';
}
