# Alur Aplikasi & Alur Kerja Pengembangan

## 1. Use Case Diagram
```mermaid
flowchart LR
    U([Pengguna])
    subgraph KasKu
        UC1(Lihat daftar transaksi)
        UC2(Tambah transaksi)
        UC3(Ubah transaksi)
        UC4(Hapus transaksi)
        UC5(Lihat ringkasan saldo)
        UC6(Filter kategori / bulan)
        UC7(Ganti tema)
        UC8(Tambah kategori)
    end
    U --> UC1 & UC2 & UC3 & UC4 & UC5 & UC6 & UC7 & UC8
```

## 2. Alur Navigasi Layar
```mermaid
flowchart TD
    S[Splash / Init] --> H[Beranda: ringkasan + daftar]
    H -->|FAB +| F[Form Transaksi - Tambah]
    H -->|Tap item| D[Detail Transaksi]
    D -->|Edit| E[Form Transaksi - Ubah]
    D -->|Hapus| C{Konfirmasi}
    C -->|Ya| H
    C -->|Batal| D
    F -->|Simpan| H
    E -->|Simpan| H
    H --> K[Kategori]
    H --> P[Pengaturan: tema]
```

## 3. Alur Data (Create) – Sequence
```mermaid
sequenceDiagram
    participant UI as Screen (UI)
    participant PR as TransactionProvider
    participant RP as TransactionRepository
    participant API as SupabaseService (REST)
    participant DB as LocalDbService (sqflite)

    UI->>PR: addTransaction(data)
    PR->>PR: status = loading
    PR->>RP: create(data)
    RP->>API: POST /transactions
    API-->>RP: 201 + row
    RP->>DB: upsert cache
    RP-->>PR: Transaction
    PR->>PR: status = success, notifyListeners()
    PR-->>UI: rebuild (Consumer)
```

## 4. Alur Data (Read dengan Offline Fallback)
```mermaid
flowchart TD
    A[Provider.fetch] --> B{Internet?}
    B -->|Ya| C[GET Supabase]
    C -->|Sukses| D[Simpan ke cache sqflite] --> E[Tampilkan data]
    C -->|Gagal| F[Ambil dari cache]
    B -->|Tidak| F
    F -->|Ada| G[Tampilkan data + banner offline]
    F -->|Kosong| H[Tampilkan error + Coba lagi]
```

## 5. Alur Kerja Git (Tim)
- Branch utama: `main` (stabil). Pengembangan: `develop`.
- Satu fitur = satu branch: `feat/crud-transaksi`, `feat/local-cache`, `docs/readme`.
- Commit pesan singkat: `feat: tambah form transaksi`, `fix: validasi nominal`, `docs: update ERD`.
- Merge lewat Pull Request, minimal 1 anggota me-review.
- Jangan commit `.env`. Gunakan `.env.example`.

## 6. Alur Kerja Pengerjaan
```mermaid
flowchart LR
    A[Setup & Backend] --> B[Fondasi Kode] --> C[Fitur CRUD] --> D[Cache Lokal] --> E[Polish UI/UX] --> F[Dokumentasi] --> G[Video Demo] --> H[Submit]
```
Rincian tugas: `05-TASKS.md`.
