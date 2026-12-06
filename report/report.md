---
title: "Laporan Proyek Akhir – KasKu"
subtitle: "Pemrograman Sistem Bergerak"
author: "{{Nama Anggota 1 (NIM)}}, {{Nama Anggota 2 (NIM)}}"
date: "{{Bulan Tahun}}"
geometry: a4paper, margin=2cm
fontsize: 11pt
---

# 1. Pendahuluan

**Deskripsi aplikasi.** KasKu adalah aplikasi mobile Flutter untuk mencatat pemasukan dan pengeluaran harian, dikelompokkan per kategori, dengan ringkasan saldo. {{1–2 kalimat tambahan}}

**Target pengguna.** {{mis. mahasiswa dan pekerja muda}}

**Teknologi.** Flutter, Provider (state management), Supabase REST API, sqflite, shared_preferences.

| Anggota | NIM | Peran |
|---|---|---|
| {{nama}} | {{nim}} | {{peran}} |
| {{nama}} | {{nim}} | {{peran}} |

**Tautan.** Repository: {{link}} · Video demo: {{link}}

# 2. Use Case Diagram dan Alur Aplikasi

![Use case diagram KasKu](assets/diagrams/usecase.png){ width=70% }

![Alur navigasi aplikasi](assets/diagrams/navigation.png){ width=70% }

{{2–3 kalimat: aktor, fitur utama, dan urutan alur dari Beranda ke Form/Detail/Hapus.}}

# 3. Arsitektur State Management

![Arsitektur lapisan](assets/diagrams/architecture.png){ width=65% }

Aplikasi memakai **Provider (ChangeNotifier)** dengan **Repository Pattern**:

- **UI (`screens/`, `widgets/`)** hanya menampilkan state dan memanggil method provider.
- **Provider (`providers/`)** menyimpan `status`, `items`, `errorMessage` dan logika bisnis.
- **Repository (`repositories/`)** menggabungkan sumber data API dan cache.
- **Service (`services/`)**: `SupabaseService` (REST), `LocalDbService` (sqflite), `SettingsService` (shared_preferences).

Struktur folder: {{tempel pohon folder lib/ ringkas, maks. 12 baris}}

**Alur contoh (tambah transaksi):** {{1–2 kalimat: UI → Provider.addTransaction → Repository → Supabase → cache → notifyListeners}}

# 4. Antarmuka Aplikasi

| | |
|---|---|
| ![Beranda](assets/screenshots/01-home.png){ width=100% } | ![Form tambah](assets/screenshots/02-form-add.png){ width=100% } |
| **Beranda:** {{penjelasan 1–2 kalimat}} | **Form tambah:** {{penjelasan}} |
| ![Detail/ubah](assets/screenshots/03-detail-edit.png){ width=100% } | ![Hapus](assets/screenshots/04-delete-confirm.png){ width=100% } |
| **Detail/ubah:** {{penjelasan}} | **Konfirmasi hapus:** {{penjelasan}} |
| ![Filter](assets/screenshots/05-filter.png){ width=100% } | ![Offline/error](assets/screenshots/06-offline-error.png){ width=100% } |
| **Filter & kategori:** {{penjelasan}} | **Offline/error handling:** {{penjelasan}} |

# 5. Integrasi Backend, Penyimpanan Lokal, dan Penutup

**Backend.** Supabase (PostgreSQL) dengan tabel `categories` dan `transactions`; CRUD melalui REST (`GET`, `POST`, `PATCH`, `DELETE`). {{opsional: ERD kecil}}

**Penyimpanan lokal.** sqflite menyimpan cache transaksi untuk mode offline; shared_preferences menyimpan tema dan filter terakhir.

**Kendala dan solusi.** {{2–3 poin nyata yang dialami}}

**Kesimpulan.** {{2–3 kalimat: semua fitur CRUD berjalan, state management konsisten, saran pengembangan}}
