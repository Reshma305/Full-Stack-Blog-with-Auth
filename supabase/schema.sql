-- Run in Supabase SQL Editor.
create table if not exists public.posts (
 id uuid primary key default gen_random_uuid(),
 user_id uuid not null references auth.users(id) on delete cascade,
 title text not null check (char_length(title) between 1 and 120),
 slug text not null unique,
 excerpt text,
 content text not null,
 published boolean not null default false,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
alter table public.posts enable row level security;
create policy "Published posts are public" on public.posts for select using (published = true or auth.uid() = user_id);
create policy "Authors can create posts" on public.posts for insert with check (auth.uid() = user_id);
create policy "Authors can update posts" on public.posts for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "Authors can delete posts" on public.posts for delete using (auth.uid() = user_id);
create index if not exists posts_published_created_idx on public.posts (published, created_at desc);