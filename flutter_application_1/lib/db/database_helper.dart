import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/nota.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    String path = join(await getDatabasesPath(), 'notas.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notas(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            titulo TEXT,
            contenido TEXT,
            fecha TEXT
          )
        ''');
      },
    );
  }

  Future<int> insertNota(Nota nota) async {
    final db = await database;
    return await db.insert('notas', nota.toMap());
  }

  Future<List<Nota>> getNotas() async {
    final db = await database;
    var res = await db.query('notas', orderBy: "id DESC");
    return res.isNotEmpty ? res.map((e) => Nota.fromMap(e)).toList() : [];
  }

  Future<int> updateNota(Nota nota) async {
    final db = await database;
    return await db.update('notas', nota.toMap(), where: "id = ?", whereArgs: [nota.id]);
  }

  Future<int> deleteNota(int id) async {
    final db = await database;
    return await db.delete('notas', where: "id = ?", whereArgs: [id]);
  }
}
