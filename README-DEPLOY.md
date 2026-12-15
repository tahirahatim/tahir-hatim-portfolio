# Deployment — Tahir Hatim Portfolio

## Existing Render connection
- Render service: `tahir-hatim-portfolio` (static site)
- Repository: `tahirahatim/tahir-hatim-portfolio`
- Branch: `main`
- Root and publish directory: repository root (`.`)
- Auto-deploy: enabled on commits to `main`

The existing Render service was checked and already points to this repository. Keep its service, branch, build command and publish directory unchanged for this content update. `render.yaml` remains the Blueprint configuration in the repository.

## Proposed release sequence
1. Review the local changes and confirm the education dates marked for verification.
2. Push the reviewed changes to a review branch or merge the approved change to `main`.
3. Render will automatically deploy the commit from `main`.
4. Check `/`, `/resume.html` and `/admin.html`; confirm the public gallery still reads published projects and the administrator can still sign in.

No changes to the Render service or Supabase database are needed for this website update. Never commit a Supabase secret or service-role key. The publishable browser key in `supabase-config.js` is intended for client-side use.
