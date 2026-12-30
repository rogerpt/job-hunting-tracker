# Job Hunting Tracker

Interactive dashboard to track senior infrastructure / Microsoft 365 roles, score them against your skills, and sync applications across devices via Supabase.

- Shared role list (`jobs.json`) + **Search / Refresh**
- Skill-match scoring
- Application tracking (applied date, response status, notes)
- Multi-device sync with login (Supabase)
- Filters, email section, CSV export

## Multi-device (Supabase)

See **SUPABASE_SETUP.md** for the full walkthrough.

1. Create a free Supabase project
2. Run `supabase/schema.sql` in the SQL Editor
3. Put Project URL + anon key in `config.js`
4. Deploy; sign in with the same email on each device

## Deploy to Vercel

1. Import this repository in your Vercel dashboard
2. Framework preset: Other (static)
3. Deploy

Cost: Vercel Hobby + Supabase free tier is enough for personal use.
