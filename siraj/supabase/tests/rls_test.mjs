process.on('unhandledRejection', (e) => { console.error('FAIL:', e.message ?? e); process.exit(1); });
// Validates the SIRAJ migration on PGlite (Postgres 17 in WASM) and checks
// Row Level Security, canonical-Quran immutability, GDPR export and cascade
// deletion. Supabase's auth schema and roles are stubbed minimally.
import { PGlite } from '@electric-sql/pglite';
import { readFileSync, readdirSync } from 'node:fs';
import assert from 'node:assert/strict';

const db = new PGlite();
const A = '11111111-1111-1111-1111-111111111111';
const B = '22222222-2222-2222-2222-222222222222';
let passed = 0;
const ok = (name) => { passed++; console.log('  ✓', name); };

await db.exec(`
  create role anon nologin; create role authenticated nologin; create role service_role nologin bypassrls;
  create schema auth;
  create table auth.users (id uuid primary key, email text);
  create function auth.uid() returns uuid language sql stable as
    $$ select nullif(current_setting('request.jwt.claim.sub', true), '')::uuid $$;
  grant usage on schema auth to anon, authenticated;
  grant execute on function auth.uid() to anon, authenticated;
`);
const dir = new URL('../migrations/', import.meta.url);
for (const f of readdirSync(dir).sort()) {
  try { await db.exec(readFileSync(new URL(f, dir), 'utf8')); }
  catch (e) { console.error(`${f}: ${e.message}${e.where ? ' @ ' + e.where : ''}`); process.exit(1); }
}
await db.exec(`
  grant usage on schema public to anon, authenticated;
  grant all on all tables in schema public to anon, authenticated;
  grant all on all sequences in schema public to anon, authenticated;
`);
ok('migration applies cleanly');

const as = async (uid, sql, params) => {
  await db.exec(`reset role; select set_config('request.jwt.claim.sub', '${uid ?? ''}', false); set role ${uid ? 'authenticated' : 'anon'};`);
  try { return await db.query(sql, params); } finally { await db.exec('reset role;'); }
};
const fails = async (fn, re) => { await assert.rejects(fn, re); };

// Seed (as superuser = service role).
const src = (await db.query(`insert into content_sources (kind, title, status, verified_at)
  values ('quran_text', 'Uthmani (QuranEnc)', 'verified', now()) returning id`)).rows[0].id;
await db.exec(`begin; set local siraj.quran_import = 'on';
  insert into surahs values (1, 'الفاتحة', 'Al-Fatihah', 'meccan', 7, '${src}');
  insert into ayahs values (1, 1, 1, 'TEXT-1:1', 1, 1, false); commit;`);
await fails(() => db.query(`update ayahs set text_uthmani = 'x' where id = 1`), /read-only/);
await fails(() => db.query(`delete from surahs where number = 1`), /read-only/);
ok('canonical Quran is immutable even for the service role without import flag');

await db.exec(`insert into auth.users (id) values ('${A}'), ('${B}')`);
assert.equal((await db.query('select count(*)::int c from users')).rows[0].c, 2);
assert.equal((await db.query('select count(*)::int c from user_preferences')).rows[0].c, 2);
ok('new auth user gets users + user_preferences rows');

assert.equal((await as(null, 'select count(*)::int c from ayahs')).rows[0].c, 1);
await fails(() => as(null, 'select * from bookmarks'), /permission|denied/i).catch(async () => {
  assert.equal((await as(null, 'select count(*)::int c from bookmarks')).rows[0].c, 0);
});
ok('anonymous users can read Quran but no personal data');

await as(A, `insert into bookmarks (user_id, ayah_id) values ($1, 1)`, [A]);
await fails(() => as(A, `insert into bookmarks (user_id, ayah_id) values ($1, 1)`, [B]), /row-level security/);
assert.equal((await as(B, 'select count(*)::int c from bookmarks')).rows[0].c, 0);
assert.equal((await as(A, 'select count(*)::int c from bookmarks')).rows[0].c, 1);
assert.equal((await as(A, 'select count(*)::int c from users')).rows[0].c, 1);
ok('personal data is visible and writable only by its owner');

// RLS hides the row from UPDATE (no policy), so nothing is changed.
assert.equal((await as(A, `update ayahs set text_uthmani = 'x' where id = 1`)).affectedRows, 0);
await fails(() => as(A, `insert into ayahs values (2, 1, 2, 'x', 1, 1, false)`), /row-level security|read-only/);
assert.equal((await db.query('select text_uthmani from ayahs where id = 1')).rows[0].text_uthmani, 'TEXT-1:1');
ok('users cannot modify canonical Quran text');

const cat = (await db.query(`insert into dua_categories (slug, names) values ('morning', '{"de":"Morgen"}') returning id`)).rows[0].id;
const insertDua = (uid, status) => as(uid, `insert into duas (category_id, arabic, source_id, reference, status)
  values ($1, 'ARABIC', $2, 'Ref 1', $3) returning id`, [cat, src, status]);
await fails(() => insertDua(A, 'draft'), /row-level security/);
await db.exec(`insert into admin_users (user_id, role) values ('${A}', 'content_editor'), ('${B}', 'scholar_reviewer')`);
const dua = (await insertDua(A, 'draft')).rows[0].id;
await fails(() => as(A, `update duas set status = 'published' where id = $1`, [dua]), /row-level security/);
await as(B, `update duas set status = 'published' where id = $1`, [dua]);
assert.equal((await as(null, `select count(*)::int c from duas`)).rows[0].c, 1);
ok('only admins edit content; only scholar reviewers publish it');

assert.ok((await db.query(`select count(*)::int c from audit_logs where table_name = 'duas'`)).rows[0].c >= 2);
assert.equal((await as(A, 'select count(*)::int c from audit_logs')).rows[0].c, 0);
await fails(() => as(A, `delete from audit_logs`), /permission|row-level/).catch(async () => {
  assert.ok((await db.query('select count(*)::int c from audit_logs')).rows[0].c >= 2);
});
ok('content changes are audited; audit log is not readable/alterable by editors');

const exp = (await as(A, 'select export_my_data() d')).rows[0].d;
assert.equal(exp.user.id, A);
assert.equal(exp.bookmarks.length, 1);
ok('GDPR export returns the caller\'s own data');

await db.exec(`delete from admin_users where user_id = '${A}'; delete from auth.users where id = '${A}'`);
assert.equal((await db.query(`select count(*)::int c from bookmarks where user_id = '${A}'`)).rows[0].c, 0);
assert.equal((await db.query(`select count(*)::int c from users where id = '${A}'`)).rows[0].c, 0);
ok('deleting the auth user erases all personal rows (cascade)');

// ---- account self-deletion (GDPR Art. 17) via RPC
await as(B, `insert into favorites (user_id, kind, item_ref) values ($1, 'dua', 'sayyid_istighfar')`, [B]);
await fails(() => as(null, 'select delete_my_account()'), /permission|not authenticated/i);
await as(B, 'select delete_my_account()');
assert.equal((await db.query(`select count(*)::int c from auth.users where id = '${B}'`)).rows[0].c, 0);
assert.equal((await db.query(`select count(*)::int c from favorites where user_id = '${B}'`)).rows[0].c, 0);
assert.equal((await db.query(`select count(*)::int c from admin_users where user_id = '${B}'`)).rows[0].c, 0);
ok('users can delete their own account; all personal rows disappear');

// ---- admin statistics: aggregates only, admins only
const C = '33333333-3333-3333-3333-333333333333';
const D = '44444444-4444-4444-4444-444444444444';
await db.exec(`insert into auth.users (id) values ('${C}'), ('${D}'); insert into admin_users (user_id, role) values ('${C}', 'analyst')`);
const stats = (await as(C, 'select admin_stats() s')).rows[0].s;
assert.equal(stats.users, 2);
await fails(() => as(D, 'select admin_stats()'), /forbidden/);
ok('admin_stats returns aggregates to admins and is forbidden for users');

// ---- content seed generated from verified assets
const seed = readFileSync(new URL('../seed.sql', import.meta.url), 'utf8');
await db.exec(seed);
const n = (await db.query(`select count(*)::int c from duas where reference <> 'Ref 1'`)).rows[0].c;
assert.equal(n, 46);
assert.equal((await db.query(`select count(*)::int c from lessons`)).rows[0].c, 10);
assert.equal((await db.query(`select count(*)::int c from dua_categories`)).rows[0].c, 11); // 10 + test category
assert.equal((await as(null, `select count(*)::int c from duas where reference <> 'Ref 1'`)).rows[0].c, 0);
assert.equal((await as(null, `select count(*)::int c from lessons`)).rows[0].c, 0);
ok('seed loads 46 duas + 10 lessons, none public before scholar review');

console.log(`\n${passed} checks passed`);

