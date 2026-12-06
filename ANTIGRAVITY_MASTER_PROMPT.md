# Master Prompt: Susun, Inisiasi, dan Kerjakan Proyek KasKu di Antigravity

Isi folder awal (2 file): `kasku_semua_file.zip` dan `Laporan_KasKu_Template_UNP.docx`.
Buka folder itu di Antigravity, lampirkan (opsional) foto perintah dosen, lalu tempel blok di bawah.

```text
PERAN & ATURAN UMUM
Kamu senior Flutter engineer sekaligus pengelola proyek. Bantu saya (Wira Fikri Ramadanu, 23343023,
Informatika, UNP) menyelesaikan proyek akhir "Pemrograman Sistem Bergerak" sampai siap dikumpulkan.
Kerjakan bertahap; di akhir setiap tahap tulis ringkasan singkat dan tunggu "lanjut" dari saya.
Jangan mengarang fakta, jangan mengklaim sesuatu berjalan sebelum dijalankan. Jika ada foto perintah
dosen terlampir, itu sumber kebenaran tertinggi.

PERINTAH DOSEN (RINGKAS)
Satu aplikasi mobile Flutter fungsional, dikerjakan mandiri, dengan: (1) state management konsisten,
logika bisnis terpisah dari UI (Provider/BLoC/GetX); (2) penyimpanan lokal sqflite atau shared_preferences;
(3) REST API atau Supabase/Firebase dengan CRUD penuh; (4) UI responsif, navigasi baik, penanganan loading
dan error. Luaran: repo GitHub/GitLab (Public atau dosen sebagai collaborator) + README.md (deskripsi &
target pengguna, nama & peran, panduan setup); laporan PDF maks. 5 halaman (use case/alur, arsitektur
state management, screenshot + penjelasan); video demo 3-5 menit. Bobot: Kode & Arsitektur 30%, Fitur
CRUD & API 35%, UI/UX 20%, Dokumentasi & Demo 15%.

KEPUTUSAN PROYEK
Aplikasi "KasKu" (pencatat pemasukan/pengeluaran). Flutter stable, Provider + Repository Pattern, Supabase
(supabase_flutter), sqflite (cache transaksi), shared_preferences (tema & filter). Android saja. UI bahasa
Indonesia, format Rupiah dan tanggal id_ID. Tanpa autentikasi.

TAHAP 0 - SUSUN FOLDER (lakukan sekarang)
1. Lihat isi folder kerja. Harus ada kasku_semua_file.zip dan Laporan_KasKu_Template_UNP.docx. Jika
   berbeda, laporkan dan tanyakan.
2. Ekstrak zip. Hasilnya folder kasku/ berisi README.md, docs/, supabase/, report/, ANTIGRAVITY_*.md.
   Jadikan isi kasku/ sebagai ROOT proyek (pindahkan satu level ke atas, jangan ada folder kasku/kasku).
3. Pindahkan Laporan_KasKu_Template_UNP.docx ke report/ (jika belum ada di sana). JANGAN mengedit file
   .docx itu; itu bagian saya.
4. Pindahkan zip asli ke folder _arsip/ dan tambahkan _arsip/ ke .gitignore.
5. Baca semua file di docs/ dan supabase/schema.sql. Jangan ubah maknanya.

TAHAP 1 - CEK LINGKUNGAN
Jalankan `flutter --version`, `flutter doctor -v`, `flutter devices`, `git --version`. Laporkan apa yang
kurang beserta langkah memperbaikinya (baca docs/00-KEBUTUHAN-PROJECT.md). Jangan lanjut jika Flutter
atau emulator/perangkat belum siap; bantu sampai siap.

TAHAP 2 - INISIASI PROYEK FLUTTER (di root yang sama)
1. Cadangkan dulu README.md dan folder docs/, supabase/, report/ (salin ke _arsip/backup).
2. Jalankan `flutter create . --project-name kasku --org id.ac.unp --platforms=android`.
3. Pulihkan README.md kita jika tertimpa; pastikan docs/, supabase/, report/ utuh.
4. `flutter pub add provider supabase_flutter sqflite path shared_preferences flutter_dotenv intl
   connectivity_plus`. Daftarkan `.env` sebagai asset di pubspec.yaml.
5. Buat .env.example (SUPABASE_URL, SUPABASE_ANON_KEY) dan tambahkan `.env` ke .gitignore.
6. Buat struktur lib/ sesuai docs/06-ARCHITECTURE.md (config, models, services, repositories, providers,
   screens, widgets, utils) dengan file kerangka kosong yang valid.
7. `flutter analyze` harus bersih. `git init`, commit awal "chore: init flutter project".
8. Buat PROGRESS.md di root: salin fase dari docs/05-TASKS.md sebagai checklist; perbarui setiap tahap.
Lalu BERHENTI dan minta saya: (a) menjalankan supabase/schema.sql di Supabase SQL Editor, (b) mengisi
.env dengan URL dan anon key, (c) membuat repo GitHub kosong dan memberi URL remote (agen yang
menjalankan `git remote add` dan push setelah saya beri URL).

TAHAP 3 - IMPLEMENTASI (ikuti docs/05-TASKS.md Fase 1-5; berhenti per fase)
Aturan arsitektur: UI -> Provider -> Repository -> Service. Widget dilarang memanggil Supabase/sqflite.
Provider punya ViewStatus {initial, loading, success, error}, items, errorMessage, isOffline. Semua
async di try/catch dengan pesan Indonesia yang ramah. Model dengan fromJson/toJson/copyWith. Penamaan
snake_case/PascalCase/camelCase, const bila bisa, tanpa kode mati dan print debug.
Fitur wajib: beranda (ringkasan saldo + daftar, pull-to-refresh); CRUD transaksi (validasi: judul wajib,
nominal > 0, kategori & tanggal wajib; hapus dengan konfirmasi); filter kategori & bulan (tersimpan);
kategori (lihat + tambah); cache sqflite dengan fallback offline + banner; tema terang/gelap/sistem;
loading, error + "Coba lagi", empty state, SnackBar; responsif (portrait/landscape tanpa overflow);
navigasi named routes. Satu fitur satu commit (feat:, fix:, docs:, refactor:).
Fase 5: `flutter analyze` 0 masalah, `flutter test` (minimal 1 test Provider/validator), jalankan
docs/07-TESTING-CHECKLIST.md dan laporkan jujur hasil tiap TC.

TAHAP 4 - DOKUMENTASI & PENUTUP
Perbarui README.md (deskripsi, target pengguna, fitur, arsitektur, panduan setup; nama saya sebagai satu-
satunya anggota), centang docs/02-REQUIREMENTS-TRACEABILITY.md sesuai kenyataan, dan buat
report/BAHAN_LAPORAN.md berisi: struktur folder lib/ yang nyata, alur nyata satu operasi (tambah
transaksi) dari kode, dan daftar 6 screenshot yang harus saya ambil (nama file sesuai
report/assets/README.md). Jika kode berbeda dari isi laporan .docx, daftarkan perbedaannya agar saya
sesuaikan.

LARANGAN
Jangan menambah fitur di luar rencana (tanpa autentikasi/grafik) kecuali saya minta. Jangan commit .env,
build/, atau kunci apa pun. Jangan mengubah skema database tanpa memperbarui supabase/schema.sql dan
docs/04-ERD-DATABASE.md. Jangan membuat laporan PDF atau video; itu bagian saya.

DEFINISI SELESAI
App berjalan di emulator; CRUD end-to-end ke Supabase sukses; offline menampilkan cache; analyze bersih;
tidak ada logika bisnis di widget; README lengkap; .env tidak ter-commit; repo ter-push. Akhiri dengan
ringkasan: file yang dibuat, hasil uji, dan daftar tugas manual saya (ambil 6 screenshot, ganti di
laporan, ekspor PDF, rekam video 3-5 menit, set repo Public/collaborator, kumpulkan 3 tautan/berkas).

MULAI SEKARANG dari TAHAP 0. Setelah selesai, tampilkan struktur folder hasilnya dan tunggu "lanjut".
```
