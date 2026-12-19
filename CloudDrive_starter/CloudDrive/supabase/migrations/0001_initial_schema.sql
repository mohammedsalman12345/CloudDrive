-- CloudDrive starter schema.
-- Apply only after creating a Supabase project and reviewing this migration.
-- File bytes belong in private R2 storage; this table stores metadata only.

create table if not exists public.user_storage (
  user_id uuid primary key references auth.users(id) on delete cascade,
  quota_bytes bigint not null default 1099511627776,
  used_bytes bigint not null default 0,
  created_at timestamptz not null default now(),
  constraint nonnegative_storage check (quota_bytes >= 0 and used_bytes >= 0 and used_bytes <= quota_bytes)
);

create table if not exists public.files (
  id uuid primary key default gen_random_uuid(),
  owner_id uuid not null references auth.users(id) on delete cascade,
  parent_id uuid references public.files(id) on delete cascade,
  name text not null,
  object_key text not null unique,
  mime_type text,
  size_bytes bigint not null default 0 check (size_bytes >= 0),
  is_folder boolean not null default false,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.user_storage enable row level security;
alter table public.files enable row level security;

create policy "Users can read their own storage usage"
on public.user_storage for select
using (auth.uid() = user_id);

create policy "Users can read their own file metadata"
on public.files for select
using (auth.uid() = owner_id);

-- Mutations and quota accounting should be performed through trusted,
-- authenticated server functions, not direct client writes.
