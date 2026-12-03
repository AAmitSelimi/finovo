// SIRAJ Pro – server side of Google Play Billing.
//
// Pure logic with injected dependencies, so the same code runs in the
// Supabase Edge Runtime (Deno) and in the Node test suite
// (supabase/tests/billing_edge_test.mjs). Only Web standard APIs are used:
// fetch, WebCrypto, TextEncoder, atob/btoa.

export const ANDROID_PUBLISHER_SCOPE = 'https://www.googleapis.com/auth/androidpublisher';

// ------------------------------------------------------------------ base64
export function b64urlEncode(bytes: Uint8Array): string {
  let s = '';
  for (const b of bytes) s += String.fromCharCode(b);
  return btoa(s).replace(/\+/g, '-').replace(/\//g, '_').replace(/=+$/, '');
}

export type Bytes = Uint8Array<ArrayBuffer>;

export function b64Decode(s: string): Bytes {
  const norm = s.replace(/-/g, '+').replace(/_/g, '/');
  const bin = atob(norm + '='.repeat((4 - (norm.length % 4)) % 4));
  const out = new Uint8Array(bin.length);
  for (let i = 0; i < bin.length; i++) out[i] = bin.charCodeAt(i);
  return out;
}

const utf8 = (s: string): Bytes => new Uint8Array(new TextEncoder().encode(s));
const jsonB64 = (o: unknown) => b64urlEncode(utf8(JSON.stringify(o)));

function pemToDer(pem: string): Bytes {
  return b64Decode(pem.replace(/-----[^-]+-----/g, '').replace(/\s+/g, ''));
}

// ------------------------------------------------- Google service account
export type ServiceAccount = { client_email: string; private_key: string; token_uri?: string };
export type FetchFn = (url: string, init?: RequestInit) => Promise<Response>;

/** OAuth2 access token for the Play Developer API (JWT bearer grant). Cached. */
export function googleTokenSource(sa: ServiceAccount, fetchFn: FetchFn, now: () => number = Date.now) {
  let cached: { token: string; exp: number } | null = null;
  let key: CryptoKey | null = null;
  return async (): Promise<string> => {
    if (cached && cached.exp - 60_000 > now()) return cached.token;
    key ??= await crypto.subtle.importKey(
      'pkcs8', pemToDer(sa.private_key), { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' }, false, ['sign'],
    );
    const aud = sa.token_uri ?? 'https://oauth2.googleapis.com/token';
    const iat = Math.floor(now() / 1000);
    const unsigned = `${jsonB64({ alg: 'RS256', typ: 'JWT' })}.${jsonB64({
      iss: sa.client_email, scope: ANDROID_PUBLISHER_SCOPE, aud, iat, exp: iat + 3600,
    })}`;
    const sig = new Uint8Array(await crypto.subtle.sign('RSASSA-PKCS1-v1_5', key, utf8(unsigned)));
    const res = await fetchFn(aud, {
      method: 'POST',
      headers: { 'content-type': 'application/x-www-form-urlencoded' },
      body: new URLSearchParams({
        grant_type: 'urn:ietf:params:oauth:grant-type:jwt-bearer',
        assertion: `${unsigned}.${b64urlEncode(sig)}`,
      }).toString(),
    });
    if (!res.ok) throw new PlayApiError(res.status, 'google_auth_failed');
    const j = await res.json();
    cached = { token: j.access_token, exp: now() + (j.expires_in ?? 3600) * 1000 };
    return cached.token;
  };
}

// --------------------------------------------------- Play Developer API
export class PlayApiError extends Error {
  status: number;
  constructor(status: number, message: string) {
    super(message);
    this.status = status;
  }
}

// deno-lint-ignore no-explicit-any
export type SubscriptionV2 = Record<string, any>;

export type PlayApi = {
  /** purchases.subscriptionsv2.get; null when Google does not know the token. */
  getSubscription(packageName: string, purchaseToken: string): Promise<SubscriptionV2 | null>;
  /** purchases.subscriptions.acknowledge */
  acknowledge(packageName: string, productId: string, purchaseToken: string): Promise<void>;
};

export function playApi(token: () => Promise<string>, fetchFn: FetchFn, base = 'https://androidpublisher.googleapis.com'): PlayApi {
  const root = `${base}/androidpublisher/v3/applications`;
  const call = async (url: string, init: RequestInit = {}) =>
    fetchFn(url, { ...init, headers: { ...(init.headers ?? {}), authorization: `Bearer ${await token()}` } });
  return {
    async getSubscription(pkg, purchaseToken) {
      const res = await call(`${root}/${encodeURIComponent(pkg)}/purchases/subscriptionsv2/tokens/${encodeURIComponent(purchaseToken)}`);
      if (res.status === 404 || res.status === 410 || res.status === 400) return null;
      if (!res.ok) throw new PlayApiError(res.status, 'play_get_failed');
      return await res.json();
    },
    async acknowledge(pkg, productId, purchaseToken) {
      const res = await call(
        `${root}/${encodeURIComponent(pkg)}/purchases/subscriptions/${encodeURIComponent(productId)}/tokens/${encodeURIComponent(purchaseToken)}:acknowledge`,
        { method: 'POST', headers: { 'content-type': 'application/json' }, body: '{}' },
      );
      if (!res.ok) throw new PlayApiError(res.status, 'play_ack_failed');
    },
  };
}

// ------------------------------------------------------- state mapping
export const ENTITLING_STATES = new Set([
  'SUBSCRIPTION_STATE_ACTIVE',
  'SUBSCRIPTION_STATE_IN_GRACE_PERIOD',
  'SUBSCRIPTION_STATE_CANCELED', // renewal off, paid period still running
]);

/** States in which a fresh purchase must be acknowledged. */
const ACK_STATES = new Set(['SUBSCRIPTION_STATE_ACTIVE', 'SUBSCRIPTION_STATE_IN_GRACE_PERIOD']);

export type SubscriptionRecord = {
  purchase_token: string;
  package_name: string;
  product_id: string;
  base_plan_id: string | null;
  offer_id: string | null;
  state: string;
  expiry_time: string | null;
  auto_renewing: boolean;
  acknowledged: boolean;
  test_purchase: boolean;
  account_hash: string | null;
  linked_purchase_token: string | null;
  latest_order_id: string | null;
  raw: SubscriptionV2;
};

/** Normalises a subscriptionsv2 resource; null if it holds none of [products]. */
export function normalizeSubscription(
  sub: SubscriptionV2, purchaseToken: string, packageName: string, products: string[],
): SubscriptionRecord | null {
  // deno-lint-ignore no-explicit-any
  const items = ((sub.lineItems ?? []) as any[]).filter((l) => products.includes(l.productId));
  if (items.length === 0) return null;
  const item = items.reduce((a, b) => (Date.parse(b.expiryTime ?? '') > Date.parse(a.expiryTime ?? '') ? b : a));
  return {
    purchase_token: purchaseToken,
    package_name: packageName,
    product_id: item.productId,
    base_plan_id: item.offerDetails?.basePlanId ?? null,
    offer_id: item.offerDetails?.offerId ?? null,
    state: typeof sub.subscriptionState === 'string' ? sub.subscriptionState : 'SUBSCRIPTION_STATE_UNSPECIFIED',
    expiry_time: item.expiryTime ?? null,
    auto_renewing: item.autoRenewingPlan?.autoRenewEnabled === true,
    acknowledged: sub.acknowledgementState === 'ACKNOWLEDGEMENT_STATE_ACKNOWLEDGED',
    test_purchase: sub.testPurchase != null,
    account_hash: sub.externalAccountIdentifiers?.obfuscatedExternalAccountId ?? null,
    linked_purchase_token: sub.linkedPurchaseToken ?? null,
    latest_order_id: sub.latestOrderId ?? item.latestSuccessfulOrderId ?? null,
    raw: sub,
  };
}

/** Subscription notification types of Real-time Developer Notifications. */
export const RTDN = {
  RECOVERED: 1, RENEWED: 2, CANCELED: 3, PURCHASED: 4, ON_HOLD: 5, IN_GRACE_PERIOD: 6, RESTARTED: 7,
  DEFERRED: 9, PAUSED: 10, PAUSE_SCHEDULE_CHANGED: 11, REVOKED: 12, EXPIRED: 13, PENDING_PURCHASE_CANCELED: 20,
} as const;

// ------------------------------------------------- signed entitlement
export type Entitlement = {
  pro: boolean;
  product_id: string | null;
  base_plan_id: string | null;
  state: string | null;
  expires_at: string | null;
  auto_renewing: boolean;
  test_purchase: boolean;
  revoked: boolean;
};

/** How long the app may trust a signed answer without reaching the server. */
export const OFFLINE_VALIDITY_MS = 72 * 3600 * 1000;

/** Ed25519 signer from a base64 PKCS#8 private key. */
export async function ed25519Signer(pkcs8B64: string) {
  const key = await crypto.subtle.importKey('pkcs8', b64Decode(pkcs8B64), { name: 'Ed25519' }, false, ['sign']);
  return async (data: Bytes) => new Uint8Array(await crypto.subtle.sign({ name: 'Ed25519' }, key, data));
}

/**
 * Compact token the app verifies with the bundled public key:
 * base64url(JSON payload) "." base64url(Ed25519 signature over the first part).
 * vu ("valid until") bounds offline use: never beyond the paid period and
 * never more than [OFFLINE_VALIDITY_MS] after the check.
 */
export async function signEntitlement(
  sign: (d: Bytes) => Promise<Uint8Array>, uid: string, e: Entitlement | null, now: number,
): Promise<string> {
  const exp = e?.expires_at ? Date.parse(e.expires_at) : null;
  const pro = e?.pro === true && exp != null && exp > now;
  const payload = {
    v: 1, sub: uid, pro,
    exp, st: e?.state ?? null, bp: e?.base_plan_id ?? null, ar: e?.auto_renewing ?? false,
    tp: e?.test_purchase ?? false, iat: now,
    vu: pro ? Math.min(exp!, now + OFFLINE_VALIDITY_MS) : now + OFFLINE_VALIDITY_MS,
  };
  const body = jsonB64(payload);
  return `${body}.${b64urlEncode(await sign(utf8(body)))}`;
}

// --------------------------------------------- Pub/Sub push authentication
// deno-lint-ignore no-explicit-any
export type Jwks = { keys: any[] };

/**
 * Verifies the OIDC token Pub/Sub attaches to push requests: signed by
 * Google, for our endpoint (audience) and our push service account.
 */
export async function verifyGoogleOidc(
  authHeader: string | null, expected: { audience: string; email: string }, jwks: () => Promise<Jwks>, now: number = Date.now(),
): Promise<boolean> {
  const m = /^Bearer\s+([\w-]+)\.([\w-]+)\.([\w-]+)$/.exec(authHeader ?? '');
  if (!m) return false;
  try {
    const header = JSON.parse(new TextDecoder().decode(b64Decode(m[1])));
    const claims = JSON.parse(new TextDecoder().decode(b64Decode(m[2])));
    if (header.alg !== 'RS256') return false;
    const jwk = (await jwks()).keys.find((k) => k.kid === header.kid);
    if (!jwk) return false;
    const key = await crypto.subtle.importKey('jwk', jwk, { name: 'RSASSA-PKCS1-v1_5', hash: 'SHA-256' }, false, ['verify']);
    const valid = await crypto.subtle.verify('RSASSA-PKCS1-v1_5', key, b64Decode(m[3]), utf8(`${m[1]}.${m[2]}`));
    if (!valid) return false;
    const t = Math.floor(now / 1000);
    return (claims.iss === 'https://accounts.google.com' || claims.iss === 'accounts.google.com') &&
      claims.aud === expected.audience && claims.email === expected.email && claims.email_verified === true &&
      typeof claims.exp === 'number' && claims.exp > t - 60;
  } catch {
    return false;
  }
}

export function cachedJwks(fetchFn: FetchFn, url = 'https://www.googleapis.com/oauth2/v3/certs', now: () => number = Date.now) {
  let cache: { at: number; jwks: Jwks } | null = null;
  return async (): Promise<Jwks> => {
    if (cache && now() - cache.at < 3600_000) return cache.jwks;
    const res = await fetchFn(url);
    if (!res.ok) throw new PlayApiError(res.status, 'jwks_failed');
    cache = { at: now(), jwks: await res.json() };
    return cache.jwks;
  };
}

// ------------------------------------------------------------- handlers
export type Deps = {
  packageName: string;
  products: string[];
  play: PlayApi;
  /** Calls a Postgres function as service role; throws Error(message) on failure. */
  rpc: (fn: string, args: Record<string, unknown>) => Promise<unknown>;
  /** Supabase user id from the caller's Authorization header, or null. */
  userFromAuth: (authHeader: string | null) => Promise<string | null>;
  sign: (d: Bytes) => Promise<Uint8Array>;
  /** Pub/Sub push check (play-rtdn only). */
  verifyPush?: (authHeader: string | null) => Promise<boolean>;
  now?: () => number;
  log?: (msg: string, extra?: Record<string, unknown>) => void;
};

const json = (status: number, body: unknown) =>
  new Response(JSON.stringify(body), { status, headers: { 'content-type': 'application/json' } });

async function recordAndAck(deps: Deps, rec: SubscriptionRecord, extra: Record<string, unknown>) {
  if (!extra.revoked && ACK_STATES.has(rec.state) && !rec.acknowledged) {
    try {
      await deps.play.acknowledge(rec.package_name, rec.product_id, rec.purchase_token);
      rec.acknowledged = true;
    } catch (e) {
      // The app acknowledges too (completePurchase) once it gets our answer;
      // an unacknowledged purchase is refunded by Google after three days.
      deps.log?.('acknowledge failed', { status: (e as PlayApiError).status });
    }
  }
  // deno-lint-ignore no-explicit-any
  return (await deps.rpc('play_record_subscription', { p: { ...rec, ...extra } })) as any;
}

/** POST {purchaseToken, productId} from the signed-in app after a purchase or restore. */
export async function handleVerify(req: Request, deps: Deps): Promise<Response> {
  if (req.method !== 'POST') return json(405, { error: 'method_not_allowed' });
  const uid = await deps.userFromAuth(req.headers.get('authorization'));
  if (!uid) return json(401, { error: 'not_authenticated' });
  // deno-lint-ignore no-explicit-any
  let body: any;
  try {
    body = await req.json();
  } catch {
    return json(400, { error: 'invalid_body' });
  }
  const token = body?.purchaseToken, productId = body?.productId;
  if (typeof token !== 'string' || token.length < 10 || token.length > 4096) return json(400, { error: 'invalid_token' });
  if (typeof productId !== 'string' || !deps.products.includes(productId)) return json(400, { error: 'unknown_product' });

  let sub: SubscriptionV2 | null;
  try {
    sub = await deps.play.getSubscription(deps.packageName, token);
  } catch (e) {
    deps.log?.('play get failed', { status: (e as PlayApiError).status });
    return json(502, { error: 'play_unavailable' });
  }
  if (!sub) return json(400, { error: 'invalid_token' });
  const rec = normalizeSubscription(sub, token, deps.packageName, deps.products);
  if (!rec) return json(400, { error: 'unknown_product' });

  let result;
  try {
    result = await recordAndAck(deps, rec, { claim_user: uid });
  } catch (e) {
    if (/account_mismatch/.test((e as Error).message)) return json(409, { error: 'account_mismatch' });
    throw e;
  }
  const now = (deps.now ?? Date.now)();
  return json(200, {
    entitlement: result.entitlement,
    state: rec.state,
    acknowledged: rec.acknowledged,
    token: await signEntitlement(deps.sign, uid, result.entitlement, now),
  });
}

/** GET/POST from the signed-in app: the current signed entitlement. */
export async function handleEntitlement(req: Request, deps: Deps): Promise<Response> {
  if (req.method !== 'GET' && req.method !== 'POST') return json(405, { error: 'method_not_allowed' });
  const uid = await deps.userFromAuth(req.headers.get('authorization'));
  if (!uid) return json(401, { error: 'not_authenticated' });
  const e = (await deps.rpc('play_entitlement', { uid })) as Entitlement;
  const now = (deps.now ?? Date.now)();
  return json(200, { entitlement: e, token: await signEntitlement(deps.sign, uid, e, now) });
}

/**
 * Pub/Sub push endpoint for Real-time Developer Notifications. Every
 * notification triggers a fresh subscriptionsv2.get – the notification itself
 * is only a hint, as Google recommends. Non-2xx makes Pub/Sub retry.
 */
export async function handleRtdn(req: Request, deps: Deps): Promise<Response> {
  if (req.method !== 'POST') return json(405, { error: 'method_not_allowed' });
  if (!deps.verifyPush || !(await deps.verifyPush(req.headers.get('authorization')))) {
    return json(401, { error: 'unauthorized' });
  }
  // deno-lint-ignore no-explicit-any
  let n: any;
  try {
    const body = await req.json();
    n = JSON.parse(new TextDecoder().decode(b64Decode(body.message.data)));
  } catch {
    return json(200, { ignored: 'malformed' }); // a retry would not help
  }
  if (n.packageName !== deps.packageName) return json(200, { ignored: 'package' });
  if (n.testNotification) {
    deps.log?.('test notification received');
    return json(200, { ok: 'test' });
  }

  let token: string | undefined;
  let type: number | null = null;
  let revoked = false;
  if (n.subscriptionNotification) {
    token = n.subscriptionNotification.purchaseToken;
    type = n.subscriptionNotification.notificationType ?? null;
    revoked = type === RTDN.REVOKED;
    if (!deps.products.includes(n.subscriptionNotification.subscriptionId)) return json(200, { ignored: 'product' });
  } else if (n.voidedPurchaseNotification) {
    // Refund or chargeback: access ends now.
    if (n.voidedPurchaseNotification.productType !== 1) return json(200, { ignored: 'not_subscription' });
    token = n.voidedPurchaseNotification.purchaseToken;
    revoked = true;
  } else {
    return json(200, { ignored: 'type' });
  }
  if (typeof token !== 'string') return json(200, { ignored: 'no_token' });

  let sub: SubscriptionV2 | null;
  try {
    sub = await deps.play.getSubscription(deps.packageName, token);
  } catch (e) {
    deps.log?.('play get failed', { status: (e as PlayApiError).status });
    return json(503, { error: 'play_unavailable' });
  }
  if (!sub) return json(200, { ignored: 'unknown_token' });
  const rec = normalizeSubscription(sub, token, deps.packageName, deps.products);
  if (!rec) return json(200, { ignored: 'product' });
  const result = await recordAndAck(deps, rec, { notification_type: type, revoked });
  return json(200, { ok: true, linked: result.user_id != null });
}
