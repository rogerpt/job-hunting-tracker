# Supabase multi-device setup

Your tracker will sync jobs and application status across phone and laptop after this setup.

## 1. Create a Supabase project

1. Go to https://supabase.com and sign in (GitHub login is fine).
2. **New project** → pick a name (e.g. `job-hunting-tracker`), set a database password, choose a region close to you (e.g. London / EU West).
3. Wait until the project is ready.

## 2. Create tables

1. In the Supabase dashboard: **SQL Editor** → **New query**.
2. Paste the full contents of `supabase/schema.sql` from this repo.
3. Click **Run**.

## 3. Enable email login

1. **Authentication** → **Providers** → **Email** → ensure enabled.
2. For simplest personal use, you can turn **off** “Confirm email” under Auth settings if you want instant login (optional).
3. Under **URL configuration**, add your site URL:
   - `https://job-hunting-tracker-drab.vercel.app`
   - and for local testing: `http://localhost:3000` if needed.

## 4. Add API keys to the site

1. **Project Settings** → **API**.
2. Copy **Project URL** and the **anon public** key.
3. Create `config.js` in the project root (same folder as `index.html`):

```js
window.SUPABASE_URL = 'https://xxxx.supabase.co';
window.SUPABASE_ANON_KEY = 'eyJhbGciOi...';
```

4. Commit and push `config.js`. The anon key is public by design; Row Level Security keeps your rows private.

## 5. Deploy

Push to GitHub; Vercel will redeploy. Open the site, create an account with email/password, then sign in.

## 6. First use on each device

1. Open the site → sign in with the **same email**.
2. Click **Search / Refresh Jobs** once to import the shared role list into your account.
3. Update status / applied date / response on any job — it syncs to Supabase and appears on your other devices after reload.

## Cost

- Supabase free tier is enough for personal use.
- Vercel Hobby remains free for this static front end.
