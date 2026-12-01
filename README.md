# Moneta Personal Finance Tracker

React + Vite personal finance tracker with local browser storage and optional Supabase authentication/cloud sync.

## Local development

1. Install Node.js LTS.
2. Copy `.env.example` to `.env.local` and fill in your Supabase project URL and publishable key.
3. Run `npm install`.
4. Run `npm run dev`.

## Supabase cloud sync setup

1. In Supabase SQL Editor, run `supabase-cloud-data.sql` (creates `moneta_data`, RLS, and realtime publication membership).
2. In Vercel project Settings → Environment Variables, add:
   - `VITE_SUPABASE_URL` = your Supabase Project URL
   - `VITE_SUPABASE_PUBLISHABLE_KEY` = your `sb_publishable_...` key
3. Apply to Production (and Preview if wanted), then redeploy.
4. In Moneta, use **Connect cloud**, create/sign in with email and password.
5. Sign in with the same account on your other device.

The first sign-in on an account with no cloud record uploads that browser's current data. The prototype has demo data seeded by default; review/remove demo entries and adjust the starting balance before the first cloud sync if you don't want them uploaded.


## Security notes

- Never add Supabase `sb_secret_...` keys or service-role keys to frontend environment variables or GitHub.
- The browser uses only the publishable key; access is enforced by RLS on `moneta_data`.
- This app syncs a single JSON data payload per user for its initial cloud-sync phase. The other schema tables created earlier are not yet used by this client.
- Local browser storage remains as a local copy. This is a personal prototype; keep a separate backup.
