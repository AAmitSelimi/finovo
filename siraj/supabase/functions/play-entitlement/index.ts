// Returns the signed SIRAJ Pro entitlement of the calling user.
import { handleEntitlement } from '../_shared/play.ts';
import { serve } from '../_shared/runtime.ts';

serve(handleEntitlement);
