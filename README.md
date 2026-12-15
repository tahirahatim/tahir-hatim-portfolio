# Tahir Hatim — Portfolio

Responsive portfolio for Tahir Hatim, Multidisciplinary Creative Professional. The public project gallery and private admin dashboard use the existing Supabase project.

## Pages
- `index.html`: public portfolio and Supabase-backed project gallery
- `resume.html`: professional profile, experience, selected work, expertise, tools and education
- `admin.html`: private project dashboard

## Main files
- `styles.css`: shared visual system and responsive layouts
- `app.js`: public gallery, navigation and project details
- `admin.js`: Supabase sign-in and project management
- `supabase-config.js`: browser-safe project URL and publishable key
- `supabase-setup.sql`: reference schema and Row Level Security policies
- `SETUP-SUPABASE.md`: notes about the connected Supabase project
- `render.yaml`: Render static-site Blueprint configuration

The portfolio is deployed as a Render static site from this repository's `main` branch. See `README-DEPLOY.md` before changing deployment settings.

## Local preview
Run a static file server from the repository root, then open `/`, `/resume.html` or `/admin.html`.

## Supabase safety
The current Supabase database is already configured. Do not rerun `supabase-setup.sql` against the live project unless intentionally recovering or changing its schema. Never commit a Supabase secret or service-role key; only the browser-safe publishable key belongs in `supabase-config.js`.
