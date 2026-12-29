# CineVault Changelog

## v2.5.0 — 2026-12-27
- Converted CineVault into an installable Progressive Web App (`manifest.webmanifest`, `icons/`, standalone mobile mode).
- Added production Service Worker (`sw.js`) with versioned app-shell caching and `SKIP_WAITING` update lifecycle.
- Added `version.json` live polling + in-app "A new CineVault update is available" banner with "Update Now" button.
- Added `SCHEMA_VERSION` + `migrateUserData()` hook so future updates never delete watchlist, ratings, reviews, collections, or episode progress.
- Added GitHub Pages automated deployment workflow, Netlify/Vercel cache-control configs, and optional Supabase cloud-sync schema.

## v2.4.0 — 2026-12
- Spoiler-Free vs Full Story "Understand This Title" feature with explicit spoiler gate.
- Franchise Manager with Release, Chronological & Recommended Watch Order toggles.
- Local JSON Backup Snapshot & Restore + CSV export.
