# PROGRESS – KasKu

Pelacak kemajuan proyek. Disalin dari `docs/05-TASKS.md` dan diperbarui setiap tahap.
Pengerja tunggal: **Wira Fikri Ramadanu (23343023)**.

Legenda: `[x]` selesai, `[ ]` belum, `[~]` sebagian / menunggu tindakan manual.

## Status Tahap Kerja
| Tahap | Isi | Status |
|---|---|---|
| 0 | Ekstrak zip, susun folder, arsipkan zip | [x] |
| 1 | Cek lingkungan (Flutter, Android SDK, emulator, Git) | [x] |
| 2 | Inisiasi proyek Flutter, dependensi, kerangka `lib/` | [x] |
| 3 | Implementasi Fase 1–5 | [x] |
| 4 | Dokumentasi & penutup | [x] |

## Fase 0 – Persiapan
- [x] T0.1 Install Flutter SDK, Android Studio, emulator (Flutter 3.41.9, AVD `KasKu_API36` API 36)
- [x] T0.2 Buat repo GitHub (public / undang dosen) – terhubung ke `origin/main`
- [x] T0.3 Buat project Supabase, jalankan `supabase/schema.sql`
- [x] T0.4 `flutter create` di root, `docs/` dan `supabase/` utuh
- [x] T0.5 Tambah dependensi di `pubspec.yaml`
- [x] T0.6 `.env.example` ada, `.env` terisi dan di-ignore oleh `.gitignore`

## Fase 1 – Fondasi Kode
- [x] T1.1 Susun struktur folder (lihat `docs/06-ARCHITECTURE.md`)
- [x] T1.2 Model `Transaction` & `Category` (`fromJson`, `toJson`, `copyWith`)
- [x] T1.3 `SupabaseService` (init + CRUD mentah)
- [x] T1.4 `LocalDbService` (sqflite) + `SettingsService` (shared_preferences)
- [x] T1.5 `TransactionRepository` (gabung API + cache)
- [x] T1.6 `TransactionProvider` & `CategoryProvider` & `ThemeProvider`
- [x] T1.7 Setup `MultiProvider`, routes, tema di `main.dart` & `app.dart`

## Fase 2 – Fitur CRUD
- [x] T2.1 Read: layar beranda (daftar + ringkasan saldo)
- [x] T2.2 Create: form tambah (validasi: judul wajib, nominal > 0)
- [x] T2.3 Update: form ubah (isi awal dari data)
- [x] T2.4 Delete: dialog konfirmasi + hapus
- [x] T2.5 Filter kategori & bulan
- [x] T2.6 Layar kategori (lihat + tambah)

## Fase 3 – Penyimpanan Lokal
- [x] T3.1 Cache hasil GET ke sqflite
- [x] T3.2 Fallback ke cache saat gagal/offline + banner "Mode offline"
- [x] T3.3 Simpan tema & filter terakhir (shared_preferences)

## Fase 4 – UI/UX
- [x] T4.1 Loading state di semua layar
- [x] T4.2 Error state + tombol "Coba lagi" + SnackBar
- [x] T4.3 Empty state (ilustrasi/teks)
- [x] T4.4 Responsif (tablet/landscape)
- [x] T4.5 Tema terang/gelap, ikon & warna kategori
- [x] T4.6 Uji alur navigasi, tombol back

## Fase 5 – Pengujian
- [x] T5.1 Uji semua CRUD manual (`docs/07-TESTING-CHECKLIST.md`)
- [x] T5.2 Uji offline (matikan internet)
- [x] T5.3 `flutter analyze` tanpa error, rapikan kode & hapus kode mati

## Fase 6 – Dokumentasi
- [x] T6.1 README.md (deskripsi, target pengguna, anggota & peran, setup)
- [x] T6.2 Ambil screenshot tiap layar utama (`report/assets/screenshots/01-home.png` s/d `06-offline-error.png`)
- [~] T6.3 Laporan PDF ≤ 5 hlm – 6 screenshot sudah dimasukkan ke `report/Laporan_KasKu_Template_UNP.docx`; ekspor ke PDF dilakukan manual di Word setelah mengosongkan drive C
- [ ] T6.4 Rekam video demo 3–5 menit + upload – **manual (pemilik)**
- [x] T6.5 Cek akhir seluruh poin di `docs/02-REQUIREMENTS-TRACEABILITY.md`
- [ ] T6.6 Submit: link repo, PDF, link video – **manual (pemilik)**

## Log
- 2026-12-06 – Tahap 0–2 selesai. `flutter analyze`: No issues found. `flutter test`: 1/1 lulus (smoke test kerangka).
- 2026-12-06 – Repo GitHub dihubungkan dan di-push ke `origin/main`. Tahap 3 Fase 1 (Fondasi Kode) selesai: `flutter analyze` 0 masalah, `flutter test` 3/3 lulus.
- 2026-12-06 – Tahap 3 Fase 2 (Fitur CRUD & Layar UI) selesai: seluruh layar & widget utama diimplementasikan; `flutter analyze` 0 masalah, `flutter test` 4/4 lulus.
- 2026-12-06 – Tahap 3 Fase 3 (Penyimpanan Lokal & Offline Fallback) selesai: banner offline di Kategori, unit test Provider & SettingsService ditambahkan; `flutter analyze` 0 masalah, `flutter test` 9/9 lulus.
- 2026-12-06 – Tahap 3 Fase 4 (UI/UX, Responsivitas, Tema Gelap, Uji Navigasi) selesai: `flutter analyze` 0 masalah, `flutter test` 10/10 lulus.
- 2026-12-06 – Tahap 3 Fase 5 (Pengujian End-to-End di Emulator `KasKu_API36`) selesai: TC-01 s/d TC-14 lulus seluruhnya.
- 2026-12-07 – Tahap 4 (Dokumentasi & Penutup) selesai: `README.md`, `docs/02-REQUIREMENTS-TRACEABILITY.md`, dan `report/BAHAN_LAPORAN.md` diperbarui. Tinggal tugas manual pemilik (screenshot, laporan PDF, video demo, set repo Public/collaborator, submit).
- 2026-12-07 – 6 screenshot diambil dari emulator dan dimasukkan ke `report/Laporan_KasKu_Template_UNP.docx`; repo GitHub terverifikasi `public`.
