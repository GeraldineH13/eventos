-- Tabla única para todos los eventos. Pegar en Supabase → SQL Editor → Run.
create table if not exists public.items (
  id text primary key,
  event text not null,
  kind text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create index if not exists items_event_idx on public.items (event);
create index if not exists items_kind_idx on public.items (kind);

alter table public.items enable row level security;
grant select, insert, update, delete on public.items to anon, authenticated;

-- Acceso abierto con link y nombre (sin cuentas), con límites de tamaño.
drop policy if exists "leer" on public.items;
drop policy if exists "crear" on public.items;
drop policy if exists "editar" on public.items;
drop policy if exists "borrar" on public.items;
create policy "leer" on public.items for select to anon, authenticated using (true);
create policy "crear" on public.items for insert to anon, authenticated
  with check (length(id) < 160 and length(event) < 80 and pg_column_size(data) < 20000);
create policy "editar" on public.items for update to anon, authenticated
  using (true) with check (length(id) < 160 and pg_column_size(data) < 20000);
create policy "borrar" on public.items for delete to anon, authenticated using (kind <> 'event');
