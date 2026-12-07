import 'package:sqflite/sqflite.dart';

import 'db_helper.dart';

// Every table does the same four things. They are written once, here.
// A table class only says what it is called and which SQL creates it.
abstract class DBBaseTable {
  String get tableName;

  Future<Database> getDatabase() => DBHelper.getDatabase();

  Future<List<Map<String, dynamic>>> getRecords({String? orderBy}) async {
    final db = await getDatabase();
    return db.query(tableName, orderBy: orderBy ?? 'id DESC');
  }

  Future<int> insertRecord(Map<String, dynamic> data) async {
    final db = await getDatabase();
    return db.insert(tableName, data);
  }

  Future<int> updateRecord(int id, Map<String, dynamic> data) async {
    final db = await getDatabase();
    return db.update(tableName, data, where: 'id = ?', whereArgs: [id]);
  }

  Future<int> deleteRecord(int id) async {
    final db = await getDatabase();
    return db.delete(tableName, where: 'id = ?', whereArgs: [id]);
  }
}
