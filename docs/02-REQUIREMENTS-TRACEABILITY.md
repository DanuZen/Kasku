# Pemetaan Kebutuhan Tugas → Implementasi

Dokumen ini memastikan setiap poin dalam perintah tugas terpenuhi. Centang saat selesai.

## A. Spesifikasi Teknis
| Perintah tugas | Implementasi di KasKu | Bukti | Status |
|---|---|---|---|
| State management konsisten, pisah logika bisnis & UI (Provider/BLoC/GetX) | **Provider** (`ChangeNotifier`), UI hanya memanggil provider; akses data lewat Repository | `lib/providers/`, `lib/repositories/` | [x] |
| Penyimpanan lokal (sqflite / shared_preferences) | sqflite = cache transaksi & kategori; shared_preferences = tema & filter | `lib/services/local_db_service.dart`, `settings_service.dart` | [x] |
| REST API / Supabase / Firebase, CRUD penuh | Supabase REST (tabel `transactions`, `categories`) | `lib/services/supabase_service.dart` | [x] |
| UI responsif | `LayoutBuilder`, tata letak 1-kolom (portrait) & 2-kolom (landscape/tablet) | `lib/widgets/responsive_layout.dart` | [x] |
| Navigasi baik | Named routes (`onGenerateRoute`), tombol back konsisten | `lib/routes/app_routes.dart`, `lib/app.dart` | [x] |
| Loading handling | `LoadingView` (`CircularProgressIndicator`) & loading tombol saat submit | `lib/widgets/loading_view.dart`, semua `screens/` | [x] |
| Error handling | State `error` + tombol "Coba lagi", SnackBar ramah Bahasa Indonesia | `lib/widgets/error_view.dart` | [x] |

## B. Luaran yang Dikumpulkan
| Luaran | Syarat | Status |
|---|---|---|
| Link repo GitHub/GitLab | Public **atau** dosen ditambah sebagai collaborator (manual oleh pemilik) | [ ] |
| README.md | Deskripsi & target pengguna; nama anggota & peran; panduan setup/menjalankan | [x] |
| Laporan PDF | Maks. **5 halaman**; Use Case Diagram/alur, arsitektur state management, screenshot + penjelasan (manual oleh pemilik) | [ ] |
| Video demo | **3–5 menit**, YouTube (Unlisted/Public) atau Google Drive; tunjukkan alur sampai CRUD lancar (manual oleh pemilik) | [ ] |

## C. Bobot Penilaian & Fokus
| Indikator | Bobot | Fokus kita | Checklist |
|---|---|---|---|
| Kerapian Kode & Arsitektur | **30%** | Struktur folder per lapisan, Provider dipakai konsisten, kode terbaca, komentar seperlunya | [x] |
| Kelengkapan Fitur (CRUD & API) | **35%** | Integrasi API berjalan, cache lokal berfungsi, semua CRUD sukses | [x] |
| Desain UI/UX & Responsivitas | **20%** | Tampilan rapi, navigasi mudah, loading/error/empty state | [x] |
| Dokumentasi & Demo Video | **15%** | README lengkap; PDF ≤ 5 hlm & video 3–5 menit (menunggu ekspor & rekam oleh pemilik) | [ ] |

> Fitur (35%) dan Kode (30%) = 65% nilai. Prioritaskan keduanya sebelum memoles tampilan.
