-- Run this SQL in Supabase SQL Editor.
create table if not exists public.profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  full_name text,
  grade text,
  created_at timestamptz not null default now()
);
create table if not exists public.quiz_results (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  subject text not null,
  score numeric not null check (score >= 0),
  total numeric not null check (total > 0 and score <= total),
  created_at timestamptz not null default now()
);
alter table public.profiles enable row level security;
alter table public.quiz_results enable row level security;
create policy "Students read own profile" on public.profiles for select using (auth.uid() = id);
create policy "Students update own profile" on public.profiles for update using (auth.uid() = id);
create policy "Students read own results" on public.quiz_results for select using (auth.uid() = user_id);
create policy "Students add own results" on public.quiz_results for insert with check (auth.uid() = user_id);
create policy "Students delete own results" on public.quiz_results for delete using (auth.uid() = user_id);
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
 insert into public.profiles(id, full_name, grade)
 values(new.id, new.raw_user_meta_data->>'full_name', new.raw_user_meta_data->>'grade');
 return new;
end; $$;
drop trigger if exists on_auth_user_created on auth.users;
create trigger on_auth_user_created after insert on auth.users
for each row execute procedure public.handle_new_user();
