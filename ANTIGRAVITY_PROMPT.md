# Prompt Inisiasi Proyek untuk Antigravity

Cara pakai:
1. Buka folder proyek ini (berisi `docs/`, `supabase/`, `report/`, `README.md`) di Antigravity.
2. (Opsional) Lampirkan foto/screenshot perintah dosen bersama prompt ini.
3. Salin seluruh blok di bawah ke agen.

---

```text
PERAN
Kamu adalah senior Flutter engineer yang membantu mahasiswa menyelesaikan proyek akhir mata kuliah
"Pemrograman Sistem Bergerak". Kerjakan bertahap, rapi, dan jangan mengarang fakta. Jika ada foto
perintah dosen terlampir, itu sumber kebenaran tertinggi; jika bertentangan dengan prompt ini, ikuti foto
dan beri tahu saya.

PERINTAH DOSEN (WAJIB DIPENUHI)
Rancang dan bangun SATU aplikasi mobile fungsional berbasis Flutter secara mandiri dengan:
1. Arsitektur & State Management: pisahkan logika bisnis dan UI secara rapi (Provider / BLoC / GetX).
2. Penyimpanan Lokal: gunakan sqflite atau shared_preferences untuk data lokal/cache.
3. Integrasi REST API / Backend (REST API atau Supabase/Firebase): fungsionalitas CRUD penuh.
4. Kualitas UI/UX: responsif, navigasi baik, ada penanganan kondisi loading dan error.
Luaran: (a) repo GitHub/GitLab Public atau dosen sebagai collaborator, README.md berisi deskripsi
aplikasi & target pengguna, nama anggota & peran, panduan setup/menjalankan; (b) laporan PDF maks. 5
halaman (use case/alur, arsitektur state management, screenshot + penjelasan); (c) video demo 3-5 menit.
Bobot nilai: Kerapian Kode & Arsitektur 30%, Kelengkapan Fitur (CRUD & API) 35%, UI/UX & Responsivitas
20%, Dokumentasi & Demo 15%.

KEPUTUSAN PROYEK (sudah final)
- Aplikasi: "KasKu", pencatat pemasukan/pengeluaran. Penyusun tunggal: Wira Fikri Ramadanu (23343023),
  Informatika, Fakultas Teknik, Universitas Negeri Padang. Dosen: Dr. Resmi Darni, S.Kom., M.Kom.
- Stack: Flutter (stable), Provider (ChangeNotifier) + Repository Pattern, Supabase (REST via
  supabase_flutter), sqflite untuk cache transaksi, shared_preferences untuk tema & filter terakhir.
- Platform utama: Android (emulator/perangkat). UI berbahasa Indonesia, format Rupiah dan tanggal id_ID.
- Autentikasi TIDAK termasuk (di luar ruang lingkup).

SUMBER YANG HARUS DIBACA DULU (jangan ubah maknanya)
docs/01-PRD.md, docs/02-REQUIREMENTS-TRACEABILITY.md, docs/03-WORKFLOW.md, docs/04-ERD-DATABASE.md,
docs/05-TASKS.md, docs/06-ARCHITECTURE.md, docs/07-TESTING-CHECKLIST.md, supabase/schema.sql, README.md.
Tampilkan rencana singkat (maks. 10 poin) dan tunggu "lanjut" dari saya sebelum menulis kode.

ATURAN ARSITEKTUR (untuk nilai 30%)
- Struktur: lib/{config,models,services,repositories,providers,screens,widgets,utils} sesuai docs/06.
- Widget TIDAK boleh memanggil Supabase/sqflite langsung. Alur: UI -> Provider -> Repository -> Service.
- Provider memiliki enum ViewStatus {initial, loading, success, error}, items, errorMessage, isOffline.
- Semua panggilan async dibungkus try/catch; ubah exception menjadi pesan ramah berbahasa Indonesia.
- Model: Transaction & Category dengan fromJson/toJson/copyWith. Penamaan: file snake_case, kelas
  PascalCase, variabel camelCase. Gunakan const sebisa mungkin. Tidak ada kode mati dan print() debug.
- Kunci Supabase dibaca dari .env (flutter_dotenv), JANGAN di-commit. Sediakan .env.example dan pastikan
  .env ada di .gitignore.

FITUR (prioritas Must dulu, lihat PRD)
1. Beranda: kartu ringkasan (total pemasukan, pengeluaran, saldo) + daftar transaksi terbaru di atas,
   pull-to-refresh.
2. CRUD transaksi: tambah, lihat detail, ubah, hapus (dialog konfirmasi). Validasi: judul wajib,
   nominal > 0, kategori dan tanggal wajib.
3. Filter per kategori dan bulan; filter terakhir disimpan di shared_preferences.
4. Kategori: tampil + tambah kategori baru.
5. Cache sqflite: setiap GET sukses disimpan; jika gagal/offline tampilkan cache + banner "Mode offline".
6. Pengaturan: tema terang/gelap/sistem (tersimpan).
7. State UI di setiap layar: loading, error (+ tombol "Coba lagi"), empty state, SnackBar hasil aksi.
8. Responsif: gunakan LayoutBuilder/MediaQuery; di layar lebar tampilkan layout dua kolom atau
   konten dibatasi lebarnya; tidak boleh ada overflow pada portrait maupun landscape.
9. Navigasi: named routes (atau go_router), tombol back konsisten.

LANGKAH KERJA (berhenti dan lapor di akhir tiap fase)
Fase 0: flutter create kasku (jika belum ada), tambah dependensi via `flutter pub add`, susun folder,
        .env.example, .gitignore, assets .env di pubspec. MINTA saya mengisi SUPABASE_URL dan
        SUPABASE_ANON_KEY setelah saya menjalankan supabase/schema.sql di Supabase SQL Editor.
Fase 1: models, services, repository, providers, ThemeProvider, main.dart + MultiProvider + routes.
Fase 2: layar Beranda, Form (tambah/ubah), Detail, Hapus, Kategori, Pengaturan.
Fase 3: cache sqflite, fallback offline, settings.
Fase 4: polish UI/UX (loading/error/empty/responsif/tema).
Fase 5: jalankan `flutter analyze` (harus 0 masalah) dan `flutter test` (minimal 1 widget/unit test
        untuk Provider atau validator), lalu jalankan checklist docs/07-TESTING-CHECKLIST.md dan laporkan
        hasil per TC (jujur: tandai yang tidak bisa diuji otomatis).
Fase 6: perbarui README.md (setup, fitur, arsitektur), pastikan docs/02-REQUIREMENTS-TRACEABILITY.md
        dicentang sesuai kenyataan, siapkan daftar screenshot yang harus saya ambil (nama file sesuai
        report/assets/README.md).

COMMIT
Pesan commit singkat berpola `feat:`, `fix:`, `docs:`, `refactor:`. Satu fitur per commit. Jangan
commit .env, build/, atau kunci apa pun.

YANG TIDAK BOLEH DILAKUKAN
- Jangan menambah fitur di luar PRD (tanpa autentikasi, tanpa grafik) kecuali saya minta.
- Jangan mengubah skema database tanpa memperbarui supabase/schema.sql dan docs/04-ERD-DATABASE.md.
- Jangan mengklaim sesuatu sudah berjalan jika belum dijalankan/diuji.
- Jangan membuat laporan PDF atau video; itu saya kerjakan. Kamu hanya menyiapkan bahan (daftar
  screenshot, ringkasan arsitektur nyata dari kode).

DEFINISI SELESAI
- Aplikasi berjalan di emulator; CRUD end-to-end ke Supabase berhasil; offline menampilkan cache.
- flutter analyze bersih; struktur folder sesuai docs/06; tidak ada logika bisnis di widget.
- README memuat deskripsi & target pengguna, nama & peran, panduan setup; .env tidak ter-commit.
- Ringkasan akhir: daftar file yang dibuat, hasil uji, dan hal yang masih harus saya lakukan manual
  (isi .env, ambil 6 screenshot, rekam video 3-5 menit, set repo Public/collaborator).

Mulai dengan membaca sumber lalu tampilkan rencanamu.
```
