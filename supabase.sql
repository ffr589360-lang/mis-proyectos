-- Mis Proyectos: tabla compartida
-- Cambia TU_CORREO@ejemplo.com por tu correo (el mismo que en config.js) y pulsa RUN

create table if not exists public.mis_proyectos (
  id         text primary key,
  data       jsonb not null,
  orden      int  not null default 0,
  updated_at timestamptz not null default now()
);

alter table public.mis_proyectos enable row level security;

drop policy if exists "todos leen"   on public.mis_proyectos;
drop policy if exists "admin edita"  on public.mis_proyectos;

-- Cualquiera puede ver la lista
create policy "todos leen" on public.mis_proyectos
  for select using (true);

-- Solo tú puedes crear, cambiar y borrar
create policy "admin edita" on public.mis_proyectos
  for all to authenticated
  using      ( lower(auth.jwt() ->> 'email') = lower('ffr589360@gmail.com') )
  with check ( lower(auth.jwt() ->> 'email') = lower('ffr589360@gmail.com') );
