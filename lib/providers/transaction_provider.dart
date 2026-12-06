import 'package:flutter/foundation.dart';

import '../models/transaction_model.dart';
import '../repositories/transaction_repository.dart';
import '../services/settings_service.dart';
import '../utils/formatters.dart';

/// Status tampilan standar untuk seluruh provider.
enum ViewStatus { initial, loading, success, error }

/// Provider pengelola state transaksi, ringkasan saldo, dan filter tersimpan.
class TransactionProvider extends ChangeNotifier {
  TransactionProvider({
    required TransactionRepository repository,
    required SettingsService settingsService,
  })  : _repository = repository,
        _settings = settingsService;

  final TransactionRepository _repository;
  final SettingsService _settings;

  ViewStatus _status = ViewStatus.initial;
  List<TransactionModel> _allItems = [];
  String? _errorMessage;
  bool _isOffline = false;
  bool _isSubmitting = false;

  String? _selectedCategoryId;
  String? _selectedMonthKey;

  ViewStatus get status => _status;
  List<TransactionModel> get allItems => List.unmodifiable(_allItems);
  String? get errorMessage => _errorMessage;
  bool get isOffline => _isOffline;
  bool get isSubmitting => _isSubmitting;
  String? get selectedCategoryId => _selectedCategoryId;
  String? get selectedMonthKey => _selectedMonthKey;

  /// Daftar transaksi setelah diterapkan filter kategori dan bulan.
  List<TransactionModel> get items {
    return _allItems.where((tx) {
      if (_selectedCategoryId != null &&
          _selectedCategoryId!.isNotEmpty &&
          tx.categoryId != _selectedCategoryId) {
        return false;
      }
      if (_selectedMonthKey != null &&
          _selectedMonthKey!.isNotEmpty &&
          Formatters.monthKey(tx.transactionDate) != _selectedMonthKey) {
        return false;
      }
      return true;
    }).toList();
  }

  /// Daftar kunci bulan (`yyyy-MM`) unik yang tersedia dari seluruh transaksi.
  List<String> get availableMonths {
    final months = _allItems
        .map((tx) => Formatters.monthKey(tx.transactionDate))
        .toSet()
        .toList();
    months.sort((a, b) => b.compareTo(a));
    return months;
  }

  double get totalIncome => items
      .where((tx) => tx.type == TransactionType.income)
      .fold(0.0, (sum, tx) => sum + tx.amount);

  double get totalExpense => items
      .where((tx) => tx.type == TransactionType.expense)
      .fold(0.0, (sum, tx) => sum + tx.amount);

  double get balance => totalIncome - totalExpense;

  /// Memuat preferensi filter terakhir dari `shared_preferences`.
  Future<void> loadSavedFilters() async {
    try {
      _selectedCategoryId = await _settings.getLastFilterCategory();
      _selectedMonthKey = await _settings.getLastFilterMonth();
      notifyListeners();
    } catch (_) {
      // Abaikan jika gagal membaca preferensi filter.
    }
  }

  /// Mengambil daftar transaksi dari Supabase dengan fallback cache lokal.
  Future<void> fetchTransactions() async {
    _status = ViewStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.getTransactions();
      _allItems = result.items;
      _isOffline = result.isOffline;
      _status = ViewStatus.success;
    } on RepositoryException catch (e) {
      _errorMessage = e.message;
      _status = ViewStatus.error;
    } catch (_) {
      _errorMessage = 'Gagal memuat transaksi. Silakan coba lagi.';
      _status = ViewStatus.error;
    }
    notifyListeners();
  }

  /// Menambahkan transaksi baru dan memperbarui daftar di state.
  Future<bool> addTransaction(TransactionModel transaction) async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final created = await _repository.createTransaction(transaction);
      _allItems = [created, ..._allItems];
      _sortAllItems();
      _isOffline = false;
      _status = ViewStatus.success;
      return true;
    } on RepositoryException catch (e) {
      _errorMessage = e.message;
      return false;
    } catch (_) {
      _errorMessage = 'Gagal menyimpan transaksi. Silakan coba lagi.';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  /// Memperbarui transaksi yang sudah ada.
  Future<bool> updateTransaction(TransactionModel transaction) async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final updated = await _repository.updateTransaction(transaction);
      _allItems = _allItems
          .map((item) => item.id == updated.id ? updated : item)
          .toList();
      _sortAllItems();
      _isOffline = false;
      _status = ViewStatus.success;
      return true;
    } on RepositoryException catch (e) {
      _errorMessage = e.message;
      return false;
    } catch (_) {
      _errorMessage = 'Gagal memperbarui transaksi. Silakan coba lagi.';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  /// Menghapus transaksi berdasarkan [id].
  Future<bool> deleteTransaction(String id) async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _repository.deleteTransaction(id);
      _allItems = _allItems.where((item) => item.id != id).toList();
      _isOffline = false;
      _status = ViewStatus.success;
      return true;
    } on RepositoryException catch (e) {
      _errorMessage = e.message;
      return false;
    } catch (_) {
      _errorMessage = 'Gagal menghapus transaksi. Silakan coba lagi.';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }

  /// Mengubah filter kategori dan menyimpannya ke `shared_preferences`.
  Future<void> setCategoryFilter(String? categoryId) async {
    _selectedCategoryId = categoryId;
    notifyListeners();
    await _settings.setLastFilterCategory(categoryId);
  }

  /// Mengubah filter bulan (`yyyy-MM`) dan menyimpannya ke `shared_preferences`.
  Future<void> setMonthFilter(String? monthKey) async {
    _selectedMonthKey = monthKey;
    notifyListeners();
    await _settings.setLastFilterMonth(monthKey);
  }

  /// Menghapus seluruh filter aktif.
  Future<void> clearFilters() async {
    _selectedCategoryId = null;
    _selectedMonthKey = null;
    notifyListeners();
    await _settings.setLastFilterCategory(null);
    await _settings.setLastFilterMonth(null);
  }

  /// Mencari transaksi berdasarkan [id] dari daftar state saat ini.
  TransactionModel? findById(String id) {
    for (final item in _allItems) {
      if (item.id == id) return item;
    }
    return null;
  }

  void _sortAllItems() {
    _allItems.sort((a, b) {
      final dateCmp = b.transactionDate.compareTo(a.transactionDate);
      if (dateCmp != 0) return dateCmp;
      final aCreated = a.createdAt ?? a.transactionDate;
      final bCreated = b.createdAt ?? b.transactionDate;
      return bCreated.compareTo(aCreated);
    });
  }
}
