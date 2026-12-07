-- Meu Cantinho · Supabase schema inicial
-- Execute no SQL Editor do seu projeto Supabase.
-- IMPORTANTE: mantenha RLS habilitado. Nunca coloque a chave service_role no HTML.

create table if not exists public.user_data (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.user_data enable row level security;

drop policy if exists "Users can read own data" on public.user_data;
create policy "Users can read own data"
on public.user_data for select
using (auth.uid() = user_id);

drop policy if exists "Users can insert own data" on public.user_data;
create policy "Users can insert own data"
on public.user_data for insert
with check (auth.uid() = user_id);

drop policy if exists "Users can update own data" on public.user_data;
create policy "Users can update own data"
on public.user_data for update
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- Opcional: bucket privado para fotos do diário.
-- Crie um bucket chamado "memories" no Storage, marque-o como Private,
-- e aplique políticas para que cada pessoa acesse apenas a pasta cujo nome é seu auth.uid().
