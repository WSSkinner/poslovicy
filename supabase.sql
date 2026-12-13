-- Таблица чемпионов для игры «Пословицы с продолжением».
-- Выполнить один раз: Supabase → SQL Editor → New query → вставить → Run.
create table if not exists public.champions (
  id     text primary key check (char_length(id) between 6 and 40),
  name   text not null check (char_length(name) between 1 and 20),
  score  int  not null check (score >= 0),
  n      int  not null check (n in (5, 10, 20)),
  ms     int  not null check (ms between 0 and 10000),
  mode   text not null check (mode in ('build', 'mean', 'mix')),
  duel   boolean not null default false,
  at     bigint not null,
  created_at timestamptz not null default now(),
  check (score <= n)
);

alter table public.champions enable row level security;

-- Права для публичного ключа (в новых проектах Supabase не выдаются автоматически).
grant select, insert on public.champions to anon;

-- Читать таблицу могут все.
create policy "champions read" on public.champions
  for select to anon using (true);

-- Добавлять результаты могут все; менять и удалять чужие записи — никто
-- (правил на update/delete нет, поэтому они запрещены).
create policy "champions insert" on public.champions
  for insert to anon with check (true);
