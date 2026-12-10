-- Run in Supabase SQL editor for a new project.
create table if not exists public.jobs (id bigint generated always as identity primary key, user_id uuid not null references auth.users(id) on delete cascade, tool text not null check(tool in ('compress','resize','png-jpg','jpg-webp','zip')), count int not null check(count between 1 and 100), created_at timestamptz not null default now());
alter table public.jobs enable row level security;
revoke all on public.jobs from anon,authenticated;
grant select,insert on public.jobs to authenticated;
grant usage,select on sequence public.jobs_id_seq to authenticated;
create policy own_jobs_read on public.jobs for select to authenticated using(auth.uid()=user_id);
create policy own_jobs_insert on public.jobs for insert to authenticated with check(auth.uid()=user_id);
create table if not exists public.ai_quota (user_id uuid references auth.users(id) on delete cascade, day date not null, used int not null check(used between 1 and 5), primary key(user_id,day));
alter table public.ai_quota enable row level security;
revoke all on public.ai_quota from anon,authenticated;
create or replace function public.claim_ai_quota() returns boolean language plpgsql security definer set search_path='' as $$
declare n integer; uid uuid := auth.uid(); begin if uid is null then return false; end if; insert into public.ai_quota as q(user_id,day,used) values(uid,(now() at time zone 'UTC')::date,1) on conflict(user_id,day) do update set used=q.used+1 where q.used<5 returning used into n; return n is not null; end; $$;
revoke all on function public.claim_ai_quota() from public,anon;
grant execute on function public.claim_ai_quota() to authenticated;
