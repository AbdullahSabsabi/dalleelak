create table places (
    id uuid primary key default gen_random_uuid(),
    name text not null,
    description text,
    latitude numeric(9,6) not null,
    longitude numeric(9,6) not null,
    city text not null,
    category text,
    average_rating numeric(2,1) default 0,
    created_at timestamp default now()
);

ALTER TABLE places ADD COLUMN image_url text;




create or replace function get_nearby_places(
  user_lat double precision,
  user_lng double precision,
  radius_km double precision
)
returns setof places
language sql
as $$
  select *
  from places
  where (
    6371 * acos(
      cos(radians(user_lat)) *
      cos(radians(latitude)) *
      cos(radians(longitude) - radians(user_lng)) +
      sin(radians(user_lat)) *
      sin(radians(latitude))
    )
  ) <= radius_km;
$$;




