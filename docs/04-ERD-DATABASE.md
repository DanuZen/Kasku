# ERD & Skema Database

## 1. ERD (Supabase / PostgreSQL)
```mermaid
erDiagram
    CATEGORIES ||--o{ TRANSACTIONS : "memiliki"
    CATEGORIES {
        uuid id PK
        text name
        text icon
        text color
        timestamptz created_at
    }
    TRANSACTIONS {
        uuid id PK
        text title
        numeric amount
        text type "income | expense"
        uuid category_id FK
        date transaction_date
        text note
        timestamptz created_at
        timestamptz updated_at
    }
```

## 2. Endpoint REST (otomatis dari Supabase PostgREST)
Base URL: `https://<project-ref>.supabase.co/rest/v1`
Header wajib: `apikey: <anon-key>`, `Authorization: Bearer <anon-key>`

| Operasi | Method | Endpoint |
|---|---|---|
| Read semua | GET | `/transactions?select=*,categories(*)&order=transaction_date.desc` |
| Create | POST | `/transactions` |
| Update | PATCH | `/transactions?id=eq.<id>` |
| Delete | DELETE | `/transactions?id=eq.<id>` |
| Read kategori | GET | `/categories?select=*` |
| Tambah kategori | POST | `/categories` |

> Di Flutter dipakai paket `supabase_flutter` (membungkus REST di atas).

## 3. Skema Cache Lokal (sqflite)
Tabel `transactions_cache`, kolom mengikuti `transactions` ditambah `category_name`, `category_color`, `synced_at`.

## 4. shared_preferences
| Key | Tipe | Fungsi |
|---|---|---|
| `theme_mode` | String (`light`/`dark`/`system`) | Tema |
| `last_filter_category` | String? | Filter terakhir |
| `last_filter_month` | String? | Bulan terakhir |

SQL lengkap: `supabase/schema.sql`
