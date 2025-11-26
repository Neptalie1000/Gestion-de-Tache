import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task.dart';
class DatabaseHelper {
static final DatabaseHelper instance = DatabaseHelper._internal();
factory DatabaseHelper() => instance;
DatabaseHelper._internal();
Database? _db;
Future<Database> get database async {
if (_db != null) return _db!;
_db = await initDB();
return _db!;
}
Future<Database> initDB() async {
String path = join(await getDatabasesPath(), "tasks.db");
return await openDatabase(
path,
version: 1,
onCreate: (db, version) async {
await db.execute('''
CREATE TABLE tasks (
id INTEGER PRIMARY KEY AUTOINCREMENT,
title TEXT,
description TEXT
)
''');
},
);
}
// AJOUTER TACHE
Future<int> insertTask(Task task) async {
final db = await database;
return await db.insert('tasks', task.toMap());
}
//LISTE TACHE
Future<List<Task>> getTasks() async {
final db = await database;
final result = await db.query('tasks');
return result.map((t) => Task.fromMap(t)).toList();
}
//MODIFIER TACHE
Future<int> updateTask(Task task) async {
final db = await database;
return await db.update(
'tasks',
task.toMap(),
where: 'id = ?',
whereArgs: [task.id],
);
}
//SUPPRIMER TACHE
Future<int> deleteTask(int id) async {
final db = await database;
return await db.delete('tasks', where: 'id = ?', whereArgs: [id]);
}
}