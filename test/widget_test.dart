import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:kasku/app.dart';
import 'package:kasku/models/category_model.dart';
import 'package:kasku/models/transaction_model.dart';
import 'package:kasku/providers/category_provider.dart';
import 'package:kasku/providers/theme_provider.dart';
import 'package:kasku/providers/transaction_provider.dart';
import 'package:kasku/repositories/transaction_repository.dart';
import 'package:kasku/services/local_db_service.dart';
import 'package:kasku/services/settings_service.dart';
import 'package:kasku/services/supabase_service.dart';
import 'package:kasku/utils/validators.dart';

class _MockRepository extends TransactionRepository {
  _MockRepository()
      : super(
          supabaseService: SupabaseService(),
          localDbService: LocalDbService(),
        );

  @override
  Future<FetchResult<TransactionModel>> getTransactions() async {
    return FetchResult(
      items: [
        TransactionModel(
          id: 't1',
          title: 'Makan Siang',
          amount: 25000,
          type: TransactionType.expense,
          categoryId: 'c1',
          categoryName: 'Makanan',
          categoryIcon: 'restaurant',
          categoryColor: '#FF7043',
          transactionDate: DateTime(2026, 12, 6),
        ),
      ],
      isOffline: false,
    );
  }

  @override
  Future<FetchResult<CategoryModel>> getCategories() async {
    return const FetchResult(
      items: [
        CategoryModel(
          id: 'c1',
          name: 'Makanan',
          icon: 'restaurant',
          color: '#FF7043',
        ),
      ],
      isOffline: false,
    );
  }
}

Widget _buildTestApp({TransactionRepository? repo}) {
  final repository = repo ?? _MockRepository();
  final settings = SettingsService();
  return MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (_) => ThemeProvider(settingsService: settings),
      ),
      ChangeNotifierProvider(
        create: (_) => CategoryProvider(repository: repository),
      ),
      ChangeNotifierProvider(
        create: (_) => TransactionProvider(
          repository: repository,
          settingsService: settings,
        ),
      ),
    ],
    child: const KasKuApp(),
  );
}

void main() {
  setUpAll(() async {
    await initializeDateFormatting('id_ID');
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('KasKuApp menampilkan Beranda dan dapat navigasi antar layar',
      (tester) async {
    await tester.pumpWidget(_buildTestApp());
    await tester.pumpAndSettle();

    expect(find.text('KasKu'), findsOneWidget);
    expect(find.text('Makan Siang'), findsOneWidget);

    // Navigasi ke Kategori lalu kembali
    await tester.tap(find.byTooltip('Kategori'));
    await tester.pumpAndSettle();
    expect(find.text('Makanan'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Navigasi ke Pengaturan lalu ganti tema ke Gelap
    await tester.tap(find.byTooltip('Pengaturan'));
    await tester.pumpAndSettle();
    expect(find.text('Mode Gelap'), findsOneWidget);
    await tester.tap(find.text('Mode Gelap'));
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Navigasi ke Form Tambah dan uji validasi kosong
    await tester.tap(find.text('Tambah'));
    await tester.pumpAndSettle();
    expect(find.text('Tambah Transaksi'), findsOneWidget);
    await tester.tap(find.text('Simpan Transaksi'));
    await tester.pumpAndSettle();
    expect(find.text('Judul transaksi wajib diisi'), findsOneWidget);
    expect(find.text('Nominal wajib diisi'), findsOneWidget);
  });

  testWidgets('HomeScreen tampil tanpa overflow di mode landscape',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 720);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(_buildTestApp());
    await tester.pumpAndSettle();

    expect(find.text('Saldo Saat Ini'), findsOneWidget);
    expect(find.text('Makan Siang'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  group('Validators', () {
    test('menolak judul kosong dan menerima judul valid', () {
      expect(Validators.title(''), isNotNull);
      expect(Validators.title('   '), isNotNull);
      expect(Validators.title('Makan Siang'), isNull);
    });

    test('menolak nominal <= 0 atau non-angka', () {
      expect(Validators.amount(''), isNotNull);
      expect(Validators.amount('0'), isNotNull);
      expect(Validators.amount('-5000'), isNotNull);
      expect(Validators.amount('abc'), isNotNull);
      expect(Validators.amount('15000'), isNull);
    });

    test('menolak nama kategori kosong', () {
      expect(Validators.categoryName(''), isNotNull);
      expect(Validators.categoryName('Kesehatan'), isNull);
    });
  });
}
