import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static DatabaseHelper? _databaseHelper;
  DatabaseHelper._internal();
  static DatabaseHelper get instance =>
      _databaseHelper ??= DatabaseHelper._internal();

  Database? _db;
  Database get db => _db!;

  Future<void> init() async {
    _db = await openDatabase(
      'database.db',
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE STUDENTS (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            numeroCedula INTEGER,
            nombre TEXT,
            apellido TEXT,
            carrera TEXT,
            semestre INTEGER,
            telefono INTEGER,
            email TEXT
          )
      ''');
      },
    );
  }
}
