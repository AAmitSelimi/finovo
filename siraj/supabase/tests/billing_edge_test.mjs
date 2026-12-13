process.on('unhandledRejection', (e) => { console.error('FAIL:', e.stack ?? e); process.exit(1); });
// SIRAJ Pro: Edge Function logic end to end against a real Postgres (PGlite)
// with the Google endpoints replaced by a local fake that checks what a real
// Google server checks (service-account JWT signature, bearer token).
// Run: node --experimental-strip-types --no-warnings billing_edge_test.mjs
import assert from 'node:assert/strict';
import { createHash, generateKeyPairSync, createVerify, verify as edVerify, sign as rsaSign } from 'node:crypto';
import { freshDb } from './harness.mjs';
import {
  b64Decode, ed25519Signer, googleTokenSource, handleEntitlement, handleRtdn, handleVerify, playApi, verifyGoogleOidc,
} from '../functions/_shared/play.ts';

const { db } = await freshDb();
const A = '11111111-1111-1111-1111-111111111111';
const B = '22222222-2222-2222-2222-222222222222';
await db.exec(`insert into auth.users (id) values ('${A}'), ('${B}')`);
let passed = 0;
const ok = (n) => { passed++; console.log('  ✓', n); };
const hash = (u) => createHash('sha256').update(u).digest('hex');
const PKG = 'app.siraaj.quran';
const day = 864e5;

// ---- fake Google: OAuth token endpoint + Play Developer API
const sa = generateKeyPairSync('rsa', { modulusLength: 2048 });
const serviceAccount = {
  client_email: 'play-verifier@siraj.iam.gserviceaccount.com',
  private_key: sa.privateKey.export({ type: 'pkcs8', format: 'pem' }),
};
const subs = new Map(); // purchase token -> subscriptionsv2 resource
let tokenCalls = 0, acks = 0, playDown = false;
const b64json = (s) => JSON.parse(Buffer.from(b64Decode(s)).toString());
const fakeFetch = async (url, init = {}) => {
  if (url === 'https://oauth2.googleapis.com/token') {
    tokenCalls++;
    const assertion = new URLSearchParams(init.body).get('assertion');
    const [h, p, s] = assertion.split('.');
    const v = createVerify('RSA-SHA256'); v.update(`${h}.${p}`);
    assert.ok(v.verify(sa.publicKey, Buffer.from(b64Decode(s))), 'service account JWT signature');
    const c = b64json(p);
    assert.equal(c.iss, serviceAccount.client_email);
    assert.equal(c.scope, 'https://www.googleapis.com/auth/androidpublisher');
    return Response.json({ access_token: 'ya29.fake', expires_in: 3600 });
  }
  assert.equal(init.headers?.authorization, 'Bearer ya29.fake');
  if (playDown) return new Response('', { status: 500 });
  const get = /\/applications\/([^/]+)\/purchases\/subscriptionsv2\/tokens\/([^/]+)$/.exec(url);
  if (get) {
    assert.equal(decodeURIComponent(get[1]), PKG);
    const sub = subs.get(decodeURIComponent(get[2]));
    return sub ? Response.json(sub) : new Response('', { status: 404 });
  }
  const ack = /\/purchases\/subscriptions\/([^/]+)\/tokens\/([^/]+):acknowledge$/.exec(url);
  if (ack && init.method === 'POST') {
    acks++;
    subs.get(decodeURIComponent(ack[2])).acknowledgementState = 'ACKNOWLEDGEMENT_STATE_ACKNOWLEDGED';
    return new Response('{}');
  }
  return new Response('', { status: 404 });
};
const sub = (state, { user = A, days = 30, plan = 'monthly', renew = true, ack = false, linked } = {}) => ({
  kind: 'androidpublisher#subscriptionPurchaseV2',
  subscriptionState: state,
  latestOrderId: 'GPA.1234-5678-9012-34567',
  acknowledgementState: ack ? 'ACKNOWLEDGEMENT_STATE_ACKNOWLEDGED' : 'ACKNOWLEDGEMENT_STATE_PENDING',
  externalAccountIdentifiers: { obfuscatedExternalAccountId: hash(user) },
  testPurchase: {},
  ...(linked ? { linkedPurchaseToken: linked } : {}),
  lineItems: [{
    productId: 'siraj_pro',
    expiryTime: new Date(Date.now() + days * day).toISOString(),
    autoRenewingPlan: { autoRenewEnabled: renew },
    offerDetails: { basePlanId: plan },
  }],
});

// ---- Pub/Sub OIDC fake
const oidcKey = generateKeyPairSync('rsa', { modulusLength: 2048 });
const jwk = { ...oidcKey.publicKey.export({ format: "jwk" }), kid: 'k1', alg: 'RS256', use: 'sig' };
const PUSH = { audience: 'https://example.supabase.co/functions/v1/play-rtdn', email: 'rtdn-push@siraj.iam.gserviceaccount.com' };
const b64u = (b) => Buffer.from(b).toString('base64url');
const oidc = (claims, key = oidcKey.privateKey) => {
  const h = b64u(JSON.stringify({ alg: 'RS256', kid: 'k1', typ: 'JWT' }));
  const p = b64u(JSON.stringify({ iss: 'https://accounts.google.com', aud: PUSH.audience, email: PUSH.email,
    email_verified: true, exp: Math.floor(Date.now() / 1000) + 3600, ...claims }));
  return `Bearer ${h}.${p}.${b64u(rsaSign('RSA-SHA256', Buffer.from(`${h}.${p}`), key))}`;
};

// ---- dependencies as wired in runtime.ts, but with fakes
const ed = generateKeyPairSync('ed25519');
const pubKey = ed.publicKey;
const deps = {
  packageName: PKG,
  products: ['siraj_pro'],
  play: playApi(googleTokenSource(serviceAccount, fakeFetch), fakeFetch),
  rpc: async (fn, args) => {
    await db.exec('set role service_role');
    try {
      if (fn === 'play_record_subscription') return (await db.query('select play_record_subscription($1::jsonb) r', [JSON.stringify(args.p)])).rows[0].r;
      if (fn === 'play_entitlement') return (await db.query('select play_entitlement($1::uuid) r', [args.uid])).rows[0].r;
      throw new Error('unknown rpc');
    } finally { await db.exec('reset role'); }
  },
  userFromAuth: async (h) => ({ 'Bearer jwt-A': A, 'Bearer jwt-B': B })[h] ?? null,
  sign: await ed25519Signer(ed.privateKey.export({ format: 'der', type: 'pkcs8' }).toString('base64')),
  verifyPush: (h) => verifyGoogleOidc(h, PUSH, async () => ({ keys: [jwk] })),
};

const call = async (handler, { auth, body, method = 'POST' } = {}) => {
  const res = await handler(new Request('https://x/fn', {
    method, headers: { ...(auth ? { authorization: auth } : {}), 'content-type': 'application/json' },
    ...(body !== undefined ? { body: JSON.stringify(body) } : {}),
  }), deps);
  return { status: res.status, body: await res.json() };
};
const verifyApp = (token, auth = 'Bearer jwt-A', productId = 'siraj_pro') =>
  call(handleVerify, { auth, body: { purchaseToken: token, productId } });
const rtdn = (n, auth = oidc({})) => call(handleRtdn, {
  auth, body: { message: { data: Buffer.from(JSON.stringify({ version: '1.0', packageName: PKG, eventTimeMillis: String(Date.now()), ...n })).toString('base64'), messageId: '1' }, subscription: 'projects/p/subscriptions/s' },
});
const subN = (token, type) => ({ subscriptionNotification: { version: '1.0', notificationType: type, purchaseToken: token, subscriptionId: 'siraj_pro' } });
const readToken = (t) => {
  const [body, sig] = t.split('.');
  assert.ok(edVerify(null, Buffer.from(body), pubKey, Buffer.from(sig, 'base64url')), 'entitlement signature');
  return JSON.parse(Buffer.from(body, 'base64url').toString());
};

// 1 – pending payment
const T1 = 'tok-aaaaaaaaaaaaaaaa-1';
subs.set(T1, sub('SUBSCRIPTION_STATE_PENDING'));
let r = await verifyApp(T1);
assert.equal(r.status, 200);
assert.equal(r.body.entitlement.pro, false);
assert.equal(r.body.acknowledged, false);
assert.equal(acks, 0);
assert.equal(readToken(r.body.token).pro, false);
ok('pending payment: verified with Google, not acknowledged, no Pro');

// 2 – payment completes; RTDN arrives first (app closed)
subs.set(T1, sub('SUBSCRIPTION_STATE_ACTIVE'));
r = await rtdn(subN(T1, 4));
assert.equal(r.status, 200);
assert.equal(r.body.linked, true);
assert.equal(acks, 1);
r = await call(handleEntitlement, { auth: 'Bearer jwt-A', method: 'GET' });
let tok = readToken(r.body.token);
assert.equal(tok.pro, true);
assert.equal(tok.sub, A);
assert.ok(tok.vu <= tok.exp && tok.vu <= Date.now() + 72 * 3600e3 + 1000);
assert.equal(tok.bp, 'monthly');
ok('RTDN PURCHASED: server acknowledges, links by account hash, signed entitlement says Pro');

// 3 – the app reports the same purchase
r = await verifyApp(T1);
assert.equal(r.body.entitlement.pro, true);
assert.equal(r.body.acknowledged, true);
assert.equal(acks, 1); // not acknowledged twice
ok('app verification of an already acknowledged purchase grants Pro');

// 4 – abuse
assert.equal((await verifyApp(T1, 'Bearer jwt-B')).status, 409);
assert.equal((await verifyApp(T1, null)).status, 401);
assert.equal((await verifyApp(T1, 'Bearer forged')).status, 401);
assert.equal((await verifyApp('tok-unknown-0000000000')).status, 400);
assert.equal((await verifyApp(T1, 'Bearer jwt-A', 'siraj_lifetime')).status, 400);
r = await call(handleEntitlement, { auth: 'Bearer jwt-B', method: 'GET' });
assert.equal(readToken(r.body.token).pro, false);
ok('other accounts, forged sessions, unknown tokens and products are rejected');

// 5 – Pub/Sub authentication
const n = subN(T1, 2);
assert.equal((await rtdn(n, null)).status, 401);
assert.equal((await rtdn(n, oidc({ aud: 'https://evil.example/fn' }))).status, 401);
assert.equal((await rtdn(n, oidc({ email: 'attacker@evil.iam.gserviceaccount.com' }))).status, 401);
assert.equal((await rtdn(n, oidc({ exp: Math.floor(Date.now() / 1000) - 3600 }))).status, 401);
assert.equal((await rtdn(n, oidc({}, generateKeyPairSync('rsa', { modulusLength: 2048 }).privateKey))).status, 401);
ok('RTDN endpoint rejects missing, foreign, expired and wrongly signed push tokens');

// 6 – lifecycle via RTDN
const ent = async (auth = 'Bearer jwt-A') => readToken((await call(handleEntitlement, { auth, method: 'GET' })).body.token);
subs.set(T1, sub('SUBSCRIPTION_STATE_ACTIVE', { days: 60, ack: true }));
await rtdn(subN(T1, 2));
assert.equal((await ent()).pro, true);
subs.set(T1, sub('SUBSCRIPTION_STATE_CANCELED', { days: 60, renew: false, ack: true }));
await rtdn(subN(T1, 3));
tok = await ent();
assert.equal(tok.pro, true);
assert.equal(tok.ar, false);
subs.set(T1, sub('SUBSCRIPTION_STATE_IN_GRACE_PERIOD', { days: 3, ack: true }));
await rtdn(subN(T1, 6));
assert.equal((await ent()).pro, true);
subs.set(T1, sub('SUBSCRIPTION_STATE_ON_HOLD', { days: -1, ack: true }));
await rtdn(subN(T1, 5));
tok = await ent();
assert.equal(tok.pro, false);
assert.equal(tok.st, 'SUBSCRIPTION_STATE_ON_HOLD');
subs.set(T1, sub('SUBSCRIPTION_STATE_ACTIVE', { days: 30, ack: true }));
await rtdn(subN(T1, 1));
assert.equal((await ent()).pro, true);
subs.set(T1, sub('SUBSCRIPTION_STATE_EXPIRED', { days: -1, ack: true, renew: false }));
await rtdn(subN(T1, 13));
assert.equal((await ent()).pro, false);
ok('renewal, cancellation (until expiry), grace period, account hold, recovery and expiry');

// 7 – refund / chargeback
const T2 = 'tok-bbbbbbbbbbbbbbbb-2';
subs.set(T2, sub('SUBSCRIPTION_STATE_ACTIVE', { user: B }));
await verifyApp(T2, 'Bearer jwt-B');
assert.equal((await ent('Bearer jwt-B')).pro, true);
r = await rtdn({ voidedPurchaseNotification: { purchaseToken: T2, orderId: 'GPA.1', productType: 1, refundType: 1 } });
assert.equal(r.status, 200);
assert.equal((await ent('Bearer jwt-B')).pro, false);
await rtdn(subN(T2, 2)); // a later stale "renewed" does not bring it back
assert.equal((await ent('Bearer jwt-B')).pro, false);
ok('voided purchase (refund/chargeback) removes Pro permanently');

// 8 – plan change (monthly -> yearly) supersedes the old token
const T3 = 'tok-cccccccccccccccc-3', T4 = 'tok-dddddddddddddddd-4';
subs.set(T3, sub('SUBSCRIPTION_STATE_ACTIVE', { plan: 'monthly' }));
await verifyApp(T3);
subs.set(T4, sub('SUBSCRIPTION_STATE_ACTIVE', { plan: 'yearly', days: 365, linked: T3 }));
subs.set(T3, sub('SUBSCRIPTION_STATE_EXPIRED', { plan: 'monthly', days: -1, ack: true }));
await verifyApp(T4);
assert.equal((await ent()).bp, 'yearly');
ok('upgrade to the yearly plan: linked token handled, entitlement shows the new plan');

// 9 – robustness
playDown = true;
assert.equal((await rtdn(subN(T4, 2))).status, 503); // Pub/Sub retries
assert.equal((await verifyApp(T4)).status, 502);
playDown = false;
assert.equal((await rtdn({ ...subN(T4, 2), packageName: 'com.other.app' })).body.ignored, 'package');
assert.equal((await rtdn({ testNotification: { version: '1.0' } })).body.ok, 'test');
assert.equal(tokenCalls, 1); // OAuth token cached
ok('Google outage makes Pub/Sub retry; foreign packages ignored; test notification; OAuth token cached');

console.log(`\n${passed} billing edge checks passed`);
