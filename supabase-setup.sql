-- Ejecutar en Supabase > SQL Editor.
create table if not exists public.gifts (
  day integer primary key check (day between 1 and 24),
  title text not null default '',
  type text not null default 'message' check (type in ('message','image','video','link')),
  message text not null default '',
  media_url text,
  updated_at timestamptz not null default now()
);

alter table public.gifts enable row level security;

-- Cualquiera puede leer las sorpresas para que Jazmin pueda verlas.
create policy "Public can read gifts"
on public.gifts for select
to anon, authenticated
using (true);

-- IMPORTANTE: crear primero el usuario administrador en Authentication > Users.
-- Luego reemplazar UUID_ADMIN por el UUID real del usuario administrador.
create table if not exists public.calendar_admins (
  user_id uuid primary key references auth.users(id) on delete cascade
);
alter table public.calendar_admins enable row level security;

create policy "Admins can read own admin record"
on public.calendar_admins for select
to authenticated
using (auth.uid() = user_id);

create policy "Only calendar admins can insert gifts"
on public.gifts for insert
to authenticated
with check (exists(select 1 from public.calendar_admins a where a.user_id = auth.uid()));

create policy "Only calendar admins can update gifts"
on public.gifts for update
to authenticated
using (exists(select 1 from public.calendar_admins a where a.user_id = auth.uid()))
with check (exists(select 1 from public.calendar_admins a where a.user_id = auth.uid()));

-- Después de crear el usuario administrador, ejecutar:
-- insert into public.calendar_admins(user_id) values ('UUID_ADMIN');
