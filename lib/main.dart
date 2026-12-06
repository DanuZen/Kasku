import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:provider/provider.dart';

import 'app.dart';
import 'providers/category_provider.dart';
import 'providers/theme_provider.dart';
import 'providers/transaction_provider.dart';
import 'repositories/transaction_repository.dart';
import 'services/local_db_service.dart';
import 'services/settings_service.dart';
import 'services/supabase_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID');

  try {
    await dotenv.load(fileName: '.env');
    await SupabaseService.initialize();
  } catch (_) {
    // Jika gagal inisialisasi, error akan ditangani saat request pertama.
  }

  final supabaseService = SupabaseService();
  final localDbService = LocalDbService();
  final settingsService = SettingsService();
  final repository = TransactionRepository(
    supabaseService: supabaseService,
    localDbService: localDbService,
  );

  final themeProvider = ThemeProvider(settingsService: settingsService);
  await themeProvider.loadTheme();

  final transactionProvider = TransactionProvider(
    repository: repository,
    settingsService: settingsService,
  );
  await transactionProvider.loadSavedFilters();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider<ThemeProvider>.value(value: themeProvider),
        ChangeNotifierProvider<CategoryProvider>(
          create: (_) => CategoryProvider(repository: repository),
        ),
        ChangeNotifierProvider<TransactionProvider>.value(
          value: transactionProvider,
        ),
      ],
      child: const KasKuApp(),
    ),
  );
}
