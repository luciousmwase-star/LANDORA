# LANDORA — Land brokerage starter system

Responsive public website + Supabase-powered admin dashboard, listings, buyer inquiries and seller leads.

## Included
- `index.html` — public site
- `admin.html` — admin sign-in/dashboard
- `styles.css` — responsive styling
- `app.js` — public forms, listing search, admin operations
- `config.js` — Supabase project settings (fill in URL + anon key)
- `supabase.sql` — database tables and starter row-level security policies

## Make it live
1. Create a Supabase project.
2. Run `supabase.sql` in Supabase SQL Editor.
3. Create an administrator user in Supabase Authentication (email/password).
4. Copy Project URL and anon/public key into `config.js`.
5. Deploy this folder to Netlify (or another static host). Open `index.html` for public site and `admin.html` for admin.
6. Test from a private browser session and a separate device.

## Important
- Do not put the Supabase `service_role` secret in `config.js` or any frontend file.
- SQL policies here are a starter baseline: any authenticated user can administer records. For a real production launch, restrict admin access to a dedicated admin allowlist/role before inviting any other users.
- Local demo mode stores form submissions and sample properties only in the current browser/device; it is not shared online. Supabase must be configured for real online operation.
- No sample land is advertised by default. Add only owner-authorized listings and accurately label verification status.
- Land brokerage, agency licensing, ownership verification, client money handling and commission agreements require appropriate local legal/regulatory checks in Malawi. The site is a software tool, not legal verification.
