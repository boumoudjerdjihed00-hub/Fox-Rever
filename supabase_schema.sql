create table if not exists public.fox_river_saves (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete cascade,
  slot_number smallint not null default 0 check (slot_number between 0 and 3),
  save_version text not null default '2.0',
  checkpoint_id text not null,
  chapter smallint not null default 0,
  mission text not null default '',
  player_state jsonb not null default '{}'::jsonb,
  reputation jsonb not null default '{}'::jsonb,
  trust jsonb not null default '{}'::jsonb,
  investigation jsonb not null default '{}'::jsonb,
  decisions jsonb not null default '{}'::jsonb,
  side_missions_completed jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now(),
  unique (user_id, slot_number)
);

alter table public.fox_river_saves enable row level security;

create policy "users_manage_own_saves"
  on public.fox_river_saves
  for all
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
