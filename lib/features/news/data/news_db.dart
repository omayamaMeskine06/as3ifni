import '../../../core/database/db_base.dart';

class NewsDB extends DBBaseTable {
  NewsDB._();
  static final NewsDB instance = NewsDB._();

  @override
  String get tableName => 'news';

  static const sqlTable = '''
    -- Yasmine owns this table: adjust the columns, then reinstall the app.
    CREATE TABLE IF NOT EXISTS news (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      summary TEXT,
      source TEXT,
      published_at TEXT)
  ''';
}
