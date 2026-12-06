# Arsitektur & State Management

## 1. Pola
**Provider (ChangeNotifier) + Repository Pattern**. UI tidak pernah memanggil API/DB langsung.

```mermaid
flowchart TD
    UI[Screens / Widgets] -->|context.read / watch| PR[Providers - state & logika bisnis]
    PR --> RP[Repository]
    RP --> API[SupabaseService - REST]
    RP --> LDB[LocalDbService - sqflite]
    PR --> SET[SettingsService - shared_preferences]
```

## 2. Struktur Folder
```
lib/
├── main.dart
├── app.dart                    # MaterialApp, tema, routes
├── config/
│   └── env.dart                # baca SUPABASE_URL & ANON_KEY
├── models/
│   ├── transaction_model.dart
│   └── category_model.dart
├── services/
│   ├── supabase_service.dart   # panggilan REST
│   ├── local_db_service.dart   # sqflite
│   └── settings_service.dart   # shared_preferences
├── repositories/
│   └── transaction_repository.dart
├── providers/
│   ├── transaction_provider.dart
│   ├── category_provider.dart
│   └── theme_provider.dart
├── screens/
│   ├── home_screen.dart
│   ├── transaction_form_screen.dart
│   ├── transaction_detail_screen.dart
│   ├── category_screen.dart
│   └── settings_screen.dart
├── widgets/
│   ├── summary_card.dart
│   ├── transaction_tile.dart
│   ├── loading_view.dart
│   ├── error_view.dart
│   ├── empty_view.dart
│   └── responsive_layout.dart
└── utils/
    ├── formatters.dart         # Rupiah, tanggal
    └── validators.dart
```

## 3. Status State
Setiap provider memiliki enum:
```dart
enum ViewStatus { initial, loading, success, error }
```
Provider menyimpan: `status`, `items`, `errorMessage`, `isOffline`. UI memilih widget berdasarkan `status`.

## 4. Aturan Kode (untuk poin 30%)
1. Widget tidak berisi logika bisnis/akses data.
2. Satu file = satu tanggung jawab.
3. Penamaan: file `snake_case`, kelas `PascalCase`, variabel `camelCase`.
4. Semua panggilan async dibungkus `try/catch`, error diubah jadi pesan ramah.
5. Gunakan `const` di widget statis; jalankan `flutter analyze` sebelum commit.

## 5. Dependensi (`pubspec.yaml`)
```yaml
dependencies:
  flutter:
    sdk: flutter
  provider: ^6.1.2
  supabase_flutter: ^2.5.0
  sqflite: ^2.3.3
  path: ^1.9.0
  shared_preferences: ^2.2.3
  flutter_dotenv: ^5.1.0
  intl: ^0.19.0
  connectivity_plus: ^6.0.3
```
> Versi bisa disesuaikan dengan `flutter pub add <paket>` agar kompatibel dengan SDK Anda.
