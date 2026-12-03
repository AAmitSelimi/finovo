-- SIRAJ: self-service account deletion (GDPR Art. 17) and aggregate admin
-- statistics (no personal data).

create or replace function delete_my_account() returns void
language plpgsql security definer set search_path = public, auth as $$
declare uid uuid := auth.uid();
begin
  if uid is null then
    raise exception 'not authenticated';
  end if;
  delete from public.admin_users where user_id = uid;
  -- Cascades to public.users and every personal table.
  delete from auth.users where id = uid;
end
$$;
revoke all on function delete_my_account() from public, anon;
grant execute on function delete_my_account() to authenticated;

create or replace function admin_stats() returns jsonb
language plpgsql stable security definer set search_path = public as $$
begin
  if not is_admin(array['super_admin', 'analyst', 'content_editor', 'scholar_reviewer']::admin_role[]) then
    raise exception 'forbidden';
  end if;
  return jsonb_build_object(
    'users', (select count(*) from users),
    'duas', (select jsonb_object_agg(status, c) from (select status, count(*) c from duas group by status) d),
    'lessons', (select jsonb_object_agg(status, c) from (select status, count(*) c from lessons group by status) l),
    'sources', (select jsonb_object_agg(status, c) from (select status, count(*) c from content_sources group by status) s)
  );
end
$$;
revoke all on function admin_stats() from public, anon;
grant execute on function admin_stats() to authenticated;
