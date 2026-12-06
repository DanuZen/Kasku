import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:kasku/app.dart';
import 'package:kasku/providers/category_provider.dart';
import 'package:kasku/providers/theme_provider.dart';
import 'package:kasku/providers/transaction_provider.dart';
import 'package:kasku/repositories/transaction_repository.dart';
import 'package:kasku/services/local_db_service.dart';
import 'package:kasku/services/settings_service.dart';
import 'package:kasku/services/supabase_service.dart';
import 'package:kasku/utils/validators.dart';

void main() {
  testWidgets('KasKuApp menampilkan layar Beranda', (tester) async {
    final repository = TransactionRepository(
      supabaseService: SupabaseService(),
      localDbService: LocalDbService(),
    );
    final settings = SettingsService();

    await tester.pumpWidget(
      MultiProvider(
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
      ),
    );

    expect(find.text('Beranda'), findsOneWidget);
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
  });
}
