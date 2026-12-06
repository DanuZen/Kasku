import 'package:flutter/foundation.dart';

import '../models/category_model.dart';
import '../repositories/transaction_repository.dart';
import 'transaction_provider.dart';

export 'transaction_provider.dart' show ViewStatus;

/// Provider pengelola state daftar kategori dan penambahan kategori baru.
class CategoryProvider extends ChangeNotifier {
  CategoryProvider({required TransactionRepository repository})
      : _repository = repository;

  final TransactionRepository _repository;

  ViewStatus _status = ViewStatus.initial;
  List<CategoryModel> _items = [];
  String? _errorMessage;
  bool _isOffline = false;
  bool _isSubmitting = false;

  ViewStatus get status => _status;
  List<CategoryModel> get items => List.unmodifiable(_items);
  String? get errorMessage => _errorMessage;
  bool get isOffline => _isOffline;
  bool get isSubmitting => _isSubmitting;

  /// Mengambil daftar kategori dari Supabase dengan fallback cache lokal.
  Future<void> fetchCategories() async {
    _status = ViewStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.getCategories();
      _items = result.items;
      _isOffline = result.isOffline;
      _status = ViewStatus.success;
    } on RepositoryException catch (e) {
      _errorMessage = e.message;
      _status = ViewStatus.error;
    } catch (_) {
      _errorMessage = 'Gagal memuat kategori. Silakan coba lagi.';
      _status = ViewStatus.error;
    }
    notifyListeners();
  }

  /// Menambahkan kategori baru.
  Future<bool> addCategory(CategoryModel category) async {
    _isSubmitting = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final created = await _repository.createCategory(category);
      _items = [..._items, created]
        ..sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
      _isOffline = false;
      _status = ViewStatus.success;
      return true;
    } on RepositoryException catch (e) {
      _errorMessage = e.message;
      return false;
    } catch (_) {
      _errorMessage = 'Gagal menambahkan kategori. Silakan coba lagi.';
      return false;
    } finally {
      _isSubmitting = false;
      notifyListeners();
    }
  }
}
