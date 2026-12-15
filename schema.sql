-- Jalankan di Supabase: SQL Editor > New query > Run

create table if not exists public.catatan (
  id          bigint generated always as identity primary key,
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  type        text not null check (type in ('galon', 'lpg3', 'lpg12')),
  qty         integer not null check (qty > 0),
  price       numeric not null check (price >= 0),
  tanggal     date not null,
  note        text,
  created_at  timestamptz not null default now()
);

create index if not exists catatan_user_tanggal_idx on public.catatan (user_id, tanggal desc);

-- Row Level Security: setiap pengguna hanya bisa melihat dan mengubah datanya sendiri
alter table public.catatan enable row level security;

create policy "catatan_select_own" on public.catatan
  for select to authenticated using (user_id = (select auth.uid()));

create policy "catatan_insert_own" on public.catatan
  for insert to authenticated with check (user_id = (select auth.uid()));

create policy "catatan_update_own" on public.catatan
  for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

create policy "catatan_delete_own" on public.catatan
  for delete to authenticated using (user_id = (select auth.uid()));
