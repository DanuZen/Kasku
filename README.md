# KasKu – Pencatat Pengeluaran

Aplikasi mobile Flutter untuk mencatat pemasukan dan pengeluaran harian.
Proyek Akhir Mata Kuliah **Pemrograman Sistem Bergerak** – Informatika, Fakultas Teknik, Universitas Negeri Padang. Dosen pengampu: Dr. Resmi Darni, S.Kom., M.Kom.

## Deskripsi & Target Pengguna
KasKu membantu mahasiswa dan pekerja muda mencatat transaksi harian, mengelompokkannya per kategori, dan melihat saldo secara cepat. Data tersimpan di Supabase dan di-cache lokal sehingga tetap terbaca saat offline.

## Fitur
- CRUD transaksi (Create, Read, Update, Delete) via Supabase REST API
- Ringkasan pemasukan, pengeluaran, dan saldo
- Filter per kategori dan bulan
- Cache lokal (sqflite) dan pengaturan tema (shared_preferences)
- Loading, error, dan empty state; UI responsif

## Teknologi
Flutter • Provider • Supabase • sqflite • shared_preferences

## Anggota Kelompok & Pembagian Peran
| Nama | NIM | Peran / Tugas |
|---|---|---|
| Wira Fikri Ramadanu | 23343023 | Perancangan, pengembangan, pengujian, dokumentasi |

## Arsitektur
UI (screens/widgets) → Provider → Repository → Supabase Service / Local DB.
Detail: [`docs/06-ARCHITECTURE.md`](docs/06-ARCHITECTURE.md)

## Panduan Setup
**Prasyarat:** Flutter SDK (stable), Android Studio/VS Code, emulator atau perangkat Android, akun Supabase.

1. Clone repo
   ```bash
   git clone https://github.com/<username>/kasku.git
   cd kasku
   ```
2. Buat project di [supabase.com](https://supabase.com), buka **SQL Editor**, jalankan isi `supabase/schema.sql`.
3. Salin `.env.example` menjadi `.env`, isi:
   ```
   SUPABASE_URL=https://<project-ref>.supabase.co
   SUPABASE_ANON_KEY=<anon-key>
   ```
   (Ada di Supabase: Project Settings → API)
4. Install dependensi
   ```bash
   flutter pub get
   ```
5. Jalankan
   ```bash
   flutter run
   ```

## Dokumentasi
| Dokumen | Isi |
|---|---|
| [PRD](docs/01-PRD.md) | Kebutuhan produk |
| [Traceability](docs/02-REQUIREMENTS-TRACEABILITY.md) | Pemetaan perintah tugas |
| [Workflow](docs/03-WORKFLOW.md) | Use case & alur |
| [ERD](docs/04-ERD-DATABASE.md) | Skema database |
| [Tasks](docs/05-TASKS.md) | Daftar tugas |
| [Architecture](docs/06-ARCHITECTURE.md) | State management & folder |
| [Testing](docs/07-TESTING-CHECKLIST.md) | Skenario uji |

## Tautan
- Video demo: (isi link)
- Laporan PDF: (isi link/berkas)
