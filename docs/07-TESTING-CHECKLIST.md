# Checklist Pengujian Manual

Diisi berdasarkan pengujian nyata di emulator Android (`KasKu_API36`, API 36) dan `flutter analyze`.

| ID | Skenario | Hasil yang diharapkan | Lulus |
|---|---|---|---|
| TC-01 | Buka aplikasi dengan internet | Daftar & ringkasan tampil, ada loading sebelumnya | [x] |
| TC-02 | Tambah transaksi valid | Muncul di daftar, saldo berubah | [x] |
| TC-03 | Tambah dengan judul kosong | Pesan validasi, tidak terkirim | [x] |
| TC-04 | Tambah dengan nominal 0/negatif | Pesan validasi | [x] |
| TC-05 | Ubah transaksi | Data berubah di daftar & detail | [x] |
| TC-06 | Hapus → Batal | Data tetap ada | [x] |
| TC-07 | Hapus → Ya | Data hilang, saldo diperbarui | [x] |
| TC-08 | Filter kategori | Hanya kategori terpilih tampil | [x] |
| TC-09 | Filter bulan | Hanya bulan terpilih tampil | [x] |
| TC-10 | Matikan internet, buka app | Data cache tampil + banner offline | [x] |
| TC-11 | Matikan internet, tambah data | Pesan error jelas, app tidak crash | [x] |
| TC-12 | Ganti tema, restart app | Tema tetap | [x] |
| TC-13 | Putar layar / tablet | Layout tidak overflow | [x] |
| TC-14 | `flutter analyze` | 0 error | [x] |
