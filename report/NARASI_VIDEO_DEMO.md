# Naskah Narasi Video Demo – KasKu

**Target durasi total:** ± 4 menit (batas tugas: **3–5 menit**)  
**File klip emulator (tanpa suara):** `_arsip/demo_emulator.mp4`  
**Catatan:** Pastikan file `.env` tidak dibuka/terlihat saat merekam bagian kode!

---

## Segmen 1 — Pembuka *(0:00 – 0:25)*
*(Rekam layar pembuka / wajah / slide judul singkat di OBS atau CapCut)*

> "Assalamu'alaikum warahmatullahi wabarakatuh. Perkenalkan, saya **Wira Fikri Ramadanu** dengan NIM **23343023**, mahasiswa Program Studi Informatika, Fakultas Teknik, Universitas Negeri Padang.  
> Pada video ini saya akan mendemonstrasikan aplikasi mobile Flutter bernama **KasKu**, yaitu aplikasi pencatat pemasukan dan pengeluaran harian untuk membantu mahasiswa dan pekerja muda memantau arus kas secara cepat, terstruktur per kategori, dan tetap dapat diakses saat offline."

---

## Segmen 2 — Struktur Kode & Arsitektur *(0:25 – 1:05)*
*(Rekam layar VS Code / Antigravity sambil membuka folder `lib/` — jangan buka `.env`)*

> "Secara arsitektur, KasKu menerapkan pola **Provider (`ChangeNotifier`) + Repository Pattern** untuk memisahkan logika bisnis dari tampilan UI.  
> Di dalam folder `lib/`, kode dibagi per lapisan tanggung jawab:
> - `models/` berisi `TransactionModel` dan `CategoryModel`.
> - `services/` berisi `SupabaseService` untuk REST API Supabase, `LocalDbService` menggunakan `sqflite` untuk cache lokal, dan `SettingsService` menggunakan `shared_preferences`.
> - `repositories/` berisi `TransactionRepository` yang mengecek koneksi internet lalu menggabungkan data remote dan cache.
> - `providers/` berisi `TransactionProvider`, `CategoryProvider`, dan `ThemeProvider` yang mengelola state `ViewStatus` (`initial`, `loading`, `success`, `error`).
> - Terakhir, `screens/` dan `widgets/` hanya menampilkan state dan memanggil method provider tanpa menyentuh database secara langsung."

---

## Segmen 3 — Backend Supabase *(1:05 – 1:30)*
*(Rekam browser menampilkan dashboard Supabase → Table Editor)*

> "Untuk backend, KasKu menggunakan **Supabase PostgreSQL**. Terdapat dua tabel utama yang berelasi satu-ke-banyak:  
> pertama tabel `categories` yang berisi daftar kategori beserta ikon dan warnanya, dan kedua tabel `transactions` yang menyimpan judul, nominal, tipe (`income` atau `expense`), `category_id`, tanggal transaksi, dan catatan.  
> Seluruh operasi Create, Read, Update, dan Delete berkomunikasi ke tabel ini melalui `supabase_flutter`."

---

## Segmen 4 — Demo Aplikasi di Emulator *(1:30 – 3:35)*
*(Tempelkan klip `_arsip/demo_emulator.mp4` dan bacakan narasi berikut mengikuti adegan di layar)*

### 4a. Read (Beranda & Ringkasan Saldo)
> "Sekarang kita masuk ke demo aplikasi di emulator Android. Saat aplikasi dibuka, terlihat indikator *loading* sebentar lalu layar **Beranda** menampilkan kartu ringkasan **Saldo Saat Ini**, total **Pemasukan**, total **Pengeluaran** dalam format Rupiah Indonesia, serta daftar transaksi terbaru yang diambil langsung dari Supabase."

### 4b. Create (Tambah Transaksi)
> "Berikutnya kita uji fitur **Create**. Saya menekan tombol **Tambah**, lalu mengisi judul transaksi **Kopi Susu**, nominal **18.000**, dan memilih kategori **Makanan**, lalu menekan **Simpan Transaksi**.  
> Form ini juga sudah dilengkapi validasi sehingga judul kosong atau nominal 0 akan ditolak. Setelah disimpan, muncul notifikasi *SnackBar*, transaksi **Kopi Susu** langsung tampil di daftar, dan saldo otomatis terbarui."

### 4c. Update (Ubah Transaksi)
> "Selanjutnya fitur **Update**. Saya mengetuk item **Kopi Susu** untuk membuka layar **Detail Transaksi**, lalu menekan tombol **Ubah**. Nominalnya saya ubah dari 18.000 menjadi **20.000** dan tekan **Simpan Perubahan**. Data pada layar detail dan ringkasan saldo langsung diperbarui."

### 4d. Delete (Hapus dengan Konfirmasi)
> "Berikutnya fitur **Delete**. Dari layar detail, saya menekan tombol **Hapus**. Aplikasi menampilkan dialog konfirmasi **Hapus Transaksi?** agar pengguna tidak salah hapus. Setelah saya pilih **Ya, Hapus**, transaksi terhapus di aplikasi maupun di Supabase dan saldo kembali ke nilai semula."

### 4e. Filter, Kategori, & Pengaturan Tema
> "Aplikasi juga mendukung **filter** berdasarkan kategori maupun bulan, serta tombol reset filter. Di pojok kanan atas terdapat menu **Kategori** untuk melihat dan menambah kategori baru, serta menu **Pengaturan** untuk mengganti tema antara **Ikuti Sistem**, **Mode Terang**, dan **Mode Gelap**. Pilihan tema dan filter terakhir otomatis tersimpan di `shared_preferences`."

### 4f. Mode Offline & Penanganan Error
> "Terakhir kita uji ketahanan **offline**. Saat Wi-Fi dan data seluler dimatikan lalu aplikasi dibuka ulang, data transaksi terakhir tetap tampil dari cache lokal **`sqflite`** disertai banner kuning bertuliskan **Mode offline — menampilkan data cache lokal**.  
> Dan jika pengguna mencoba menambah transaksi baru saat tidak ada internet, aplikasi tidak *crash*, melainkan menampilkan pesan error yang jelas agar pengguna menyambungkan jaringan terlebih dahulu."

---

## Segmen 5 — Penutup *(3:35 – 4:00)*
*(Kembali ke slide penutup / GitHub repository `https://github.com/DanuZen/Kasku`)*

> "Demikian demo aplikasi **KasKu**. Seluruh fitur utama—mulai dari CRUD lengkap ke Supabase, state management terstruktur dengan Provider, cache offline `sqflite`, penyimpanan preferensi `shared_preferences`, hingga antarmuka responsif—telah berjalan dan diuji dengan baik.  
> Kode sumber lengkap dapat diakses melalui repository GitHub saya di `github.com/DanuZen/Kasku`. Terima kasih atas perhatiannya. Wassalamu'alaikum warahmatullahi wabarakatuh."
