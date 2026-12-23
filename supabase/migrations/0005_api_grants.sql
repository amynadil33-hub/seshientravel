-- Table privileges and RLS are separate checks. Do not rely on Supabase's
-- project-specific default grants: without SELECT, public pages lose their
-- media/content even when the policies in 0002_rls.sql allow the rows.
-- Apply after 0001–0004. No policies are changed and RLS remains enabled.
begin;

-- Fail closed if the prerequisite RLS migration has not been applied.
do $$
declare t text;
begin
  foreach t in array array[
    'admins', 'media', 'guesthouses', 'room_types', 'seasonal_rates',
    'date_blocks', 'fees', 'bookings', 'surf_packages', 'surf_breaks',
    'activities', 'menu_items', 'enquiries', 'content_blocks', 'gallery_items'
  ] loop
    if not exists (
      select 1 from pg_class c join pg_namespace n on n.oid = c.relnamespace
      where n.nspname = 'public' and c.relname = t and c.relrowsecurity
    ) then
      raise exception 'RLS must be enabled on public.% before granting API access; apply 0002_rls.sql first', t;
    end if;
  end loop;
end $$;

grant usage on schema public to anon, authenticated, service_role;

-- Visitors may read only the rows allowed by the existing public-read policies.
-- Bookings, enquiries, date blocks and the admin allow-list are NOT included.
grant select on table
  public.media, public.guesthouses, public.room_types, public.seasonal_rates,
  public.fees, public.surf_packages, public.surf_breaks, public.activities,
  public.menu_items, public.content_blocks, public.gallery_items
to anon;

-- Signed-in users still need is_admin() to manage data. The allow-list itself
-- remains read-only and its policy exposes only the user's own membership.
grant select on table public.admins to authenticated;
grant select, insert, update, delete on table
  public.media, public.guesthouses, public.room_types, public.seasonal_rates,
  public.date_blocks, public.fees, public.bookings, public.surf_packages,
  public.surf_breaks, public.activities, public.menu_items, public.enquiries,
  public.content_blocks, public.gallery_items
to authenticated;

-- Server-only booking/enquiry actions use these operations. Never expose the
-- service-role key to the browser or use it to bypass RLS for public page reads.
grant select, insert on table public.bookings, public.enquiries to service_role;
grant select on table public.date_blocks to service_role;

commit;
