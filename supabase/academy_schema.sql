create table public.academy_snapshots (
 user_id uuid primary key references auth.users(id) on delete cascade,
 state jsonb not null check (jsonb_typeof(state)='object' and jsonb_typeof(state->'courses')='array'),
 revision bigint not null default 1 check (revision > 0),
 updated_at timestamptz not null default now()
);
alter table public.academy_snapshots enable row level security;
revoke all on public.academy_snapshots from anon, authenticated;
grant select, insert, update on public.academy_snapshots to authenticated;
create policy academy_select_own on public.academy_snapshots for select to authenticated using ((select auth.uid())=user_id);
create policy academy_insert_own on public.academy_snapshots for insert to authenticated with check ((select auth.uid())=user_id);
create policy academy_update_own on public.academy_snapshots for update to authenticated using ((select auth.uid())=user_id) with check ((select auth.uid())=user_id);