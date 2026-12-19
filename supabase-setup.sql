-- Run in Supabase: SQL Editor > New query > paste > Run
create table public.birthday_wishes (
  id uuid primary key default gen_random_uuid(),
  guest_name text not null check (char_length(trim(guest_name)) between 1 and 60),
  message text not null check (char_length(trim(message)) between 1 and 500),
  created_at timestamptz not null default now()
);
alter table public.birthday_wishes enable row level security;
grant insert on public.birthday_wishes to anon;
create policy "guests can send wishes" on public.birthday_wishes
  for insert to anon
  with check (char_length(trim(guest_name)) between 1 and 60
          and char_length(trim(message)) between 1 and 500);
-- No select/update/delete policy: guests can never read or change wishes.
-- Read wishes yourself in Supabase > Table Editor.
