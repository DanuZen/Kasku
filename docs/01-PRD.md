# PRD – KasKu (Pencatat Pengeluaran)

> Proyek Akhir Mata Kuliah **Pemrograman Sistem Bergerak**
> Asumsi awal: ide aplikasi = pencatat pengeluaran. Ganti jika memilih ide lain (struktur dokumen tetap berlaku).

## 1. Ringkasan
KasKu adalah aplikasi mobile Flutter untuk mencatat pemasukan dan pengeluaran harian, dikelompokkan per kategori, dengan ringkasan saldo. Data disimpan di Supabase (REST API) dan di-cache lokal agar tetap terbaca saat offline.

## 2. Target Pengguna
- Mahasiswa dan pekerja muda yang ingin mencatat keuangan harian dengan cepat.
- Pengguna yang butuh gambaran sederhana: berapa saldo dan ke mana uang pergi.

## 3. Tujuan
| # | Tujuan | Ukuran berhasil |
|---|--------|-----------------|
| 1 | Mencatat transaksi < 15 detik | Form ≤ 5 isian |
| 2 | Melihat ringkasan saldo | Total masuk, keluar, saldo tampil di beranda |
| 3 | Memenuhi seluruh kriteria tugas | Lihat `02-REQUIREMENTS-TRACEABILITY.md` |

## 4. Ruang Lingkup
**In scope (MVP)**
- CRUD transaksi (Create, Read, Update, Delete) via Supabase REST API
- Daftar kategori (read + tambah)
- Filter transaksi per kategori dan bulan
- Ringkasan saldo (masuk, keluar, saldo)
- Cache lokal (sqflite) + pengaturan (shared_preferences: tema, filter terakhir)
- Loading state, error state, empty state, validasi form
- UI responsif (portrait, tablet/landscape)

**Out of scope**
- Login/autentikasi multi-user (opsional jika waktu tersisa)
- Grafik lanjutan, ekspor laporan, notifikasi

## 5. Kebutuhan Fungsional
| ID | Kebutuhan | Prioritas |
|----|-----------|-----------|
| FR-01 | Pengguna dapat melihat daftar transaksi (terbaru di atas) | Must |
| FR-02 | Pengguna dapat menambah transaksi (judul, nominal, tipe, kategori, tanggal, catatan) | Must |
| FR-03 | Pengguna dapat mengubah transaksi | Must |
| FR-04 | Pengguna dapat menghapus transaksi dengan dialog konfirmasi | Must |
| FR-05 | Beranda menampilkan total pemasukan, pengeluaran, dan saldo | Must |
| FR-06 | Pengguna dapat memfilter berdasarkan kategori dan bulan | Should |
| FR-07 | Saat offline, data terakhir tampil dari cache lokal | Must |
| FR-08 | Pengguna dapat mengganti tema terang/gelap (tersimpan) | Should |
| FR-09 | Pengguna dapat menambah kategori baru | Could |
| FR-10 | Pencarian transaksi berdasarkan judul | Could |

## 6. Kebutuhan Non-Fungsional
- **Arsitektur:** logika bisnis terpisah dari UI (Provider + Repository).
- **Performa:** daftar dimuat < 2 detik pada jaringan normal.
- **Keandalan:** semua panggilan jaringan ditangani try/catch dengan pesan error ramah.
- **Responsif:** layout menyesuaikan lebar layar (`LayoutBuilder` / `MediaQuery`).
- **Keterbacaan kode:** penamaan konsisten, struktur folder per lapisan.

## 7. Kriteria Penerimaan
- [ ] Semua FR bertanda Must berjalan di emulator/perangkat.
- [ ] Tidak ada crash saat internet dimatikan; muncul pesan dan data cache tampil.
- [ ] Demo CRUD lengkap dapat direkam dalam 3–5 menit.

## 8. Risiko
| Risiko | Mitigasi |
|--------|----------|
| Kredensial Supabase bocor di repo | Simpan di `.env`, jangan commit, sediakan `.env.example` |
| Anggota tidak sinkron | Pembagian tugas jelas di `05-TASKS.md`, branch per fitur |
| Waktu mepet | Kerjakan prioritas Must dulu, Could terakhir |
