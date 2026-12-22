-- Southern Ohio Waterfowl HQ: Supabase starter schema
-- Run in Supabase SQL Editor. Review before production deployment.
create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text,
  created_at timestamptz not null default now()
);

create table if not exists public.sightings (
  id uuid primary key default gen_random_uuid(),
  user_id uuid references auth.users(id) on delete set null,
  species text not null,
  public_area_or_town text not null,
  observation text not null,
  flock_size integer check (flock_size is null or flock_size >= 0),
  observed_at timestamptz not null default now(),
  created_at timestamptz not null default now(),
  moderation_status text not null default 'pending'
    check (moderation_status in ('pending','approved','rejected'))
);

create table if not exists public.saved_locations (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  label text not null,
  latitude double precision,
  longitude double precision,
  notes text,
  created_at timestamptz not null default now(),
  check ((latitude is null and longitude is null) or
         (latitude between -90 and 90 and longitude between -180 and 180))
);

alter table public.profiles enable row level security;
alter table public.sightings enable row level security;
alter table public.saved_locations enable row level security;

create policy "profiles readable by owner" on public.profiles
for select to authenticated using (auth.uid() = id);
create policy "profiles insert own" on public.profiles
for insert to authenticated with check (auth.uid() = id);
create policy "profiles update own" on public.profiles
for update to authenticated using (auth.uid() = id);

-- Public can read approved community reports; signed-in users can submit their own.
create policy "approved sightings are public" on public.sightings
for select to anon, authenticated using (moderation_status = 'approved' or auth.uid() = user_id);
create policy "signed-in users submit pending sightings" on public.sightings
for insert to authenticated with check (auth.uid() = user_id and moderation_status = 'pending');
create policy "users edit own pending sightings" on public.sightings
for update to authenticated using (auth.uid() = user_id and moderation_status = 'pending')
with check (auth.uid() = user_id and moderation_status = 'pending');

create policy "users manage own saved locations" on public.saved_locations
for all to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- Production note: moderation_status should only be changed by a trusted admin/server workflow.
