import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/user.dart';
import '../models/test_result.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('snellen_vision.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT,
        age INTEGER,
        gender TEXT
      )
    ''');
    await db.execute('''
      CREATE TABLE test_results (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userId INTEGER,
        date TEXT,
        snellenFraction TEXT,
        diopter REAL,
        mode TEXT,
        FOREIGN KEY (userId) REFERENCES users (id)
      )
    ''');
  }

  // User CRUD
  Future<int> insertUser(UserProfile user) async {
    final db = await instance.database;
    return await db.insert('users', user.toMap());
  }

  Future<List<UserProfile>> getUsers() async {
    final db = await instance.database;
    final result = await db.query('users');
    return result.map((map) => UserProfile.fromMap(map)).toList();
  }

  // TestResult CRUD
  Future<int> insertTestResult(TestResult result) async {
    final db = await instance.database;
    return await db.insert('test_results', result.toMap());
  }

  Future<List<TestResult>> getTestResults(int userId) async {
    final db = await instance.database;
    final result = await db.query('test_results', where: 'userId = ?', whereArgs: [userId]);
    return result.map((map) => TestResult.fromMap(map)).toList();
  }
}
