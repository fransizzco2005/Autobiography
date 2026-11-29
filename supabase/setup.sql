create table if not exists public.site_content (
  id text primary key check (id = 'autobiography'),
  content jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.site_content enable row level security;
grant select on public.site_content to anon, authenticated;
grant insert, update on public.site_content to authenticated;

create or replace function public.is_autobiography_admin()
returns boolean
language sql
stable
set search_path = ''
as $$
  select lower(coalesce((select auth.jwt() ->> 'email'), '')) =
         lower('REPLACE_WITH_YOUR_ADMIN_EMAIL')
$$;

revoke all on function public.is_autobiography_admin() from public, anon;
grant execute on function public.is_autobiography_admin() to authenticated;

drop policy if exists "Public can read autobiography content" on public.site_content;
create policy "Public can read autobiography content"
  on public.site_content for select to anon, authenticated
  using (id = 'autobiography');

drop policy if exists "Admin can create autobiography content" on public.site_content;
create policy "Admin can create autobiography content"
  on public.site_content for insert to authenticated
  with check (id = 'autobiography' and public.is_autobiography_admin());

drop policy if exists "Admin can update autobiography content" on public.site_content;
create policy "Admin can update autobiography content"
  on public.site_content for update to authenticated
  using (id = 'autobiography' and public.is_autobiography_admin())
  with check (id = 'autobiography' and public.is_autobiography_admin());

insert into storage.buckets (id, name, public, file_size_limit)
values ('site-uploads', 'site-uploads', true, 20971520)
on conflict (id) do update
  set public = true, file_size_limit = 20971520;

drop policy if exists "Public can read autobiography uploads" on storage.objects;
create policy "Public can read autobiography uploads"
  on storage.objects for select to anon, authenticated
  using (bucket_id = 'site-uploads');

drop policy if exists "Admin can upload autobiography files" on storage.objects;
create policy "Admin can upload autobiography files"
  on storage.objects for insert to authenticated
  with check (bucket_id = 'site-uploads' and public.is_autobiography_admin());
