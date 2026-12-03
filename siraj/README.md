# SIRAJ

**Dein islamischer Begleiter im Alltag.** Flutter app for Android, iOS and Web.

Three design themes (Natural · Night · Heritage) · six languages (Deutsch,
العربية, Shqip, English, Italiano, Türkçe, incl. RTL) · offline Quran with
verified text, translations, audio, search and favourites · prayer times,
Qibla compass and Adhan notifications · sourced duas, prayer lessons, Ramadan
centre, Zakat calculator · children's mode · source-bound SIRAJ AI · optional
Supabase account sync · web admin dashboard (`admin/`).

See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for architecture, schema,
components, roadmap status and open integrations.

## Requirements

* Flutter 3.50 (Dart 3.14)
* Node.js 20+ (only for database tests)

## Run

```bash
cd siraj
flutter pub get
flutter run                 # device / emulator
flutter run -d chrome       # web

# optional cloud account / sync (without these the app runs fully offline):
flutter run --dart-define=SUPABASE_URL=https://xyz.supabase.co --dart-define=SUPABASE_ANON_KEY=...
```

## Backend setup (Supabase)

```bash
supabase db push                                   # migrations in supabase/migrations
psql "$DB_URL" -f supabase/quran_import.sql        # canonical Quran (114 surahs, 6236 ayahs)
psql "$DB_URL" -f supabase/seed.sql                # sources, 46 duas, 10 lessons (status in_review)
```

Then create the first admin in SQL (`insert into admin_users (user_id, role) values ('<id>', 'super_admin')`)
and open `admin/index.html` – see [`admin/README.md`](admin/README.md).

## Test

```bash
flutter analyze
flutter test                          # 63 unit + widget tests (Quran/content checksums, AI, kids, sync …)
cd supabase/tests && npm install && npm test   # 16 schema / RLS / import / sync checks on PGlite
cd admin && node --test logic.test.mjs && node ui_smoke_test.mjs   # admin rules + browser smoke test
```

## Regenerate content

```bash
python3 tool/l10n_source.py && flutter gen-l10n     # UI strings (all 6 languages)
python3 tool/build_quran_assets.py build/quran_src  # Quran assets from verified upstream
python3 tool/build_content_assets.py               # duas, lessons, hadith, prophets (from tool/content_spec.py)
python3 tool/build_quran_sql.py && python3 tool/build_seed_sql.py   # SQL for Supabase
```

Never edit files in `assets/quran/` or `assets/content/` by hand — the checksum tests will fail.

## Privacy

Without an account all data stays on the device. Profile → Datenschutz & Daten
offers local JSON export and deletion; Profile → Konto offers cloud export
(`export_my_data`) and account deletion (`delete_my_account`). Personal
religious activity is owner-only under RLS and never public.
