import '../../../core/database/db_base.dart';

class QuizResultsDB extends DBBaseTable {
  QuizResultsDB._();
  static final QuizResultsDB instance = QuizResultsDB._();

  @override
  String get tableName => 'quiz_results';

  static const sqlTable = '''
    -- The quiz owner edits this table: adjust the columns, then reinstall the app.
    CREATE TABLE IF NOT EXISTS quiz_results (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      category TEXT NOT NULL,
      score INTEGER NOT NULL,
      total INTEGER NOT NULL,
      taken_at TEXT NOT NULL)
  ''';
}
