import test from 'node:test';
import assert from 'node:assert/strict';
import * as L from './logic.mjs';

test('only scholar reviewers (and super admins) may publish', () => {
  assert.equal(L.can('content_editor', 'publish'), false);
  assert.equal(L.can('scholar_reviewer', 'publish'), true);
  assert.equal(L.can('super_admin', 'publish'), true);
  assert.equal(L.can('support', 'edit_content'), false);
  assert.equal(L.can('analyst', 'view_audit'), true);
  assert.equal(L.can('content_editor', 'view_audit'), false);
  assert.equal(L.can('nobody', 'view_stats'), false);
});

test('status transitions mirror RLS', () => {
  assert.deepEqual(L.nextStatuses('content_editor', 'in_review'), ['in_review', 'draft']);
  assert.ok(L.nextStatuses('scholar_reviewer', 'in_review').includes('published'));
  assert.deepEqual(L.nextStatuses('content_editor', 'published'), ['published']);
  assert.deepEqual(L.nextStatuses('support', 'draft'), ['draft']);
  assert.equal(L.canEditRow('content_editor', 'published'), false);
  assert.equal(L.canEditRow('content_editor', 'draft'), true);
});

test('dua validation requires reference and sane fields', () => {
  const ok = { reference: 'Sahih al-Bukhari 6306', repeat_count: 1, translations: { de: 'x' }, status: 'draft' };
  assert.deepEqual(L.validateDua(ok), []);
  assert.ok(L.validateDua({ ...ok, reference: ' ' }).includes('reference is required'));
  assert.ok(L.validateDua({ ...ok, repeat_count: 0 }).length);
  assert.ok(L.validateDua({ ...ok, translations: { xx: 'a' } })[0].includes('unknown language'));
  assert.ok(L.validateDua({ ...ok, status: 'live' }).includes('invalid status'));
});

test('lesson validation and JSON parsing', () => {
  assert.deepEqual(L.validateLesson({ slug: 'wudu', title: { de: 'Wudu' }, body: {}, status: 'in_review' }), []);
  assert.ok(L.validateLesson({ slug: 'Wudu!', title: {}, body: {}, status: 'draft' }).length);
  assert.equal(L.parseJsonField('{"a":1}').value.a, 1);
  assert.ok(L.parseJsonField('{a:1}').error);
});

test('diff, text pick, config and escaping', () => {
  assert.deepEqual(L.diffKeys({ a: 1, b: 2, updated_at: 1 }, { a: 1, b: 3, updated_at: 2 }), ['b']);
  assert.equal(L.pickText({ en: 'Hi' }, 'de'), 'Hi');
  assert.equal(L.validConfig('https://abc.supabase.co', 'x'.repeat(30)), true);
  assert.equal(L.validConfig('http://abc.supabase.co', 'x'.repeat(30)), false);
  assert.equal(L.escapeHtml('<b a="1">'), '&lt;b a=&quot;1&quot;&gt;');
});
