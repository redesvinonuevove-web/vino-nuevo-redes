alter table public.profiles
  add column if not exists roles text[],
  add column if not exists functions text[];

-- Existing profiles keep using role and sub until they are edited.
-- The app also writes role and sub for existing policies and views.
