-- Rode uma vez no Supabase: SQL Editor > New query > Run
create table public.planner (
  user_id uuid not null default auth.uid() references auth.users(id),
  ano int not null,
  dados jsonb not null,
  atualizado_em timestamptz not null default now(),
  primary key (user_id, ano)
);
alter table public.planner enable row level security;
create policy "somente a dona" on public.planner for all to authenticated
  using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.planner to authenticated;
