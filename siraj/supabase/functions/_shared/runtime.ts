// Deno / Supabase Edge Runtime wiring for the SIRAJ Pro functions.
// Secrets (set with `supabase secrets set`, never shipped in the app):
//   GOOGLE_PLAY_SERVICE_ACCOUNT  JSON key of the service account that has
//                                access to the app in Play Console
//   ENTITLEMENT_SIGNING_KEY      base64 PKCS#8 Ed25519 private key
//   PLAY_PACKAGE_NAME            default app.siraaj.quran
//   PLAY_PRODUCT_IDS             default siraj_pro (comma separated)
//   RTDN_PUSH_AUDIENCE           audience configured on the Pub/Sub push subscription
//   RTDN_PUSH_SERVICE_ACCOUNT    service account e-mail of that push subscription
// SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are provided by Supabase.
import { createClient } from 'npm:@supabase/supabase-js@2.120.0';
import {
  cachedJwks, type Deps, ed25519Signer, googleTokenSource, playApi, type ServiceAccount, verifyGoogleOidc,
} from './play.ts';

function env(name: string, fallback?: string): string {
  const v = Deno.env.get(name) ?? fallback;
  if (!v) throw new Error(`missing secret ${name}`);
  return v;
}

export async function depsFromEnv(opts: { rtdn?: boolean } = {}): Promise<Deps> {
  const admin = createClient(env('SUPABASE_URL'), env('SUPABASE_SERVICE_ROLE_KEY'), {
    auth: { persistSession: false, autoRefreshToken: false },
  });
  const sa = JSON.parse(env('GOOGLE_PLAY_SERVICE_ACCOUNT')) as ServiceAccount;
  const deps: Deps = {
    packageName: env('PLAY_PACKAGE_NAME', 'app.siraaj.quran'),
    products: env('PLAY_PRODUCT_IDS', 'siraj_pro').split(',').map((s) => s.trim()).filter(Boolean),
    play: playApi(googleTokenSource(sa, fetch), fetch),
    rpc: async (fn, args) => {
      const { data, error } = await admin.rpc(fn, args);
      if (error) throw new Error(error.message);
      return data;
    },
    userFromAuth: async (h) => {
      const jwt = /^Bearer\s+(.+)$/.exec(h ?? '')?.[1];
      if (!jwt) return null;
      const { data, error } = await admin.auth.getUser(jwt);
      return error ? null : data.user?.id ?? null;
    },
    sign: await ed25519Signer(env('ENTITLEMENT_SIGNING_KEY')),
    log: (msg, extra) => console.log(JSON.stringify({ msg, ...extra })),
  };
  if (opts.rtdn) {
    const expected = { audience: env('RTDN_PUSH_AUDIENCE'), email: env('RTDN_PUSH_SERVICE_ACCOUNT') };
    const jwks = cachedJwks(fetch);
    deps.verifyPush = (h) => verifyGoogleOidc(h, expected, jwks);
  }
  return deps;
}

export function serve(handler: (req: Request, deps: Deps) => Promise<Response>, opts: { rtdn?: boolean } = {}) {
  const ready = depsFromEnv(opts);
  Deno.serve(async (req) => {
    try {
      return await handler(req, await ready);
    } catch (e) {
      console.error(JSON.stringify({ msg: 'unhandled', error: String(e) }));
      return new Response(JSON.stringify({ error: 'internal' }), { status: 500, headers: { 'content-type': 'application/json' } });
    }
  });
}
