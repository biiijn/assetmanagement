import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../model/asset.dart';


class AssetDatabase {
  static final AssetDatabase instance = AssetDatabase._init();
  static Database? _database;

  AssetDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'assets.db');

    _database = await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
    return _database!;
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE assets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        type TEXT NOT NULL,
        isAvailable INTEGER NOT NULL
      )
    ''');
  }

  Future<int> insertAsset(Asset asset) async {
    final db = await instance.database;
    return await db.insert('assets', asset.toMap());
  }

  Future<List<Asset>> getAllAssets() async {
    final db = await instance.database;
    final result = await db.query('assets');
    return result.map((json) => Asset.fromMap(json)).toList();
  }

  Future close() async {
    final db = await instance.database;
    db.close();
  }
}
