-- Job Hunting Tracker – Supabase schema
-- Run this in Supabase: SQL Editor → New query → Run

create table if not exists public.jobs (
  id text not null,
  user_id uuid not null references auth.users (id) on delete cascade,
  company text not null default '',
  title text not null default '',
  location text default '',
  link text default '',
  salary text default '',
  status text not null default 'Researching',
  source text default 'manual',
  description text default '',
  notes text default '',
  closing_date date,
  applied_at timestamptz,
  response_status text not null default 'none',
  response_notes text default '',
  last_contact_at timestamptz,
  cv text,
  cover text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

create index if not exists jobs_user_id_idx on public.jobs (user_id);
create index if not exists jobs_status_idx on public.jobs (user_id, status);
create index if not exists jobs_response_idx on public.jobs (user_id, response_status);

create table if not exists public.profiles (
  user_id uuid primary key references auth.users (id) on delete cascade,
  skills jsonb not null default '[]'::jsonb,
  updated_at timestamptz not null default now()
);

create or replace function public.set_updated_at()
returns trigger
language plpgsql
as $$
begin
  new.updated_at = now();
  return new;
end;
$$;

drop trigger if exists jobs_set_updated_at on public.jobs;
create trigger jobs_set_updated_at
  before update on public.jobs
  for each row execute function public.set_updated_at();

drop trigger if exists profiles_set_updated_at on public.profiles;
create trigger profiles_set_updated_at
  before update on public.profiles
  for each row execute function public.set_updated_at();

alter table public.jobs enable row level security;
alter table public.profiles enable row level security;

drop policy if exists "jobs_select_own" on public.jobs;
create policy "jobs_select_own" on public.jobs
  for select using (auth.uid() = user_id);

drop policy if exists "jobs_insert_own" on public.jobs;
create policy "jobs_insert_own" on public.jobs
  for insert with check (auth.uid() = user_id);

drop policy if exists "jobs_update_own" on public.jobs;
create policy "jobs_update_own" on public.jobs
  for update using (auth.uid() = user_id);

drop policy if exists "jobs_delete_own" on public.jobs;
create policy "jobs_delete_own" on public.jobs
  for delete using (auth.uid() = user_id);

drop policy if exists "profiles_select_own" on public.profiles;
create policy "profiles_select_own" on public.profiles
  for select using (auth.uid() = user_id);

drop policy if exists "profiles_insert_own" on public.profiles;
create policy "profiles_insert_own" on public.profiles
  for insert with check (auth.uid() = user_id);

drop policy if exists "profiles_update_own" on public.profiles;
create policy "profiles_update_own" on public.profiles
  for update using (auth.uid() = user_id);
