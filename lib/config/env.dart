import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Membaca konfigurasi environment dari file `.env`.
class Env {
  const Env._();

  static String get supabaseUrl => dotenv.env['SUPABASE_URL']?.trim() ?? '';

  static String get supabaseAnonKey =>
      dotenv.env['SUPABASE_ANON_KEY']?.trim() ?? '';

  /// Memastikan konfigurasi Supabase tersedia dan bukan nilai placeholder.
  static bool get isConfigured =>
      supabaseUrl.isNotEmpty &&
      supabaseAnonKey.isNotEmpty &&
      !supabaseUrl.contains('your-project-ref') &&
      !supabaseAnonKey.contains('your-anon-key');
}
