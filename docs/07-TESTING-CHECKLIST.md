# Checklist Pengujian Manual

| ID | Skenario | Hasil yang diharapkan | Lulus |
|---|---|---|---|
| TC-01 | Buka aplikasi dengan internet | Daftar & ringkasan tampil, ada loading sebelumnya | [ ] |
| TC-02 | Tambah transaksi valid | Muncul di daftar, saldo berubah | [ ] |
| TC-03 | Tambah dengan judul kosong | Pesan validasi, tidak terkirim | [ ] |
| TC-04 | Tambah dengan nominal 0/negatif | Pesan validasi | [ ] |
| TC-05 | Ubah transaksi | Data berubah di daftar & detail | [ ] |
| TC-06 | Hapus → Batal | Data tetap ada | [ ] |
| TC-07 | Hapus → Ya | Data hilang, saldo diperbarui | [ ] |
| TC-08 | Filter kategori | Hanya kategori terpilih tampil | [ ] |
| TC-09 | Filter bulan | Hanya bulan terpilih tampil | [ ] |
| TC-10 | Matikan internet, buka app | Data cache tampil + banner offline | [ ] |
| TC-11 | Matikan internet, tambah data | Pesan error jelas, app tidak crash | [ ] |
| TC-12 | Ganti tema, restart app | Tema tetap | [ ] |
| TC-13 | Putar layar / tablet | Layout tidak overflow | [ ] |
| TC-14 | `flutter analyze` | 0 error | [ ] |
