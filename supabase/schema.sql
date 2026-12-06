-- Jalankan di Supabase: SQL Editor > New query

create extension if not exists "pgcrypto";

create table if not exists public.categories (
  id uuid primary key default gen_random_uuid(),
  name text not null unique,
  icon text default 'category',
  color text default '#6C63FF',
  created_at timestamptz not null default now()
);

create table if not exists public.transactions (
  id uuid primary key default gen_random_uuid(),
  title text not null check (char_length(title) > 0),
  amount numeric(14,2) not null check (amount > 0),
  type text not null check (type in ('income','expense')),
  category_id uuid references public.categories(id) on delete set null,
  transaction_date date not null default current_date,
  note text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists idx_transactions_date on public.transactions (transaction_date desc);
create index if not exists idx_transactions_category on public.transactions (category_id);

-- auto update updated_at
create or replace function public.set_updated_at() returns trigger as $$
begin new.updated_at = now(); return new; end; $$ language plpgsql;

drop trigger if exists trg_transactions_updated on public.transactions;
create trigger trg_transactions_updated before update on public.transactions
for each row execute function public.set_updated_at();

-- Row Level Security (versi tugas: akses anon diizinkan; untuk produksi ganti dengan auth.uid())
alter table public.categories enable row level security;
alter table public.transactions enable row level security;

drop policy if exists "anon all categories" on public.categories;
create policy "anon all categories" on public.categories for all using (true) with check (true);
drop policy if exists "anon all transactions" on public.transactions;
create policy "anon all transactions" on public.transactions for all using (true) with check (true);

-- Data awal
insert into public.categories (name, icon, color) values
  ('Makanan','restaurant','#FF7043'),
  ('Transportasi','directions_bus','#42A5F5'),
  ('Belanja','shopping_bag','#AB47BC'),
  ('Pendidikan','school','#26A69A'),
  ('Hiburan','movie','#FFCA28'),
  ('Gaji','payments','#66BB6A'),
  ('Lainnya','category','#9E9E9E')
on conflict (name) do nothing;
