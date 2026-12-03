process.on('unhandledRejection', (e) => { console.error('FAIL:', e.message ?? e); process.exit(1); });
// Full Quran import + the exact row shapes the app's sync writes
// (lib/features/account/sync_mapping.dart), executed under RLS.
import { readFileSync } from 'node:fs';
import { createHash } from 'node:crypto';
import assert from 'node:assert/strict';
import { freshDb } from './harness.mjs';

let passed = 0;
const ok = (name) => { passed++; console.log('  ✓', name); };
const { db, as } = await freshDb();
const file = (p) => readFileSync(new URL(p, import.meta.url), 'utf8');

await db.exec(file('../quran_import.sql'));
await db.exec(file('../seed.sql')); // must coexist with the import (shared source row)
assert.equal((await as(null, 'select count(*)::int c from surahs')).rows[0].c, 114);
assert.equal((await as(null, 'select count(*)::int c from ayahs')).rows[0].c, 6236);
assert.equal((await db.query('select max(juz)::int j, max(page)::int p from ayahs')).rows[0].j, 30);
assert.equal((await db.query('select max(page)::int p from ayahs')).rows[0].p, 604);
// Ayat al-Kursi (2:255) is global id 262; text identical to the asset.
const asset = JSON.parse(readFileSync(new URL('../../assets/quran/quran_uthmani.json', import.meta.url)));
const r = (await db.query('select surah, ayah_number, text_uthmani from ayahs where id = 262')).rows[0];
assert.deepEqual([r.surah, r.ayah_number, r.text_uthmani], [2, 255, asset[1][254]]);
const all = (await db.query('select text_uthmani t from ayahs order by id')).rows.map((x) => x.t);
assert.deepEqual(all, asset.flat());
assert.equal((await db.query('select count(*)::int c from ayahs where sajda')).rows[0].c, 15);
ok('Quran import: 114 surahs, 6236 ayahs, text identical to verified asset');

const U = '55555555-5555-5555-5555-555555555555';
await db.exec(`insert into auth.users (id) values ('${U}')`);
await as(U, `update users set display_name = $1 where id = $2`, ['Amit', U]);
await as(U, `insert into user_preferences (user_id, language, theme, auto_theme, quran_translation, quran_font_size,
  show_transliteration, dashboard_hidden, hijri_offset) values ($1, 'de', 'night', 'prayer_times', 'auto', 28, true, '{quran}', 1)
  on conflict (user_id) do update set theme = excluded.theme, auto_theme = excluded.auto_theme`, [U]);
await as(U, `insert into prayer_settings (user_id, method, asr, high_lat, adjustments, location_name, latitude, longitude, location_source)
  values ($1, 'moonsighting_committee', 'hanafi', 'seventh_of_the_night', '{"fajr":2}', 'Mönchengladbach', 51.181, 6.443, 'city')
  on conflict (user_id) do update set method = excluded.method`, [U]);
await as(U, `insert into reading_progress (user_id, last_ayah_id) values ($1, 262) on conflict (user_id) do update set last_ayah_id = 262`, [U]);
for (let i = 0; i < 2; i++) { // upsert twice: idempotent
  await as(U, `insert into bookmarks (user_id, ayah_id, created_at) values ($1, 262, now()), ($1, 6236, now())
    on conflict (user_id, ayah_id) do update set created_at = excluded.created_at`, [U]);
  await as(U, `insert into favorites (user_id, kind, item_ref) values ($1, 'ayah', '2:255'), ($1, 'dua', 'sayyid_istighfar')
    on conflict (user_id, kind, item_ref) do nothing`, [U]);
}
await as(U, `delete from tasbih_sessions where user_id = $1`, [U]);
await as(U, `insert into tasbih_sessions (user_id, dhikr_id, count, target, ended_at) values ($1, 'subhanallah', 33, 33, now())`, [U]);
const exp = (await as(U, 'select export_my_data() d')).rows[0].d;
assert.equal(exp.bookmarks.length, 2);
assert.equal(exp.favorites.length, 2);
assert.equal(exp.prayer_settings.method, 'moonsighting_committee');
assert.equal(exp.preferences.auto_theme, 'prayer_times');
ok('app sync rows (enum labels, upserts, replace-tasbih) are accepted under RLS and exported');

const V = '66666666-6666-6666-6666-666666666666';
await db.exec(`insert into auth.users (id) values ('${V}')`);
assert.equal((await as(V, 'select count(*)::int c from bookmarks')).rows[0].c, 0);
await assert.rejects(() => as(V, `insert into bookmarks (user_id, ayah_id) values ($1, 1)`, [U]), /row-level security/);
assert.equal((await as(V, `delete from tasbih_sessions where user_id = $1`, [U])).affectedRows, 0);
await assert.rejects(() => as(U, `insert into bookmarks (user_id, ayah_id) values ($1, 6237)`, [U]), /foreign key|check/);
ok('another user can neither read nor write the synced rows; invalid ayah ids are rejected');

console.log(`\n${passed} checks passed`);
