// lib/db/db_helper.dart

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:new_notes/data/models/note_model.dart';

class DBHelper {
  static Database? _db;
  static final int _version = 1;
  static final String _tableName = 'notes';

  static Future<void> initDb() async {
    if (_db != null) {
      return;
    }
    try {
      String path = join(await getDatabasesPath(), 'notes.db');
      _db = await openDatabase(
        path,
        version: _version,
        onCreate: (db, version) {
          print('creating a new one');
          return db.execute(
            'CREATE TABLE $_tableName('
                'id INTEGER PRIMARY KEY AUTOINCREMENT, '
                'title TEXT, content TEXT, date TEXT)',
          );
        },
      );
    } catch (e) {
      print(e);
    }
  }

  static Future<int> insert(Note note) async {
    print('insert function called');
    return await _db?.insert(_tableName, note.toMap()) ?? 1;
  }

  static Future<int> delete(int id) async {
    return await _db?.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    ) ??
        1;
  }

  static Future<List<Map<String, dynamic>>> query() async {
    print('query function called');
    return await _db!.query(_tableName);
  }

  static Future<int> update(Note note) async {
    print('update function called');
    return await _db?.update(
      _tableName,
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    ) ??
        1;
  }
}