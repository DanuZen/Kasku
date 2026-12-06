import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/env.dart';
import '../models/category_model.dart';
import '../models/transaction_model.dart';

/// Layanan akses REST API Supabase melalui `supabase_flutter`.
class SupabaseService {
  SupabaseService({SupabaseClient? client}) : _clientOverride = client;

  final SupabaseClient? _clientOverride;

  SupabaseClient get _client => _clientOverride ?? Supabase.instance.client;

  /// Menginisialisasi klien Supabase menggunakan konfigurasi dari `.env`.
  static Future<void> initialize() async {
    if (!Env.isConfigured) {
      throw StateError(
        'Konfigurasi Supabase belum diisi. Periksa SUPABASE_URL dan SUPABASE_ANON_KEY di file .env.',
      );
    }
    await Supabase.initialize(
      url: Env.supabaseUrl,
      publishableKey: Env.supabaseAnonKey,
    );
  }

  /// Mengambil seluruh transaksi beserta data kategorinya, terbaru di atas.
  Future<List<TransactionModel>> fetchTransactions() async {
    final List<dynamic> rows = await _client
        .from('transactions')
        .select('*, categories(*)')
        .order('transaction_date', ascending: false)
        .order('created_at', ascending: false);

    return rows
        .whereType<Map<String, dynamic>>()
        .map(TransactionModel.fromJson)
        .toList();
  }

  /// Menambahkan transaksi baru ke Supabase dan mengembalikan data hasil insert.
  Future<TransactionModel> createTransaction(TransactionModel transaction) async {
    final Map<String, dynamic> row = await _client
        .from('transactions')
        .insert(transaction.toJson())
        .select('*, categories(*)')
        .single();

    return TransactionModel.fromJson(row);
  }

  /// Memperbarui transaksi berdasarkan [id] dan mengembalikan data terbaru.
  Future<TransactionModel> updateTransaction(TransactionModel transaction) async {
    final Map<String, dynamic> row = await _client
        .from('transactions')
        .update(transaction.toJson())
        .eq('id', transaction.id)
        .select('*, categories(*)')
        .single();

    return TransactionModel.fromJson(row);
  }

  /// Menghapus transaksi berdasarkan [id].
  Future<void> deleteTransaction(String id) async {
    await _client.from('transactions').delete().eq('id', id);
  }

  /// Mengambil seluruh daftar kategori diurutkan berdasarkan nama.
  Future<List<CategoryModel>> fetchCategories() async {
    final List<dynamic> rows = await _client
        .from('categories')
        .select('*')
        .order('name', ascending: true);

    return rows
        .whereType<Map<String, dynamic>>()
        .map(CategoryModel.fromJson)
        .toList();
  }

  /// Menambahkan kategori baru ke Supabase.
  Future<CategoryModel> createCategory(CategoryModel category) async {
    final Map<String, dynamic> row = await _client
        .from('categories')
        .insert(category.toJson())
        .select('*')
        .single();

    return CategoryModel.fromJson(row);
  }
}
