import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../features/contacts/data/contacts_db.dart';
import '../../features/first_aid/data/first_aid_db.dart';
import '../../features/news/data/news_db.dart';
import '../../features/quizzes/data/quiz_questions_db.dart';
import '../../features/quizzes/data/quiz_results_db.dart';

// Only Omayma edits this file. Each feature owner edits only the SQL inside
// their own table class (the one that is listed below).
class DBHelper {
  static const _database_name = 'AS3IFNI.db';
  static const _database_version = 1;
  static var database;

  // One entry per table.
  static List<String> sql_tables = [
    ContactsDB.sqlTable,
    FirstAidDB.sqlTable,
    NewsDB.sqlTable,
    QuizQuestionsDB.sqlTable,
    QuizResultsDB.sqlTable,
  ];

  static Future<Database> getDatabase() async {
    if (database != null) return database;
    database = openDatabase(
      join(await getDatabasesPath(), _database_name),
      version: _database_version,
      onCreate: (db, version) async {
        for (final sql in sql_tables) {
          await db.execute(sql);
        }
      },
      // After the release: never DROP TABLE here. Bump the version by one and
      // use ALTER TABLE ... ADD COLUMN for each change (lecture 7, Question 1).
    );
    return database;
  }
}
