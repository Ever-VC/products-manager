import 'dart:async';

import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class SqliteConnection {
  static Database? _database;
  static final SqliteConnection _instance = SqliteConnection._getInstance();
  final String dbName = 'products_manager.db';

  SqliteConnection._getInstance();

  factory SqliteConnection() => _instance;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String part1 = await getDatabasesPath();
    String path = join(part1, dbName);

    return openDatabase(path, version: 1, onCreate: _onCreate);
  }

  FutureOr<void> _onCreate(Database db, int version) async {
    /* await db.execute('''
      CREATE TABLE brand (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL
      )'''); */
    await db.execute('''
      CREATE TABLE product (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        stock INTEGER NOT NULL,
        brand TEXT NOT NULL
      )''');

    /* ,
        --brand_id INTEGER NOT NULL,
        --FOREIGN KEY (brand_id) REFERENCES brand(id) ON DELETE CASCADE */
  }
}
