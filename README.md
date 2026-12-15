# Tahir Hatim — Portfolio

Futuristic responsive portfolio with Supabase-backed project publishing and a private admin dashboard.

## Setup first
Read `SETUP-SUPABASE.md` and run `supabase-setup.sql` in your Supabase SQL Editor after replacing the admin email placeholder.

## Preview
Open `index.html` using a local static server or deploy the folder to a static host.
Admin dashboard: `admin.html`.

## Files
- `index.html` / `styles.css`: public portfolio UI
- `app.js`: fetches published projects from Supabase
- `admin.html` / `admin.js`: email/password sign-in and project manager
- `supabase-config.js`: project URL and publishable key
- `supabase-setup.sql`: database, Row Level Security and Storage setup
- `SETUP-SUPABASE.md`: deployment and account setup guide

The project still needs the one-time SQL setup and deployment to become a live public website.
