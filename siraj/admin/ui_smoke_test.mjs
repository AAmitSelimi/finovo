// Browser smoke test of the admin UI against an in-memory Supabase stub
// (no network). Run: node ui_smoke_test.mjs  (needs Playwright + Chromium).
import { createServer } from 'node:http';
import { readFileSync } from 'node:fs';
import assert from 'node:assert/strict';
import { createRequire } from 'node:module';
// CommonJS require honours NODE_PATH (globally installed Playwright).
const { chromium } = createRequire(import.meta.url)('playwright');

const stub = `
const rows = {
  admin_users: [{ user_id: 'u1', role: ROLE, created_at: '2026-01-01' }],
  duas: [{ id: 'd1', arabic: 'سُبْحَانَ اللَّهِ', transliteration: 'Subhanallah', translations: { de: 'x' }, reference: 'Sahih Muslim 2691', repeat_count: 1, status: 'in_review', sort_order: 1, dua_categories: { slug: 'morning_evening' } }],
  lessons: [], content_sources: [], audit_logs: [],
};
window.__updates = [];
function q(table) {
  const b = { _t: table, _single: false,
    select() { return b; }, order() { return b; }, limit() { return b; }, eq() { return b; },
    maybeSingle() { b._single = true; return b; },
    update(v) { window.__updates.push([table, v]); b._upd = true; return b; },
    then(res) { const d = rows[table]; return Promise.resolve({ data: b._upd ? null : (b._single ? d[0] ?? null : d), error: null }).then(res); } };
  return b;
}
export function createClient() {
  return {
    auth: { getUser: async () => ({ data: { user: { id: 'u1', email: 'admin@example.org' } } }), signOut: async () => ({}) },
    from: q,
    rpc: async () => ({ data: { users: 7, duas: { in_review: 46 }, lessons: { in_review: 10 }, sources: { pending: 6 } }, error: null }),
  };
}`;

const server = createServer((req, res) => {
  const path = req.url === '/' ? '/index.html' : req.url.split('?')[0];
  const type = path.endsWith('.mjs') ? 'text/javascript' : path.endsWith('.css') ? 'text/css' : 'text/html';
  try { res.writeHead(200, { 'content-type': type }).end(readFileSync(new URL('.' + path, import.meta.url))); }
  catch { res.writeHead(404).end(); }
}).listen(0);
const base = `http://localhost:${server.address().port}`;
const browser = await chromium.launch();

async function open(role, withConfig = true) {
  const page = await browser.newPage();
  const errors = [];
  page.on('pageerror', (e) => errors.push(e.message));
  await page.route('**/supabase.mjs', (r) => r.fulfill({ contentType: 'text/javascript', body: `const ROLE = '${role}';` + stub }));
  if (withConfig) await page.addInitScript(() => localStorage.setItem('siraj.admin.config', JSON.stringify({ url: 'https://demo.supabase.co', key: 'x'.repeat(40) })));
  await page.goto(base);
  return { page, errors };
}

{ // no config -> connection form, invalid input rejected
  const { page, errors } = await open('content_editor', false);
  await page.fill('#url', 'http://insecure'); await page.fill('#key', 'short'); await page.click('text=Speichern');
  assert.match(await page.textContent('.err'), /Ungültige/);
  assert.deepEqual(errors, []);
  console.log('  ✓ config form validates URL and key');
}
{ // content editor: stats + duas visible, cannot publish, audit hidden
  const { page, errors } = await open('content_editor');
  await page.waitForSelector('text=46');
  assert.equal(await page.locator('nav button', { hasText: 'Audit-Log' }).count(), 0);
  await page.click('nav >> text=Duas');
  await page.click('text=Sahih Muslim 2691');
  const opts = await page.$$eval('#status option', (o) => o.map((x) => x.textContent));
  assert.deepEqual(opts, ['in_review', 'draft']);
  assert.equal(await page.locator('.arabic').textContent(), 'سُبْحَانَ اللَّهِ');
  await page.fill('#ref', ''); await page.click('#save');
  assert.match(await page.textContent('#msg'), /reference is required/);
  await page.fill('#ref', 'Sahih Muslim 2691'); await page.fill('#tr', '{"de": "Gepriesen sei Allah"}'); await page.click('#save');
  await page.waitForSelector('text=Gespeichert');
  const upd = await page.evaluate(() => window.__updates);
  assert.equal(upd[0][0], 'duas'); assert.equal(upd[0][1].translations.de, 'Gepriesen sei Allah');
  assert.equal('arabic' in upd[0][1], false, 'Arabic text must never be sent from the admin UI');
  assert.deepEqual(errors, []);
  console.log('  ✓ editor: stats, edit dua (no publish option, Arabic not editable), validation');
}
{ // scholar reviewer can publish; analyst sees audit but not content
  const r = await open('scholar_reviewer');
  await r.page.click('nav >> text=Duas'); await r.page.click('text=Sahih Muslim 2691');
  assert.ok((await r.page.$$eval('#status option', (o) => o.map((x) => x.textContent))).includes('published'));
  const a = await open('analyst');
  await a.page.waitForSelector('nav');
  const tabs = await a.page.$$eval('nav button', (b) => b.map((x) => x.textContent));
  assert.deepEqual(tabs, ['Übersicht', 'Audit-Log']);
  assert.deepEqual([...r.errors, ...a.errors], []);
  console.log('  ✓ reviewer may publish; analyst only sees stats + audit');
}
await browser.close();
server.close();
console.log('admin UI smoke test passed');
