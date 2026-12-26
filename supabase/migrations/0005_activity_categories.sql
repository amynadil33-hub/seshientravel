-- Add editable categories for the grouped Activities page.
alter table public.activities
  add column if not exists category text not null default 'excursions';

alter table public.activities
  drop constraint if exists activities_category_check;

alter table public.activities
  add constraint activities_category_check
  check (category in ('water_sports', 'excursions'));
