import '../../../core/database/db_base.dart';

class QuizQuestionsDB extends DBBaseTable {
  QuizQuestionsDB._();
  static final QuizQuestionsDB instance = QuizQuestionsDB._();

  @override
  String get tableName => 'quiz_questions';

  static const sqlTable = '''
    -- The quiz owner edits this table: adjust the columns, then reinstall the app.
    CREATE TABLE IF NOT EXISTS quiz_questions (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      category TEXT NOT NULL,
      difficulty TEXT NOT NULL,
      question TEXT NOT NULL,
      options TEXT NOT NULL,
      correct_index INTEGER NOT NULL,
      reviewed INTEGER NOT NULL DEFAULT 0)
  ''';
}
