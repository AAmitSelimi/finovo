-- SIRAJ – normalized PostgreSQL schema for Supabase
-- Principles:
--   * Row Level Security on every table.
--   * Personal religious activity is private to its owner (never public).
--   * Canonical Quran text (surahs, ayahs) is immutable for everyone except a
--     controlled import run by the service role.
--   * Every religious content row references a verified content source.

-- gen_random_uuid() is built into PostgreSQL 13+; no extension required.

-- ---------------------------------------------------------------- enums
create type theme_id as enum ('natural', 'night', 'heritage');
create type auto_theme_mode as enum ('off', 'system', 'prayer_times');
create type app_language as enum ('de', 'ar', 'sq', 'en', 'it', 'tr');
create type prayer_name as enum ('fajr', 'sunrise', 'dhuhr', 'asr', 'maghrib', 'isha');
create type calc_method as enum ('muslim_world_league', 'turkey', 'egyptian', 'karachi', 'umm_al_qura',
  'north_america', 'moonsighting_committee', 'dubai', 'kuwait', 'qatar', 'singapore');
create type asr_method as enum ('standard', 'hanafi');
create type high_lat_rule as enum ('middle_of_the_night', 'seventh_of_the_night', 'twilight_angle');
create type location_source as enum ('gps', 'city', 'manual');
create type content_status as enum ('draft', 'in_review', 'published', 'archived');
create type source_kind as enum ('quran_text', 'translation', 'transliteration', 'hadith_collection',
  'dua_collection', 'book', 'fatwa_body', 'audio', 'website');
create type verification_status as enum ('pending', 'verified', 'rejected');
create type admin_role as enum ('super_admin', 'content_editor', 'scholar_reviewer', 'support', 'analyst');
create type favorite_kind as enum ('ayah', 'dua', 'lesson', 'dhikr');

-- ---------------------------------------------------------------- helpers
create or replace function set_updated_at() returns trigger language plpgsql as $$
begin
  new.updated_at := now();
  return new;
end $$;

-- ---------------------------------------------------------------- users
-- One row per Supabase auth user; deleted automatically with the auth user
-- (GDPR Art. 17). Only minimal data: a display name.
create table users (
  id uuid primary key references auth.users (id) on delete cascade,
  display_name text check (char_length(display_name) <= 40),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create trigger users_updated before update on users for each row execute function set_updated_at();

create table admin_users (
  user_id uuid primary key references users (id) on delete cascade,
  role admin_role not null,
  created_by uuid references users (id) on delete set null,
  created_at timestamptz not null default now()
);

-- SECURITY DEFINER so policies can check roles without exposing admin_users.
create or replace function is_admin(roles admin_role[] default null) returns boolean
language sql stable security definer set search_path = public as $$
  select exists (
    select 1 from admin_users a
    where a.user_id = auth.uid()
      and (roles is null or a.role = any (roles) or a.role = 'super_admin')
  );
$$;

-- ---------------------------------------------------------------- themes & preferences
create table user_themes (
  id theme_id primary key,
  display_name text not null,
  tokens jsonb not null default '{}'::jsonb,
  is_default boolean not null default false,
  updated_at timestamptz not null default now()
);
insert into user_themes (id, display_name, is_default) values
  ('natural', 'Natural', true), ('night', 'Night', false), ('heritage', 'Heritage', false);

create table user_preferences (
  user_id uuid primary key references users (id) on delete cascade,
  language app_language,
  theme theme_id not null default 'natural' references user_themes (id),
  auto_theme auto_theme_mode not null default 'off',
  quran_translation text not null default 'auto' check (quran_translation in ('auto', 'none', 'de', 'sq', 'en', 'it', 'tr')),
  quran_font_size smallint not null default 28 check (quran_font_size between 20 and 44),
  show_transliteration boolean not null default false,
  dashboard_hidden text[] not null default '{}',
  hijri_offset smallint not null default 0 check (hijri_offset between -2 and 2),
  updated_at timestamptz not null default now()
);
create trigger user_preferences_updated before update on user_preferences for each row execute function set_updated_at();

-- ---------------------------------------------------------------- sources
create table content_sources (
  id uuid primary key default gen_random_uuid(),
  kind source_kind not null,
  title text not null,
  author text,
  publisher text,
  url text,
  license text,
  checksum_sha256 text check (checksum_sha256 ~ '^[0-9a-f]{64}$'),
  status verification_status not null default 'pending',
  verified_by uuid references admin_users (user_id) on delete set null,
  verified_at timestamptz,
  notes text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  check ((status = 'verified') = (verified_at is not null))
);
create trigger content_sources_updated before update on content_sources for each row execute function set_updated_at();

-- ---------------------------------------------------------------- Quran (canonical)
create table surahs (
  number smallint primary key check (number between 1 and 114),
  name_arabic text not null,
  transliteration text not null,
  revelation text not null check (revelation in ('meccan', 'medinan')),
  ayah_count smallint not null check (ayah_count > 0),
  source_id uuid not null references content_sources (id)
);

create table ayahs (
  id smallint primary key check (id between 1 and 6236),      -- global position in the mushaf
  surah smallint not null references surahs (number),
  ayah_number smallint not null check (ayah_number > 0),
  text_uthmani text not null,
  juz smallint not null check (juz between 1 and 30),
  page smallint not null check (page between 1 and 604),
  sajda boolean not null default false,
  unique (surah, ayah_number)
);
create index ayahs_juz_idx on ayahs (juz);
create index ayahs_page_idx on ayahs (page);

-- Defence in depth: even the service role cannot change canonical text
-- unless an import explicitly enables it for its own transaction.
create or replace function protect_canonical_quran() returns trigger language plpgsql as $$
begin
  if coalesce(current_setting('siraj.quran_import', true), 'off') <> 'on' then
    raise exception 'Canonical Quran text is read-only (%).', tg_table_name using errcode = '42501';
  end if;
  return coalesce(new, old);
end $$;
create trigger ayahs_immutable before insert or update or delete on ayahs
  for each row execute function protect_canonical_quran();
create trigger surahs_immutable before insert or update or delete on surahs
  for each row execute function protect_canonical_quran();

create table translations (
  id uuid primary key default gen_random_uuid(),
  language app_language not null,
  translator text not null,
  source_id uuid not null references content_sources (id),
  status content_status not null default 'draft',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (language, translator)
);
create trigger translations_updated before update on translations for each row execute function set_updated_at();

create table translation_verses (
  translation_id uuid not null references translations (id) on delete cascade,
  ayah_id smallint not null references ayahs (id),
  text text not null,
  primary key (translation_id, ayah_id)
);

create table reciters (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  style text,
  source_id uuid not null references content_sources (id),
  status content_status not null default 'draft',
  created_at timestamptz not null default now()
);

create table audio_files (
  id uuid primary key default gen_random_uuid(),
  reciter_id uuid not null references reciters (id) on delete cascade,
  ayah_id smallint references ayahs (id),
  surah smallint references surahs (number),
  storage_path text not null,           -- Supabase Storage object path
  duration_ms integer check (duration_ms > 0),
  checksum_sha256 text check (checksum_sha256 ~ '^[0-9a-f]{64}$'),
  created_at timestamptz not null default now(),
  check ((ayah_id is null) <> (surah is null)),
  unique (reciter_id, ayah_id),
  unique (reciter_id, surah)
);
create index audio_files_ayah_idx on audio_files (ayah_id);

-- ---------------------------------------------------------------- personal Quran data
create table bookmarks (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users (id) on delete cascade,
  ayah_id smallint not null references ayahs (id),
  note text check (char_length(note) <= 500),
  created_at timestamptz not null default now(),
  unique (user_id, ayah_id)
);
create index bookmarks_user_idx on bookmarks (user_id, created_at desc);

create table reading_progress (
  user_id uuid primary key references users (id) on delete cascade,
  last_ayah_id smallint references ayahs (id),
  completed_khatms integer not null default 0 check (completed_khatms >= 0),
  updated_at timestamptz not null default now()
);
create trigger reading_progress_updated before update on reading_progress for each row execute function set_updated_at();

-- ---------------------------------------------------------------- prayer
create table prayer_settings (
  user_id uuid primary key references users (id) on delete cascade,
  method calc_method not null default 'muslim_world_league',
  asr asr_method not null default 'standard',
  high_lat high_lat_rule not null default 'twilight_angle',
  adjustments jsonb not null default '{}'::jsonb,
  location_name text,
  -- Rounded to ~100 m: enough for prayer times, minimises personal data.
  latitude numeric(7, 3) check (latitude between -90 and 90),
  longitude numeric(7, 3) check (longitude between -180 and 180),
  location_source location_source,
  updated_at timestamptz not null default now()
);
create trigger prayer_settings_updated before update on prayer_settings for each row execute function set_updated_at();

create table prayer_notifications (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users (id) on delete cascade,
  prayer prayer_name not null,
  enabled boolean not null default true,
  offset_minutes smallint not null default 0 check (offset_minutes between -60 and 60),
  sound text not null default 'default',
  unique (user_id, prayer)
);

create table device_tokens (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users (id) on delete cascade,
  fcm_token text not null unique,
  platform text not null check (platform in ('android', 'ios', 'web')),
  created_at timestamptz not null default now()
);
create index device_tokens_user_idx on device_tokens (user_id);

-- ---------------------------------------------------------------- duas & dhikr
create table dua_categories (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  names jsonb not null,                 -- {"de": "...", "ar": "...", ...}
  sort_order smallint not null default 0
);

create table duas (
  id uuid primary key default gen_random_uuid(),
  category_id uuid not null references dua_categories (id),
  arabic text not null,
  transliteration text,
  translations jsonb not null default '{}'::jsonb,
  source_id uuid not null references content_sources (id),
  reference text not null,              -- e.g. "Sahih al-Bukhari 6306"
  repeat_count smallint not null default 1 check (repeat_count > 0),
  audio_path text,
  status content_status not null default 'draft',
  sort_order smallint not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index duas_category_idx on duas (category_id, sort_order);
create trigger duas_updated before update on duas for each row execute function set_updated_at();

create table tasbih_sessions (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users (id) on delete cascade,
  dhikr_id text not null,
  count integer not null check (count >= 0),
  target integer not null default 0 check (target >= 0),
  started_at timestamptz,
  ended_at timestamptz not null default now()
);
create index tasbih_sessions_user_idx on tasbih_sessions (user_id, ended_at desc);

-- ---------------------------------------------------------------- learning
create table lessons (
  id uuid primary key default gen_random_uuid(),
  slug text not null unique,
  module text not null,                 -- wudu, salah, pillars, prophets, ...
  audience text not null default 'adult' check (audience in ('adult', 'child')),
  sort_order smallint not null default 0,
  title jsonb not null,
  body jsonb not null,
  status content_status not null default 'draft',
  reviewed_by uuid references admin_users (user_id) on delete set null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);
create index lessons_module_idx on lessons (module, sort_order);
create trigger lessons_updated before update on lessons for each row execute function set_updated_at();

create table lesson_sources (
  lesson_id uuid not null references lessons (id) on delete cascade,
  source_id uuid not null references content_sources (id),
  reference text not null,
  primary key (lesson_id, source_id, reference)
);

create table lesson_progress (
  user_id uuid not null references users (id) on delete cascade,
  lesson_id uuid not null references lessons (id) on delete cascade,
  progress smallint not null default 0 check (progress between 0 and 100),
  completed_at timestamptz,
  updated_at timestamptz not null default now(),
  primary key (user_id, lesson_id)
);
create trigger lesson_progress_updated before update on lesson_progress for each row execute function set_updated_at();

-- ---------------------------------------------------------------- ramadan
create table ramadan_records (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users (id) on delete cascade,
  hijri_year smallint not null check (hijri_year > 1400),
  day smallint not null check (day between 1 and 30),
  fasted boolean,
  missed_reason text check (char_length(missed_reason) <= 200),
  made_up_on date,
  quran_pages smallint check (quran_pages between 0 and 604),
  notes text check (char_length(notes) <= 1000),
  updated_at timestamptz not null default now(),
  unique (user_id, hijri_year, day)
);
create trigger ramadan_records_updated before update on ramadan_records for each row execute function set_updated_at();

-- ---------------------------------------------------------------- favorites
create table favorites (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references users (id) on delete cascade,
  kind favorite_kind not null,
  item_ref text not null,               -- ayah "2:255", dua uuid, lesson slug, dhikr id
  created_at timestamptz not null default now(),
  unique (user_id, kind, item_ref)
);

-- ---------------------------------------------------------------- notifications (admin broadcast)
create table notifications (
  id uuid primary key default gen_random_uuid(),
  title jsonb not null,
  body jsonb not null,
  language app_language,                -- null = all languages
  scheduled_at timestamptz,
  sent_at timestamptz,
  created_by uuid references admin_users (user_id) on delete set null,
  created_at timestamptz not null default now()
);

-- ---------------------------------------------------------------- AI knowledge base
create table ai_knowledge_entries (
  id uuid primary key default gen_random_uuid(),
  question jsonb not null,
  answer jsonb not null,
  source_id uuid not null references content_sources (id),
  reference text not null,
  scholarly_opinions jsonb,             -- differing recognised opinions, if any
  status content_status not null default 'draft',
  reviewed_by uuid references admin_users (user_id) on delete set null,
  updated_at timestamptz not null default now()
);
create trigger ai_knowledge_updated before update on ai_knowledge_entries for each row execute function set_updated_at();

-- ---------------------------------------------------------------- audit log
create table audit_logs (
  id bigint generated always as identity primary key,
  actor uuid,
  table_name text not null,
  action text not null,
  row_id text,
  old_data jsonb,
  new_data jsonb,
  at timestamptz not null default now()
);
create index audit_logs_at_idx on audit_logs (at desc);

create or replace function audit_content_change() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into audit_logs (actor, table_name, action, row_id, old_data, new_data)
  values (auth.uid(), tg_table_name, tg_op,
          coalesce((to_jsonb(new) ->> 'id'), (to_jsonb(old) ->> 'id')),
          case when tg_op <> 'INSERT' then to_jsonb(old) end,
          case when tg_op <> 'DELETE' then to_jsonb(new) end);
  return coalesce(new, old);
end $$;

do $$
declare t text;
begin
  foreach t in array array['content_sources', 'translations', 'reciters', 'audio_files', 'dua_categories',
                           'duas', 'lessons', 'lesson_sources', 'notifications', 'ai_knowledge_entries',
                           'admin_users', 'user_themes']
  loop
    execute format('create trigger %I after insert or update or delete on %I for each row execute function audit_content_change()',
                   t || '_audit', t);
  end loop;
end $$;

-- ---------------------------------------------------------------- new-user hook
create or replace function handle_new_auth_user() returns trigger
language plpgsql security definer set search_path = public as $$
begin
  insert into users (id) values (new.id) on conflict do nothing;
  insert into user_preferences (user_id) values (new.id) on conflict do nothing;
  return new;
end $$;
create trigger on_auth_user_created after insert on auth.users
  for each row execute function handle_new_auth_user();

-- ---------------------------------------------------------------- GDPR export (Art. 20)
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
    'favorites', (select coalesce(jsonb_agg(to_jsonb(f)), '[]') from favorites f where f.user_id = auth.uid())
  );
$$;

-- ================================================================= RLS
alter table users enable row level security;
alter table admin_users enable row level security;
alter table user_themes enable row level security;
alter table user_preferences enable row level security;
alter table content_sources enable row level security;
alter table surahs enable row level security;
alter table ayahs enable row level security;
alter table translations enable row level security;
alter table translation_verses enable row level security;
alter table reciters enable row level security;
alter table audio_files enable row level security;
alter table bookmarks enable row level security;
alter table reading_progress enable row level security;
alter table prayer_settings enable row level security;
alter table prayer_notifications enable row level security;
alter table device_tokens enable row level security;
alter table dua_categories enable row level security;
alter table duas enable row level security;
alter table tasbih_sessions enable row level security;
alter table lessons enable row level security;
alter table lesson_sources enable row level security;
alter table lesson_progress enable row level security;
alter table ramadan_records enable row level security;
alter table favorites enable row level security;
alter table notifications enable row level security;
alter table ai_knowledge_entries enable row level security;
alter table audit_logs enable row level security;

-- Private, owner-only tables (personal religious activity is never public).
do $$
declare t text;
begin
  foreach t in array array['user_preferences', 'bookmarks', 'reading_progress', 'prayer_settings',
                           'prayer_notifications', 'device_tokens', 'tasbih_sessions', 'lesson_progress',
                           'ramadan_records', 'favorites']
  loop
    execute format('create policy %I on %I for all to authenticated using (user_id = auth.uid()) with check (user_id = auth.uid())',
                   t || '_owner', t);
  end loop;
end $$;

create policy users_self on users for select to authenticated using (id = auth.uid());
create policy users_self_update on users for update to authenticated using (id = auth.uid()) with check (id = auth.uid());
create policy users_admin_read on users for select to authenticated using (is_admin(array['support']::admin_role[]));

-- Public, read-only reference content.
create policy surahs_read on surahs for select to anon, authenticated using (true);
create policy ayahs_read on ayahs for select to anon, authenticated using (true);
create policy themes_read on user_themes for select to anon, authenticated using (true);
create policy themes_admin on user_themes for update to authenticated using (is_admin(array['content_editor']::admin_role[]));

create policy sources_read on content_sources for select to anon, authenticated
  using (status = 'verified' or is_admin(array['content_editor', 'scholar_reviewer']::admin_role[]));
create policy sources_write on content_sources for all to authenticated
  using (is_admin(array['content_editor', 'scholar_reviewer']::admin_role[]))
  with check (is_admin(array['content_editor', 'scholar_reviewer']::admin_role[])
              and (status <> 'verified' or is_admin(array['scholar_reviewer']::admin_role[])));

-- Published content is public; editing is restricted by role; publishing
-- religious content requires a scholar reviewer.
do $$
declare t text;
begin
  foreach t in array array['translations', 'reciters', 'duas', 'lessons', 'ai_knowledge_entries']
  loop
    execute format($f$create policy %I on %I for select to anon, authenticated
                     using (status = 'published' or is_admin(array['content_editor','scholar_reviewer']::admin_role[]))$f$,
                   t || '_read', t);
    execute format($f$create policy %I on %I for all to authenticated
                     using (is_admin(array['content_editor','scholar_reviewer']::admin_role[]))
                     with check (is_admin(array['content_editor','scholar_reviewer']::admin_role[])
                                 and (status <> 'published' or is_admin(array['scholar_reviewer']::admin_role[])))$f$,
                   t || '_write', t);
  end loop;
end $$;

create policy translation_verses_read on translation_verses for select to anon, authenticated
  using (exists (select 1 from translations tr where tr.id = translation_id
                 and (tr.status = 'published' or is_admin(array['content_editor','scholar_reviewer']::admin_role[]))));
create policy translation_verses_write on translation_verses for all to authenticated
  using (is_admin(array['content_editor']::admin_role[])) with check (is_admin(array['content_editor']::admin_role[]));

create policy audio_read on audio_files for select to anon, authenticated
  using (exists (select 1 from reciters r where r.id = reciter_id and r.status = 'published') or is_admin(array['content_editor']::admin_role[]));
create policy audio_write on audio_files for all to authenticated
  using (is_admin(array['content_editor']::admin_role[])) with check (is_admin(array['content_editor']::admin_role[]));

create policy dua_categories_read on dua_categories for select to anon, authenticated using (true);
create policy dua_categories_write on dua_categories for all to authenticated
  using (is_admin(array['content_editor']::admin_role[])) with check (is_admin(array['content_editor']::admin_role[]));

create policy lesson_sources_read on lesson_sources for select to anon, authenticated using (true);
create policy lesson_sources_write on lesson_sources for all to authenticated
  using (is_admin(array['content_editor','scholar_reviewer']::admin_role[]))
  with check (is_admin(array['content_editor','scholar_reviewer']::admin_role[]));

create policy notifications_read on notifications for select to authenticated using (sent_at is not null or is_admin());
create policy notifications_write on notifications for all to authenticated
  using (is_admin(array['content_editor']::admin_role[])) with check (is_admin(array['content_editor']::admin_role[]));

create policy admin_users_self on admin_users for select to authenticated using (user_id = auth.uid() or is_admin(array['super_admin']::admin_role[]));
create policy admin_users_manage on admin_users for all to authenticated
  using (is_admin(array['super_admin']::admin_role[])) with check (is_admin(array['super_admin']::admin_role[]));

create policy audit_read on audit_logs for select to authenticated using (is_admin(array['super_admin', 'analyst']::admin_role[]));
-- No insert/update/delete policies on audit_logs: rows are written only by
-- the SECURITY DEFINER trigger and cannot be altered by clients.
