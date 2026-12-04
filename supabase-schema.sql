-- Optional Supabase schema for future cloud sync.
-- Run in Supabase SQL Editor. Supabase Auth handles password storage; never store passwords here.
create table if not exists public.trainee_progress (
  user_id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null default 'Trainee',
  xp integer not null default 0 check (xp >= 0),
  completed_lab_ids text[] not null default '{}',
  updated_at timestamptz not null default now()
);
alter table public.trainee_progress enable row level security;
create policy "read own progress" on public.trainee_progress for select using (auth.uid() = user_id);
create policy "insert own progress" on public.trainee_progress for insert with check (auth.uid() = user_id);
create policy "update own progress" on public.trainee_progress for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
