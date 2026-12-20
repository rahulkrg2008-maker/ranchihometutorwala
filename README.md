# Ranchi HomeTutor Wala

Home-tuition matching site for Ranchi: parents post requirements, tutors register with
KYC documents, and coordinators manage matching, demo classes, reviews and site content.

**Stack:** React 19 + Vite + Tailwind 4 (frontend), Express API (`src/serverApp.ts`),
Supabase (Postgres + private storage). Deployed on Vercel (`api/index.ts`) or run as a Node server (`server.ts`).

## Run locally
```bash
npm install
cp .env.example .env     # fill in values
npm run dev              # http://localhost:3000   (admin: /admin)
```
Without Supabase credentials, local dev uses in-memory seed data. In production
(`NODE_ENV=production`) the API refuses to run without a database instead of faking data.

## Database
Run `supabase_schema.sql` in the Supabase SQL editor. Buckets `tutors-documents` and
`tuition-requirements` must be **private**.

## Environment variables
See `.env.example`. `SESSION_SECRET` is mandatory in production.

## Security notes
- Admin sessions are signed, stateless 24-hour tokens (work on serverless).
- Public submissions are validated and whitelisted server-side; status/IDs are server-controlled.
- Uploads accept JPG/PNG/WebP/PDF ≤ 5 MB, verified by file signature, and are served only through the admin-only `/api/storage/file`.
- Rate limits are per-instance (best effort). For strong limits add Vercel Firewall / Cloudflare rules.

## Setup checklist (do in this order)
1. Supabase SQL editor: run `supabase_schema.sql`, `supabase_hardening.sql`, `supabase_portal_migration.sql`.
2. Optional, for testing: run `supabase_demo_accounts.sql` (tutor `RHT-DEMO1` / student `HWDEMO1`, password `Demo@1234`).
   Edit the guardian mobile in that file to your own number to test the parent WhatsApp button.
3. Vercel > Environment Variables: `SUPABASE_URL`, `SUPABASE_ANON_KEY`, `SUPABASE_SERVICE_ROLE_KEY`,
   `SESSION_SECRET`, `ADMIN_EMAILS`, `ADMIN_PASSWORD` (see `.env.example`). Admin login is disabled in
   production until `ADMIN_EMAILS` and `SESSION_SECRET` are set.
4. Open `/admin` for the admin panel, `/tutor` and `/student` for the portals.

## Notes
- Tutor attendance is one tap: **Present** or **Absent** (Absent is stored as `CLASS_NOT_HELD`).
- Homework, assignment and test cards have a **Send to Parent on WhatsApp** button (opens WhatsApp with the message filled in).
  Test results become visible to the student only after the admin publishes them.
- Instagram cannot pre-fill a DM from a link, so the site copies the message to the clipboard and opens the DM thread; paste it.
- Never upload `node_modules`, `dist`, `.env` or `.git` to GitHub (see `.gitignore`).
