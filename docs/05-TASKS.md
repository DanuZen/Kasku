# Daftar Tugas (Task Board)

Legenda: `[ ]` belum, `[x]` selesai. **PIC** = penanggung jawab (isi nama anggota). Estimasi dalam jam.

## Fase 0 – Persiapan (± 3 jam)
- [ ] T0.1 Install Flutter SDK, Android Studio/VS Code, emulator – PIC: ___ 
- [ ] T0.2 Buat repo GitHub (public / undang dosen), branch `main` + `develop` – PIC: ___
- [ ] T0.3 Buat project Supabase, jalankan `supabase/schema.sql` – PIC: ___
- [ ] T0.4 `flutter create kasku`, salin folder `docs/` dan `supabase/` – PIC: ___
- [ ] T0.5 Tambah dependensi di `pubspec.yaml` – PIC: ___
- [ ] T0.6 Buat `.env` + `.env.example`, tambahkan `.env` ke `.gitignore` – PIC: ___

## Fase 1 – Fondasi Kode (± 4 jam)
- [ ] T1.1 Susun struktur folder (lihat `06-ARCHITECTURE.md`)
- [ ] T1.2 Model `Transaction` & `Category` (`fromJson`, `toJson`, `copyWith`)
- [ ] T1.3 `SupabaseService` (init + CRUD mentah)
- [ ] T1.4 `LocalDbService` (sqflite) + `SettingsService` (shared_preferences)
- [ ] T1.5 `TransactionRepository` (gabung API + cache)
- [ ] T1.6 `TransactionProvider` & `CategoryProvider` & `ThemeProvider`
- [ ] T1.7 Setup `MultiProvider`, routes, tema di `main.dart`

## Fase 2 – Fitur CRUD (± 6 jam) → bobot 35%
- [ ] T2.1 **Read:** layar beranda (daftar + ringkasan saldo)
- [ ] T2.2 **Create:** form tambah (validasi: judul wajib, nominal > 0)
- [ ] T2.3 **Update:** form ubah (isi awal dari data)
- [ ] T2.4 **Delete:** dialog konfirmasi + hapus
- [ ] T2.5 Filter kategori & bulan
- [ ] T2.6 Layar kategori (lihat + tambah)

## Fase 3 – Penyimpanan Lokal (± 3 jam)
- [ ] T3.1 Cache hasil GET ke sqflite
- [ ] T3.2 Fallback ke cache saat gagal/offline + banner "Mode offline"
- [ ] T3.3 Simpan tema & filter terakhir (shared_preferences)

## Fase 4 – UI/UX (± 4 jam) → bobot 20%
- [ ] T4.1 Loading state di semua layar
- [ ] T4.2 Error state + tombol "Coba lagi" + SnackBar
- [ ] T4.3 Empty state (ilustrasi/teks)
- [ ] T4.4 Responsif (tablet/landscape)
- [ ] T4.5 Tema terang/gelap, ikon & warna kategori
- [ ] T4.6 Uji alur navigasi, tombol back

## Fase 5 – Pengujian (± 2 jam)
- [ ] T5.1 Uji semua CRUD manual (daftar kasus di `07-TESTING-CHECKLIST.md`)
- [ ] T5.2 Uji offline (matikan internet)
- [ ] T5.3 `flutter analyze` tanpa error, rapikan kode & hapus kode mati

## Fase 6 – Dokumentasi (± 4 jam) → bobot 15%
- [ ] T6.1 README.md (deskripsi, target pengguna, anggota & peran, setup)
- [ ] T6.2 Ambil screenshot tiap layar utama
- [ ] T6.3 Laporan PDF ≤ 5 hlm (kerangka di `08-REPORT-OUTLINE.md`)
- [ ] T6.4 Rekam video demo 3–5 menit (skrip di `09-DEMO-SCRIPT.md`) + upload
- [ ] T6.5 Cek akhir seluruh poin di `02-REQUIREMENTS-TRACEABILITY.md`
- [ ] T6.6 Submit: link repo, PDF, link video

## Pembagian Peran (contoh untuk 3 anggota)
| Anggota | Peran | Tugas utama |
|---|---|---|
| A | Backend & Data | Fase 0.3, 1.3–1.5, 3 |
| B | State & Logic | Fase 1.2, 1.6–1.7, 2 |
| C | UI/UX & Dokumentasi | Fase 4, 6 |
> Individu: kerjakan berurutan dari Fase 0 sampai 6.
