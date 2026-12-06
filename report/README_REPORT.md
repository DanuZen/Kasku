> **Catatan:** laporan final memakai template kampus: `Laporan_KasKu_Template_UNP.docx` (ekspor ke PDF sebelum submit). Jalur Pandoc di bawah hanya alternatif.

# Panduan Menyusun Laporan (Mudah Dikerjakan di Antigravity)

> Asumsi: "Antigravity" = IDE/agen AI Google Antigravity. Jika yang dimaksud alat lain, alurnya tetap sama (agen membaca folder, mengisi template, menjalankan skrip build).

## Alur 6 Langkah
1. **Kode selesai dulu** (minimal CRUD berjalan) agar screenshot dan penjelasan akurat.
2. **Ambil 6 screenshot** → simpan di `report/assets/screenshots/` dengan nama persis seperti di `assets/README.md`.
3. **Buka folder proyek di Antigravity**, lalu tempel prompt dari `AGENT_PROMPT.md` ke agen.
4. Agen merender diagram, mengisi `report.md`, dan build PDF.
5. **Anda cek** placeholder `{{...}}` (nama, NIM, link, kendala) dan isi manual.
6. Jalankan `python report/build/check_pages.py` → pastikan **≤ 5 halaman**, lalu submit PDF.

## Struktur Folder
```
report/
├── report.md                  # template laporan (diisi agen)
├── AGENT_PROMPT.md            # prompt siap salin
├── README_REPORT.md           # panduan ini
├── Laporan_KasKu.pdf          # hasil build
├── assets/
│   ├── README.md              # daftar screenshot & diagram
│   ├── screenshots/           # 01-home.png ... 06-offline-error.png
│   └── diagrams/              # *.mmd (sumber) + *.png (hasil)
└── build/
    ├── render_diagrams.sh
    ├── build_pdf.sh
    ├── style.css
    └── check_pages.py
```

## Anggaran Halaman (maks. 5)
| Hal. | Bagian | Isi | Wajib sesuai soal |
|---|---|---|---|
| 1 | Pendahuluan | Deskripsi, target pengguna, anggota, tautan | – |
| 2 | Use case & alur | 2 diagram + penjelasan | Use Case Diagram / alur |
| 3 | Arsitektur | Diagram lapisan, peran tiap lapisan, folder | Struktur arsitektur state management |
| 4 | Antarmuka | 6 screenshot (grid 2×3) + keterangan | Screenshot + penjelasan |
| 5 | Backend, lokal, penutup | API, cache, kendala, kesimpulan | – |

## Prasyarat Alat
```bash
# Pandoc + salah satu engine PDF
sudo apt install pandoc texlive-xetex      # opsi A (LaTeX)
pip install weasyprint                      # opsi B (HTML->PDF), pandoc tetap dibutuhkan
pip install pypdf                           # untuk cek halaman
node -v                                     # untuk mermaid-cli (npx)
```
Windows: install Pandoc dari pandoc.org dan MiKTeX; atau gunakan jalur cadangan di bawah.

## Jalur Cadangan (tanpa Pandoc)
Tulis di Google Docs/Word, tempel diagram PNG dan screenshot, ekspor PDF, lalu hitung halaman manual.

## Tips Agar Muat 5 Halaman
- Screenshot ditata grid 2×3 dengan `width` kecil; jangan satu gambar per halaman.
- Diagram `width=65–70%`.
- Penjelasan tiap screenshot maksimal 2 kalimat.
- Hindari tempel kode panjang; cukup pohon folder dan 1 alur contoh.

## Daftar Cek Sebelum Submit
- [ ] ≤ 5 halaman
- [ ] Ada Use Case Diagram / alur aplikasi
- [ ] Ada struktur arsitektur state management
- [ ] Ada screenshot antarmuka utama + penjelasan
- [ ] Tidak ada placeholder `{{...}}` tersisa
- [ ] Tidak ada API key/anon key terlihat
- [ ] Link repo (public/collaborator) dan link video sudah benar
