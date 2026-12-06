# Kebutuhan Project KasKu (Checklist Persiapan)

Centang sebelum mulai agar pengerjaan tidak terhenti.

## A. Perangkat Lunak di Komputer
| Kebutuhan | Keterangan | Cek |
|---|---|---|
| Flutter SDK (stable) | flutter.dev, tambahkan ke PATH | `flutter --version` |
| Android Studio | Berisi Android SDK, emulator (AVD), dan JDK | `flutter doctor` |
| Android SDK + Command-line Tools | Terima lisensi | `flutter doctor --android-licenses` |
| Emulator Android (AVD) | Pixel, API 33+; atau HP Android dengan USB debugging | `flutter devices` |
| Git | Untuk commit dan push | `git --version` |
| Antigravity | IDE/agen AI yang membuka folder proyek | – |
| Editor angka/dokumen | Word (buka .docx laporan), ekspor ke PDF | – |
| Perekam layar | OBS Studio atau perekam bawaan Windows | – |

`flutter doctor` harus hijau untuk bagian Flutter, Android toolchain, dan Connected device.

## B. Akun
| Akun | Untuk apa |
|---|---|
| GitHub (atau GitLab) | Repository wajib Public atau tambahkan dosen sebagai collaborator |
| Supabase (gratis) | Backend REST API dan database PostgreSQL |
| YouTube atau Google Drive | Upload video demo (Unlisted/Public) |

## C. Data yang Disiapkan
- Supabase: `Project URL` dan `anon public key` (Project Settings, API)
- Nama repo GitHub, mis. `kasku`
- Biodata laporan sudah terisi: Wira Fikri Ramadanu (23343023), Informatika, Fakultas Teknik, UNP; Dosen: Dr. Resmi Darni, S.Kom., M.Kom.

## D. Spesifikasi Komputer yang Disarankan
RAM 8 GB atau lebih (16 GB nyaman untuk emulator), ruang kosong 15 GB, virtualisasi aktif di BIOS (Intel VT-x / AMD-V; Windows: Hyper-V atau WHPX).

## E. Urutan Pengerjaan Singkat
1. Siapkan A, B, C
2. Taruh 2 file di satu folder kosong, buka folder di Antigravity, tempel prompt
3. Jalankan `supabase/schema.sql` di Supabase SQL Editor, isi `.env`
4. Agen mengerjakan Fase 0 sampai 6 (lihat `docs/05-TASKS.md`)
5. Anda: jalankan aplikasi, ambil 6 screenshot, ganti di laporan, ekspor PDF
6. Rekam video 3-5 menit, upload, kumpulkan: link repo, PDF laporan, link video
