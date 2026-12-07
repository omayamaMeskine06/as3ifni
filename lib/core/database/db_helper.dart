
import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../../features/contacts/data/contacts_db.dart';
import '../../features/first_aid/data/first_aid_db.dart';
import '../../features/news/data/news_db.dart';
import '../../features/quizzes/data/quiz_questions_db.dart';
import '../../features/quizzes/data/quiz_results_db.dart';

class DBHelper {
  static const databaseName = 'AS3IFNI.db';
  static const databaseVersion = 1;
  static Database? database;

 
  static List<String> sqlTables = [
    ContactsDB.sqlTable,
    FirstAidDB.sqlTable,
    NewsDB.sqlTable,
    QuizQuestionsDB.sqlTable,
    QuizResultsDB.sqlTable,
  ];

  static Future<Database> getDatabase() async {
    if (database != null) return database!;

    database = await openDatabase(
      join(await getDatabasesPath(), databaseName),
      version: databaseVersion,
      onCreate: (db, version) async {
        for (final sql in sqlTables) {
          await db.execute(sql);
        }
      },
      

    );

    return database!;
  }
}
