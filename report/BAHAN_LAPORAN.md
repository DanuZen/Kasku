# Bahan Penyusunan Laporan Akhir – KasKu

Dokumen ini berisi data nyata dari kode proyek untuk membantu pengisian `report/Laporan_KasKu_Template_UNP.docx` (maks. 5 halaman).

---

## 1. Struktur Folder `lib/` yang Nyata

```text
lib/
├── main.dart                          # Inisialisasi dotenv, intl (id_ID), Supabase, MultiProvider
├── app.dart                           # MaterialApp, tema terang/gelap, named routes (onGenerateRoute)
├── config/
│   └── env.dart                       # Pembaca SUPABASE_URL & SUPABASE_ANON_KEY dari .env
├── models/
│   ├── category_model.dart            # Model kategori + helper ikon & warna hex
│   └── transaction_model.dart         # Model transaksi + enum TransactionType (income/expense)
├── providers/
│   ├── category_provider.dart         # State kategori (ViewStatus, items, errorMessage, isOffline)
│   ├── theme_provider.dart            # State ThemeMode (system/light/dark)
│   └── transaction_provider.dart      # State transaksi, saldo, filter kategori & bulan
├── repositories/
│   └── transaction_repository.dart    # Penghubung SupabaseService & LocalDbService + cek koneksi
├── routes/
│   └── app_routes.dart                # Konstanta named routes ('/', '/transaction-form', dll.)
├── screens/
│   ├── home_screen.dart               # Beranda: ringkasan saldo, filter, daftar, banner offline
│   ├── transaction_form_screen.dart   # Form tambah & ubah transaksi dengan validasi
│   ├── transaction_detail_screen.dart # Detail transaksi + aksi ubah & konfirmasi hapus
│   ├── category_screen.dart           # Daftar kategori + dialog tambah kategori
│   └── settings_screen.dart           # Pengaturan tema & info aplikasi
├── services/
│   ├── supabase_service.dart          # Panggilan REST Supabase (fetch, insert, update, delete)
│   ├── local_db_service.dart          # SQLite (sqflite): tabel transactions_cache & categories_cache
│   └── settings_service.dart          # shared_preferences: theme_mode, last_filter_category, last_filter_month
├── utils/
│   ├── formatters.dart                # Format Rupiah (Rp ) dan tanggal lokal Indonesia (id_ID)
│   └── validators.dart                # Validasi judul wajib, nominal > 0, nama kategori
└── widgets/
    ├── summary_card.dart              # Kartu saldo saat ini, pemasukan, dan pengeluaran
    ├── transaction_tile.dart          # Item baris transaksi di Beranda
    ├── loading_view.dart              # Indikator loading terpusat
    ├── error_view.dart                # Tampilan error ramah + tombol "Coba lagi"
    ├── empty_view.dart                # Tampilan daftar kosong + aksi opsional
    └── responsive_layout.dart         # LayoutBuilder: 1 kolom (portrait) vs 2 kolom (≥ 650 px)
```

---

## 2. Alur Nyata Operasi Tambah Transaksi (Dari Kode)

1. **UI (`lib/screens/transaction_form_screen.dart`):**  
   Pengguna mengisi tipe (`Pemasukan`/`Pengeluaran`), judul, nominal, kategori, tanggal, dan catatan opsional, lalu menekan tombol **Simpan Transaksi**. Method `_submit()` memvalidasi form (`Validators.title`, `Validators.amount`, kategori wajib), membentuk objek `TransactionModel`, lalu memanggil `context.read<TransactionProvider>().addTransaction(payload)`.
2. **Provider (`lib/providers/transaction_provider.dart`):**  
   `addTransaction()` mengatur `_isSubmitting = true` dan memanggil `notifyListeners()`. Di dalam blok `try/catch`, provider memanggil `_repository.createTransaction(transaction)`. Jika berhasil, transaksi baru ditambahkan ke `_allItems`, diurutkan ulang (`_sortAllItems()`), `_isOffline` disetel `false`, dan `_status = ViewStatus.success`. Jika gagal (`RepositoryException`), `_errorMessage` diisi pesan ramah Bahasa Indonesia.
3. **Repository (`lib/repositories/transaction_repository.dart`):**  
   `createTransaction()` terlebih dahulu memeriksa koneksi internet via `connectivity_plus`. Jika offline, repository langsung melempar `RepositoryException('Tidak ada koneksi internet...')`. Jika online, repository memanggil `_supabase.createTransaction(transaction)` (dengan batas waktu 12 detik), lalu menyimpan hasilnya ke SQLite melalui `_localDb.upsertTransaction(created)`.
4. **Service (`lib/services/supabase_service.dart` & `lib/services/local_db_service.dart`):**  
   `SupabaseService.createTransaction()` mengirim permintaan `POST` ke tabel `transactions` (`insert(...).select('*, categories(*)').single()`), sedangkan `LocalDbService.upsertTransaction()` menyisipkan data ke tabel `transactions_cache`.
5. **Pembaruan UI:**  
   `notifyListeners()` di blok `finally` memicu widget yang memakai `context.watch<TransactionProvider>()` (termasuk `HomeScreen` dan `SummaryCard`) untuk memperbarui daftar dan ringkasan saldo secara otomatis; `TransactionFormScreen` menampilkan `SnackBar` dan kembali ke Beranda.

---

## 3. Daftar 6 Screenshot yang Harus Diambil

Ambil dari emulator Android (`KasKu_API36`) dalam orientasi **portrait**, format **PNG**, tanpa notifikasi mengganggu, dan simpan di `report/assets/screenshots/` dengan nama file persis sesuai `report/assets/README.md`:

| No | Nama File | Layar / Kondisi yang Diambil | Catatan |
|---|---|---|---|
| 1 | `01-home.png` | Layar Beranda (`HomeScreen`) | Pastikan sudah ada beberapa transaksi (pemasukan & pengeluaran) agar ringkasan saldo dan daftar terlihat |
| 2 | `02-form-add.png` | Form Tambah Transaksi (`TransactionFormScreen`) | Tampilkan contoh isian judul, nominal, kategori, dan tanggal sebelum disimpan |
| 3 | `03-detail-edit.png` | Detail / Form Ubah Transaksi | Bisa menampilkan `TransactionDetailScreen` atau `TransactionFormScreen` dalam mode ubah |
| 4 | `04-delete-confirm.png` | Dialog Konfirmasi Hapus | Tampilkan pop-up `"Hapus Transaksi?"` dengan tombol `Batal` dan `Ya, Hapus` |
| 5 | `05-filter.png` | Filter Kategori / Bulan atau Layar Kategori | Tampilkan Beranda dengan filter kategori/bulan aktif, atau `CategoryScreen` |
| 6 | `06-offline-error.png` | Mode Offline / Error Handling | Matikan Wi-Fi & data seluler di emulator lalu buka ulang app hingga muncul banner `"Mode offline — menampilkan data cache lokal"` (atau pesan error) |

---

## 4. Perbedaan Kode Nyata vs Template Laporan (`report/report.md` & `.docx`)

Periksa poin-poin berikut saat menyesuaikan `report/Laporan_KasKu_Template_UNP.docx`:
1. **Jumlah Anggota:** Template `report/report.md` mencantumkan dua placeholder anggota (`Anggota 1, Anggota 2`). Proyek ini dikerjakan **mandiri** oleh satu orang: **Wira Fikri Ramadanu (23343023)**.
2. **Folder `lib/routes/`:** Template diagram struktur folder di `docs/06-ARCHITECTURE.md` tidak mencantumkan `routes/`. Pada implementasi nyata ditambahkan `lib/routes/app_routes.dart` untuk mendefinisikan named routes secara terpusat (sejalan dengan `docs/02-REQUIREMENTS-TRACEABILITY.md`).
3. **Cache Kategori di `sqflite`:** Selain tabel `transactions_cache` yang tertulis di `docs/04-ERD-DATABASE.md`, `LocalDbService` juga membuat tabel `categories_cache` agar daftar kategori tetap tersedia saat offline.
4. **Mode Tema 3 Pilihan:** `SettingsScreen` mendukung 3 opsi (`Ikuti Sistem`, `Mode Terang`, `Mode Gelap`) dengan kunci `theme_mode` (`system`/`light`/`dark`), bukan hanya 2 opsi.
5. **Inisialisasi Supabase:** `SupabaseService.initialize()` menggunakan parameter `publishableKey` (menggantikan `anonKey` yang sudah deprecated di `supabase_flutter` v2.18.3), tetap membaca nilai `SUPABASE_ANON_KEY` dari `.env`.
6. **Layar Pengaturan (`SettingsScreen`) & Layar Kategori (`CategoryScreen`):** Keduanya diakses dari ikon pada `AppBar` Beranda menggunakan named routes (`/categories` dan `/settings`).
