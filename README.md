# KasKu – Pencatat Pemasukan & Pengeluaran

Aplikasi mobile Flutter (Android) untuk mencatat pemasukan dan pengeluaran harian secara cepat, terstruktur per kategori, dan terhubung ke backend Supabase dengan dukungan mode offline.  
Proyek Akhir Mata Kuliah **Pemrograman Sistem Bergerak** — Program Studi Informatika, Fakultas Teknik, Universitas Negeri Padang.  
Dosen pengampu: **Dr. Resmi Darni, S.Kom., M.Kom.**

## Deskripsi & Target Pengguna
KasKu membantu mahasiswa dan pekerja muda mencatat keuangan harian dalam hitungan detik, memantau total pemasukan, pengeluaran, serta saldo saat ini secara langsung. Seluruh transaksi disimpan di cloud (Supabase PostgreSQL/REST) dan di-cache secara lokal menggunakan SQLite (`sqflite`) sehingga riwayat tetap dapat dibaca saat perangkat offline.

## Fitur Utama
- **Ringkasan Saldo & Daftar Transaksi:** Menampilkan saldo bersih, total pemasukan, total pengeluaran, serta daftar transaksi terbaru dengan *pull-to-refresh*.
- **CRUD Transaksi Penuh:** Tambah, lihat detail, ubah, dan hapus transaksi (dengan dialog konfirmasi) melalui Supabase REST API.
- **Validasi Input:** Judul wajib diisi, nominal harus angka lebih besar dari 0, kategori dan tanggal wajib dipilih.
- **Kategori & Filter:** Daftar kategori dengan ikon dan warna, tambah kategori baru, serta filter daftar transaksi berdasarkan kategori dan bulan (tersimpan otomatis).
- **Mode Offline & Cache Lokal:** Fallback otomatis ke cache SQLite (`sqflite`) saat koneksi terputus disertai banner *"Mode offline — menampilkan data cache lokal"*.
- **Pengaturan Tema:** Mode Terang, Mode Gelap, atau Ikuti Sistem yang tersimpan melalui `shared_preferences`.
- **UI/UX Responsif:** Mendukung layar portrait maupun landscape/tablet tanpa overflow, lengkap dengan *loading state*, *empty state*, *error state* + tombol *"Coba lagi"*, dan *SnackBar* umpan balik.

## Teknologi
- **Framework:** Flutter (Channel stable 3.41.9, Dart 3.11.5)
- **State Management:** `provider` (`ChangeNotifier`) + Repository Pattern
- **Backend / REST API:** Supabase (`supabase_flutter`)
- **Penyimpanan Lokal:** `sqflite` (cache transaksi & kategori), `shared_preferences` (tema & filter terakhir)
- **Utilitas:** `flutter_dotenv`, `intl` (format Rupiah & tanggal `id_ID`), `connectivity_plus`

## Pengembang (Individu)
| Nama | NIM | Peran |
|---|---|---|
| Wira Fikri Ramadanu | 23343023 | Perancangan, implementasi (UI, state management, backend, cache lokal), pengujian, dan dokumentasi |

## Arsitektur
Aplikasi menerapkan pola **UI → Provider → Repository → Service**. Widget tidak pernah memanggil Supabase atau SQLite secara langsung.

```
lib/
├── main.dart
├── app.dart
├── config/env.dart
├── models/          (category_model.dart, transaction_model.dart)
├── providers/       (category_provider.dart, theme_provider.dart, transaction_provider.dart)
├── repositories/    (transaction_repository.dart)
├── routes/          (app_routes.dart)
├── screens/         (home, transaction_form, transaction_detail, category, settings)
├── services/        (supabase_service.dart, local_db_service.dart, settings_service.dart)
├── utils/           (formatters.dart, validators.dart)
└── widgets/         (summary_card, transaction_tile, loading_view, error_view, empty_view, responsive_layout)
```
Detail arsitektur: [`docs/06-ARCHITECTURE.md`](docs/06-ARCHITECTURE.md)

## Panduan Setup & Menjalankan
**Prasyarat:** Flutter SDK (stable), Android SDK / Emulator Android (atau perangkat Android dengan USB Debugging), dan akun Supabase.

1. **Clone repository**
   ```bash
   git clone https://github.com/DanuZen/Kasku.git
   cd Kasku
   ```
2. **Siapkan database Supabase**
   - Buat project baru di [supabase.com](https://supabase.com).
   - Buka **SQL Editor → New query**, tempel seluruh isi [`supabase/schema.sql`](supabase/schema.sql), lalu klik **Run**.
3. **Konfigurasi file `.env`**
   - Salin `.env.example` menjadi `.env`.
   - Isi dengan **Project URL** dan **anon / publishable key** dari *Project Settings → API* di Supabase:
     ```env
     SUPABASE_URL=https://<project-ref>.supabase.co
     SUPABASE_ANON_KEY=<anon-or-publishable-key>
     ```
   - Pastikan file `.env` tidak di-commit (sudah terdaftar di `.gitignore`).
4. **Install dependensi & jalankan**
   ```bash
   flutter pub get
   flutter run
   ```
5. **Menjalankan analisis & pengujian**
   ```bash
   flutter analyze
   flutter test
   ```

## Dokumentasi Proyek
| Dokumen | Isi |
|---|---|
| [PRD](docs/01-PRD.md) | Kebutuhan produk |
| [Traceability](docs/02-REQUIREMENTS-TRACEABILITY.md) | Pemetaan perintah tugas |
| [Workflow](docs/03-WORKFLOW.md) | Use case & alur data |
| [ERD](docs/04-ERD-DATABASE.md) | Skema database & cache lokal |
| [Tasks](docs/05-TASKS.md) | Daftar tugas |
| [Architecture](docs/06-ARCHITECTURE.md) | State management & struktur folder |
| [Testing](docs/07-TESTING-CHECKLIST.md) | Hasil pengujian manual (TC-01 s/d TC-14) |

## Tautan Luaran
- Repository: https://github.com/DanuZen/Kasku
- Video demo: https://youtu.be/7Kt2kUweBvU?si=Yl3BUjsPfYf8hJD6
- Laporan PDF: *(isi setelah ekspor dari `report/Laporan_KasKu_Template_UNP.docx`)*
