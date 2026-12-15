# Supabase connection — Tahir Hatim portfolio

## Connected project
- Project: `tahir-hatim-portfolio`
- Project reference: `nrteijkwzrwkldphehgu`
- Project URL: `https://nrteijkwzrwkldphehgu.supabase.co`

The live Supabase database has already been configured for this portfolio. The administrator email has been allowlisted and linked to its confirmed Auth user.

## Admin dashboard
Open `/admin.html` on the deployed website and sign in with the email/password you created through Supabase Authentication. The dashboard supports adding, editing, publishing, and deleting projects and uploading cover artwork.

## Data and security
- `portfolio_projects` stores project metadata and publication status.
- `portfolio_admins` contains the authorised administrator email and linked Auth user ID.
- `portfolio-artwork` is a public-read Storage bucket for portfolio images.
- Row Level Security protects project management and Storage writes. Only the authorised authenticated administrator can create, update, or delete projects and upload, update, or delete artwork.
- The browser publishable key is public by design. Never place a Supabase secret/service-role key in the website files.

## Deployment
Keep `index.html`, `resume.html`, `admin.html`, `app.js`, `admin.js`, `styles.css`, and `supabase-config.js` together in the repository root. The existing Render static site deploys this repository's `main` branch. The production site is available at `https://tahir-hatim-portfolio.onrender.com`.

The Supabase project is already connected and configured. Do not rerun the setup SQL on the live database as part of a content or design update. If the production domain or Auth redirect settings need to change, update them intentionally in Supabase Auth URL Configuration and verify the admin sign-in flow afterward.

## Recreating the database
`supabase-setup.sql` contains the schema and policies used by this project. It is included for reference/recovery; do not rerun it blindly on a database that is already configured.
