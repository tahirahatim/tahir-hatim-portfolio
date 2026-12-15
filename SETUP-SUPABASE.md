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
Keep `index.html`, `admin.html`, `app.js`, `admin.js`, `styles.css`, and `supabase-config.js` together when uploading the site to a static host. The website is not publicly deployed yet. After deployment, test `/admin.html` and add the final public domain to Supabase Auth URL Configuration if needed.

## Recreating the database
`supabase-setup.sql` contains the schema and policies used by this project. It is included for reference/recovery; do not rerun it blindly on a database that is already configured.
