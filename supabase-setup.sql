-- Tahir Hatim portfolio CMS schema and security policies.
-- Reference/recovery only. Do not rerun against the configured live project for routine site changes.

create extension if not exists pgcrypto;

create table if not exists public.portfolio_admins (
  admin_email text primary key check (admin_email = lower(admin_email)),
  user_id uuid unique references auth.users(id) on delete cascade,
  created_at timestamptz not null default now()
);

create table if not exists public.portfolio_projects (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  category text not null check (category in ('Branding','Print','Packaging','Digital','Web')),
  year text,
  description text,
  cover_path text,
  published boolean not null default true,
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.portfolio_admins enable row level security;
alter table public.portfolio_projects enable row level security;

create or replace function public.is_portfolio_admin()
returns boolean
language sql stable security definer set search_path = ''
as $$
  select exists (
    select 1 from public.portfolio_admins pa
    where lower(pa.admin_email) = lower(coalesce(auth.jwt() ->> 'email', ''))
  );
$$;

revoke all on function public.is_portfolio_admin() from public;
grant execute on function public.is_portfolio_admin() to authenticated;

drop policy if exists "Admins can read admin list" on public.portfolio_admins;
create policy "Admins can read admin list" on public.portfolio_admins
for select to authenticated using (public.is_portfolio_admin());

drop policy if exists "Public can read published projects" on public.portfolio_projects;
create policy "Public can read published projects" on public.portfolio_projects
for select to anon, authenticated using (published = true or public.is_portfolio_admin());

drop policy if exists "Admins can insert projects" on public.portfolio_projects;
create policy "Admins can insert projects" on public.portfolio_projects
for insert to authenticated with check (public.is_portfolio_admin());

drop policy if exists "Admins can update projects" on public.portfolio_projects;
create policy "Admins can update projects" on public.portfolio_projects
for update to authenticated using (public.is_portfolio_admin()) with check (public.is_portfolio_admin());

drop policy if exists "Admins can delete projects" on public.portfolio_projects;
create policy "Admins can delete projects" on public.portfolio_projects
for delete to authenticated using (public.is_portfolio_admin());

grant select on public.portfolio_projects to anon, authenticated;
grant insert, update, delete on public.portfolio_projects to authenticated;

insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('portfolio-artwork', 'portfolio-artwork', true, 12582912,
        array['image/jpeg','image/png','image/webp','image/gif','image/avif'])
on conflict (id) do update set public = true, file_size_limit = 12582912,
  allowed_mime_types = array['image/jpeg','image/png','image/webp','image/gif','image/avif'];

drop policy if exists "Public can view portfolio artwork" on storage.objects;
create policy "Public can view portfolio artwork" on storage.objects
for select to anon, authenticated using (bucket_id = 'portfolio-artwork');

drop policy if exists "Portfolio admin can upload artwork" on storage.objects;
create policy "Portfolio admin can upload artwork" on storage.objects
for insert to authenticated with check (bucket_id = 'portfolio-artwork' and public.is_portfolio_admin());

drop policy if exists "Portfolio admin can update artwork" on storage.objects;
create policy "Portfolio admin can update artwork" on storage.objects
for update to authenticated using (bucket_id = 'portfolio-artwork' and public.is_portfolio_admin())
with check (bucket_id = 'portfolio-artwork' and public.is_portfolio_admin());

drop policy if exists "Portfolio admin can delete artwork" on storage.objects;
create policy "Portfolio admin can delete artwork" on storage.objects
for delete to authenticated using (bucket_id = 'portfolio-artwork' and public.is_portfolio_admin());

-- To authorise the portfolio administrator after creating their Auth user:
-- insert into public.portfolio_admins (admin_email, user_id)
-- select lower(email), id from auth.users where lower(email) = lower('your-email@example.com')
-- on conflict (admin_email) do update set user_id = excluded.user_id;
