-- ============================================================
--  Shiver — Painel de Afiliados  |  Supabase Schema
--  Cole este script no SQL Editor do Supabase e execute.
-- ============================================================

-- 1. Tabela principal
create table if not exists public.affiliates (
  id          uuid        primary key default gen_random_uuid(),
  name        text        not null,
  color_idx   int         not null default 0,
  checks      jsonb       not null default '{}'::jsonb,
  status      jsonb       not null default '{"iniciou":false,"iniciouQuem":"","oQueFalta":"","escalar":false}'::jsonb,
  perf        jsonb       not null default '[]'::jsonb,
  created_at  timestamptz not null default now()
);

-- 2. Row Level Security — permite acesso via anon key (ferramenta interna)
alter table public.affiliates enable row level security;

create policy "allow_all_anon" on public.affiliates
  for all
  using (true)
  with check (true);

-- 3. Habilitar Realtime
alter publication supabase_realtime add table public.affiliates;
