import '../../../core/database/db_base.dart';

class NewsDB extends DBBaseTable {
  NewsDB._();
  static final NewsDB instance = NewsDB._();

  @override
  String get tableName => 'news';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS news (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      title_ar TEXT,
      summary TEXT,
      summary_ar TEXT,
      source TEXT,
      published_at TEXT)
  ''';
}
