import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/barang.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('barang.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE barang (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT,
        harga INTEGER
      )
    ''');
  }

  // CREATE
  Future<int> insertBarang(Barang barang) async {
    final db = await instance.database;
    return await db.insert('barang', barang.toMap());
  }

  // READ
  Future<List<Barang>> getAllBarang() async {
    final db = await instance.database;
    final result = await db.query('barang');

    return result.map((json) => Barang.fromMap(json)).toList();
  }

  // UPDATE
  Future<int> updateBarang(Barang barang) async {
    final db = await instance.database;
    return await db.update(
      'barang',
      barang.toMap(),
      where: 'id = ?',
      whereArgs: [barang.id],
    );
  }

  // DELETE
  Future<int> deleteBarang(int id) async {
    final db = await instance.database;
    return await db.delete(
      'barang',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}