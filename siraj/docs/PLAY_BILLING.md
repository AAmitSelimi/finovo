# SIRAJ Pro – Google Play Billing

Stand: Dezember 2026. Diese Anleitung beschreibt, was im Code umgesetzt und getestet ist und was in Play Console, Google Cloud und Supabase noch eingerichtet werden muss, bevor echte Käufe möglich sind.

## 1. Ablauf

```
App (Flutter, in_app_purchase 3.3 → Play Billing Library 9.1)
 │ 1. Angebote von "siraj_pro" laden (Preise/Währung live von Google Play)
 │ 2. Kauf im offiziellen Google-Play-Dialog
 │    obfuscatedAccountId = sha256(Supabase-User-ID)
 │ 3. purchaseToken ─────────────► Edge Function play-verify (Supabase, JWT des Nutzers)
 │                                   ├─ purchases.subscriptionsv2.get  (Google Play Developer API)
 │                                   ├─ prüft Paket, Produkt, Konto-Hash, Status, Ablauf
 │                                   ├─ purchases.subscriptions.acknowledge
 │                                   ├─ play_record_subscription()  → Tabelle play_subscriptions
 │ 4. signierte Berechtigung ◄────── └─ Ed25519-signiertes Token (nur der Server hat den Schlüssel)
 │ 5. Signatur prüfen → Pro aktiv; erst dann completePurchase()
 │
Google Play ── Real-time Developer Notifications ──► Pub/Sub ──► Edge Function play-rtdn
                                                           (OIDC-geprüft; lädt den Status neu)
```

- **Zentrale Berechtigung:** Die SQL-Funktion `play_entitlement(uid)` entscheidet allein. Pro gilt bei `ACTIVE`, `IN_GRACE_PERIOD` und `CANCELED`, solange `expiry_time` in der Zukunft liegt, das Abo nicht widerrufen ist und es nicht durch ein neueres Token ersetzt wurde. Alles andere bedeutet kein Pro.
- **App:**
  - Die App vertraut nur einem vom Server signierten Token (`isProProvider`).
  - Ein lokaler Boolean-Wert oder eine vom Gerät gemeldete Kaufantwort schaltet nichts frei.
  - Das Token wird offline höchstens 72 Stunden akzeptiert und nie über das Ende des bezahlten Zeitraums hinaus. Wird es verändert, ist die Signatur ungültig.
- **Konto:**
  - Ein Kauf ist immer an das SIRAJ-Konto gebunden: Ohne Anmeldung gibt es keinen Kauf.
  - Ein Token, das für Konto A gekauft wurde, kann Konto B nicht übernehmen.
  - Nach der Anmeldung auf einem anderen Gerät kommt Pro aus dem Konto, auch ohne Play-Kauf auf diesem Gerät.
- **Free-Funktionen:** Alle bisherigen Funktionen bleiben unverändert kostenlos. Pro schaltet die Funktionen im Menü „Pro-Funktionen“ auf der Pro-Seite frei (Liste in `docs/FEATURE_EXPANSION.md`, Teil H). Pro-Funktionen stehen nur dort und nicht zwischen den kostenlosen Funktionen.

### Dateien

| Bereich | Datei |
|---|---|
| Datenbank, Berechtigungslogik, RLS | `supabase/migrations/20261205000000_play_billing.sql` |
| Serverlogik: Google-API, Status, RTDN, OIDC, Signatur | `supabase/functions/_shared/play.ts` |
| Edge Functions | `supabase/functions/play-verify`, `play-entitlement`, `play-rtdn` |
| Schlüsselpaar erzeugen | `tool/gen_entitlement_keys.mjs` |
| App: Berechtigung | `lib/features/pro/pro_entitlement.dart` |
| App: Kauf, Wiederherstellen | `lib/features/pro/pro_billing.dart` |
| App: Oberfläche | `lib/features/pro/pro_screen.dart`, `learning_stats.dart` |
| Tests | `supabase/tests/billing_db_test.mjs`, `billing_edge_test.mjs`, `test/pro_test.dart` |

## 2. Was automatisch getestet ist

| Test | Inhalt |
|---|---|
| `billing_db_test.mjs` (13 Prüfungen, echtes Postgres über PGlite) | <ul><li>Clients können Pro nicht selbst setzen; keine Schreibrechte, Schreibfunktion nur für service_role</li><li>„ausstehend“ gibt kein Pro</li><li>aktiv → Pro</li><li>fremdes Konto → abgelehnt</li><li>gekündigt → Pro bis zum Ablauf</li><li>Kulanzzeitraum → Pro; Kontosperre → kein Pro; Wiederherstellung → Pro</li><li>Ablaufdatum in der Vergangenheit → nie Pro</li><li>Widerruf/Erstattung → dauerhaft kein Pro</li><li>RTDN allein ordnet den Kauf über den Konto-Hash zu</li><li>Planwechsel ersetzt das alte Token</li><li>DSGVO-Export und Löschen mit dem Konto</li></ul> |
| `billing_edge_test.mjs` (9 Szenarien, echte Serverlogik gegen PGlite, Google durch einen lokalen Fake ersetzt) | <ul><li>Der Fake prüft die Signatur des Service-Account-JWT und den Bearer-Token wie Google</li><li>ausstehend → aktiv per RTDN (inkl. Acknowledge)</li><li>App-Verifikation; Missbrauch (fremdes Konto, gefälschte Sitzung, unbekanntes Token oder Produkt)</li><li>Pub/Sub-Authentifizierung: fehlend, falsche Audience, falsches Konto, abgelaufen, falsch signiert</li><li>Verlängerung, Kündigung, Kulanzzeitraum, Kontosperre, Wiederherstellung, Ablauf</li><li>Erstattung</li><li>Wechsel Monat → Jahr</li><li>Google-Ausfall → Pub/Sub wiederholt die Zustellung</li></ul> |
| `test/pro_test.dart` (27 Tests) | <ul><li>Tokens, die mit dem echten Servercode signiert wurden (`test/fixtures/pro_tokens.json`), werden in Dart geprüft</li><li>Fälschungen, fremde Schlüssel, veraltete Tokens</li><li>Kaufablauf mit Fake-Store: ausstehend, gekauft, abgebrochen, Fehler, fremdes Konto, Netzwerkfehler, manipulierte Client-Antwort</li><li>Wiederherstellen; anderes Gerät</li><li>Screens: kein Server, abgemeldet, Angebote mit Play-Preisen, aktiv, Kontosperre, Pro-Sperre der Statistik</li></ul> |

Die Edge Functions laufen außerdem unter Deno 2.9: Typprüfung (`deno check`), `deno lint` und ein Starttest sind bestanden.

**Nicht automatisch testbar** (Google bietet dafür keine Testumgebung außerhalb von Play): ein echter Kauf über den Google-Play-Dialog, echte RTDN-Zustellung und die echte Google-API. Diese Schritte prüfst du mit der Checkliste in Abschnitt 4 auf einem Gerät.

## 3. Einrichtung

### 3.1 Signaturschlüssel für die Berechtigung

```bash
node tool/gen_entitlement_keys.mjs
# ENTITLEMENT_SIGNING_KEY=...  → nur Supabase (Secret), niemals in die App
# ENTITLEMENT_PUBLIC_KEY=...   → App-Build (--dart-define) und GitHub-Secret
```

### 3.2 Upload-Schlüssel für Google Play

```bash
keytool -genkey -v -keystore upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload
```

- **Lokal:** `android/key.properties` mit folgendem Inhalt anlegen. Die Datei steht in `.gitignore`.
  ```
  storeFile=../upload.jks
  storePassword=…
  keyAlias=upload
  keyPassword=…
  ```
  Der Pfad ist relativ zu `android/app`.
- **CI:** Diese GitHub-Secrets anlegen:
  - `ANDROID_UPLOAD_KEYSTORE_BASE64` (Inhalt: `base64 -w0 upload.jks`)
  - `ANDROID_UPLOAD_STORE_PASSWORD`
  - `ANDROID_UPLOAD_KEY_ALIAS`
  - `ANDROID_UPLOAD_KEY_PASSWORD`

  Danach baut die CI zusätzlich `SIRAJ-aab` (App Bundle für Play Console).
- In Play Console die **Play App Signing** aktiviert lassen.

### 3.3 Play Console

1. App mit Paketname **`app.siraaj.quran`** anlegen und das **Zahlungsprofil** (Händlerkonto) verknüpfen.
2. Unter **Testen → Interner Test** ein mit dem Upload-Schlüssel signiertes AAB hochladen. Erst wenn ein Build mit der Billing-Berechtigung vorliegt, lassen sich Abos anlegen; das Billing-Plugin bringt diese Berechtigung automatisch mit.
3. Unter **Monetarisieren → Produkte → Abos** ein Abo anlegen:
   - **Produkt-ID:** `siraj_pro` (muss exakt so lauten)
   - **Basis-Plan `monthly`:** automatisch verlängernd, Abrechnungszeitraum 1 Monat
   - **Basis-Plan `yearly`:** automatisch verlängernd, Abrechnungszeitraum 1 Jahr
   - **Preise:** Preis festlegen und „Preise für andere Länder übernehmen“. Die App zeigt nur, was Google liefert, und hat keine fest eingetragenen Preise.
   - **Optional:** Angebot, z. B. 7 Tage kostenlos, Berechtigung „Neukunden“. Die App zeigt das Angebot automatisch an, wenn Google den Nutzer als berechtigt meldet.
   - **Kulanzzeitraum und Kontosperre** aktiviert lassen (Standard). Beides wird von App und Server behandelt.
   - Basis-Pläne **aktivieren**.
4. Unter **Einstellungen → Lizenztests** die Gmail-Konten der Tester eintragen; Lizenzantwort `RESPOND_NORMALLY`.
5. Unter **App-Inhalte → Datensicherheit** angeben:
   - „Käufe / Kaufverlauf“: erhoben, an das Konto gebunden, für App-Funktionalität.
   - „Nutzer-IDs“: Konto, unverändert wie bisher.

### 3.4 Google Cloud (Developer API und RTDN)

1. Im Google-Cloud-Projekt, das mit Play Console verknüpft ist, die **Google Play Android Developer API** aktivieren.
2. **Service-Account** für die Verifikation anlegen (z. B. `play-verifier@…`) und einen JSON-Schlüssel erzeugen.
   - Der Schlüssel gehört **nur** in das Supabase-Secret `GOOGLE_PLAY_SERVICE_ACCOUNT`, nie in die App oder ins Repository.
3. In Play Console unter **Nutzer und Berechtigungen** diesen Service-Account einladen.
   - Berechtigungen für die App: „Finanzdaten ansehen“ und „Bestellungen und Abos verwalten“.
   - Bis die Berechtigung greift, kann es bis zu 24 Stunden dauern.
4. Pub/Sub einrichten:
   1. **Topic** `play-rtdn` anlegen.
   2. Dem Konto `google-play-developer-notifications@system.gserviceaccount.com` die Rolle **Pub/Sub-Publisher** auf dieses Topic geben.
   3. Zweiten Service-Account für den Push anlegen, z. B. `rtdn-push@<projekt>.iam.gserviceaccount.com`.
   4. **Push-Abo** auf das Topic anlegen:
      - Endpoint: `https://<PROJEKT>.supabase.co/functions/v1/play-rtdn`
      - **Authentifizierung aktivieren**, mit dem Push-Service-Account
      - Audience: genau die Endpoint-URL
5. In Play Console unter **Monetarisierung einrichten → Echtzeit-Entwicklerbenachrichtigungen** den Topic-Namen `projects/<projekt>/topics/play-rtdn` eintragen und „Alle Benachrichtigungen“ wählen.
6. „Testbenachrichtigung senden“ klicken. Im Log der Function `play-rtdn` erscheint `test notification received`.

### 3.5 Supabase

```bash
supabase link --project-ref <PROJEKT>
supabase db push                       # spielt die Migration 20261205000000_play_billing.sql ein
supabase secrets set \
  GOOGLE_PLAY_SERVICE_ACCOUNT="$(cat play-verifier.json)" \
  ENTITLEMENT_SIGNING_KEY=<aus 3.1> \
  PLAY_PACKAGE_NAME=app.siraaj.quran \
  PLAY_PRODUCT_IDS=siraj_pro \
  RTDN_PUSH_AUDIENCE=https://<PROJEKT>.supabase.co/functions/v1/play-rtdn \
  RTDN_PUSH_SERVICE_ACCOUNT=rtdn-push@<projekt>.iam.gserviceaccount.com
supabase functions deploy play-verify
supabase functions deploy play-entitlement
supabase functions deploy play-rtdn --no-verify-jwt   # Pub/Sub sendet ein Google-OIDC-Token, das die Function selbst prüft
```

### 3.6 App bauen

```bash
flutter build appbundle --release \
  --dart-define=SUPABASE_URL=https://<PROJEKT>.supabase.co \
  --dart-define=SUPABASE_ANON_KEY=<anon key> \
  --dart-define=ENTITLEMENT_PUBLIC_KEY=<aus 3.1>
```

In der CI dieselben Werte als GitHub-Secrets anlegen: `SUPABASE_URL`, `SUPABASE_ANON_KEY` und `ENTITLEMENT_PUBLIC_KEY`. Fehlen sie, zeigt der Pro-Screen ehrlich an, dass Pro in dieser Version nicht verfügbar ist.

## 4. Testkäufe mit Lizenztestern (Checkliste)

**Voraussetzungen:**

- Der Tester ist unter Lizenztests eingetragen und dem internen Test beigetreten (Opt-in-Link).
- Die App ist **über Google Play** installiert. Alternativ geht ein lokaler Build mit gleichem Upload-Schlüssel und gleichem `versionCode`.
- Im Kaufdialog erscheinen die Testzahlungsmethoden. Abos verlängern sich im Test beschleunigt: monatlich alle 5 Minuten, jährlich alle 30 Minuten. Nach 6 Verlängerungen läuft das Abo ab.

| # | Schritt | Erwartet |
|---|---|---|
| 1 | Startseite → SIRAJ Pro (Logo oder Pro-Knopf oben), abgemeldet | Hinweis „Melde dich an …“, keine Kauf-Buttons |
| 2 | Anmelden | Monats- und Jahresabo mit Preisen aus Play; Testangebot, falls angelegt |
| 3 | Abonnieren, „Testkarte, immer genehmigt“ | Google-Dialog; danach „Kauf wird bestätigt …“, dann „Danke! SIRAJ Pro ist jetzt aktiv.“; Status zeigt „Testkauf“; Supabase-Tabelle `play_subscriptions`: `ACTIVE`, `acknowledged = true` |
| 4 | Lernen → Mein Lernplan → Lernstatistik | Statistik sichtbar (vorher gesperrt) |
| 5 | Kauf abbrechen | „Kauf abgebrochen. Es wurde nichts berechnet.“ |
| 6 | „Testkarte, immer abgelehnt“ | Fehlermeldung, kein Pro |
| 7 | „Langsame Testkarte, wird nach einigen Minuten genehmigt“ | Zuerst „Zahlung ausstehend“ und kein Pro; nach Genehmigung per RTDN oder beim nächsten Start: Pro aktiv |
| 8 | 5 Minuten warten | RTDN `RENEWED`; „Verlängert sich am …“ aktualisiert |
| 9 | Abo verwalten → Kündigen | „Gekündigt – Pro bleibt bis … aktiv“; nach Ablauf: kein Pro |
| 10 | App deinstallieren, neu installieren, anmelden | Pro wieder aktiv (aus dem Konto) |
| 11 | Zweites Gerät, gleiches SIRAJ-Konto | Pro aktiv ohne Kauf |
| 12 | „Käufe wiederherstellen“ | „Pro wurde wiederhergestellt.“ bzw. „Kein aktives Pro-Abo gefunden.“ |
| 13 | Anderes SIRAJ-Konto, gleiches Google-Konto, wiederherstellen | „Dieses Abo gehört zu einem anderen SIRAJ-Konto …“, kein Pro |
| 14 | Play Console → Bestellung erstatten **und widerrufen** | RTDN `voidedPurchase` bzw. `REVOKED`; Pro verschwindet beim nächsten Öffnen der App |
| 15 | Zahlungsmethode, die bei der Verlängerung fehlschlägt (Testkarte wechseln) | Kulanzzeitraum: Pro mit Warnung; danach Kontosperre: kein Pro, Button „Abo verwalten“ |
| 16 | Flugmodus | Pro bleibt bis zu 72 Stunden aktiv, mit Hinweis „Offline – zuletzt bestätigt am …“ |

## 5. Richtlinien

- Bezahlt wird ausschließlich über Google Play Billing. Es gibt keine Links zu anderen Bezahlwegen.
- Vor dem Kauf zeigt die App Preis, Zeitraum, Probezeitraum und automatische Verlängerung an, dazu den Hinweis, wie man kündigt. Diese Angaben verlangen die Play-Richtlinien für Abos.
- „Abo verwalten“ öffnet die Abo-Verwaltung von Google Play (Deep Link mit `sku` und `package`).
- Kontolöschung: Der Dialog weist darauf hin, dass ein laufendes Abo dadurch nicht gekündigt wird. Die Abo-Zeilen werden mit dem Konto gelöscht und sind Teil des DSGVO-Exports.
- Play Billing Library 9.1.0 (über `in_app_purchase_android` 0.5.5) erfüllt die aktuelle Mindestversion.

## 6. Bekannte Grenzen

- **Root oder gepatchte App:** Pro-Funktionen laufen lokal (die Statistik nutzt lokale Daten). Auf einem gerooteten Gerät lässt sich jede clientseitige Prüfung umgehen. Die Signatur verhindert nur, dass Pro ohne Eingriff in den App-Code freigeschaltet wird. Die Abo-Daten auf dem Server bleiben in jedem Fall korrekt.
- **Uhrzeit:** Wird die Geräteuhr zurückgestellt, kann das die Offline-Gültigkeit nur im Rahmen von „gültig bis“ verlängern. Beim nächsten Online-Abgleich entscheidet wieder der Server.
- **iOS und Web:** Gekauft werden kann Pro nur in der Android-App. Ein bestehendes Abo gilt nach der Anmeldung auch im Web.
