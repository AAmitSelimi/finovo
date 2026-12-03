// Pure admin rules – mirrors the RLS policies in supabase/migrations so the
// UI never offers an action the database would reject. Tested by logic.test.mjs.

export const ROLES = ['super_admin', 'content_editor', 'scholar_reviewer', 'support', 'analyst'];
export const LANGS = ['de', 'en', 'ar', 'sq', 'it', 'tr'];
export const STATUSES = ['draft', 'in_review', 'published', 'archived'];

const has = (role, allowed) => role === 'super_admin' || allowed.includes(role);

export function can(role, action) {
  if (!ROLES.includes(role)) return false;
  switch (action) {
    case 'view_content':
    case 'edit_content': return has(role, ['content_editor', 'scholar_reviewer']);
    case 'publish':
    case 'verify_source': return has(role, ['scholar_reviewer']);
    case 'view_audit': return has(role, ['analyst']);
    case 'view_stats': return has(role, ['analyst', 'content_editor', 'scholar_reviewer']);
    case 'manage_admins': return role === 'super_admin';
    default: return false;
  }
}

/// Status transitions offered in the editor (current status always included).
export function nextStatuses(role, current) {
  if (!can(role, 'edit_content')) return [current];
  const reviewer = can(role, 'publish');
  const map = {
    draft: ['draft', 'in_review'],
    in_review: reviewer ? ['in_review', 'draft', 'published'] : ['in_review', 'draft'],
    published: reviewer ? ['published', 'draft', 'archived'] : ['published'],
    archived: ['archived', 'draft'],
  };
  return map[current] ?? [current];
}

/// Editors may not modify a published row (RLS with-check would reject it).
export function canEditRow(role, status) {
  return can(role, 'edit_content') && (status !== 'published' || can(role, 'publish'));
}

export function validateTranslations(obj) {
  const errors = [];
  if (obj === null || typeof obj !== 'object' || Array.isArray(obj)) return ['translations must be an object'];
  for (const [k, v] of Object.entries(obj)) {
    if (!LANGS.includes(k)) errors.push(`unknown language "${k}"`);
    if (typeof v !== 'string') errors.push(`translation "${k}" must be text`);
  }
  return errors;
}

export function validateDua(d) {
  const errors = [];
  if (!d.reference || !String(d.reference).trim()) errors.push('reference is required');
  const n = Number(d.repeat_count);
  if (!Number.isInteger(n) || n < 1 || n > 1000) errors.push('repeat_count must be an integer 1–1000');
  if (d.transliteration != null && String(d.transliteration).length > 2000) errors.push('transliteration too long');
  errors.push(...validateTranslations(d.translations));
  if (!STATUSES.includes(d.status)) errors.push('invalid status');
  return errors;
}

export function validateLesson(l) {
  const errors = [];
  if (!/^[a-z0-9_]+$/.test(l.slug ?? '')) errors.push('slug must be lowercase a-z, 0-9, _');
  errors.push(...validateTranslations(l.title).map((e) => `title: ${e}`));
  if (l.body === null || typeof l.body !== 'object') errors.push('body must be JSON');
  if (!STATUSES.includes(l.status)) errors.push('invalid status');
  return errors;
}

export function parseJsonField(text) {
  try { return { value: JSON.parse(text), error: null }; }
  catch (e) { return { value: null, error: e.message }; }
}

/// Changed top-level keys between two row snapshots (for the audit view).
export function diffKeys(oldRow, newRow) {
  const keys = new Set([...Object.keys(oldRow ?? {}), ...Object.keys(newRow ?? {})]);
  return [...keys].filter((k) => k !== 'updated_at' && JSON.stringify(oldRow?.[k]) !== JSON.stringify(newRow?.[k])).sort();
}

export function pickText(map, lang = 'de') {
  if (!map || typeof map !== 'object') return '';
  return map[lang] ?? map.de ?? map.en ?? Object.values(map)[0] ?? '';
}

export function validConfig(url, key) {
  try {
    const u = new URL(url);
    return u.protocol === 'https:' && !!u.hostname && typeof key === 'string' && key.length > 20;
  } catch { return false; }
}

export function escapeHtml(s) {
  return String(s ?? '').replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[c]));
}
