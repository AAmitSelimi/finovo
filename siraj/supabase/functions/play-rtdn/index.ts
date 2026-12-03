// Pub/Sub push endpoint for Google Play Real-time Developer Notifications.
// Deploy with --no-verify-jwt: Pub/Sub sends a Google OIDC token instead,
// which is verified in handleRtdn.
import { handleRtdn } from '../_shared/play.ts';
import { serve } from '../_shared/runtime.ts';

serve(handleRtdn, { rtdn: true });
