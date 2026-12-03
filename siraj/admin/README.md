# SIRAJ Admin

Static web app (no build step) for content editors, scholar reviewers and analysts.

* Host the folder anywhere static (Supabase Storage, Netlify, any web server). Open `index.html`.
* Enter the project URL and the **anon / publishable** key – never the service_role key.
* Sign in with a Supabase Auth account that has a row in `admin_users`.
  The first super_admin is created once in SQL:
  `insert into admin_users (user_id, role) values ('<auth user id>', 'super_admin');`

| Role | Can |
|---|---|
| content_editor | view/edit drafts, move to `in_review` |
| scholar_reviewer | everything an editor can + publish, verify sources |
| analyst | aggregate statistics, audit log |
| super_admin | all of the above + manage admin roles |

All rules are enforced by Postgres RLS; the UI only hides actions the database
would reject. Every change is written to `audit_logs` by a trigger. The
Arabic text of duas is never sent from this UI (it comes verbatim from the
content pipeline).

Tests: `node --test logic.test.mjs` (rules) and `node ui_smoke_test.mjs`
(browser smoke test against a stubbed backend, needs Playwright).
