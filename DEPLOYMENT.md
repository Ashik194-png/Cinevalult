# CineVault — Free Production Deployment & Auto-Update Guide

## 1. Zero-Budget Architecture
- **Source Code & Rollbacks:** GitHub (free)
- **Live HTTPS Hosting & Auto-Deploy:** GitHub Pages (free) *or* Netlify / Vercel (free tier)
- **Android Installation:** Progressive Web App (`manifest.webmanifest` + `sw.js`)
- **Persistent User Data:** Stored locally in `localStorage` under `cinevault_state_v2` (completely separate from app-shell caches). Optional Google OAuth cloud sync via `supabase-schema.sql` on Supabase's free tier.

## 2. First-Time Setup (Manual Account Steps)
1. Create a free GitHub repository (e.g. `cinevault`).
2. Upload/push all files from this folder to the `main` branch.
3. In GitHub: **Settings → Pages → Build and deployment → Source: GitHub Actions**.
4. The included `.github/workflows/deploy.yml` publishes your live HTTPS URL automatically (typically `https://<username>.github.io/cinevault/`).
5. *(Alternative)* Connect the repo to **Netlify** or **Vercel** — `netlify.toml` and `vercel.json` are already configured so `sw.js` and `version.json` are never stale-cached.

## 3. Installing on Android (Once!)
1. Open your deployed HTTPS URL in **Chrome on Android**.
2. Tap the **Install App** button inside **Settings & Admin** (or Chrome menu `⋮` → **Install app** / **Add to Home screen**).
3. CineVault launches full-screen with its custom icon and dark splash screen.

## 4. Publishing Future Updates (No Reinstall Needed!)
Whenever you improve the app:
1. Bump **all three** version strings (e.g. `2.5.0` → `2.6.0`):
   - `APP_VERSION` in `index.html`
   - `version` in `version.json`
   - `CACHE_VERSION` in `sw.js`
2. Add your notes to `CHANGELOG.md`.
3. Commit and push to `main`.
4. GitHub Pages / Netlify automatically deploys the new version.
5. Existing installed users automatically see **"A new CineVault update is available"** with an **Update Now** button. Clicking it activates the new Service Worker, deletes only old `cinevault-shell-*` caches, and preserves 100% of their watchlist, ratings, reviews, collections, and episode progress!

## 5. Safe Rollback
If a release ever has a bug:
- In GitHub: `git revert HEAD && git push origin main` (or re-run a previous successful Actions deployment).
- Users receive the restored stable build through the same safe update flow without losing data.

## 6. Optional Google OAuth Cloud Sync (Supabase Free Tier)
1. Create a free Supabase project.
2. Open **SQL Editor** and run `supabase-schema.sql`.
3. Enable **Google** under **Authentication → Providers** using your Google Cloud OAuth Client ID.
4. Keep your public `anon` key only in client config — never commit service-role keys or ask for user Google passwords.
