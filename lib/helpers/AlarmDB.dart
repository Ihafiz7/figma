import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class Alarmdb {
  static Database? _database;

  static Future<Database> get_database() async {
    if (_database != null) return _database!;

    _database = await openDatabase(
      join(await getDatabasesPath(), 'alarms.db'),
      version: 1,
      onCreate: (db, version) async => await db.execute('''
          CREATE TABLE alarms (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            time TEXT NOT NULL,
            enabled INTEGER NOT NULL
          )
        '''),
    );
    return _database!;
  }

  static Future<List<Map<String, dynamic>>> getAlarms() async {
    final db = await get_database();
    return db.query('alarms', orderBy: 'id DESC');
  }

  static Future<void> insertAlarms(String time) async {
    final db = await get_database(); 
    await db.insert('alarms', {'time': time, 'enabled': 1});
  }

  static Future<void> updateAlarm(int id, bool enabled) async {
    final db = await get_database();
    await db.update(
      'alarms',
      {'enabled': enabled ? 1 : 0},
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
