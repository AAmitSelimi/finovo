# SIRAJ – Architecture

*Dein islamischer Begleiter im Alltag.*

## 1. Overview

```
┌───────────────────────── Flutter app (Android · iOS · Web) ─────────────────────────┐
│ Presentation   screens per feature · SIRAJ design system (tokens → 3 themes)       │
│ State          Riverpod Notifiers/Providers (pure, testable, injectable clock)     │
│ Domain         prayer calculation (adhan) · Hijri (Umm al-Qura) · Quran structure  │
│ Data (offline) bundled verified Quran + content assets · SharedPreferences         │
└───────────────┬─────────────────────────────────────────────────────────────────────┘
                │ supabase_flutter (Auth, PostgREST) – optional, via --dart-define
┌───────────────▼─────────────────────────────────────────────────────────────────────┐
│ Supabase   PostgreSQL + RLS · Auth · RPCs (export, delete account, admin stats)     │
└───────────────┬─────────────────────────────────────────────────────────────────────┘
                │
┌───────────────▼──────────────┐
│ Admin dashboard (admin/)     │  role-based (super_admin, content_editor,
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
│   ├── content/                duas, hadith excerpts, lessons, Nawawi 40, prophets (+ checksums)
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
│   │   ├── learn/              learning hub, duas, lessons (posture illustrations), Nawawi, prophets
│   │   ├── content/            content models, repository, source sheets, dua cards
│   │   ├── ramadan/            Ramadan range, fasting tracker, qada, Quran plan, goals, Zakat
│   │   ├── kids/               children's mode (alphabet, surahs, duas, quiz, parent PIN)
│   │   ├── ai/                 BM25 knowledge index + source-bound answer screen
│   │   ├── notifications/      Adhan planner (pure), scheduler, settings
│   │   ├── account/            Supabase auth, sync mapping (pure), account screen
│   │   ├── profile/            profile + dashboard config
│   │   └── settings/           theme, language, dashboard, privacy (GDPR), sources
│   └── l10n/                   ARB files (generated from tool/l10n_source.py)
├── admin/                      static web admin (index.html, app.mjs, logic.mjs + tests)
├── supabase/
│   ├── migrations/             normalized schema + RLS, account/admin RPCs
│   ├── quran_import.sql        generated canonical Quran import
│   ├── seed.sql                generated content seed (status in_review)
│   └── tests/                  PGlite-based RLS/security/import/sync tests (npm test)
├── test/                       unit + widget tests (flutter test)
└── tool/                       asset/SQL generators, content_spec.py (editorial spec), l10n
```

## 3. Database schema (Supabase / PostgreSQL)

File: `supabase/migrations/20261203000000_siraj_schema.sql` — validated by
`supabase/tests/rls_test.mjs` and `sync_test.mjs` (16 checks).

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
* Hadith texts (Arabic + English) come unchanged from fawazahmed0/hadith-api
  (public domain). Muslim is cited with Fu'ad ʿAbd al-Baqi numbering.
  Each dua's Arabic is a verbatim excerpt of its cited hadith (tested; only
  invisible U+200F direction marks are dropped). Quran duas store only ayah refs.
* Explanations, transliterations and German meanings are written by the SIRAJ
  team and carry a visible **"Gelehrtenprüfung ausstehend"** marker until a
  scholar reviews them; madhab differences are listed per lesson.
* SIRAJ AI does not generate text: it retrieves passages (BM25) from the bundled
  library and shows them with citations. A passage must cover ≥ 50 % of the
  question's information (unknown words count against it); otherwise the app
  says it has no source. Questions are not stored.
* In Supabase, seeded content starts as `in_review`; only a `scholar_reviewer`
  can publish (RLS). The admin UI never sends dua Arabic text.

## 6. Phases & status

| Phase | Scope | Status |
|---|---|---|
| 1 | Branding, logo, design system, 3 themes | **Done** |
| 2 | Home dashboard & navigation | **Done** |
| 3 | Quran reader | **Done** — 114 surahs, juz, translations, transliteration, bookmarks, favourites, full-text search (Arabic without diacritics, translations) + reference jump, audio with 5 reciters, repeat 1–10, speed 0.5–2×, background playback (just_audio_background). *Device test pending.* |
| 4 | Prayer learning, Wudu, duas, Tasbih | **Done (content in scholar review)** — 46 duas in 10 categories with source, repeat counter, favourites; lessons Wudu, Salah basics, Salah step-by-step with posture illustrations, pillars, iman, adab, halal; madhab notes |
| 5 | Prayer times, Qibla, notifications | **Done** — sensor compass with calibration hint, Adhan notifications per prayer (sound, reminder 0–30 min, 7 days ahead). *Device test pending.* |
| 6 | Learning centre, Ramadan | **Done** — Ramadan range (Umm al-Qura ± offset), suhoor/iftar, fasting tracker, missed days/qada, 30-juz plan, daily goals, Ramadan duas, Eid info, Zakat calculator (85 g gold / 595 g silver, 2.5 %) |
| 7 | Children's mode, SIRAJ AI | **Done** — alphabet (28 letters + forms), 12 short surahs, duas, prophets, data-generated quizzes, progress, salted-hash parent PIN, navigation lock; source-bound AI |
| 8 | Backend, auth, admin dashboard | **Done (needs credentials)** — schema + RLS, Quran import, seed, account deletion + admin stats RPCs, email auth, two-way sync, cloud export/deletion, admin web app |
| 9 | Offline, translations, security, GDPR | **Done** — fully offline without account, 6 languages incl. RTL, local + cloud export/delete, coordinates rounded to ~100 m in the cloud |
| 10 | Testing, optimisation, deployment | **Ongoing** — 63 Flutter tests, 16 DB checks, 5 admin rule tests + browser smoke test, CI builds web + APK |

## 7. Missing integrations (need decisions, credentials or people)

1. **Supabase project** — create it, run the migrations, `quran_import.sql`,
   `seed.sql`; add `SUPABASE_URL` / `SUPABASE_ANON_KEY` as repository secrets
   (CI passes them as `--dart-define`). Enable e-mail auth.
2. **Scholar review** — all explanations, transliterations and German meanings
   (marked in the app), the madhab notes and the Ramadan start rule need review
   by a qualified scholar; then publish in the admin dashboard.
3. **Quran audio licence** — recitations stream from EveryAyah.com (not
   reachable from the dev sandbox; checked in CI job `audio-hosts`). Licence
   per reciter must be confirmed, or files mirrored to own storage.
4. **Adhan sound** — notifications use the system sound; a licensed Adhan
   recording must be added (`android/app/src/main/res/raw`, iOS bundle).
5. **Device testing** — audio/background playback, compass and notifications are
   compile-verified only; test on real Android/iOS devices.
6. **Release signing** — APK is signed with the debug key; add a keystore and
   App Store / Play Console accounts for publishing.
7. **Optional LLM** for SIRAJ AI — not needed; if added, it must only rephrase
   retrieved, cited passages.
8. **Sync limits** — deletions are not yet propagated between devices (merge is
   a union); Ramadan journal, lesson progress and kids progress stay local.
   Server-managed content is not yet fetched by the app (app ships bundled assets).
