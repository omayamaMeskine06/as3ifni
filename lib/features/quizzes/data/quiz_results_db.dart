import '../../../core/database/db_base.dart';
import 'quiz_data.dart';

class QuizResultsDB extends DBBaseTable {
  QuizResultsDB._();
  static final QuizResultsDB instance = QuizResultsDB._();

  @override
  String get tableName => 'quiz_results';

 static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS quiz_results (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      category TEXT NOT NULL,
      difficulty TEXT NOT NULL,
      score INTEGER NOT NULL,
      total INTEGER NOT NULL,
      taken_at TEXT NOT NULL)
  ''';

  /// Average of the best score ratio for every category + level that has questions.
  Future<double> mastery() async{
    final pairs=<String>{};//(category and level)set to hold each item only once
    for (final q in quizQuestions){
      pairs.add('${q.category.toLowerCase()}|${q.difficulty.toLowerCase()}');

    }
    if(pairs.isEmpty)return 0;

    final best = <String,double>{};
    final rows = await getRecords();
    for(final r in rows){
      final total = r['total'] as int;
      if(total == 0)continue;
      final key =
          '${(r['category'] as String).toLowerCase()}|${(r['difficulty'] as String).toLowerCase()}';//label "general first aid|beginner"
      final ratio = (r['score'] as int) / total;
      if (ratio > (best[key] ?? 0)) best[key] = ratio;//keep it only if it's the best so far
      }double sum = 0;
        for (final p in pairs) {
          sum += best[p] ?? 0;
        }
        return sum / pairs.length;
    }
  }

