-- SIRAJ Pro: Google Play subscriptions and the central entitlement.
--
-- Rows are written ONLY by the Edge Functions (service role) after the
-- purchase token was checked with the Google Play Developer API. Clients can
-- read their own rows but never insert or change them, so Pro can not be
-- granted by a manipulated app.

create table play_subscriptions (
  purchase_token text primary key,
  -- Null while a Real-time Developer Notification arrived before the app
  -- reported the purchase and no account could be matched yet.
  user_id uuid references auth.users (id) on delete cascade,
  -- obfuscatedExternalAccountId set by the app at purchase time:
  -- sha256 hex of the Supabase user id (no personal data is sent to Google).
  account_hash text,
  package_name text not null,
  product_id text not null,
  base_plan_id text,
  offer_id text,
  -- subscriptionsv2 subscriptionState, e.g. SUBSCRIPTION_STATE_ACTIVE
  state text not null,
  expiry_time timestamptz,
  auto_renewing boolean not null default false,
  acknowledged boolean not null default false,
  test_purchase boolean not null default false,
  linked_purchase_token text,
  superseded_by text,
  latest_order_id text,
  -- Set by a REVOKED / voided-purchase (refund, chargeback) notification.
  revoked_at timestamptz,
  last_notification int,
  raw jsonb not null default '{}',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index play_subscriptions_user on play_subscriptions (user_id);
create trigger play_subscriptions_updated before update on play_subscriptions
  for each row execute function set_updated_at();

alter table play_subscriptions enable row level security;
-- Read-only for the owner; no insert/update/delete policy exists.
create policy play_subscriptions_read on play_subscriptions for select to authenticated using (user_id = auth.uid());

create or replace function play_account_hash(uid uuid) returns text
language sql immutable as $$ select encode(sha256(convert_to(uid::text, 'UTF8')), 'hex') $$;

-- States in which Google says access must be granted. CANCELED means the
-- user turned off renewal; the paid period still runs until expiry_time.
create or replace function play_state_entitles(state text) returns boolean
language sql immutable as $$
  select state in ('SUBSCRIPTION_STATE_ACTIVE', 'SUBSCRIPTION_STATE_IN_GRACE_PERIOD', 'SUBSCRIPTION_STATE_CANCELED')
$$;

-- The one place that decides about Pro.
create or replace function play_entitlement(uid uuid) returns jsonb
language sql stable security definer set search_path = public as $$
  with mine as (
    select s.*, (s.revoked_at is null and play_state_entitles(s.state) and s.expiry_time > now()) as entitles
    from play_subscriptions s
    where s.user_id = uid and s.superseded_by is null
  ),
  best as (
    select * from mine order by entitles desc, expiry_time desc nulls last, updated_at desc limit 1
  )
  select jsonb_build_object(
    'pro', coalesce((select entitles from best), false),
    'product_id', (select product_id from best),
    'base_plan_id', (select base_plan_id from best),
    'state', (select state from best),
    'expires_at', (select expiry_time from best),
    'auto_renewing', coalesce((select auto_renewing from best), false),
    'test_purchase', coalesce((select test_purchase from best), false),
    'revoked', coalesce((select revoked_at is not null from best), false)
  )
$$;
revoke all on function play_entitlement(uuid) from public, anon, authenticated;
grant execute on function play_entitlement(uuid) to service_role;

-- For the signed-in user (read-only; the app uses the signed variant from the
-- Edge Function, this one is for support and tests).
create or replace function my_entitlement() returns jsonb
language sql stable security definer set search_path = public as $$
  select play_entitlement(auth.uid())
$$;
revoke all on function my_entitlement() from public, anon;
grant execute on function my_entitlement() to authenticated;

-- Stores the state Google reported for a purchase token and links it to an
-- account. p is produced by the Edge Functions from subscriptionsv2.get.
--   claim_user: the signed-in user who reported the token from the app, or
--               null for a Real-time Developer Notification.
-- Raises 'account_mismatch' when the token was bought for another account.
create or replace function play_record_subscription(p jsonb) returns jsonb
language plpgsql security definer set search_path = public, auth as $$
declare
  tok text := p->>'purchase_token';
  claim uuid := nullif(p->>'claim_user', '')::uuid;
  hash text := nullif(p->>'account_hash', '');
  existing play_subscriptions;
  linked play_subscriptions;
  owner uuid;
begin
  if tok is null or p->>'product_id' is null or p->>'state' is null or p->>'package_name' is null then
    raise exception 'invalid input';
  end if;
  select * into existing from play_subscriptions where purchase_token = tok;
  if p->>'linked_purchase_token' is not null then
    select * into linked from play_subscriptions where purchase_token = p->>'linked_purchase_token';
  end if;

  if hash is not null then
    if claim is not null then
      if play_account_hash(claim) <> hash then
        raise exception 'account_mismatch';
      end if;
      owner := claim;
    else
      owner := coalesce(existing.user_id,
                        (select id from auth.users where play_account_hash(id) = hash limit 1));
    end if;
  else
    -- Bought without an account id (should not happen with this app).
    owner := coalesce(existing.user_id, linked.user_id, claim);
    if claim is not null and owner <> claim then
      raise exception 'account_mismatch';
    end if;
  end if;

  insert into play_subscriptions as s (
    purchase_token, user_id, account_hash, package_name, product_id, base_plan_id, offer_id, state,
    expiry_time, auto_renewing, acknowledged, test_purchase, linked_purchase_token, latest_order_id,
    revoked_at, last_notification, raw)
  values (
    tok, owner, hash, p->>'package_name', p->>'product_id', p->>'base_plan_id', p->>'offer_id', p->>'state',
    (p->>'expiry_time')::timestamptz, coalesce((p->>'auto_renewing')::boolean, false),
    coalesce((p->>'acknowledged')::boolean, false), coalesce((p->>'test_purchase')::boolean, false),
    p->>'linked_purchase_token', p->>'latest_order_id',
    case when coalesce((p->>'revoked')::boolean, false) then now() end,
    (p->>'notification_type')::int, coalesce(p->'raw', '{}'))
  on conflict (purchase_token) do update set
    user_id = coalesce(s.user_id, excluded.user_id),
    account_hash = coalesce(excluded.account_hash, s.account_hash),
    product_id = excluded.product_id,
    base_plan_id = excluded.base_plan_id,
    offer_id = excluded.offer_id,
    state = excluded.state,
    expiry_time = excluded.expiry_time,
    auto_renewing = excluded.auto_renewing,
    acknowledged = excluded.acknowledged or s.acknowledged,
    test_purchase = excluded.test_purchase,
    linked_purchase_token = excluded.linked_purchase_token,
    latest_order_id = excluded.latest_order_id,
    -- A revocation is never undone by a later, older-looking state.
    revoked_at = coalesce(s.revoked_at, excluded.revoked_at),
    last_notification = coalesce(excluded.last_notification, s.last_notification),
    raw = excluded.raw;

  -- Upgrade / downgrade / re-subscribe: the old token no longer counts.
  if p->>'linked_purchase_token' is not null then
    update play_subscriptions set superseded_by = tok where purchase_token = p->>'linked_purchase_token';
  end if;

  return jsonb_build_object('user_id', owner, 'entitlement',
    case when owner is null then null else play_entitlement(owner) end);
end
$$;
revoke all on function play_record_subscription(jsonb) from public, anon, authenticated;
grant execute on function play_record_subscription(jsonb) to service_role;

-- GDPR Art. 20: the export also lists the user's subscriptions.
create or replace function export_my_data() returns jsonb
language sql stable security invoker set search_path = public as $$
  select jsonb_build_object(
    'user', (select to_jsonb(u) from users u where u.id = auth.uid()),
    'preferences', (select to_jsonb(p) from user_preferences p where p.user_id = auth.uid()),
    'prayer_settings', (select to_jsonb(p) from prayer_settings p where p.user_id = auth.uid()),
    'prayer_notifications', (select coalesce(jsonb_agg(to_jsonb(n)), '[]') from prayer_notifications n where n.user_id = auth.uid()),
    'bookmarks', (select coalesce(jsonb_agg(to_jsonb(b)), '[]') from bookmarks b where b.user_id = auth.uid()),
    'reading_progress', (select to_jsonb(r) from reading_progress r where r.user_id = auth.uid()),
    'tasbih_sessions', (select coalesce(jsonb_agg(to_jsonb(t)), '[]') from tasbih_sessions t where t.user_id = auth.uid()),
    'lesson_progress', (select coalesce(jsonb_agg(to_jsonb(l)), '[]') from lesson_progress l where l.user_id = auth.uid()),
    'ramadan_records', (select coalesce(jsonb_agg(to_jsonb(r)), '[]') from ramadan_records r where r.user_id = auth.uid()),
    'favorites', (select coalesce(jsonb_agg(to_jsonb(f)), '[]') from favorites f where f.user_id = auth.uid()),
    'play_subscriptions', (select coalesce(jsonb_agg(jsonb_build_object(
        'product_id', s.product_id, 'base_plan_id', s.base_plan_id, 'state', s.state,
        'expiry_time', s.expiry_time, 'auto_renewing', s.auto_renewing, 'latest_order_id', s.latest_order_id,
        'created_at', s.created_at)), '[]') from play_subscriptions s where s.user_id = auth.uid())
  );
$$;
