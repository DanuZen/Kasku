# Prompt untuk Agen (Antigravity / AI IDE lain)

Salin blok di bawah ke agen, lalu lampirkan/arahkan ke folder proyek.

---
```text
Peran: kamu membantu menyusun laporan PDF proyek akhir Flutter "KasKu".

Konteks & sumber (baca dulu, jangan mengarang):
- README.md, docs/01-PRD.md, docs/03-WORKFLOW.md, docs/04-ERD-DATABASE.md, docs/06-ARCHITECTURE.md
- Kode aktual di lib/ (pakai nama file/kelas yang benar-benar ada)
- report/report.md  = template laporan (isi semua placeholder {{...}})
- report/assets/screenshots/ = screenshot aplikasi
- report/assets/diagrams/   = diagram (.mmd sumber, .png hasil)

Aturan wajib:
1. Total laporan MAKSIMAL 5 halaman PDF (A4, font 11 pt, margin 2 cm).
2. Wajib memuat: (a) Use Case Diagram / alur aplikasi, (b) struktur arsitektur state management,
   (c) screenshot antarmuka utama beserta penjelasan tiap screenshot.
3. Jangan menulis fakta yang tidak ada di kode/dokumen. Jika data kurang (nama anggota, link), biarkan
   placeholder {{...}} dan daftarkan di bagian "Yang perlu saya isi".
4. Bahasa Indonesia formal, kalimat singkat, tanpa paragraf lebih dari 5 baris.
5. Jangan menampilkan SUPABASE_ANON_KEY atau isi .env di laporan.

Langkah kerja:
1. Baca sumber, lalu tampilkan rencana singkat (maks. 8 poin) sebelum mengubah file.
2. Render diagram: jalankan `bash report/build/render_diagrams.sh`.
3. Isi report/report.md sesuai template; referensikan gambar dengan path relatif.
4. Build PDF: `bash report/build/build_pdf.sh`
5. Cek jumlah halaman: `python report/build/check_pages.py` -> harus <= 5. Jika lebih,
   perkecil gambar dulu, lalu ringkas teks (jangan kecilkan font di bawah 10.5 pt).
6. Keluarkan ringkasan: jumlah halaman, daftar placeholder yang belum terisi, dan daftar screenshot yang masih kurang.
```
---
