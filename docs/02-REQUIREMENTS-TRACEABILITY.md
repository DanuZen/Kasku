# Pemetaan Kebutuhan Tugas → Implementasi

Dokumen ini memastikan setiap poin dalam perintah tugas terpenuhi. Centang saat selesai.

## A. Spesifikasi Teknis
| Perintah tugas | Implementasi di KasKu | Bukti | Status |
|---|---|---|---|
| State management konsisten, pisah logika bisnis & UI (Provider/BLoC/GetX) | **Provider** (`ChangeNotifier`), UI hanya memanggil provider; akses data lewat Repository | `lib/providers/`, `lib/repositories/` | [ ] |
| Penyimpanan lokal (sqflite / shared_preferences) | sqflite = cache transaksi; shared_preferences = tema & filter | `lib/services/local_db_service.dart`, `settings_service.dart` | [ ] |
| REST API / Supabase / Firebase, CRUD penuh | Supabase REST (tabel `transactions`, `categories`) | `lib/services/supabase_service.dart` | [ ] |
| UI responsif | `LayoutBuilder`, grid/list adaptif | `lib/widgets/responsive_layout.dart` | [ ] |
| Navigasi baik | Named routes / `go_router`, tombol back konsisten | `lib/routes/` | [ ] |
| Loading handling | `CircularProgressIndicator` / shimmer per layar | semua `screens/` | [ ] |
| Error handling | State `error` + tombol "Coba lagi", SnackBar | `lib/widgets/error_view.dart` | [ ] |

## B. Luaran yang Dikumpulkan
| Luaran | Syarat | Status |
|---|---|---|
| Link repo GitHub/GitLab | Public **atau** dosen ditambah sebagai collaborator | [ ] |
| README.md | Deskripsi & target pengguna; nama anggota & peran; panduan setup/menjalankan | [ ] |
| Laporan PDF | Maks. **5 halaman**; Use Case Diagram/alur, arsitektur state management, screenshot + penjelasan | [ ] |
| Video demo | **3–5 menit**, YouTube (Unlisted/Public) atau Google Drive; tunjukkan alur sampai CRUD lancar | [ ] |

## C. Bobot Penilaian & Fokus
| Indikator | Bobot | Fokus kita | Checklist |
|---|---|---|---|
| Kerapian Kode & Arsitektur | **30%** | Struktur folder per lapisan, Provider dipakai konsisten, kode terbaca, komentar seperlunya | [ ] |
| Kelengkapan Fitur (CRUD & API) | **35%** | Integrasi API berjalan, cache lokal berfungsi, semua CRUD sukses | [ ] |
| Desain UI/UX & Responsivitas | **20%** | Tampilan rapi, navigasi mudah, loading/error/empty state | [ ] |
| Dokumentasi & Demo Video | **15%** | README lengkap, PDF ≤ 5 hlm, video jelas dan tidak lebih dari 5 menit | [ ] |

> Fitur (35%) dan Kode (30%) = 65% nilai. Prioritaskan keduanya sebelum memoles tampilan.
