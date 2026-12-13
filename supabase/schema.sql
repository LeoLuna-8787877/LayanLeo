-- Layan's Little Universe — shared data schema
-- Run this in Supabase SQL Editor only after creating a Supabase project.
-- The current website is local-only until Supabase Auth + sync are connected.

create extension if not exists pgcrypto;

create table if not exists public.universes (
  id uuid primary key default gen_random_uuid(),
  name text not null default 'Layan’s Little Universe',
  created_at timestamptz not null default now()
);

create table if not exists public.universe_members (
  universe_id uuid not null references public.universes(id) on delete cascade,
  user_id uuid not null references auth.users(id) on delete cascade,
  display_name text not null check (display_name in ('Leo','Layan')),
  created_at timestamptz not null default now(),
  primary key (universe_id, user_id),
  unique (universe_id, display_name)
);

create table if not exists public.memories (
  id uuid primary key default gen_random_uuid(),
  universe_id uuid not null references public.universes(id) on delete cascade,
  author_id uuid not null references auth.users(id) on delete cascade,
  kind text not null check (kind in ('wishes','songs','photos','notes')),
  title text not null default '',
  body text not null default '',
  url text,
  image_path text,
  pinned boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create index if not exists memories_universe_created_idx
  on public.memories (universe_id, created_at desc);

alter table public.universes enable row level security;
alter table public.universe_members enable row level security;
alter table public.memories enable row level security;

-- Members can see only the universe(s) they belong to.
drop policy if exists "members can read their universe" on public.universes;
create policy "members can read their universe" on public.universes
for select to authenticated
using (exists (
  select 1 from public.universe_members m
  where m.universe_id = universes.id and m.user_id = auth.uid()
));

drop policy if exists "members can read membership" on public.universe_members;
create policy "members can read membership" on public.universe_members
for select to authenticated
using (exists (
  select 1 from public.universe_members mine
  where mine.universe_id = universe_members.universe_id
    and mine.user_id = auth.uid()
));

drop policy if exists "members can read shared memories" on public.memories;
create policy "members can read shared memories" on public.memories
for select to authenticated
using (exists (
  select 1 from public.universe_members m
  where m.universe_id = memories.universe_id and m.user_id = auth.uid()
));

drop policy if exists "members can add shared memories" on public.memories;
create policy "members can add shared memories" on public.memories
for insert to authenticated
with check (
  author_id = auth.uid()
  and exists (
    select 1 from public.universe_members m
    where m.universe_id = memories.universe_id and m.user_id = auth.uid()
  )
);

drop policy if exists "authors can update their memories" on public.memories;
create policy "authors can update their memories" on public.memories
for update to authenticated
using (author_id = auth.uid())
with check (author_id = auth.uid());

drop policy if exists "authors can delete their memories" on public.memories;
create policy "authors can delete their memories" on public.memories
for delete to authenticated
using (author_id = auth.uid());

-- Create a private Storage bucket named "universe-photos" in Supabase Storage.
-- Add storage policies after creating the universe and its two authenticated members.
