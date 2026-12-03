// Writes test/fixtures/pro_tokens.json: entitlement tokens signed by the
// server code (functions/_shared/play.ts) for the Flutter tests, proving the
// app verifies exactly what the Edge Functions sign. Test key only.
// Run: node --experimental-strip-types --no-warnings gen_pro_fixture.mjs
import { generateKeyPairSync } from 'node:crypto';
import { writeFileSync } from 'node:fs';
import { ed25519Signer, signEntitlement } from '../functions/_shared/play.ts';

const { publicKey, privateKey } = generateKeyPairSync('ed25519');
const sign = await ed25519Signer(privateKey.export({ format: 'der', type: 'pkcs8' }).toString('base64'));
const A = '11111111-1111-1111-1111-111111111111';
const B = '22222222-2222-2222-2222-222222222222';
const now = Date.UTC(2026, 11, 2, 12, 0); // tests run at 2026-12-03 21:30 local
const ent = (o) => ({ pro: true, product_id: 'siraj_pro', base_plan_id: 'monthly', state: 'SUBSCRIPTION_STATE_ACTIVE',
  expires_at: '2027-01-02T12:00:00Z', auto_renewing: true, test_purchase: true, revoked: false, ...o });
const pro = await signEntitlement(sign, A, ent({}), now);
const [body, sig] = pro.split('.');
const forged = Buffer.from(JSON.stringify({ ...JSON.parse(Buffer.from(body, 'base64url')), sub: B })).toString('base64url');
const fixture = {
  publicKey: publicKey.export({ format: 'der', type: 'spki' }).subarray(-32).toString('base64'),
  userA: A, userB: B,
  pro,
  canceled: await signEntitlement(sign, A, ent({ state: 'SUBSCRIPTION_STATE_CANCELED', auto_renewing: false }), now),
  free: await signEntitlement(sign, A, { ...ent({}), pro: false, state: 'SUBSCRIPTION_STATE_EXPIRED', expires_at: '2026-11-30T00:00:00Z' }, now),
  onHold: await signEntitlement(sign, A, { ...ent({}), pro: false, state: 'SUBSCRIPTION_STATE_ON_HOLD', expires_at: '2026-12-01T00:00:00Z' }, now),
  pending: await signEntitlement(sign, A, { ...ent({}), pro: false, state: 'SUBSCRIPTION_STATE_PENDING' }, now),
  none: await signEntitlement(sign, A, null, now),
  proForB: await signEntitlement(sign, B, ent({}), now),
  forgedForB: `${forged}.${sig}`,
  stale: await signEntitlement(sign, A, ent({}), Date.UTC(2026, 10, 20, 12, 0)),
};
writeFileSync(new URL('../../test/fixtures/pro_tokens.json', import.meta.url), JSON.stringify(fixture, null, 1) + '\n');
console.log('written');
