# SIRAJ

**Dein islamischer Begleiter im Alltag.** Flutter app for Android, iOS and Web.

Three permanent design themes (Natural · Night · Heritage) · six languages
(Deutsch, العربية, Shqip, English, Italiano, Türkçe) · offline Quran with
verified text and translations · calculated prayer times & Qibla · Tasbih.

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
```

## Test

```bash
flutter analyze
flutter test                          # unit + widget tests (incl. Quran checksum tests)
cd supabase/tests && npm install && npm test   # schema + RLS tests on PGlite
```

## Regenerate content

```bash
python3 tool/l10n_source.py && flutter gen-l10n     # UI strings (all 6 languages)
python3 tool/build_quran_assets.py build/quran_src  # Quran assets from verified upstream
```

Never edit files in `assets/quran/` by hand — the checksum tests will fail.

## Privacy

All data stays on the device until the Supabase backend is connected.
Profile → Datenschutz & Daten offers JSON export and full deletion.
