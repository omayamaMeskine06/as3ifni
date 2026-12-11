import '../../../core/database/db_base.dart';
import 'package:sqflite/sqflite.dart';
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
      published_at TEXT
    )
  ''';


  // Save the news articles received from the backend
  // into the local SQLite database.
  Future<void> saveNews(List<dynamic> newsList) async {
    final db = await getDatabase();
    for (final article in newsList) {
      // Insert the article into the news table.
    await db.insert(
      tableName,
      {
        'id': article['id'],
        'title': article['title'],
        'title_ar': article['title_ar'],
        'summary': article['summary'],
        'summary_ar': article['summary_ar'],
        'source': article['source'],
        'published_at': article['published_at'],
      },
      // If an article with the same ID already exists,
      // replace its data instead of inserting a duplicate.
      conflictAlgorithm: ConflictAlgorithm.replace,
      
      );
    }
  }
}
