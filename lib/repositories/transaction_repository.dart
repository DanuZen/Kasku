import 'dart:async';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

import '../models/category_model.dart';
import '../models/transaction_model.dart';
import '../services/local_db_service.dart';
import '../services/supabase_service.dart';

/// Hasil pengambilan data beserta penanda apakah berasal dari cache offline.
class FetchResult<T> {
  const FetchResult({required this.items, required this.isOffline});

  final List<T> items;
  final bool isOffline;
}

/// Pengecualian khusus repository dengan pesan ramah bahasa Indonesia.
class RepositoryException implements Exception {
  const RepositoryException(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Repository yang menggabungkan `SupabaseService` (remote) dan `LocalDbService` (cache).
class TransactionRepository {
  TransactionRepository({
    required SupabaseService supabaseService,
    required LocalDbService localDbService,
    Connectivity? connectivity,
  })  : _supabase = supabaseService,
        _localDb = localDbService,
        _connectivity = connectivity ?? Connectivity();

  final SupabaseService _supabase;
  final LocalDbService _localDb;
  final Connectivity _connectivity;

  Future<bool> _hasConnection() async {
    try {
      final results = await _connectivity.checkConnectivity();
      return results.any((r) => r != ConnectivityResult.none);
    } catch (_) {
      return true;
    }
  }

  /// Mengambil daftar transaksi. Jika offline atau gagal, fallback ke cache sqflite.
  Future<FetchResult<TransactionModel>> getTransactions() async {
    final online = await _hasConnection();
    if (online) {
      try {
        final remote = await _supabase
            .fetchTransactions()
            .timeout(const Duration(seconds: 12));
        await _localDb.cacheTransactions(remote);
        return FetchResult(items: remote, isOffline: false);
      } on TimeoutException {
        return _fallbackTransactions(
          'Koneksi ke server habis waktu. Periksa jaringan Anda.',
        );
      } on SocketException {
        return _fallbackTransactions(
          'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.',
        );
      } catch (e) {
        return _fallbackTransactions(_friendlyError(e));
      }
    }

    return _fallbackTransactions(
      'Anda sedang offline dan belum ada data tersimpan.',
    );
  }

  Future<FetchResult<TransactionModel>> _fallbackTransactions(
    String emptyMessage,
  ) async {
    final cached = await _localDb.getCachedTransactions();
    if (cached.isNotEmpty) {
      return FetchResult(items: cached, isOffline: true);
    }
    throw RepositoryException(emptyMessage);
  }

  /// Menambahkan transaksi baru ke Supabase lalu memperbarui cache lokal.
  Future<TransactionModel> createTransaction(TransactionModel transaction) async {
    if (!await _hasConnection()) {
      throw const RepositoryException(
        'Tidak ada koneksi internet. Sambungkan jaringan untuk menambah transaksi.',
      );
    }
    try {
      final created = await _supabase
          .createTransaction(transaction)
          .timeout(const Duration(seconds: 12));
      await _localDb.upsertTransaction(created);
      return created;
    } on TimeoutException {
      throw const RepositoryException(
        'Waktu koneksi habis saat menyimpan transaksi. Coba lagi.',
      );
    } on SocketException {
      throw const RepositoryException(
        'Gagal terhubung ke server. Periksa koneksi internet Anda.',
      );
    } catch (e) {
      throw RepositoryException(_friendlyError(e));
    }
  }

  /// Memperbarui transaksi di Supabase lalu menyinkronkan ke cache lokal.
  Future<TransactionModel> updateTransaction(TransactionModel transaction) async {
    if (!await _hasConnection()) {
      throw const RepositoryException(
        'Tidak ada koneksi internet. Sambungkan jaringan untuk mengubah transaksi.',
      );
    }
    try {
      final updated = await _supabase
          .updateTransaction(transaction)
          .timeout(const Duration(seconds: 12));
      await _localDb.upsertTransaction(updated);
      return updated;
    } on TimeoutException {
      throw const RepositoryException(
        'Waktu koneksi habis saat memperbarui transaksi. Coba lagi.',
      );
    } on SocketException {
      throw const RepositoryException(
        'Gagal terhubung ke server. Periksa koneksi internet Anda.',
      );
    } catch (e) {
      throw RepositoryException(_friendlyError(e));
    }
  }

  /// Menghapus transaksi di Supabase lalu menghapusnya dari cache lokal.
  Future<void> deleteTransaction(String id) async {
    if (!await _hasConnection()) {
      throw const RepositoryException(
        'Tidak ada koneksi internet. Sambungkan jaringan untuk menghapus transaksi.',
      );
    }
    try {
      await _supabase
          .deleteTransaction(id)
          .timeout(const Duration(seconds: 12));
      await _localDb.deleteCachedTransaction(id);
    } on TimeoutException {
      throw const RepositoryException(
        'Waktu koneksi habis saat menghapus transaksi. Coba lagi.',
      );
    } on SocketException {
      throw const RepositoryException(
        'Gagal terhubung ke server. Periksa koneksi internet Anda.',
      );
    } catch (e) {
      throw RepositoryException(_friendlyError(e));
    }
  }

  /// Mengambil daftar kategori. Jika offline/gagal, fallback ke cache sqflite.
  Future<FetchResult<CategoryModel>> getCategories() async {
    final online = await _hasConnection();
    if (online) {
      try {
        final remote = await _supabase
            .fetchCategories()
            .timeout(const Duration(seconds: 12));
        await _localDb.cacheCategories(remote);
        return FetchResult(items: remote, isOffline: false);
      } catch (e) {
        final cached = await _localDb.getCachedCategories();
        if (cached.isNotEmpty) {
          return FetchResult(items: cached, isOffline: true);
        }
        throw RepositoryException(_friendlyError(e));
      }
    }

    final cached = await _localDb.getCachedCategories();
    if (cached.isNotEmpty) {
      return FetchResult(items: cached, isOffline: true);
    }
    throw const RepositoryException(
      'Tidak ada koneksi internet untuk memuat kategori.',
    );
  }

  /// Menambahkan kategori baru ke Supabase dan cache lokal.
  Future<CategoryModel> createCategory(CategoryModel category) async {
    if (!await _hasConnection()) {
      throw const RepositoryException(
        'Tidak ada koneksi internet. Sambungkan jaringan untuk menambah kategori.',
      );
    }
    try {
      final created = await _supabase
          .createCategory(category)
          .timeout(const Duration(seconds: 12));
      await _localDb.upsertCategory(created);
      return created;
    } on TimeoutException {
      throw const RepositoryException(
        'Waktu koneksi habis saat menambah kategori. Coba lagi.',
      );
    } on SocketException {
      throw const RepositoryException(
        'Gagal terhubung ke server. Periksa koneksi internet Anda.',
      );
    } catch (e) {
      final raw = e.toString().toLowerCase();
      if (raw.contains('duplicate') || raw.contains('unique')) {
        throw const RepositoryException('Nama kategori sudah ada.');
      }
      throw RepositoryException(_friendlyError(e));
    }
  }

  String _friendlyError(Object error) {
    if (error is RepositoryException) return error.message;
    final msg = error.toString().toLowerCase();
    if (msg.contains('socketexception') || msg.contains('failed host lookup')) {
      return 'Gagal terhubung ke server. Periksa koneksi internet Anda.';
    }
    if (msg.contains('jwt') || msg.contains('apikey') || msg.contains('401')) {
      return 'Konfigurasi kunci Supabase tidak valid. Periksa file .env.';
    }
    return 'Terjadi kesalahan saat memproses data. Silakan coba lagi.';
  }
}
