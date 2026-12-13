-- Run in Supabase SQL Editor
create table if not exists public.jihad_bk_data (user_id uuid primary key references auth.users(id) on delete cascade, payload jsonb not null default '{"orders":[],"archivedBatches":[]}'::jsonb, updated_at timestamptz not null default now());
alter table public.jihad_bk_data enable row level security;
drop policy if exists "Users can read own jihad bk data" on public.jihad_bk_data;
create policy "Users can read own jihad bk data" on public.jihad_bk_data for select to authenticated using (auth.uid() = user_id);
drop policy if exists "Users can insert own jihad bk data" on public.jihad_bk_data;
create policy "Users can insert own jihad bk data" on public.jihad_bk_data for insert to authenticated with check (auth.uid() = user_id);
drop policy if exists "Users can update own jihad bk data" on public.jihad_bk_data;
create policy "Users can update own jihad bk data" on public.jihad_bk_data for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
grant select, insert, update on public.jihad_bk_data to authenticated;
