-- ===== Panel de Novedades: crear tablas y seguridad =====
-- Copiar todo y ejecutarlo una sola vez en Supabase → SQL Editor → Run

create table if not exists public.panel_datos (
  user_id     uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  datos       jsonb not null,
  version     bigint not null default 1,
  actualizado timestamptz not null default now()
);

create table if not exists public.panel_respaldos (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  fecha   date not null,
  datos   jsonb not null,
  creado  timestamptz not null default now(),
  primary key (user_id, fecha)
);

-- Seguridad a nivel de fila: cada usuario ve y modifica SOLO sus propios datos
alter table public.panel_datos     enable row level security;
alter table public.panel_respaldos enable row level security;

create policy "datos_select" on public.panel_datos for select to authenticated using (auth.uid() = user_id);
create policy "datos_insert" on public.panel_datos for insert to authenticated with check (auth.uid() = user_id);
create policy "datos_update" on public.panel_datos for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

create policy "resp_select" on public.panel_respaldos for select to authenticated using (auth.uid() = user_id);
create policy "resp_insert" on public.panel_respaldos for insert to authenticated with check (auth.uid() = user_id);
create policy "resp_update" on public.panel_respaldos for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "resp_delete" on public.panel_respaldos for delete to authenticated using (auth.uid() = user_id);

-- Nadie sin iniciar sesión puede tocar las tablas
revoke all on public.panel_datos, public.panel_respaldos from anon;
grant select, insert, update on public.panel_datos to authenticated;
grant select, insert, update, delete on public.panel_respaldos to authenticated;

-- Limpieza automática: borra respaldos diarios de más de 60 días al guardar uno nuevo
create or replace function public.limpiar_respaldos() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  delete from public.panel_respaldos where user_id = new.user_id and fecha < current_date - 60;
  return new;
end $$;
drop trigger if exists trg_limpiar_respaldos on public.panel_respaldos;
create trigger trg_limpiar_respaldos after insert on public.panel_respaldos
  for each row execute function public.limpiar_respaldos();
