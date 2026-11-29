create table if not exists public.vaultly_data (
 user_id uuid primary key references auth.users(id) on delete cascade,
 payload jsonb not null,
 updated_at timestamptz not null default now()
);
alter table public.vaultly_data enable row level security;
revoke all on public.vaultly_data from anon;
grant select, insert, update, delete on public.vaultly_data to authenticated;
create policy "read own data" on public.vaultly_data for select to authenticated using ((select auth.uid()) = user_id);
create policy "insert own data" on public.vaultly_data for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "update own data" on public.vaultly_data for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
