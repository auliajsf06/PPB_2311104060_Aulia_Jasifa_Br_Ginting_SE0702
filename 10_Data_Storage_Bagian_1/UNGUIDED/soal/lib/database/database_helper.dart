import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/mahasiswa.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('mahasiswa.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(path, version: 1, onCreate: _createDB);
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE mahasiswa (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nama TEXT NOT NULL,
        nim TEXT NOT NULL,
        alamat TEXT NOT NULL,
        hobi TEXT NOT NULL
      )
    ''');
  }

  // Create - Menyimpan data mahasiswa
  Future<int> create(Mahasiswa mahasiswa) async {
    final db = await database;
    return await db.insert('mahasiswa', mahasiswa.toMap());
  }

  // Read - Membaca semua data mahasiswa
  Future<List<Mahasiswa>> readAll() async {
    final db = await database;
    final result = await db.query('mahasiswa', orderBy: 'id DESC');
    return result.map((json) => Mahasiswa.fromMap(json)).toList();
  }

  // Update - Memperbarui data mahasiswa
  Future<int> update(Mahasiswa mahasiswa) async {
    final db = await database;
    return await db.update(
      'mahasiswa',
      mahasiswa.toMap(),
      where: 'id = ?',
      whereArgs: [mahasiswa.id],
    );
  }

  // Delete - Menghapus data mahasiswa
  Future<int> delete(int id) async {
    final db = await database;
    return await db.delete('mahasiswa', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}
