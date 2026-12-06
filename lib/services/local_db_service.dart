import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

import '../models/category_model.dart';
import '../models/transaction_model.dart';

/// Layanan cache lokal berbasis SQLite (`sqflite`) untuk mode offline.
class LocalDbService {
  static const String _dbName = 'kasku.db';
  static const int _dbVersion = 1;
  static const String _transactionsTable = 'transactions_cache';
  static const String _categoriesTable = 'categories_cache';

  Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = p.join(dbPath, _dbName);

    return openDatabase(
      path,
      version: _dbVersion,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_transactionsTable (
            id TEXT PRIMARY KEY,
            title TEXT NOT NULL,
            amount REAL NOT NULL,
            type TEXT NOT NULL,
            category_id TEXT,
            transaction_date TEXT NOT NULL,
            note TEXT,
            created_at TEXT,
            updated_at TEXT,
            category_name TEXT,
            category_icon TEXT,
            category_color TEXT,
            synced_at TEXT NOT NULL
          )
        ''');

        await db.execute('''
          CREATE TABLE $_categoriesTable (
            id TEXT PRIMARY KEY,
            name TEXT NOT NULL,
            icon TEXT NOT NULL,
            color TEXT NOT NULL,
            created_at TEXT
          )
        ''');
      },
    );
  }

  /// Menyimpan daftar transaksi terbaru ke cache (mengganti isi cache lama).
  Future<void> cacheTransactions(List<TransactionModel> transactions) async {
    final db = await database;
    final syncedAt = DateTime.now();

    await db.transaction((txn) async {
      await txn.delete(_transactionsTable);
      for (final item in transactions) {
        await txn.insert(
          _transactionsTable,
          item.toCacheMap(syncedAt: syncedAt),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  /// Mengambil seluruh transaksi dari cache lokal, terbaru di atas.
  Future<List<TransactionModel>> getCachedTransactions() async {
    final db = await database;
    final rows = await db.query(
      _transactionsTable,
      orderBy: 'transaction_date DESC, created_at DESC',
    );
    return rows.map(TransactionModel.fromJson).toList();
  }

  /// Menyisipkan atau memperbarui satu transaksi di cache lokal.
  Future<void> upsertTransaction(TransactionModel transaction) async {
    final db = await database;
    await db.insert(
      _transactionsTable,
      transaction.toCacheMap(syncedAt: DateTime.now()),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Menghapus satu transaksi dari cache lokal.
  Future<void> deleteCachedTransaction(String id) async {
    final db = await database;
    await db.delete(
      _transactionsTable,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Menyimpan daftar kategori ke cache lokal.
  Future<void> cacheCategories(List<CategoryModel> categories) async {
    final db = await database;
    await db.transaction((txn) async {
      await txn.delete(_categoriesTable);
      for (final item in categories) {
        await txn.insert(
          _categoriesTable,
          item.toCacheMap(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }

  /// Mengambil seluruh kategori dari cache lokal.
  Future<List<CategoryModel>> getCachedCategories() async {
    final db = await database;
    final rows = await db.query(_categoriesTable, orderBy: 'name ASC');
    return rows.map(CategoryModel.fromJson).toList();
  }

  /// Menyisipkan satu kategori baru ke cache lokal.
  Future<void> upsertCategory(CategoryModel category) async {
    final db = await database;
    await db.insert(
      _categoriesTable,
      category.toCacheMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
}
