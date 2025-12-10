import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../model/user.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;

  static Database? _database;

  DBHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'wordup.db');

    return await openDatabase(
      path,
      version: 2, // Tingkatkan versi database
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE users (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT,
            email TEXT UNIQUE,
            password TEXT,
            profilePicture TEXT,
            phone TEXT,
            gender TEXT,
            totalPoints INTEGER DEFAULT 0,
            totalXP INTEGER DEFAULT 0 -- Tambahkan kolom totalXP
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute(
            'ALTER TABLE users ADD COLUMN totalXP INTEGER DEFAULT 0',
          );
        }
      },
    );
  }

  Future<int> insertUser(User user) async {
    final db = await database;
    return await db.insert('users', user.toMap());
  }

  Future<User?> getUserByEmail(String email) async {
    final db = await database;
    final result = await db.query(
      'users',
      where: 'email = ?',
      whereArgs: [email],
    );
    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }
    return null;
  }

  Future<int> updateUser(User user) async {
    final db = await database;
    return await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  Future<int> updateUserPoints(int userId, int points) async {
    final db = await database;
    return await db.rawUpdate(
      'UPDATE users SET totalPoints = totalPoints + ? WHERE id = ?',
      [points, userId],
    );
  }

  Future<User?> getUserById(int id) async {
    final db = await database;
    final result = await db.query('users', where: 'id = ?', whereArgs: [id]);
    if (result.isNotEmpty) {
      return User.fromMap(result.first);
    }
    return null;
  }

  Future<int> getXPByUserId(int userId) async {
    final db = await database;
    final result = await db.query(
      'users',
      columns: ['totalXP'],
      where: 'id = ?',
      whereArgs: [userId],
    );
    if (result.isNotEmpty) {
      return result.first['totalXP'] as int;
    }
    return 0; // Default XP jika tidak ditemukan
  }

  Future<void> updateXPByUserId(int userId, int newXP) async {
    final db = await database;
    await db.update(
      'users',
      {'totalXP': newXP},
      where: 'id = ?',
      whereArgs: [userId],
    );
  }
}
