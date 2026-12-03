// SIRAJ admin dashboard. All access control is enforced by Postgres RLS;
// logic.mjs only hides actions the database would reject anyway.
import { createClient } from './supabase.mjs';
import * as L from './logic.mjs';

const app = document.getElementById('app');
const who = document.getElementById('who');
const h = L.escapeHtml;
const CFG_KEY = 'siraj.admin.config';

let sb = null;
let role = null;
let tab = 'stats';

function loadConfig() {
  try { return JSON.parse(localStorage.getItem(CFG_KEY) ?? 'null'); } catch { return null; }
}

function renderConfig(error) {
  app.innerHTML = `
    <div class="card">
      <h2>Supabase verbinden</h2>
      <p class="muted">Projekt-URL und <b>anon/publishable key</b> (niemals den service_role key). Wird nur in diesem Browser gespeichert.</p>
      <form id="cfg">
        <label for="url">Project URL</label><input id="url" placeholder="https://xyz.supabase.co" required>
        <label for="key">Anon / publishable key</label><input id="key" required>
        ${error ? `<p class="err">${h(error)}</p>` : ''}
        <div class="row"><button class="primary">Speichern</button></div>
      </form>
    </div>`;
  document.getElementById('cfg').onsubmit = (e) => {
    e.preventDefault();
    const url = document.getElementById('url').value.trim();
    const key = document.getElementById('key').value.trim();
    if (!L.validConfig(url, key)) return renderConfig('Ungültige URL (https) oder Schlüssel.');
    localStorage.setItem(CFG_KEY, JSON.stringify({ url, key }));
    start();
  };
}

function renderLogin(error) {
  who.textContent = '';
  app.innerHTML = `
    <div class="card">
      <h2>Anmelden</h2>
      <form id="login">
        <label for="email">E-Mail</label><input id="email" type="email" autocomplete="username" required>
        <label for="pw">Passwort</label><input id="pw" type="password" autocomplete="current-password" required>
        ${error ? `<p class="err">${h(error)}</p>` : ''}
        <div class="row"><button class="primary">Anmelden</button><button type="button" id="reset">Verbindung ändern</button></div>
      </form>
    </div>`;
  document.getElementById('login').onsubmit = async (e) => {
    e.preventDefault();
    const { error: err } = await sb.auth.signInWithPassword({
      email: document.getElementById('email').value.trim(),
      password: document.getElementById('pw').value,
    });
    if (err) renderLogin(err.message); else boot();
  };
  document.getElementById('reset').onclick = () => { localStorage.removeItem(CFG_KEY); start(); };
}

async function boot() {
  const { data: { user } } = await sb.auth.getUser();
  if (!user) return renderLogin();
  const { data, error } = await sb.from('admin_users').select('role').eq('user_id', user.id).maybeSingle();
  if (error || !data) {
    who.innerHTML = `${h(user.email)} · <button id="out">Abmelden</button>`;
    document.getElementById('out').onclick = signOut;
    app.innerHTML = `<div class="card"><h2>Kein Admin-Zugang</h2><p class="muted">Dieses Konto ist in <code>admin_users</code> nicht eingetragen. Ein super_admin muss die Rolle vergeben.</p>${error ? `<p class="err">${h(error.message)}</p>` : ''}</div>`;
    return;
  }
  role = data.role;
  who.innerHTML = `${h(user.email)} · <span class="badge">${h(role)}</span> <button id="out">Abmelden</button>`;
  document.getElementById('out').onclick = signOut;
  render();
}

async function signOut() { await sb.auth.signOut(); role = null; renderLogin(); }

const TABS = [
  ['stats', 'Übersicht', 'view_stats'],
  ['duas', 'Duas', 'view_content'],
  ['lessons', 'Lektionen', 'view_content'],
  ['sources', 'Quellen', 'view_content'],
  ['audit', 'Audit-Log', 'view_audit'],
  ['admins', 'Admins', 'manage_admins'],
];

function render() {
  const visible = TABS.filter(([, , perm]) => L.can(role, perm));
  if (!visible.some(([id]) => id === tab)) tab = visible[0]?.[0];
  app.innerHTML = `<nav>${visible.map(([id, label]) => `<button data-tab="${id}" class="${id === tab ? 'active' : ''}">${label}</button>`).join('')}</nav><div id="view"></div>`;
  app.querySelectorAll('nav button').forEach((b) => { b.onclick = () => { tab = b.dataset.tab; render(); }; });
  const view = document.getElementById('view');
  if (!tab) { view.innerHTML = '<p class="muted">Für diese Rolle gibt es keine Ansichten.</p>'; return; }
  ({ stats: viewStats, duas: viewDuas, lessons: viewLessons, sources: viewSources, audit: viewAudit, admins: viewAdmins })[tab](view);
}

const fail = (view, error) => { view.innerHTML = `<p class="err">${h(error.message ?? error)}</p>`; };
const counts = (o) => L.STATUSES.map((s) => `${s}: <b>${o?.[s] ?? 0}</b>`).join(' · ');

async function viewStats(view) {
  const { data, error } = await sb.rpc('admin_stats');
  if (error) return fail(view, error);
  view.innerHTML = `<div class="grid">
    <div class="card"><div class="muted">Nutzer</div><div style="font-size:28px">${data.users}</div></div>
    <div class="card"><div class="muted">Duas</div>${counts(data.duas)}</div>
    <div class="card"><div class="muted">Lektionen</div>${counts(data.lessons)}</div>
    <div class="card"><div class="muted">Quellen</div>${['pending', 'verified', 'rejected'].map((s) => `${s}: <b>${data.sources?.[s] ?? 0}</b>`).join(' · ')}</div>
  </div><p class="muted">Nur aggregierte Zahlen – keine persönlichen Daten.</p>`;
}

async function viewDuas(view) {
  const { data, error } = await sb.from('duas')
    .select('id, arabic, transliteration, translations, reference, repeat_count, status, sort_order, dua_categories(slug)')
    .order('sort_order');
  if (error) return fail(view, error);
  view.innerHTML = `<div class="card scroll"><table><thead><tr><th>#</th><th>Kategorie</th><th>Referenz</th><th>Status</th></tr></thead><tbody>
    ${data.map((d, i) => `<tr class="click" data-i="${i}"><td>${d.sort_order}</td><td>${h(d.dua_categories?.slug)}</td><td>${h(d.reference)}</td><td><span class="badge ${h(d.status)}">${h(d.status)}</span></td></tr>`).join('')}
  </tbody></table></div><div id="editor"></div>`;
  view.querySelectorAll('tr.click').forEach((tr) => { tr.onclick = () => editDua(data[+tr.dataset.i]); });
}

function statusSelect(current) {
  return `<select id="status">${L.nextStatuses(role, current).map((s) => `<option ${s === current ? 'selected' : ''}>${s}</option>`).join('')}</select>`;
}

function editDua(d) {
  const ed = document.getElementById('editor');
  const editable = L.canEditRow(role, d.status);
  ed.innerHTML = `<div class="card">
    <h3>${h(d.reference)}</h3>
    <div class="arabic">${h(d.arabic)}</div>
    <p class="muted">Arabischer Text: unverändert aus der Quelle – Änderungen nur über die Content-Pipeline (tool/build_content_assets.py).</p>
    <label for="ref">Referenz</label><input id="ref" value="${h(d.reference)}">
    <label for="tl">Umschrift</label><input id="tl" value="${h(d.transliteration)}">
    <label for="tr">Übersetzungen (JSON: ${L.LANGS.join(', ')})</label><textarea id="tr" rows="6">${h(JSON.stringify(d.translations, null, 2))}</textarea>
    <label for="rep">Wiederholungen</label><input id="rep" type="number" min="1" value="${d.repeat_count}">
    <label for="status">Status</label>${statusSelect(d.status)}
    <p id="msg"></p>
    <div class="row"><button class="primary" id="save" ${editable ? '' : 'disabled'}>Speichern</button></div>
    ${editable ? '' : '<p class="muted">Veröffentlichte Inhalte kann nur ein scholar_reviewer ändern.</p>'}
  </div>`;
  ed.scrollIntoView({ behavior: 'smooth' });
  document.getElementById('save').onclick = async () => {
    const msg = document.getElementById('msg');
    const tr = L.parseJsonField(document.getElementById('tr').value);
    if (tr.error) { msg.className = 'err'; msg.textContent = `JSON: ${tr.error}`; return; }
    const row = {
      reference: document.getElementById('ref').value.trim(),
      transliteration: document.getElementById('tl').value || null,
      translations: tr.value,
      repeat_count: Number(document.getElementById('rep').value),
      status: document.getElementById('status').value,
    };
    const errors = L.validateDua(row);
    if (errors.length) { msg.className = 'err'; msg.textContent = errors.join('\n'); return; }
    const { error } = await sb.from('duas').update(row).eq('id', d.id);
    if (error) { msg.className = 'err'; msg.textContent = error.message; return; }
    await viewDuas(document.getElementById('view'));
    document.getElementById('editor').innerHTML = '<p class="card ok">Gespeichert (im Audit-Log protokolliert).</p>';
  };
}

async function viewLessons(view) {
  const { data, error } = await sb.from('lessons').select('id, slug, module, title, body, status, sort_order').order('sort_order');
  if (error) return fail(view, error);
  view.innerHTML = `<div class="card scroll"><table><thead><tr><th>Slug</th><th>Modul</th><th>Titel</th><th>Status</th></tr></thead><tbody>
    ${data.map((l, i) => `<tr class="click" data-i="${i}"><td>${h(l.slug)}</td><td>${h(l.module)}</td><td>${h(L.pickText(l.title))}</td><td><span class="badge ${h(l.status)}">${h(l.status)}</span></td></tr>`).join('')}
  </tbody></table></div><div id="editor"></div>`;
  view.querySelectorAll('tr.click').forEach((tr) => { tr.onclick = () => editLesson(data[+tr.dataset.i]); });
}

function editLesson(l) {
  const ed = document.getElementById('editor');
  const editable = L.canEditRow(role, l.status);
  ed.innerHTML = `<div class="card">
    <h3>${h(L.pickText(l.title))} <span class="muted">(${h(l.slug)})</span></h3>
    <label for="title">Titel (JSON)</label><textarea id="title">${h(JSON.stringify(l.title, null, 2))}</textarea>
    <label for="body">Inhalt (JSON)</label><textarea id="body" rows="16">${h(JSON.stringify(l.body, null, 2))}</textarea>
    <label for="status">Status</label>${statusSelect(l.status)}
    <p id="msg"></p>
    <div class="row"><button class="primary" id="save" ${editable ? '' : 'disabled'}>Speichern</button></div>
  </div>`;
  ed.scrollIntoView({ behavior: 'smooth' });
  document.getElementById('save').onclick = async () => {
    const msg = document.getElementById('msg');
    const title = L.parseJsonField(document.getElementById('title').value);
    const body = L.parseJsonField(document.getElementById('body').value);
    if (title.error || body.error) { msg.className = 'err'; msg.textContent = `JSON: ${title.error ?? body.error}`; return; }
    const row = { slug: l.slug, title: title.value, body: body.value, status: document.getElementById('status').value };
    const errors = L.validateLesson(row);
    if (errors.length) { msg.className = 'err'; msg.textContent = errors.join('\n'); return; }
    const { data: { user } } = await sb.auth.getUser();
    const update = { title: row.title, body: row.body, status: row.status };
    if (row.status === 'published') update.reviewed_by = user.id;
    const { error } = await sb.from('lessons').update(update).eq('id', l.id);
    if (error) { msg.className = 'err'; msg.textContent = error.message; return; }
    await viewLessons(document.getElementById('view'));
    document.getElementById('editor').innerHTML = '<p class="card ok">Gespeichert (im Audit-Log protokolliert).</p>';
  };
}

async function viewSources(view) {
  const { data, error } = await sb.from('content_sources').select('id, kind, title, url, license, checksum_sha256, status, verified_at').order('title');
  if (error) return fail(view, error);
  const verifier = L.can(role, 'verify_source');
  view.innerHTML = `<div class="card scroll"><table><thead><tr><th>Quelle</th><th>Art</th><th>Lizenz</th><th>Status</th><th></th></tr></thead><tbody>
    ${data.map((s) => `<tr><td>${s.url ? `<a href="${h(s.url)}" target="_blank" rel="noopener noreferrer">${h(s.title)}</a>` : h(s.title)}${s.checksum_sha256 ? `<br><code class="muted">${h(s.checksum_sha256.slice(0, 16))}…</code>` : ''}</td>
      <td>${h(s.kind)}</td><td>${h(s.license)}</td><td><span class="badge ${h(s.status)}">${h(s.status)}</span></td>
      <td>${verifier && s.status !== 'verified' ? `<button data-verify="${h(s.id)}">Verifizieren</button>` : ''}</td></tr>`).join('')}
  </tbody></table></div>`;
  view.querySelectorAll('[data-verify]').forEach((b) => {
    b.onclick = async () => {
      const { data: { user } } = await sb.auth.getUser();
      const { error: err } = await sb.from('content_sources')
        .update({ status: 'verified', verified_by: user.id, verified_at: new Date().toISOString() }).eq('id', b.dataset.verify);
      if (err) alert(err.message); else viewSources(view);
    };
  });
}

async function viewAudit(view) {
  const { data, error } = await sb.from('audit_logs').select('id, actor, table_name, action, row_id, old_data, new_data, at').order('at', { ascending: false }).limit(100);
  if (error) return fail(view, error);
  view.innerHTML = `<div class="card scroll"><table><thead><tr><th>Zeit</th><th>Tabelle</th><th>Aktion</th><th>Geändert</th><th>Akteur</th></tr></thead><tbody>
    ${data.map((a) => `<tr><td>${h(new Date(a.at).toLocaleString())}</td><td>${h(a.table_name)}</td><td>${h(a.action)}</td>
      <td>${h(L.diffKeys(a.old_data, a.new_data).join(', '))}</td><td><code>${h((a.actor ?? 'system').slice(0, 8))}</code></td></tr>`).join('')}
  </tbody></table></div>`;
}

async function viewAdmins(view) {
  const { data, error } = await sb.from('admin_users').select('user_id, role, created_at').order('created_at');
  if (error) return fail(view, error);
  view.innerHTML = `<div class="card scroll"><table><thead><tr><th>User-ID</th><th>Rolle</th><th></th></tr></thead><tbody>
    ${data.map((a) => `<tr><td><code>${h(a.user_id)}</code></td><td>${h(a.role)}</td><td><button class="danger" data-remove="${h(a.user_id)}">Entfernen</button></td></tr>`).join('')}
  </tbody></table>
  <h3>Rolle vergeben</h3>
  <label for="uid">User-ID (aus Supabase Auth)</label><input id="uid">
  <label for="role">Rolle</label><select id="role">${L.ROLES.map((r) => `<option>${r}</option>`).join('')}</select>
  <p id="msg"></p><div class="row"><button class="primary" id="add">Hinzufügen</button></div></div>`;
  view.querySelectorAll('[data-remove]').forEach((b) => {
    b.onclick = async () => {
      if (!confirm('Admin-Rolle entfernen?')) return;
      const { error: err } = await sb.from('admin_users').delete().eq('user_id', b.dataset.remove);
      if (err) alert(err.message); else viewAdmins(view);
    };
  });
  document.getElementById('add').onclick = async () => {
    const msg = document.getElementById('msg');
    const uid = document.getElementById('uid').value.trim();
    if (!/^[0-9a-f-]{36}$/i.test(uid)) { msg.className = 'err'; msg.textContent = 'Ungültige User-ID'; return; }
    const { data: { user } } = await sb.auth.getUser();
    const { error: err } = await sb.from('admin_users').insert({ user_id: uid, role: document.getElementById('role').value, created_by: user.id });
    if (err) { msg.className = 'err'; msg.textContent = err.message; return; }
    viewAdmins(view);
  };
}

function start() {
  const cfg = loadConfig();
  if (!cfg || !L.validConfig(cfg.url, cfg.key)) return renderConfig();
  sb = createClient(cfg.url, cfg.key);
  boot();
}

start();
