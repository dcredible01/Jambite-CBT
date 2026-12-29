-- JAMBITE starter schema. Apply in Supabase SQL Editor after creating a project.
create extension if not exists pgcrypto;
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  email text,
  exam_year integer,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create table if not exists public.practice_results (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  subject text not null,
  score integer not null check (score >= 0),
  total_questions integer not null check (total_questions > 0),
  completed_at timestamptz not null default now()
);
create table if not exists public.app_releases (
  id uuid primary key default gen_random_uuid(),
  version text not null,
  file_size_bytes bigint not null check (file_size_bytes > 0),
  download_url text not null,
  min_android text,
  release_notes text,
  published boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.practice_results enable row level security;
alter table public.app_releases enable row level security;
create policy "Users can read own profile" on public.profiles for select using (auth.uid() = id);
create policy "Users can update own profile" on public.profiles for update using (auth.uid() = id);
create policy "Users can read own results" on public.practice_results for select using (auth.uid() = user_id);
create policy "Users can insert own results" on public.practice_results for insert with check (auth.uid() = user_id);
create policy "Anyone can read published releases" on public.app_releases for select using (published = true);
