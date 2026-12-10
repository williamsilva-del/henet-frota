-- BANCO DE DADOS | SISTEMA DE GESTÃO DE FROTA HENET
-- Execute todo este arquivo no Supabase > SQL Editor > New query.
-- As tabelas são protegidas por RLS e somente usuários autenticados podem consultar/alterar.

create table if not exists public.veiculos (
  id uuid primary key default gen_random_uuid(),
  placa text not null unique,
  modelo text not null,
  tipo text,
  ano integer,
  "kmInicial" numeric default 0,
  km numeric not null default 0,
  motorista text,
  status text not null default 'Ativo',
  "proxRevKm" numeric,
  "proxRevData" date,
  "vencCRLV" date,
  "vencSeguro" date,
  created_at timestamptz not null default now()
);

create table if not exists public.custos (
  id uuid primary key default gen_random_uuid(),
  "veiculoId" uuid not null,
  data date not null default current_date,
  categoria text,
  valor numeric(12,2) not null default 0,
  descr text,
  created_at timestamptz not null default now()
);

create table if not exists public.manutencoes (
  id uuid primary key default gen_random_uuid(),
  "veiculoId" uuid not null,
  data date not null default current_date,
  tipo text,
  status text not null default 'Agendada',
  descr text not null,
  oficina text,
  km numeric,
  valor numeric(12,2) default 0,
  created_at timestamptz not null default now()
);

create table if not exists public.infracoes (
  id uuid primary key default gen_random_uuid(),
  "veiculoId" uuid not null,
  data date not null default current_date,
  descr text not null,
  motorista text,
  pontos integer default 0,
  valor numeric(12,2) default 0,
  status text not null default 'Pendente',
  created_at timestamptz not null default now()
);

create table if not exists public.incidentes (
  id uuid primary key default gen_random_uuid(),
  "veiculoId" uuid not null,
  data date not null default current_date,
  tipo text,
  gravidade text,
  descr text not null,
  custo numeric(12,2) default 0,
  status text not null default 'Aberto',
  created_at timestamptz not null default now()
);

create index if not exists custos_data_idx on public.custos(data);
create index if not exists manutencoes_veiculo_idx on public.manutencoes("veiculoId");
create index if not exists infracoes_veiculo_idx on public.infracoes("veiculoId");
create index if not exists incidentes_veiculo_idx on public.incidentes("veiculoId");

alter table public.veiculos enable row level security;
alter table public.custos enable row level security;
alter table public.manutencoes enable row level security;
alter table public.infracoes enable row level security;
alter table public.incidentes enable row level security;

-- Políticas de acesso: todos os usuários que receberam conta podem operar os registros.
-- Não habilite acesso público/anon para estas tabelas.
do $$
declare t text;
begin
  foreach t in array array['veiculos','custos','manutencoes','infracoes','incidentes'] loop
    execute format('drop policy if exists "Acesso para usuarios autenticados" on public.%I', t);
    execute format('create policy "Acesso para usuarios autenticados" on public.%I for all to authenticated using (true) with check (true)', t);
  end loop;
end $$;

grant usage on schema public to authenticated;
grant select, insert, update, delete on public.veiculos, public.custos, public.manutencoes, public.infracoes, public.incidentes to authenticated;
