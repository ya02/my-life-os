-- My Life OS: private cloud data table
-- Run this in Supabase Dashboard -> SQL Editor.
create table if not exists public.life_items (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  type text not null check (type in ('task','goal','capture','project','personal','spirit_note')),
  title text not null,
  data jsonb not null default '{}'::jsonb,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.life_items enable row level security;

drop policy if exists "Users can read own life items" on public.life_items;
create policy "Users can read own life items"
on public.life_items for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can insert own life items" on public.life_items;
create policy "Users can insert own life items"
on public.life_items for insert
to authenticated
with check (auth.uid() = user_id);

drop policy if exists "Users can update own life items" on public.life_items;
create policy "Users can update own life items"
on public.life_items for update
to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

drop policy if exists "Users can delete own life items" on public.life_items;
create policy "Users can delete own life items"
on public.life_items for delete
to authenticated
using (auth.uid() = user_id);

create index if not exists life_items_user_created_idx
on public.life_items (user_id, created_at desc);

-- Realtime publication is required for near-real-time sync between devices.
do $$
begin
  alter publication supabase_realtime add table public.life_items;
exception when duplicate_object then null;
end $$;
