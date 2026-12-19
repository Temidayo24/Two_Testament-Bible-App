-- Two Testaments: run this once in Supabase > SQL Editor.
-- No sign-in. Every row belongs to a household (the code in config.js) and a name.
-- The app sends the household code with each request; these rules only show
-- and accept rows whose household matches that code.

create table if not exists public.progress (
  household  text not null,
  person     text not null,
  day        int  not null check (day between 1 and 365),
  date       text not null,
  updated_at timestamptz not null default now(),
  primary key (household, person, day)
);

create table if not exists public.marks (
  household  text not null,
  person     text not null,
  key        text not null,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (household, person, key)
);

alter table public.progress enable row level security;
alter table public.marks    enable row level security;

create policy "household progress" on public.progress
  for all to anon
  using      (household = (current_setting('request.headers', true)::json ->> 'x-household'))
  with check (household = (current_setting('request.headers', true)::json ->> 'x-household'));

create policy "household marks" on public.marks
  for all to anon
  using      (household = (current_setting('request.headers', true)::json ->> 'x-household'))
  with check (household = (current_setting('request.headers', true)::json ->> 'x-household'));
