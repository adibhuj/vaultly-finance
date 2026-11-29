# Vaultly Finance OS: GitHub Pages + private cloud storage

## What is included
- Publicly accessible GitHub Pages frontend, private email/password sign-in via Supabase Auth.
- Monthly journal with a visible month picker, previous/next navigation, and month-specific saved records.
- Overview infographic with category doughnut, monthly/quarterly/yearly trend, financial health insights, emergency fund progress, and investment overview.
- Goals, insurance, investment portfolio, cash-flow analysis, exports and recurring payments.
- One cloud backup per account. After signing in, **Save month** automatically uploads the core ledger to the cloud. Use **Load cloud data** on another device.

## 1. Publish the website
1. Create a public GitHub repository called `vaultly-finance`.
2. Upload `index.html`, `README.md`, and `supabase_schema.sql` to the root of the repository. **Do not upload private financial exports.**
3. Commit to the `main` branch.
4. Open **Settings > Pages > Build and deployment**.
5. Choose **Deploy from a branch**, **main**, **/(root)**, then **Save**.
6. Visit the GitHub Pages URL shown there, usually `https://YOUR-USERNAME.github.io/vaultly-finance/`.

## 2. Set up secure sign-in and cloud storage
1. Create a Supabase project at https://supabase.com/dashboard.
2. In Supabase **SQL Editor**, paste and run `supabase_schema.sql`.
3. In **Authentication > Providers**, enable Email (usually enabled). Keep email confirmation enabled.
4. In **Project Settings > API**, copy the **Project URL** and **publishable/anon key**. **Never use or expose the service_role or secret key.**
5. In Vaultly, open **Account & Sync**, paste the URL and publishable key, then click **Save configuration**.
6. Create an account with your email and password. Confirm your email if required, then sign in.
7. Save a month, then click **Save all data to cloud** for your first backup. Subsequent **Save month** actions also upload the core ledger when signed in.
8. On another device, open the same GitHub Pages URL, enter the same project URL and anon key, sign in, then click **Load cloud data**.

## Important privacy and data limitations
- **Do not store personal financial records in the public GitHub repository.** GitHub stores only the frontend code and database setup instructions. Supabase stores the private records, with per-user row-level security.
- Cloud sync is a **last-write-wins whole-ledger backup**, not a real-time multi-device merge. Always load the latest cloud data before editing on a different device.
- The cloud backup currently covers the core monthly ledger and core assets/IOUs. Some legacy trackers (separate investment inventory, insurance policies, and V11 recurring rules) are still browser-local and are **not included** in cloud sync.
- Export a local backup regularly. Do not commit that file to GitHub.
- The frontend is public. Financial data access requires authentication. Browser-side session tokens are held in sessionStorage, not a public repository.
- No actual Supabase account or GitHub repository is created by this package. You must complete the steps above.
