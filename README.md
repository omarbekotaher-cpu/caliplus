# CalisPulse
Train Smarter. Progress Stronger.

A university MVP: React/Vite frontend, Node API, PostgreSQL on Supabase, custom authentication, six tables. No clinic template.

## Setup
1. Install Node.js 22 and Git. Open this folder in VS Code.
2. Create a NEW Supabase project. In SQL Editor run schema.sql once, then seed.sql. Do not run schema.sql against an unrelated database.
3. In Supabase Connect, copy the transaction pooler connection string, replace the password placeholder (URL-encode special characters). Use the server-side database connection, not an API key. Use TLS according to Supabase connection instructions.
4. Copy .env.example to .env. Set DATABASE_URL and JWT_SECRET. Generate a secret with `node -e "console.log(require('crypto').randomBytes(48).toString('hex'))"`.
5. Run `npm install`, `npm test`, `npm run build`, then `npm run dev:full`. Open http://localhost:3000. Do not use npm run dev alone for full-stack testing.
6. Register an athlete and a separate coach account. Sign out between accounts. Generate a plan, log an exercise, request a future hourly coaching slot, then sign in as coach and confirm it.

## GitHub / Vercel
Create a new empty GitHub repository named calispulse. From this folder:
```
git init
git add .
git commit -m "Initial CalisPulse full-stack MVP"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/calispulse.git
git push -u origin main
```
Import that repository in Vercel. Framework Vite, root directory containing package.json, build npm run build, output dist. Add DATABASE_URL and JWT_SECRET to environment variables, then deploy. Never commit .env. Check the deployment branch is main and test all flows on the live URL.

## Architecture
Frontend calls /api/index?action=NAME (GET or POST). Server uses parameterized PostgreSQL queries and a signed HttpOnly cookie. Database tables deny direct anon/authenticated access. Use the server database connection only. API actions: register, login, logout, me, exercises, coaches, assessments, plans, logs, bookings, assessment, log, book, booking-status.

## MVP limitations / verification
Training is a simple rule-based program recalculated on reassessment, not AI or automatic progression from logs. Skill level is stored; detailed skill-specific assessment, rest timer, reviews, shared logs and weighted plan progression are not implemented. Group bookings are requests for one slot, not multi-attendee classes. Coach availability is request-based; coaches are unverified by default. A trusted database administrator can verify a coach after checking credentials. No payments. Weekly activity counts distinct days with logged exercises, not verified completion of prescribed sessions. Workout log records uniform reps per set. CSS is plain CSS rather than Tailwind. API uses one action-dispatch function rather than separate REST paths. Before public production use add rate limiting, email verification, password recovery, revocable sessions, monitoring, and independent security review. Logout clears the browser cookie but does not revoke an already stolen token. Training suggestions are illustrative, not professional coaching advice.

Unit tests for the training generator and Node syntax checks passed in the creation environment. Dependency installation was unavailable there, so frontend build, database execution, browser testing and deployment remain unverified. Run the checks above before submission.
# caliplus
