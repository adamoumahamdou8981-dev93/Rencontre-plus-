-- RENCONTRE PLUS — Supabase PostgreSQL schema (starter)
-- Run in Supabase SQL Editor only after creating a new project.
-- IMPORTANT: review with a qualified developer before production.

create extension if not exists pgcrypto;

create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  display_name text not null check (char_length(display_name) between 2 and 40),
  birth_date date not null,
  city text,
  bio text check (char_length(coalesce(bio,'')) <= 500),
  languages text[] not null default '{}',
  intentions text[] not null default '{}',
  photo_url text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  constraint adult_only check (birth_date <= (current_date - interval '18 years')::date),
  constraint valid_intentions check (intentions <@ array['Amitié','Amour','Mariage']::text[]),
  constraint valid_languages check (languages <@ array['Français','Haoussa','Zarma']::text[])
);

create table if not exists public.likes (
  id uuid primary key default gen_random_uuid(),
  from_user uuid not null references public.profiles(id) on delete cascade,
  to_user uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  unique(from_user,to_user),
  check (from_user <> to_user)
);

create table if not exists public.matches (
  id uuid primary key default gen_random_uuid(),
  user_a uuid not null references public.profiles(id) on delete cascade,
  user_b uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  check (user_a <> user_b),
  unique(user_a,user_b)
);

create table if not exists public.conversations (
  id uuid primary key default gen_random_uuid(),
  user_a uuid not null references public.profiles(id) on delete cascade,
  user_b uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  check (user_a <> user_b),
  unique(user_a,user_b)
);

create table if not exists public.messages (
  id uuid primary key default gen_random_uuid(),
  conversation_id uuid not null references public.conversations(id) on delete cascade,
  sender_id uuid not null references public.profiles(id) on delete cascade,
  body text not null check (char_length(body) between 1 and 3000),
  created_at timestamptz not null default now(),
  read_at timestamptz
);

create table if not exists public.blocks (
  blocker_id uuid not null references public.profiles(id) on delete cascade,
  blocked_id uuid not null references public.profiles(id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key(blocker_id,blocked_id),
  check (blocker_id <> blocked_id)
);

create table if not exists public.reports (
  id uuid primary key default gen_random_uuid(),
  reporter_id uuid not null references public.profiles(id) on delete cascade,
  reported_user_id uuid not null references public.profiles(id) on delete cascade,
  reason text not null check (char_length(reason) between 3 and 500),
  status text not null default 'pending' check (status in ('pending','reviewing','resolved','dismissed')),
  created_at timestamptz not null default now(),
  check (reporter_id <> reported_user_id)
);

create table if not exists public.subscriptions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references public.profiles(id) on delete cascade,
  plan_code text not null check (plan_code in ('monthly','quarterly','annual')),
  price_xof integer not null check (price_xof in (2000,5000,15000)),
  status text not null default 'pending' check (status in ('trial','pending','active','expired','cancelled')),
  starts_at timestamptz,
  ends_at timestamptz,
  provider text check (provider in ('airtel_money','wave','visa')),
  provider_reference text unique,
  created_at timestamptz not null default now()
);

create table if not exists public.trial_claims (
  user_id uuid primary key references public.profiles(id) on delete cascade,
  claimed_at timestamptz not null default now()
);

create index if not exists messages_conversation_created_idx on public.messages(conversation_id, created_at);
create index if not exists profiles_city_idx on public.profiles(city);
create index if not exists subscriptions_user_status_idx on public.subscriptions(user_id,status);

-- Enable RLS on every user-data table.
alter table public.profiles enable row level security;
alter table public.likes enable row level security;
alter table public.matches enable row level security;
alter table public.conversations enable row level security;
alter table public.messages enable row level security;
alter table public.blocks enable row level security;
alter table public.reports enable row level security;
alter table public.subscriptions enable row level security;
alter table public.trial_claims enable row level security;

-- Profiles: authenticated members may see profiles; only owner edits own profile.
create policy "profiles readable by authenticated" on public.profiles
for select to authenticated using (true);
create policy "profile owner inserts" on public.profiles
for insert to authenticated with check (auth.uid() = id);
create policy "profile owner updates" on public.profiles
for update to authenticated using (auth.uid() = id) with check (auth.uid() = id);

create policy "likes participants read" on public.likes
for select to authenticated using (auth.uid() = from_user or auth.uid() = to_user);
create policy "users create own likes" on public.likes
for insert to authenticated with check (auth.uid() = from_user);
create policy "users delete own likes" on public.likes
for delete to authenticated using (auth.uid() = from_user);

create policy "matches participants read" on public.matches
for select to authenticated using (auth.uid() = user_a or auth.uid() = user_b);

create policy "conversation participants read" on public.conversations
for select to authenticated using (auth.uid() = user_a or auth.uid() = user_b);

create policy "message participants read" on public.messages
for select to authenticated using (
  exists (select 1 from public.conversations c
          where c.id = conversation_id and auth.uid() in (c.user_a,c.user_b))
);
create policy "conversation participants send" on public.messages
for insert to authenticated with check (
  auth.uid() = sender_id and exists (
    select 1 from public.conversations c
    where c.id = conversation_id and auth.uid() in (c.user_a,c.user_b)
  )
);

create policy "block owner manages blocks" on public.blocks
for all to authenticated using (auth.uid() = blocker_id)
with check (auth.uid() = blocker_id);

create policy "reporter creates and reads own reports" on public.reports
for select to authenticated using (auth.uid() = reporter_id);
create policy "reporter submits reports" on public.reports
for insert to authenticated with check (auth.uid() = reporter_id);

create policy "members read own subscriptions" on public.subscriptions
for select to authenticated using (auth.uid() = user_id);
-- Subscription writes and payment status updates must be server-side only (service role / Edge Function).
create policy "members read own trial claim" on public.trial_claims
for select to authenticated using (auth.uid() = user_id);
-- Trial claims must be created by a trusted server function to prevent abuse.

-- Do not expose payment secrets, card PAN, CVV, provider API keys, or service-role keys to the app.
