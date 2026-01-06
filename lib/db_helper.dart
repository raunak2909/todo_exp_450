import 'dart:io';

import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DBHelper {
  DBHelper._();

  static DBHelper getInstance() => DBHelper._();

  Database? mDB;
  static final String dbName = "todoDb.db";
  static final String tableName = "todo";
  static final String columnTodoId = "t_id";
  static final String columnTodoTitle = "t_title";
  static final String columnTodoDesc = "t_desc";
  static final String columnTodoIsCompleted = "t_is_completed";
  static final String columnTodoCreatedAt = "t_created_at";

  Future<Database> initDB() async {
    mDB ??= await openDB();
    return mDB!;
  }

  Future<Database> openDB() async {
    Directory appDir = await getApplicationDocumentsDirectory();
    String dbPath = join(appDir.path, dbName);

    return await openDatabase(
      dbPath,
      version: 1,
      onCreate: (db, version) {
        db.execute(
          "Create table $tableName ( $columnTodoId integer primary key autoincrement, $columnTodoTitle text, $columnTodoDesc text, $columnTodoIsCompleted integer, $columnTodoCreatedAt text)",
        );
      },
    );
  }

  ///queries
  Future<bool> addTodo({required String title, required String desc}) async {
    var db = await initDB();
    int rowsEffected = await db.insert(tableName, {
      columnTodoTitle: title,
      columnTodoDesc: desc,
      columnTodoIsCompleted: 0,
      columnTodoCreatedAt: DateTime.now().millisecondsSinceEpoch.toString(),
    });
    return rowsEffected > 0;
  }

  Future<List<Map<String, dynamic>>> fetchAllTodos({int filter = 2}) async {
    var db = await initDB();
    if(filter<2){
      return await db.query(tableName, where: "$columnTodoIsCompleted = ?", whereArgs: ["$filter"]);
    } else {
      return await db.query(tableName);
    }
  }

  Future<bool> updateIsCompleted({required int id, required bool value}) async {
    var db = await initDB();
    int rowsEffected = await db.update(tableName, {
      DBHelper.columnTodoIsCompleted : value ? 1 : 0
    }, where: "$columnTodoId = ?", whereArgs: ["$id"]);

    return rowsEffected>0;
  }
}
