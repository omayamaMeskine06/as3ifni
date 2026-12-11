import '../../../core/database/db_base.dart';
import '../../../core/models/return_result.dart';

class FirstAidDB extends DBBaseTable {
  FirstAidDB._();
  static final FirstAidDB instance = FirstAidDB._();

  @override
  String get tableName => 'first_aid_guides';

  static const sqlTable = '''
    CREATE TABLE IF NOT EXISTS first_aid_guides (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      guide_key TEXT NOT NULL UNIQUE,
      title TEXT NOT NULL,
      content TEXT,
      downloaded INTEGER NOT NULL DEFAULT 0,
      last_step INTEGER NOT NULL DEFAULT 0,
      completed INTEGER NOT NULL DEFAULT 0,
      updated_at TEXT)
  ''';

  /// just to do. the completion. status with. a tick mark(completed=1 in db)
  Future<Set<String>> getCompletedKeys() async {
    final db = await getDatabase();
    final rows = await db.query(tableName,
        columns: ['guide_key'], where: 'completed = 1');
    return rows.map((r) => r['guide_key'] as String).toSet();
  }

  
  /// completed status  when (true only), so a finished guide stays finished 
  Future<ReturnResult> saveProgress({
    required String guideKey,
    required String title,
    required int lastStep,
    bool completed = false,
  }) async {
    try {
      final db = await getDatabase();
      final rows = await db.query(tableName,
          where: 'guide_key = ?', whereArgs: [guideKey], limit: 1);
      final data = {
        'last_step': lastStep,
        if (completed) 'completed': 1,
        'updated_at': DateTime.now().toIso8601String(),
      };
      if (rows.isEmpty) {
        await insertRecord({...data, 'guide_key': guideKey, 'title': title});
      } else {
        await updateRecord(rows.first['id'] as int, data);
      }
      return ReturnResult(state: true, message: '');
    } catch (e) {
      return ReturnResult(state: false, message: e.toString());
    }
  }
}