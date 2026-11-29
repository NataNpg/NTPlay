-- Proteção das tabelas do NTPlay (pode rodar mais de uma vez sem problema).
-- A função ntsync usa a chave de serviço (service_role), que passa por cima do RLS:
-- o site e os apps continuam funcionando igual. Quem tentar ler as tabelas direto
-- pela API pública do Supabase (chave anon) não consegue mais nada.

alter table if exists public.ntplay_accounts enable row level security;
alter table if exists public.ntplay_admin_kv enable row level security;
alter table if exists public.ntplay_attempts enable row level security;

revoke all on table public.ntplay_accounts from anon, authenticated;
revoke all on table public.ntplay_admin_kv from anon, authenticated;
revoke all on table public.ntplay_attempts from anon, authenticated;

-- Conferência: as três linhas devem mostrar rls_ligado = true
select relname as tabela, relrowsecurity as rls_ligado
from pg_class
where relname in ('ntplay_accounts', 'ntplay_admin_kv', 'ntplay_attempts')
order by relname;
