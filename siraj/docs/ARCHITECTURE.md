# SIRAJ – Architecture

*Dein islamischer Begleiter im Alltag.*

## 1. Overview

```
┌───────────────────────── Flutter app (Android · iOS · Web) ─────────────────────────┐
│ Presentation   screens per feature · SIRAJ design system (tokens → 3 themes)       │
│ State          Riverpod Notifiers/Providers (pure, testable, injectable clock)     │
│ Domain         prayer calculation (adhan) · Hijri (Umm al-Qura) · Quran structure  │
│ Data (offline) bundled verified Quran assets · SharedPreferences (→ Drift, Ph. 9)  │
└───────────────┬─────────────────────────────────────────────────────────────────────┘
                │ Phase 8: supabase_flutter (Auth, PostgREST, Storage), FCM
┌───────────────▼─────────────────────────────────────────────────────────────────────┐
│ Supabase   PostgreSQL + RLS · Auth · Storage (audio) · Edge Functions (AI, push)    │
└───────────────┬─────────────────────────────────────────────────────────────────────┘
                │
┌───────────────▼──────────────┐
│ Admin dashboard (web, Ph. 8) │  role-based (super_admin, content_editor,
└──────────────────────────────┘  scholar_reviewer, support, analyst), audited
```

**Stack decision.** The repository already contains *Finovo*, a separate
Kotlin/Compose finance app. SIRAJ is an independent product, so it lives in
its own folder (`siraj/`) using the requested stack (Flutter 3.50 / Dart 3.14,
Material 3 via `material_ui`, Riverpod, go_router). Finovo is untouched.

**Offline first.** Quran text, translations, prayer-time calculation, Qibla
and Hijri date all work without network. The backend is for accounts, sync,
audio, managed content and notifications.

## 2. Folder structure

```
siraj/
├── assets/
│   ├── quran/                  verified Quran text + 5 translations + metadata (+ SOURCES.json checksums)
│   ├── data/cities.json        manual city list for prayer times
│   └── fonts/                  Amiri Quran, Amiri, Noto Naskh Arabic, Cormorant Garamond, Nunito Sans (OFL)
├── lib/
│   ├── main.dart · app.dart    bootstrap, MaterialApp.router, theme + locale wiring
│   ├── core/
│   │   ├── design/             siraj_tokens.dart (3 themes), siraj_theme.dart (ThemeData builder, typography)
│   │   ├── theme/              theme_controller.dart (selection, auto-switching, persistence)
│   │   ├── l10n/               locale_controller.dart (6 languages, RTL)
│   │   ├── router/             app_router.dart (5-tab StatefulShellRoute)
│   │   ├── storage/            prefs.dart (keys, JSON helpers, GDPR export/delete)
│   │   ├── widgets/            reusable components (see §4)
│   │   └── clock.dart          injectable clock + tickers
│   ├── features/
│   │   ├── home/               dashboard
│   │   ├── quran/              data (repository, user state) · domain (models) · presentation (index, reader)
│   │   ├── prayer/             domain (calculator, models) · data (providers, GPS) · presentation (times, location, settings, Qibla)
│   │   ├── calendar/           Hijri conversion + month names
│   │   ├── tasbih/             controller + screen
│   │   ├── learn/              learning hub
│   │   ├── profile/            profile + dashboard config
│   │   └── settings/           theme, language, dashboard, privacy (GDPR), sources
│   └── l10n/                   ARB files (generated from tool/l10n_source.py)
├── supabase/
│   ├── migrations/             normalized schema + RLS
│   └── tests/                  PGlite-based RLS/security tests (npm test)
├── test/                       unit + widget tests (flutter test)
└── tool/                       build_quran_assets.py, l10n_source.py
```

## 3. Database schema (Supabase / PostgreSQL)

File: `supabase/migrations/20261203000000_siraj_schema.sql` — validated by
`supabase/tests/rls_test.mjs` (10 security checks).

| Area | Tables | Access |
|---|---|---|
| Identity | `users` (FK `auth.users`, cascade), `admin_users` (role enum) | self only; super_admin manages admins |
| Preferences | `user_preferences`, `user_themes` | owner only / public catalogue |
| Quran (canonical) | `surahs`, `ayahs` | public read; **no write policy**; trigger blocks changes even for service role unless `siraj.quran_import=on` |
| Translations & audio | `translations`, `translation_verses`, `reciters`, `audio_files` | public when published; editors write |
| Personal Quran | `bookmarks`, `reading_progress` | owner only |
| Prayer | `prayer_settings` (coords rounded to 3 decimals), `prayer_notifications`, `device_tokens` | owner only |
| Duas | `dua_categories`, `duas` (source + reference **required**) | public when published |
| Practice | `tasbih_sessions`, `lesson_progress`, `ramadan_records`, `favorites` | owner only |
| Learning | `lessons`, `lesson_sources` | public when published |
| Provenance | `content_sources` (kind, checksum, verification status/by/at) | public when verified |
| Ops | `notifications`, `ai_knowledge_entries`, `audit_logs` | admin roles; audit is trigger-written, read by super_admin/analyst |

Rules enforced in SQL: editors can draft but **only `scholar_reviewer` can
publish** religious content; every content change is written to `audit_logs`
by a `SECURITY DEFINER` trigger; deleting the auth user cascades all personal
rows (GDPR Art. 17); `export_my_data()` returns everything about the caller
(GDPR Art. 20).

## 4. Reusable UI components (`lib/core/widgets`)

| Component | Purpose |
|---|---|
| `SirajTokens` / `context.siraj` | centralized colour & shape tokens; `ThemeExtension` with `lerp` for animated theme changes |
| `SirajLogo`, `SirajEmblem` | brand mark (mihrab arch, dome, crescent) painted in theme colours |
| `SirajBackground` | theme gradient + geometric corner pattern |
| `GeometricPattern` | eight-point-star (khatam) pattern painter |
| `MosqueSkyline` | illustrated header (stars + lit windows in Night) |
| `SirajCard` | standard card; glass blur in Night, soft shadow otherwise |
| `SirajPage` | scrollable page scaffold with title/back/actions |
| `SirajBottomNav` / `SirajShell` | 5-tab floating navigation with animated selection |
| `ShortcutTile`, `SectionHeader`, `SirajChip`, `SirajProgressBar`, `CircleChevron`, `InfoState` | building blocks |

Typography: Cormorant Garamond (display, lining figures), Nunito Sans (UI),
Amiri Quran (Quran text, Uthmani marks), Amiri / Noto Naskh Arabic (Arabic UI).

## 5. Data integrity of religious content

* Quran text is copied verbatim from QuranEnc.com (Uthmani); translations from
  Tanzil.net / QuranEnc.com (see `assets/quran/SOURCES.json`).
  `tool/build_quran_assets.py` only restructures, never edits.
* SHA-256 checksums are recorded and verified by `test/quran_integrity_test.dart`;
  the tests also check 114/6236/30/604 structure and verse alignment of every file.
* UI never contains typed-in Quran text — even the font preview reads verse 1:1 from the asset.
* "Ayat des Tages" stores only references; text comes from the asset.
* Modules that need religious content (Wudu, Salah, Duas, lessons, Ramadan
  duas, AI) are **not shown as functional** until their content is sourced and
  reviewed; the Learn tab lists them transparently as "in preparation".

## 6. Phases & status

| Phase | Scope | Status |
|---|---|---|
| 1 | Branding, logo, design system, 3 themes | **Done** — tokens, ThemeData builder, theme picker with live previews, persistence, auto-switching (system / prayer times) |
| 2 | Home dashboard & navigation | **Done** — 5 tabs, dashboard (greeting, next prayer + countdown, 5 times, Hijri + Gregorian, Quran progress, Ayat of the day, shortcuts), customizable sections |
| 3 | Quran reader | **Partly** — 114 surahs, 30 juz, Arabic + de/sq/en/it/tr, transliteration, bookmarks, last-read/progress, search (by surah), font size, offline. *Open:* audio/reciters/repeat/speed/background playback, full-text search, favorites |
| 4 | Prayer learning, Wudu, duas, Tasbih | **Tasbih done** (dhikr selection, targets, vibration, reset confirmation, daily stats, history, offline). *Open:* Wudu/Salah/duas content with verified sources |
| 5 | Prayer times, Qibla, notifications | **Partly** — calculation (11 methods, Asr madhab, high-latitude rule, ±30 min adjustments), GPS / city / coordinates, countdown, sunrise, day navigation, Qibla bearing + distance. *Open:* sensor compass + calibration, Adhan notifications |
| 6 | Learning center, Ramadan | Open |
| 7 | Children's mode, SIRAJ AI | Open |
| 8 | Backend, auth, admin dashboard | **Schema + RLS done and tested.** *Open:* Supabase project, Flutter auth/sync, admin web app |
| 9 | Offline (Drift), translations, security, GDPR | **Partly** — 6 languages incl. Arabic RTL, local GDPR export/delete. *Open:* Drift migration of local state |
| 10 | Testing, optimisation, deployment | Ongoing — 36 Flutter tests, 10 DB tests, CI workflow |

## 7. Missing integrations (need decisions or credentials)

1. **Supabase project** (URL + anon key) — required for auth, sync and admin.
2. **Quran audio host** — e.g. EveryAyah / QuranicAudio / own Supabase Storage;
   licence of each reciter must be confirmed before shipping.
3. **Firebase project** (`google-services.json`, APNs key) for Adhan push.
4. **Verified content for duas/lessons** — source list (e.g. Hisn al-Muslim
   edition, hadith collections with numbering scheme) and a scholar reviewer.
5. **AI provider** for SIRAJ AI (answers restricted to `ai_knowledge_entries`).
