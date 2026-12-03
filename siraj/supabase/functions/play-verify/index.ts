// Called by the app after a purchase or "restore purchases". Requires the
// user's Supabase JWT (verify_jwt on).
import { handleVerify } from '../_shared/play.ts';
import { serve } from '../_shared/runtime.ts';

serve(handleVerify);
