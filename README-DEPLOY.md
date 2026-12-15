# Publish Tahir Hatim Portfolio

This folder is prepared for GitHub upload and Render deployment.

## GitHub
1. Create a new **private** repository named `tahir-hatim-portfolio` (or use a public repository if you prefer).
2. Upload the contents of this folder to the repository root (not the enclosing folder).
3. Commit the files to the `main` branch.

## Render
1. In Render, choose **New → Blueprint** and connect the repository.
2. Render detects `render.yaml`; review the plan.
3. Apply the plan to publish the static site.
4. Test `/` and `/admin.html`.

The Supabase project URL and publishable key are browser-safe publishable configuration. Never add a Supabase secret/service-role key to this repository.

## Important
The site has no portfolio projects yet. Add your real projects through the admin dashboard after deployment. Replace the placeholder contact email in the public site before launch if it is still present.
