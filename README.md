# Vaultly Account & Sync fix

1. Back up existing data using Vaultly's Backup button.
2. Replace the root `index.html` in your GitHub Pages repository with this file and commit.
3. Wait for Pages deployment, then hard-refresh the site (Ctrl+Shift+R).
4. Look for **Account & Sync** in the left navigation.
5. Create a free Supabase project, run `supabase_schema.sql` in SQL Editor, and enable email authentication.
6. In Account & Sync, enter your Supabase project URL and publishable/anon key (never service-role key).
7. Create account, confirm email if requested, sign in, and click Save to cloud.
8. On another device, sign in and click Load cloud backup.

The website code is public but cloud data is private per signed-in user. Core ledger sync is last-write-wins; legacy investment and insurance trackers are not all included. Export local backups regularly.
