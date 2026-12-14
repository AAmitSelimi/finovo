# Google Play – Veröffentlichung von SIRAJ

Alles, was für den Eintrag im Play Store gebraucht wird, liegt in `store/`. Abo-Einrichtung (SIRAJ Pro): siehe `docs/PLAY_BILLING.md`.

## 1. Status

| Punkt | Stand |
|---|---|
| App-ID `app.siraaj.quran`, Version `1.0.0+1` (pubspec.yaml) | fertig |
| Release-Build mit Upload-Schlüssel (CI baut `SIRAJ-aab`) | **offen** – GitHub-Secrets für den Upload-Schlüssel fehlen noch (Abschnitt 3) |
| Store-Texte DE + EN (`store/listing_de.txt`, `store/listing_en.txt`) | fertig, Längen geprüft (Titel ≤ 30, Kurz ≤ 80, Lang ≤ 4000 Zeichen) |
| Icon 512×512 (`store/icon-512.png`) | fertig |
| Feature-Grafik 1024×500 (`store/feature-graphic-de.png`, `-en.png`) | fertig |
| 8 Smartphone-Screenshots je Sprache, 1080×1920 (`store/phone/de`, `store/phone/en`) | fertig, echte App-Bildschirme |
| Datenschutzerklärung DE/EN | fertig: https://aamitselimi.github.io/finovo/siraj/datenschutz.html und …/privacy.html (GitHub Pages aus `docs/` dieses Branches). In der App: Profil → Datenschutz & Daten → Datenschutzerklärung. Ändern: `store/privacy_info.json` bzw. die .md-Texte bearbeiten, `python3 tool/build_privacy_pages.py`. **Wichtig:** das Supabase-Projekt in der Region **Frankfurt (eu-central-1)** anlegen – so steht es in der Erklärung. |
| Datensicherheit, Altersfreigabe, Zielgruppe, Berechtigungen | Antworten unten – in der Play Console eintragen |

## 2. Screenshots neu erzeugen
```
STORE_DIR=/tmp/store_raw flutter test test/store_screenshots_test.dart
python3 tool/build_store_assets.py /tmp/store_raw
```
Die Screenshots werden aus der echten App gerendert (Mönchengladbach als Beispielort, 3. Dezember, kein Name, keine erfundenen Nutzerdaten). Die Überschriften stehen in `tool/build_store_assets.py` (`CAPTIONS`).

| Nr. | Bildschirm (App-Design) | Überschrift (DE) |
|---|---|---|
| 1 | Startseite (Natural) | Dein Tag auf einen Blick |
| 2 | Startseite (Nacht) | Design „Nacht“ |
| 3 | Startseite (Heritage) | Design „Heritage“ |
| 4 | Quran, Al-Fatiha (Nacht) | Der ganze Quran |
| 5 | Gebetszeiten (Heritage) | Gebetszeiten für deinen Ort |
| 6 | Gebet geführt üben, Rukūʿ (Natural) | Beten lernen, Schritt für Schritt |
| 7 | Duas zum Gebet (Nacht) | Duas & Dhikr mit Quelle |
| 8 | SIRAJ Pro – Funktionsmenü (Heritage) | SIRAJ Pro – optional |

Bild 8 ist klar als optionales Abo beschriftet („Alles andere bleibt kostenlos“), wie Google es für kostenpflichtige Inhalte verlangt.

## 3. Release-Build (AAB)
1. Upload-Schlüssel erstellen und die vier Secrets `ANDROID_UPLOAD_*` im GitHub-Repo anlegen (Anleitung: `docs/PLAY_BILLING.md`, Abschnitt 3.2). Den Schlüssel sicher aufbewahren – ohne ihn keine Updates.
2. Zusätzlich `SUPABASE_URL`, `SUPABASE_ANON_KEY` und `ENTITLEMENT_PUBLIC_KEY` setzen, sonst läuft die Store-Version ohne Konto und ohne Pro.
3. Nach dem nächsten Push erzeugt die CI das Artefakt `SIRAJ-aab` (`app-release.aab`). Dieses in der Play Console hochladen – nicht die APK.
4. Play App Signing aktiviert lassen (Standard).
5. Für jedes Update `version:` in `pubspec.yaml` erhöhen (z. B. `1.0.1+2`; die Zahl nach `+` muss immer steigen).

## 4. Testphase
- Zuerst **Interner Test** (bis 100 Tester, sofort verfügbar).
- **Wichtig bei privaten Entwicklerkonten** (nach Nov. 2023 erstellt): Vor der Produktion verlangt Google einen **geschlossenen Test mit mindestens 12 Testern über 14 Tage**. Bei Organisationskonten entfällt das.

## 5. Datensicherheit (Formular „Data safety“)
Grundlage: Quellcode, Stand Dezember 2026.

| Frage | Antwort |
|---|---|
| Werden Daten erhoben oder geteilt? | Ja (nur bei optionalem Konto, Kauf und Audio) |
| Verschlüsselung bei der Übertragung | Ja (HTTPS) |
| Kann man die Löschung von Daten beantragen? | Ja – in der App (Konto löschen; lokale Daten löschen) |
| **Standort – ungefährer Standort** | Erhoben, optional (nur mit Konto-Synchronisierung), Zweck: App-Funktionen; nicht geteilt |
| **Persönliche Infos – E-Mail-Adresse** | Erhoben, optional (Konto), Zweck: Kontoverwaltung; nicht geteilt |
| **App-Aktivität – sonstige nutzergenerierte Inhalte** (Lesezeichen, Favoriten, Lesefortschritt, Tasbih) | Erhoben, optional (Konto), Zweck: App-Funktionen; nicht geteilt |
| **Finanzinfos – Kaufverlauf** | Erhoben (Abo-Status zum Konto), Zweck: App-Funktionen; Zahlungsdaten nur bei Google |
| Audio (Mikrofon-Aufnahmen) | **Nicht** erhoben – bleiben auf dem Gerät |
| Werbung, Analyse, Absturzberichte | Keine |

Hinweis: Daten, die nur auf dem Gerät bleiben, gelten bei Google nicht als „erhoben“.

## 6. Altersfreigabe (IARC-Fragebogen)
Kategorie: **Referenz, Nachrichten oder Bildung**. Keine Gewalt, keine sexuellen Inhalte, keine Schimpfwörter, keine Drogen, kein Glücksspiel. Keine Kommunikation zwischen Nutzern, keine Inhalte anderer Nutzer sichtbar. Es werden keine Standortdaten mit anderen Nutzern geteilt. Digitale Käufe: **ja** (Abo). Erwartetes Ergebnis: ab 0 / USK 0 bzw. „Everyone“.

## 7. Zielgruppe – Entscheidung nötig
SIRAJ hat einen **Kindermodus**. Wählst du in „Zielgruppe und Inhalte“ eine Altersgruppe unter 13 Jahren, gelten Googles **Familienrichtlinien** (z. B. strengere Regeln für Abos, Teilnahme am Programm „Lehrer-Empfehlung“ nicht nötig, aber die Datenschutzerklärung muss Kinder abdecken).
- **Empfehlung für den Start:** Zielgruppe **13+** (bzw. 13–15, 16–17, 18+). Der Kindermodus ist für Eltern gedacht, die die App mit ihren Kindern nutzen – so in der Beschreibung formuliert. Google kann die App trotzdem als „für Kinder ansprechend“ einstufen; dann nachfragen und gegebenenfalls umstellen.

## 8. Berechtigungen und Erklärungen in der Play Console
| Berechtigung | Wozu | In der Console |
|---|---|---|
| `ACCESS_COARSE_LOCATION` | Gebetszeiten, Qibla | Datensicherheit (s. o.) |
| `RECORD_AUDIO` | Audio-Studio, eigene Rezitation (nur lokal) | Datensicherheit: nicht erhoben |
| `POST_NOTIFICATIONS`, `RECEIVE_BOOT_COMPLETED` | Gebets-Erinnerungen | nichts |
| `SCHEDULE_EXACT_ALARM` | Erinnerung genau zur Gebetszeit | falls gefragt: „Erinnerungen zu festen Uhrzeiten, die der Nutzer einstellt“ |
| `FOREGROUND_SERVICE_MEDIA_PLAYBACK` | Quran-Rezitation im Hintergrund | **Erklärung „Vordergrunddienste“ ausfüllen**: Typ *Media playback*, Beschreibung „Der Nutzer startet die Quran-Rezitation; sie läuft weiter, wenn die App im Hintergrund ist, mit Steuerung im Benachrichtigungsbereich.“ Google verlangt dazu ein kurzes **Video** (Link, z. B. YouTube „nicht gelistet“), das zeigt: Rezitation starten → App verlassen → Wiedergabe läuft mit Benachrichtigung. |

## 9. Sonstiges in der Console
- **App-Zugriff:** „Alle Funktionen ohne besondere Zugangsdaten verfügbar“ – außer Pro. Für Pro einen Lizenz-Testzugang angeben (Lizenztester, siehe `docs/PLAY_BILLING.md`).
- **Werbung:** Nein.
- **Regierungs-App / Gesundheit / Finanzen:** Nein.
- **News-App:** Nein.
- **Kategorie:** Bildung (alternativ Lifestyle). **Tags:** Religion, Bildung.
- **Kontakt-E-Mail** (Pflicht) und Datenschutz-URL eintragen.
