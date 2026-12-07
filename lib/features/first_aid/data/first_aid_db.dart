import '../../../core/database/db_base.dart';

class FirstAidDB extends DBBaseTable {
  FirstAidDB._();
  static final FirstAidDB instance = FirstAidDB._();

  @override
  String get tableName => 'first_aid_guides';

  static const sqlTable = '''
    -- Yasmine owns this table: adjust the columns, then reinstall the app.
    CREATE TABLE IF NOT EXISTS first_aid_guides (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      guide_key TEXT NOT NULL,
      title TEXT NOT NULL,
      content TEXT,
      downloaded INTEGER NOT NULL DEFAULT 0)
  ''';
}
