import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kasku/models/category_model.dart';
import 'package:kasku/models/transaction_model.dart';
import 'package:kasku/providers/theme_provider.dart';
import 'package:kasku/providers/transaction_provider.dart';
import 'package:kasku/repositories/transaction_repository.dart';
import 'package:kasku/services/local_db_service.dart';
import 'package:kasku/services/settings_service.dart';
import 'package:kasku/services/supabase_service.dart';

class _FakeTransactionRepository extends TransactionRepository {
  _FakeTransactionRepository()
      : super(
          supabaseService: SupabaseService(),
          localDbService: LocalDbService(),
        );

  bool simulateOffline = false;
  bool simulateEmptyCacheError = false;
  List<TransactionModel> fakeData = [];

  @override
  Future<FetchResult<TransactionModel>> getTransactions() async {
    if (simulateEmptyCacheError) {
      throw const RepositoryException(
        'Anda sedang offline dan belum ada data tersimpan.',
      );
    }
    return FetchResult(items: fakeData, isOffline: simulateOffline);
  }
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  group('TransactionProvider', () {
    test('menghitung saldo, pemasukan, pengeluaran, dan filter dengan benar',
        () async {
      final repo = _FakeTransactionRepository()
        ..fakeData = [
          TransactionModel(
            id: '1',
            title: 'Gaji Bulanan',
            amount: 3000000,
            type: TransactionType.income,
            categoryId: 'cat-gaji',
            transactionDate: DateTime(2026, 12, 1),
          ),
          TransactionModel(
            id: '2',
            title: 'Makan Siang',
            amount: 25000,
            type: TransactionType.expense,
            categoryId: 'cat-makan',
            transactionDate: DateTime(2026, 12, 5),
          ),
          TransactionModel(
            id: '3',
            title: 'Beli Buku',
            amount: 75000,
            type: TransactionType.expense,
            categoryId: 'cat-edu',
            transactionDate: DateTime(2026, 11, 20),
          ),
        ];

      final settings = SettingsService();
      final provider = TransactionProvider(
        repository: repo,
        settingsService: settings,
      );

      await provider.fetchTransactions();

      expect(provider.status, ViewStatus.success);
      expect(provider.isOffline, isFalse);
      expect(provider.totalIncome, 3000000);
      expect(provider.totalExpense, 100000);
      expect(provider.balance, 2900000);

      await provider.setCategoryFilter('cat-makan');
      expect(provider.items.length, 1);
      expect(provider.items.first.title, 'Makan Siang');
      expect(await settings.getLastFilterCategory(), 'cat-makan');

      await provider.clearFilters();
      await provider.setMonthFilter('2026-11');
      expect(provider.items.length, 1);
      expect(provider.items.first.title, 'Beli Buku');
      expect(await settings.getLastFilterMonth(), '2026-11');
    });

    test('menandai mode offline saat data berasal dari cache lokal', () async {
      final repo = _FakeTransactionRepository()
        ..simulateOffline = true
        ..fakeData = [
          TransactionModel(
            id: '1',
            title: 'Cache Transaksi',
            amount: 50000,
            type: TransactionType.expense,
            transactionDate: DateTime(2026, 12, 6),
          ),
        ];

      final provider = TransactionProvider(
        repository: repo,
        settingsService: SettingsService(),
      );

      await provider.fetchTransactions();

      expect(provider.status, ViewStatus.success);
      expect(provider.isOffline, isTrue);
      expect(provider.items.length, 1);
    });

    test('mengubah status ke error jika offline dan cache kosong', () async {
      final repo = _FakeTransactionRepository()
        ..simulateEmptyCacheError = true;

      final provider = TransactionProvider(
        repository: repo,
        settingsService: SettingsService(),
      );

      await provider.fetchTransactions();

      expect(provider.status, ViewStatus.error);
      expect(provider.errorMessage, isNotNull);
    });
  });

  group('ThemeProvider', () {
    test('menyimpan dan memuat mode tema via shared_preferences', () async {
      final settings = SettingsService();
      final themeProvider = ThemeProvider(settingsService: settings);

      await themeProvider.setThemeMode(ThemeMode.dark);
      expect(themeProvider.themeMode, ThemeMode.dark);

      final reloaded = ThemeProvider(settingsService: settings);
      await reloaded.loadTheme();
      expect(reloaded.themeMode, ThemeMode.dark);
    });
  });

  group('CategoryModel', () {
    test('fromJson dan toJson memetakan field dengan benar', () {
      final model = CategoryModel.fromJson({
        'id': 'c1',
        'name': 'Makanan',
        'icon': 'restaurant',
        'color': '#FF7043',
      });
      expect(model.name, 'Makanan');
      expect(model.toJson()['icon'], 'restaurant');
    });
  });
}
