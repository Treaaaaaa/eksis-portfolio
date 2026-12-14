-- Schema Database Portfolio Muhammad Ridho Alfiansyah (Supabase PostgreSQL)
-- Jalankan seluruh script ini di Supabase Dashboard -> SQL Editor -> New query -> Run

create table if not exists public.messages (
  id bigint generated always as identity primary key,
  name text not null,
  email text not null,
  message text not null,
  created_at timestamptz not null default now(),
  constraint messages_name_length_chk check (char_length(trim(name)) between 2 and 100),
  constraint messages_email_valid_chk check (
    char_length(trim(email)) <= 100
    and email ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'
  ),
  constraint messages_body_length_chk check (char_length(trim(message)) between 5 and 1000)
);

-- Ekspos tabel ke Data API (wajib di Supabase agar REST API bisa mengakses tabel)
grant usage on schema public to anon, authenticated;
grant select, insert on table public.messages to anon, authenticated;

-- Aktifkan Row Level Security (RLS)
alter table public.messages enable row level security;

-- Hapus policy lama jika script dijalankan ulang
drop policy if exists "Allow public read messages" on public.messages;
drop policy if exists "Allow public insert messages" on public.messages;

-- Izinkan pengunjung membaca pesan terbaru
create policy "Allow public read messages"
  on public.messages
  for select
  to anon, authenticated
  using (true);

-- Izinkan pengunjung mengirim pesan dengan validasi input
create policy "Allow public insert messages"
  on public.messages
  for insert
  to anon, authenticated
  with check (
    char_length(trim(name)) between 2 and 100
    and char_length(trim(email)) <= 100
    and email ~ '^[^[:space:]@]+@[^[:space:]@]+\.[^[:space:]@]+$'
    and char_length(trim(message)) between 5 and 1000
  );

-- Data contoh awal (hanya dimasukkan jika tabel masih kosong)
insert into public.messages (name, email, message)
select seed.name, seed.email, seed.message
from (
  values
    
) as seed(name, email, message)
where not exists (select 1 from public.messages limit 1);
