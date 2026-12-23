-- Run as the database owner against a disposable/local database after 0001–0005.
-- Uses PostgreSQL assertions rather than a test extension. All fixtures roll back.
begin;

select set_config('test.media_id', gen_random_uuid()::text, true);
select set_config('test.published_id', gen_random_uuid()::text, true);
select set_config('test.draft_id', gen_random_uuid()::text, true);
select set_config('test.admin_id', gen_random_uuid()::text, true);
select set_config('test.user_id', gen_random_uuid()::text, true);

insert into auth.users (id) values
  (current_setting('test.admin_id')::uuid),
  (current_setting('test.user_id')::uuid);
insert into public.admins (user_id) values (current_setting('test.admin_id')::uuid);
insert into public.media (id, url, alt)
values (current_setting('test.media_id')::uuid, '/images/huraa/beach-sunset.jpeg', 'Grant test');
insert into public.guesthouses (id, slug, name, status) values
  (current_setting('test.published_id')::uuid, 'test-' || current_setting('test.published_id'), 'Published fixture', 'published'),
  (current_setting('test.draft_id')::uuid, 'test-' || current_setting('test.draft_id'), 'Draft fixture', 'draft');

-- Confirm the complete grant matrix, not just the media-table symptom.
do $$
declare t text;
begin
  foreach t in array array[
    'media', 'guesthouses', 'room_types', 'seasonal_rates', 'fees',
    'surf_packages', 'surf_breaks', 'activities', 'menu_items', 'content_blocks', 'gallery_items'
  ] loop
    if not has_table_privilege('anon', 'public.' || t, 'SELECT') then
      raise exception 'Missing anon SELECT on %', t;
    end if;
  end loop;
  foreach t in array array[
    'media', 'guesthouses', 'room_types', 'seasonal_rates', 'date_blocks', 'fees',
    'bookings', 'surf_packages', 'surf_breaks', 'activities', 'menu_items',
    'enquiries', 'content_blocks', 'gallery_items'
  ] loop
    if not (
      has_table_privilege('authenticated', 'public.' || t, 'SELECT') and
      has_table_privilege('authenticated', 'public.' || t, 'INSERT') and
      has_table_privilege('authenticated', 'public.' || t, 'UPDATE') and
      has_table_privilege('authenticated', 'public.' || t, 'DELETE')
    ) then
      raise exception 'Missing authenticated CRUD on %', t;
    end if;
  end loop;
  if not has_table_privilege('authenticated', 'public.admins', 'SELECT') or
     not has_table_privilege('service_role', 'public.bookings', 'SELECT') or
     not has_table_privilege('service_role', 'public.bookings', 'INSERT') or
     not has_table_privilege('service_role', 'public.enquiries', 'SELECT') or
     not has_table_privilege('service_role', 'public.enquiries', 'INSERT') or
     not has_table_privilege('service_role', 'public.date_blocks', 'SELECT') then
    raise exception 'Missing admin membership or server-action privileges';
  end if;
  if exists (
    select 1 from pg_class c join pg_namespace n on n.oid = c.relnamespace
    where n.nspname = 'public' and c.relkind = 'r' and not c.relrowsecurity
      and c.relname in ('admins', 'media', 'guesthouses', 'room_types', 'seasonal_rates',
        'date_blocks', 'fees', 'bookings', 'surf_packages', 'surf_breaks',
        'activities', 'menu_items', 'enquiries', 'content_blocks', 'gallery_items')
  ) then
    raise exception 'Application RLS was disabled';
  end if;
end $$;

-- Exercise the server-only enquiry path with a real private fixture.
select set_config('test.enquiry_id', gen_random_uuid()::text, true);
set local role service_role;
insert into public.enquiries (id, kind, name, email, message)
values (current_setting('test.enquiry_id')::uuid, 'contact', 'Grant fixture', 'test@example.invalid', 'Private fixture');
do $$
begin
  if not exists (select 1 from public.enquiries where id = current_setting('test.enquiry_id')::uuid) then
    raise exception 'Server cannot read its enquiry';
  end if;
end $$;
reset role;

set local role anon;
do $$
declare
  t text;
  visible boolean;
begin
  foreach t in array array['admins', 'bookings', 'enquiries', 'date_blocks'] loop
    begin
      execute format('select exists (select 1 from public.%I)', t) into visible;
      if visible then raise exception 'Visitor can read private table %', t; end if;
    exception when insufficient_privilege then null;
    end;
  end loop;
  if not exists (select 1 from public.media where id = current_setting('test.media_id')::uuid) then
    raise exception 'Visitor cannot load photo record';
  end if;
  if not exists (select 1 from public.guesthouses where id = current_setting('test.published_id')::uuid) or
     exists (select 1 from public.guesthouses where id = current_setting('test.draft_id')::uuid) then
    raise exception 'Visitor published/draft filtering failed';
  end if;
  begin
    insert into public.media (url) values ('/not-allowed.png');
    raise exception 'Visitor could insert media';
  exception when insufficient_privilege then null;
  end;
end $$;
reset role;

-- A signed-in non-admin has table grants but must still be denied by RLS.
select set_config('request.jwt.claim.sub', current_setting('test.user_id'), true);
set local role authenticated;
do $$
begin
  if exists (select 1 from public.admins) or
     exists (select 1 from public.guesthouses where id = current_setting('test.draft_id')::uuid) or
     exists (select 1 from public.bookings) or
     exists (select 1 from public.enquiries) or
     exists (select 1 from public.date_blocks) then
    raise exception 'Non-admin can read private data';
  end if;
  begin
    insert into public.media (url) values ('/not-allowed.png');
    raise exception 'Non-admin could insert media';
  exception when insufficient_privilege then null;
  end;
  update public.media set alt = 'Not allowed' where id = current_setting('test.media_id')::uuid;
  if found then raise exception 'Non-admin could update media'; end if;
  delete from public.media where id = current_setting('test.media_id')::uuid;
  if found then raise exception 'Non-admin could delete media'; end if;
end $$;
reset role;

select set_config('request.jwt.claim.sub', current_setting('test.admin_id'), true);
set local role authenticated;
do $$
declare new_id uuid := gen_random_uuid();
begin
  if not exists (select 1 from public.admins where user_id = current_setting('test.admin_id')::uuid) or
     not exists (select 1 from public.guesthouses where id = current_setting('test.draft_id')::uuid) then
    raise exception 'Admin membership/draft access failed';
  end if;
  insert into public.media (id, url) values (new_id, '/images/huraa/island-lane.jpeg');
  update public.media set alt = 'Admin edit' where id = new_id;
  if not found then raise exception 'Admin cannot update media'; end if;
  delete from public.media where id = new_id;
  if not found then raise exception 'Admin cannot delete media'; end if;
end $$;
reset role;

rollback;
