-- Run this script in the Supabase SQL Editor.
create table if not exists public.profiles (
 id uuid primary key references auth.users(id) on delete cascade,
 full_name text,
 created_at timestamptz not null default now()
);
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public
as $$ begin
 insert into public.profiles(id,full_name) values(new.id,new.raw_user_meta_data->>'full_name')
 on conflict(id) do update set full_name=excluded.full_name;
 return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();

create table if not exists public.posts (
 id uuid primary key default gen_random_uuid(),
 author_id uuid not null references public.profiles(id) on delete cascade,
 title text not null check(char_length(title) between 1 and 120),
 slug text not null unique,
 excerpt text,
 content text not null,
 published boolean not null default false,
 created_at timestamptz not null default now(),
 updated_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.posts enable row level security;
drop policy if exists "Profiles are public" on public.profiles;
create policy "Profiles are public" on public.profiles for select using(true);
drop policy if exists "Users can update own profile" on public.profiles;
create policy "Users can update own profile" on public.profiles for update using(auth.uid()=id) with check(auth.uid()=id);
drop policy if exists "Published posts are public" on public.posts;
create policy "Published posts are public" on public.posts for select using(published=true or auth.uid()=author_id);
drop policy if exists "Authors can create posts" on public.posts;
create policy "Authors can create posts" on public.posts for insert with check(auth.uid()=author_id);
drop policy if exists "Authors can update posts" on public.posts;
create policy "Authors can update posts" on public.posts for update using(auth.uid()=author_id) with check(auth.uid()=author_id);
drop policy if exists "Authors can delete posts" on public.posts;
create policy "Authors can delete posts" on public.posts for delete using(auth.uid()=author_id);
create index if not exists posts_published_created_idx on public.posts(published,created_at desc);
