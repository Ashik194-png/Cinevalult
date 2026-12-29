-- Optional Zero-Budget Cloud Sync Schema for Supabase (PostgreSQL + Row-Level Security)
-- Enable Google OAuth in Supabase Dashboard -> Authentication -> Providers -> Google.

create table if not exists public.user_library (
  user_id uuid primary key references auth.users(id) on delete cascade,
  settings jsonb not null default '{}'::jsonb,
  catalog jsonb not null default '[]'::jsonb,
  tracking jsonb not null default '{}'::jsonb,
  collections jsonb not null default '[]'::jsonb,
  history jsonb not null default '[]'::jsonb,
  schema_version integer not null default 2,
  updated_at timestamptz not null default now()
);

alter table public.user_library enable row level security;

create policy "Users can read own library"
  on public.user_library for select
  using (auth.uid() = user_id);

create policy "Users can insert own library"
  on public.user_library for insert
  with check (auth.uid() = user_id);

create policy "Users can update own library"
  on public.user_library for update
  using (auth.uid() = user_id)
  with check (auth.uid() = user_id);
