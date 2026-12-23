# Sea Shine Travel & Tours

## Supabase database setup

Apply the SQL files in `supabase/migrations/` in numeric order, including
`0005_api_grants.sql`. RLS policies control which rows are accessible, but the
API roles also need explicit table privileges. Do not disable RLS or switch
public reads to a service-role client to resolve permission errors.

### Repair missing photos (`permission denied for table media`)

1. In the Supabase project used by this app, run
   [`supabase/migrations/0005_api_grants.sql`](supabase/migrations/0005_api_grants.sql)
   as the database owner using the SQL Editor or your normal migration workflow.
   Existing installations with migrations 0001–0004 applied only need 0005;
   do not reset the database or rerun the demo seed to fix permissions.
2. Run [`supabase/tests/api_grants.sql`](supabase/tests/api_grants.sql) against a
   disposable/local database with migrations 0001–0005 applied, as the database
   owner with stop-on-error enabled. It creates fixtures inside a transaction
   and rolls them back. If a statement fails in the SQL Editor, issue `ROLLBACK`
   before continuing. The checks cover public reads, draft/private-data
   protection, non-admin write denial, admin photo management and server-side
   enquiry submission. The test does not require pgTAP.
3. After applying the migration to the live database, rebuild/redeploy the app.
   Public pages are generated at build time, so changing database permissions
   alone will not replace pages already built without photos.
4. Confirm the new build has no `[Sea Shine] Data load failed` permission errors,
   then check home-page photos and the gallery. If records are genuinely empty,
   add/choose photos in the admin portal; do not populate production with demo
   listings just to restore photos.

The migration preserves all existing row-level security policies and does not
expose booking/enquiry records to visitors. It grants access only on the named
application tables, not unrelated tables or future tables.
