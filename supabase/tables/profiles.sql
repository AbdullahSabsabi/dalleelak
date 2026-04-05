create table profiles (
  id uuid primary key references auth.users(id) on delete cascade,
  first_name text,
  last_name text,
  email text unique,
  is_admin boolean default false,
  is_active boolean default true,
  created_at timestamptz default now(),
  updated_at timestamptz default now()
);




create policy "User can update own profile"
on profiles
for update
using (auth.uid() = id);









create or replace function public.handle_new_user()
returns trigger as $$
begin
  insert into public.profiles (
    id,
    first_name,
    last_name,
    email,
    is_admin,
    is_active,
    created_at,
    updated_at
  )
  values (
    new.id,
    new.raw_user_meta_data->>'first_name',
    new.raw_user_meta_data->>'last_name',
    new.email,
    false,
    true,
    now(),
    now()
  );
  return new;
end;
$$ language plpgsql security definer;