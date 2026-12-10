create table if not exists public.portfolio_files (
  id uuid primary key,
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  category text not null check (category in ('Activities', 'Quizzes', 'Project', 'Exam Paper', 'Certificates')),
  title text not null default '',
  description text not null default '',
  file_name text not null,
  file_size bigint not null check (file_size >= 0),
  content_type text not null,
  object_path text not null unique,
  created_at timestamptz not null default now()
);

alter table public.portfolio_files
  drop constraint if exists portfolio_files_category_check;

alter table public.portfolio_files
  add constraint portfolio_files_category_check
  check (category in ('Activities', 'Quizzes', 'Project', 'Exam Paper', 'Certificates'));

alter table public.portfolio_files enable row level security;

drop policy if exists "Users can view their portfolio files" on public.portfolio_files;
create policy "Users can view their portfolio files"
  on public.portfolio_files for select to authenticated
  using ((select auth.uid()) = user_id);

drop policy if exists "Users can add their portfolio files" on public.portfolio_files;
create policy "Users can add their portfolio files"
  on public.portfolio_files for insert to authenticated
  with check ((select auth.uid()) = user_id);

drop policy if exists "Users can delete their portfolio files" on public.portfolio_files;
create policy "Users can delete their portfolio files"
  on public.portfolio_files for delete to authenticated
  using ((select auth.uid()) = user_id);

insert into storage.buckets (id, name, public)
values ('portfolio-files', 'portfolio-files', false)
on conflict (id) do update set public = false;

drop policy if exists "Users can view their portfolio objects" on storage.objects;
create policy "Users can view their portfolio objects"
  on storage.objects for select to authenticated
  using (
    bucket_id = 'portfolio-files'
    and split_part(name, '/', 1) = (select auth.uid()::text)
  );

drop policy if exists "Users can upload their portfolio objects" on storage.objects;
create policy "Users can upload their portfolio objects"
  on storage.objects for insert to authenticated
  with check (
    bucket_id = 'portfolio-files'
    and split_part(name, '/', 1) = (select auth.uid()::text)
  );

drop policy if exists "Users can delete their portfolio objects" on storage.objects;
create policy "Users can delete their portfolio objects"
  on storage.objects for delete to authenticated
  using (
    bucket_id = 'portfolio-files'
    and split_part(name, '/', 1) = (select auth.uid()::text)
  );
