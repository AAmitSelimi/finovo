process.on('unhandledRejection', (e) => { console.error('FAIL:', e.message ?? e); process.exit(1); });
// SIRAJ Pro: database side of the entitlement (RLS, linking, state rules).
import assert from 'node:assert/strict';
import { createHash } from 'node:crypto';
import { freshDb } from './harness.mjs';

const { db, as } = await freshDb();
const A = '11111111-1111-1111-1111-111111111111';
const B = '22222222-2222-2222-2222-222222222222';
await db.exec(`insert into auth.users (id) values ('${A}'), ('${B}')`);
let passed = 0;
const ok = (n) => { passed++; console.log('  ✓', n); };
const hash = (u) => createHash('sha256').update(u).digest('hex');
const future = new Date(Date.now() + 30 * 864e5).toISOString();
const past = new Date(Date.now() - 864e5).toISOString();

const asService = async (sql, params) => {
  await db.exec('set role service_role');
  try { return await db.query(sql, params); } finally { await db.exec('reset role'); }
};
const record = async (p) => (await asService('select play_record_subscription($1::jsonb) r', [JSON.stringify({
  package_name: 'app.siraaj.quran', product_id: 'siraj_pro', base_plan_id: 'monthly', ...p,
})])).rows[0].r;
const ent = async (uid) => (await as(uid, 'select my_entitlement() e')).rows[0].e;

assert.equal((await db.query(`select play_account_hash('${A}') h`)).rows[0].h, hash(A));
ok('account hash equals sha256(user id) as computed by the app');

// clients can neither call the writer nor write the table
await assert.rejects(() => as(A, `select play_record_subscription('{}'::jsonb)`), /permission/);
await assert.rejects(() => as(A, `select play_entitlement('${B}')`), /permission/);
await assert.rejects(() => as(A, `insert into play_subscriptions (purchase_token, user_id, package_name, product_id, state) values ('x', '${A}', 'p', 'siraj_pro', 'SUBSCRIPTION_STATE_ACTIVE')`), /row-level security/);
assert.equal((await ent(A)).pro, false);
ok('a client can not grant itself Pro (no write policy, writer is service-role only)');

// pending payment: no Pro
let r = await record({ purchase_token: 't1', claim_user: A, account_hash: hash(A), state: 'SUBSCRIPTION_STATE_PENDING', expiry_time: future });
assert.equal(r.user_id, A);
assert.equal(r.entitlement.pro, false);
ok('pending payment does not unlock Pro');

r = await record({ purchase_token: 't1', claim_user: A, account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future, auto_renewing: true, acknowledged: true });
assert.equal(r.entitlement.pro, true);
assert.equal((await ent(A)).pro, true);
assert.equal((await ent(B)).pro, false);
const rowsB = (await as(B, 'select count(*)::int c from play_subscriptions')).rows[0].c;
assert.equal(rowsB, 0);
ok('active subscription unlocks Pro for its owner only; others can not read it');

await assert.rejects(() => record({ purchase_token: 't1', claim_user: B, account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future }), /account_mismatch/);
ok('a token bought for account A can not be claimed by account B');

// user cancels: keeps access until the end of the paid period
r = await record({ purchase_token: 't1', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_CANCELED', expiry_time: future, notification_type: 3 });
assert.equal(r.entitlement.pro, true);
assert.equal(r.entitlement.auto_renewing, false);
r = await record({ purchase_token: 't1', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_EXPIRED', expiry_time: past, notification_type: 13 });
assert.equal(r.entitlement.pro, false);
ok('cancelled keeps Pro until expiry; expired removes it');

// grace period keeps, on hold removes
r = await record({ purchase_token: 't1', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_IN_GRACE_PERIOD', expiry_time: future, notification_type: 6 });
assert.equal(r.entitlement.pro, true);
r = await record({ purchase_token: 't1', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ON_HOLD', expiry_time: past, notification_type: 5 });
assert.equal(r.entitlement.pro, false);
assert.equal(r.entitlement.state, 'SUBSCRIPTION_STATE_ON_HOLD');
r = await record({ purchase_token: 't1', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future, notification_type: 1 });
assert.equal(r.entitlement.pro, true);
ok('payment problem: grace period keeps Pro, account hold removes it, recovery restores it');

// ACTIVE but expiry already passed (stale data) is not enough
r = await record({ purchase_token: 't1', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: past });
assert.equal(r.entitlement.pro, false);
ok('an expiry time in the past never entitles, whatever the state says');

// refund / revoke: removed and not undone by a later stale ACTIVE
r = await record({ purchase_token: 't1', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future, revoked: true, notification_type: 12 });
assert.equal(r.entitlement.pro, false);
assert.equal(r.entitlement.revoked, true);
r = await record({ purchase_token: 't1', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future });
assert.equal(r.entitlement.pro, false);
ok('revoked / refunded purchases lose Pro permanently');

// notification before the app reported the purchase: linked via the hash
r = await record({ purchase_token: 't2', account_hash: hash(B), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future, notification_type: 4 });
assert.equal(r.user_id, B);
assert.equal((await ent(B)).pro, true);
ok('an RTDN alone links the purchase to the right account (restore on any device)');

// unknown account: stored, linked later when the app reports it
r = await record({ purchase_token: 't3', account_hash: hash('99999999-9999-9999-9999-999999999999'), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future });
assert.equal(r.user_id, null);
assert.equal(r.entitlement, null);
ok('purchase of an unknown account is stored without granting anything');

// plan change: new token supersedes the old one
await record({ purchase_token: 't4', claim_user: A, account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future, base_plan_id: 'monthly' });
r = await record({ purchase_token: 't5', claim_user: A, account_hash: hash(A), state: 'SUBSCRIPTION_STATE_ACTIVE', expiry_time: future, base_plan_id: 'yearly', linked_purchase_token: 't4' });
assert.equal(r.entitlement.base_plan_id, 'yearly');
assert.equal((await db.query(`select superseded_by s from play_subscriptions where purchase_token = 't4'`)).rows[0].s, 't5');
await record({ purchase_token: 't5', account_hash: hash(A), state: 'SUBSCRIPTION_STATE_EXPIRED', expiry_time: past });
assert.equal((await ent(A)).pro, false); // the superseded monthly token does not count any more
ok('upgrade/downgrade: the linked old token stops counting');

// GDPR
const exp = (await as(B, 'select export_my_data() e')).rows[0].e;
assert.equal(exp.play_subscriptions.length, 1);
assert.equal(exp.play_subscriptions[0].state, 'SUBSCRIPTION_STATE_ACTIVE');
await as(B, 'select delete_my_account()');
assert.equal((await db.query(`select count(*)::int c from play_subscriptions where user_id = '${B}'`)).rows[0].c, 0);
ok('subscriptions are part of the GDPR export and deleted with the account');

console.log(`\n${passed} billing DB checks passed`);
