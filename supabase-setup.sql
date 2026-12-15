-- Luna's Little Universe: shared entries table
create table if not exists public.luna_entries (
  id uuid primary key,
  type text not null check (type in ('wishes','songs','photos','notes')),
  author text not null check (author in ('leo','layan')),
  title text not null default '',
  body text not null default '',
  url text not null default '',
  image text,
  created bigint not null,
  pinned boolean not null default false
);

alter table public.luna_entries enable row level security;

drop policy if exists "Public can read Luna entries" on public.luna_entries;
create policy "Public can read Luna entries"
on public.luna_entries for select
to anon
using (true);

drop policy if exists "Public can add Luna entries" on public.luna_entries;
create policy "Public can add Luna entries"
on public.luna_entries for insert
to anon
with check (true);

drop policy if exists "Public can update Luna entries" on public.luna_entries;
create policy "Public can update Luna entries"
on public.luna_entries for update
to anon
using (true)
with check (true);

drop policy if exists "Public can delete Luna entries" on public.luna_entries;
create policy "Public can delete Luna entries"
on public.luna_entries for delete
to anon
using (true);

grant select, insert, update, delete on public.luna_entries to anon;
