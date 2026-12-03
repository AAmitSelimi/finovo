// Generates the Ed25519 key pair for signed SIRAJ Pro entitlements.
//   node tool/gen_entitlement_keys.mjs
// Private key -> Supabase secret ENTITLEMENT_SIGNING_KEY (never in the app).
// Public key  -> app build: --dart-define=ENTITLEMENT_PUBLIC_KEY=...
import { generateKeyPairSync } from 'node:crypto';

const { publicKey, privateKey } = generateKeyPairSync('ed25519');
const priv = privateKey.export({ format: 'der', type: 'pkcs8' }).toString('base64');
const pub = publicKey.export({ format: 'der', type: 'spki' }).subarray(-32).toString('base64');
console.log(`ENTITLEMENT_SIGNING_KEY=${priv}`);
console.log(`ENTITLEMENT_PUBLIC_KEY=${pub}`);
