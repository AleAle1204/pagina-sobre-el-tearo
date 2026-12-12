create table if not exists public.obras_teatro (
  id uuid primary key default gen_random_uuid(),
  titulo text not null,
  autor text not null,
  genero text not null,
  anio integer not null check (anio between 0 and 9999),
  created_at timestamptz not null default now()
);

alter table public.obras_teatro enable row level security;

drop policy if exists "Users manage their own theatre works" on public.obras_teatro;
drop policy if exists "Public can manage practice theatre works" on public.obras_teatro;
create policy "Public can manage practice theatre works"
on public.obras_teatro
for all
to anon, authenticated
using (true)
with check (true);

grant select, insert, update, delete on public.obras_teatro to anon, authenticated;