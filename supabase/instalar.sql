-- Cuerpo de bombero: tabla, permisos y fotos.
-- Todo lleva el prefijo "stronger" para poder convivir con otra app en el mismo proyecto.
-- Pegar entero en Supabase > SQL Editor > Run. Se puede ejecutar más de una vez.

-- 1. Registros: sesiones, marcas, medidas y fichas de fotos
create table if not exists public.stronger_registros (
  user_id uuid   not null default auth.uid() references auth.users (id) on delete cascade,
  id      text   not null check (char_length(id) <= 40),
  datos   jsonb  not null check (pg_column_size(datos) < 200000),
  t       bigint not null,  -- momento del cambio, en milisegundos
  primary key (user_id, id)
);

alter table public.stronger_registros enable row level security;

revoke all on public.stronger_registros from anon, authenticated;
grant select, insert, update, delete on public.stronger_registros to authenticated;

drop policy if exists "stronger: cada uno lo suyo" on public.stronger_registros;
create policy "stronger: cada uno lo suyo" on public.stronger_registros
  for all to authenticated
  using ((select auth.uid()) = user_id)
  with check ((select auth.uid()) = user_id);

-- Si dos dispositivos guardan lo mismo, gana el cambio más reciente
create or replace function public.stronger_mas_reciente()
returns trigger language plpgsql set search_path = '' as $$
begin
  if new.t < old.t then return null; end if;
  return new;
end $$;

drop trigger if exists mas_reciente on public.stronger_registros;
create trigger mas_reciente before update on public.stronger_registros
  for each row execute function public.stronger_mas_reciente();

-- 2. Fotos: almacén privado, cada usuario en su carpeta
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('stronger-fotos', 'stronger-fotos', false, 1048576, array['image/jpeg'])
on conflict (id) do update
  set public = false, file_size_limit = excluded.file_size_limit, allowed_mime_types = excluded.allowed_mime_types;

drop policy if exists "stronger: cada uno sus fotos" on storage.objects;
create policy "stronger: cada uno sus fotos" on storage.objects
  for all to authenticated
  using (bucket_id = 'stronger-fotos' and (storage.foldername(name))[1] = (select auth.uid())::text)
  with check (bucket_id = 'stronger-fotos' and (storage.foldername(name))[1] = (select auth.uid())::text);
