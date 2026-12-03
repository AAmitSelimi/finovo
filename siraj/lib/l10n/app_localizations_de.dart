// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get appSlogan => 'Dein islamischer Begleiter im Alltag.';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Quran';

  @override
  String get navPrayer => 'Gebet';

  @override
  String get navLearn => 'Lernen';

  @override
  String get navProfile => 'Profil';

  @override
  String get greeting => 'Assalamu Alaikum';

  @override
  String greetingWithName(String name) {
    return 'Assalamu Alaikum, $name';
  }

  @override
  String get greetingSubtitle => 'Möge Allah deinen Tag segnen.';

  @override
  String get settings => 'Einstellungen';

  @override
  String get nextPrayer => 'Nächstes Gebet';

  @override
  String inDuration(String duration) {
    return 'in $duration';
  }

  @override
  String durationHm(int h, int m) {
    return '$h Std. $m Min.';
  }

  @override
  String durationM(int m) {
    return '$m Min.';
  }

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerSunrise => 'Sonnenaufgang';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Ischa';

  @override
  String get setLocationTitle => 'Standort festlegen';

  @override
  String get setLocationBody =>
      'Gebetszeiten werden für deinen Standort berechnet – automatisch oder per Stadtauswahl.';

  @override
  String get setLocationAction => 'Standort wählen';

  @override
  String get quranProgress => 'Quran-Fortschritt';

  @override
  String pageOfTotal(int page, int total) {
    return 'Seite $page von $total';
  }

  @override
  String get quranNotStarted =>
      'Beginne mit dem Lesen – dein Fortschritt wird hier angezeigt.';

  @override
  String get continueReading => 'Weiterlesen';

  @override
  String get startReading => 'Lesen beginnen';

  @override
  String get today => 'Heute';

  @override
  String get ayahOfTheDay => 'Ayat des Tages';

  @override
  String surahRef(String name, int surah, int ayah) {
    return 'Sure $name ($surah:$ayah)';
  }

  @override
  String get shortcutTasbih => 'Tasbih-Zähler';

  @override
  String get shortcutQuran => 'Quran lesen';

  @override
  String get shortcutPrayerTimes => 'Gebetszeiten';

  @override
  String get shortcutQibla => 'Qibla';

  @override
  String get errorLoading => 'Inhalte konnten nicht geladen werden.';

  @override
  String get prayerSettingsTitle => 'Gebetszeiten-Einstellungen';

  @override
  String get asrHanafi => 'Hanafi';

  @override
  String get asrStandard => 'Standard';

  @override
  String get change => 'Ändern';

  @override
  String get previousDay => 'Vorheriger Tag';

  @override
  String get nextDay => 'Nächster Tag';

  @override
  String get prayerTimesNote =>
      'Astronomisch berechnet, offline verfügbar. Zeiten in der Zeitzone dieses Geräts.';

  @override
  String get qiblaTitle => 'Qibla-Richtung';

  @override
  String qiblaBearing(String degrees) {
    return '$degrees° von Norden im Uhrzeigersinn';
  }

  @override
  String distanceToKaaba(String km) {
    return '$km km bis zur Kaaba';
  }

  @override
  String get qiblaHowTo =>
      'Ohne Kompasssensor: Richte die Oberseite deines Geräts nach Norden aus; die Qibla liegt in Richtung der Nadel.';

  @override
  String get currentLocation => 'Aktueller Standort';

  @override
  String get locationErrorService => 'Ortungsdienste sind deaktiviert.';

  @override
  String get locationErrorDenied => 'Standortzugriff wurde nicht erlaubt.';

  @override
  String get locationErrorDeniedForever =>
      'Standortzugriff dauerhaft abgelehnt. Bitte in den Systemeinstellungen erlauben oder eine Stadt wählen.';

  @override
  String get locationErrorUnavailable =>
      'Standort konnte nicht ermittelt werden.';

  @override
  String get manualCoordinates => 'Koordinaten eingeben';

  @override
  String get locationName => 'Name (optional)';

  @override
  String get latitude => 'Breitengrad';

  @override
  String get longitude => 'Längengrad';

  @override
  String get invalidCoordinates =>
      'Ungültige Koordinaten (Breite −90…90, Länge −180…180).';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get save => 'Speichern';

  @override
  String get locationTitle => 'Standort';

  @override
  String get locationPrivacyNote =>
      'Dein Standort wird nur auf diesem Gerät gespeichert und ausschließlich zur Berechnung von Gebetszeiten und Qibla verwendet.';

  @override
  String get useCurrentLocation => 'Aktuellen Standort verwenden';

  @override
  String get searchCity => 'Stadt suchen';

  @override
  String get noResults => 'Keine Treffer';

  @override
  String get calculationMethod => 'Berechnungsmethode';

  @override
  String get calculationMethodNote =>
      'Moscheen in deiner Region nutzen evtl. einen eigenen Kalender. Gleiche die Zeiten bei Bedarf mit den Minuten-Anpassungen an.';

  @override
  String get asrCalculation => 'Asr-Berechnung';

  @override
  String get asrNote =>
      'Standard (Schafiʿi, Maliki, Hanbali): Schattenlänge = 1× Gegenstand. Hanafi: Schattenlänge = 2× Gegenstand (spätere Asr-Zeit).';

  @override
  String get highLatitudeRule => 'Hohe Breitengrade';

  @override
  String get highLatTwilight => 'Dämmerungswinkel (empfohlen)';

  @override
  String get highLatMiddle => 'Mitte der Nacht';

  @override
  String get highLatSeventh => 'Siebtel der Nacht';

  @override
  String get highLatitudeNote =>
      'Im Norden (z. B. Deutschland im Sommer) erreicht die Sonne nicht immer den Winkel für Fajr und Ischa. Diese Regel legt dann eine Ersatzberechnung fest.';

  @override
  String get adjustments => 'Manuelle Anpassung';

  @override
  String get adjustmentsNote =>
      'Verschiebt einzelne Zeiten um bis zu ±30 Minuten, z. B. um sie an deine Moschee anzupassen.';

  @override
  String get hijriAdjustment => 'Hidschri-Datum anpassen';

  @override
  String get daysShort => 'T.';

  @override
  String get minutesShort => 'Min.';

  @override
  String get decrease => 'Verringern';

  @override
  String get increase => 'Erhöhen';

  @override
  String get methodMwl => 'Muslimische Weltliga';

  @override
  String get methodTurkey => 'Diyanet (Türkei)';

  @override
  String get methodEgypt => 'Ägyptische Vermessungsbehörde';

  @override
  String get methodKarachi => 'Universität Karachi';

  @override
  String get methodUmmAlQura => 'Umm al-Qura (Mekka)';

  @override
  String get methodIsna => 'ISNA (Nordamerika)';

  @override
  String get methodMoonsighting => 'Moonsighting Committee';

  @override
  String get methodDubai => 'Dubai';

  @override
  String get methodKuwait => 'Kuwait';

  @override
  String get methodQatar => 'Katar';

  @override
  String get methodSingapore => 'Singapur (MUIS)';

  @override
  String get surahs => 'Suren';

  @override
  String get juz => 'Juz';

  @override
  String get bookmarks => 'Lesezeichen';

  @override
  String get searchSurah => 'Sure suchen (Name oder Nummer)';

  @override
  String juzNumber(int n) {
    return 'Juz $n';
  }

  @override
  String startsAt(String surah, String ref) {
    return 'Beginnt bei $surah $ref';
  }

  @override
  String get noBookmarks => 'Noch keine Lesezeichen';

  @override
  String get noBookmarksBody =>
      'Tippe beim Lesen auf das Lesezeichen-Symbol eines Verses.';

  @override
  String get meccan => 'mekkanisch';

  @override
  String get medinan => 'medinensisch';

  @override
  String ayahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Verse',
      one: '1 Vers',
    );
    return '$_temp0';
  }

  @override
  String get readerSettings => 'Leseeinstellungen';

  @override
  String get previousSurah => 'Vorherige Sure';

  @override
  String get nextSurah => 'Nächste Sure';

  @override
  String get sajda => 'Niederwerfung (Sadschda)';

  @override
  String get addBookmark => 'Lesezeichen setzen';

  @override
  String get removeBookmark => 'Lesezeichen entfernen';

  @override
  String get arabicFontSize => 'Arabische Schriftgröße';

  @override
  String get showTransliteration => 'Umschrift anzeigen';

  @override
  String get translation => 'Übersetzung';

  @override
  String get translationAuto => 'Wie App-Sprache';

  @override
  String get translationNone => 'Keine Übersetzung';

  @override
  String get targetReached => 'Ziel erreicht – möge Allah es annehmen.';

  @override
  String get resetCounterTitle => 'Zähler zurücksetzen?';

  @override
  String get resetCounterBody =>
      'Die aktuelle Sitzung wird im Verlauf gespeichert und der Zähler auf 0 gesetzt.';

  @override
  String get reset => 'Zurücksetzen';

  @override
  String get target => 'Ziel';

  @override
  String get noTarget => 'Ohne Ziel';

  @override
  String get customTarget => 'Eigenes Ziel';

  @override
  String targetValue(int n) {
    return 'Ziel: $n';
  }

  @override
  String get tasbihTitle => 'Tasbih';

  @override
  String tasbihTapLabel(int count) {
    return 'Zählen, aktuell $count';
  }

  @override
  String get vibration => 'Vibration';

  @override
  String get last7Days => 'Letzte 7 Tage';

  @override
  String get sessionHistory => 'Verlauf';

  @override
  String get clear => 'Leeren';

  @override
  String get noSessions => 'Noch keine abgeschlossenen Sitzungen.';

  @override
  String get tasbihSourceNote =>
      'Nach jedem Gebet je 33× Subḥāna-llāh, Al-ḥamdu li-llāh und Allāhu akbar – überliefert u. a. in Sahih Muslim 597.';

  @override
  String get dhikrSubhanallah => 'Gepriesen sei Allah.';

  @override
  String get dhikrAlhamdulillah => 'Alles Lob gebührt Allah.';

  @override
  String get dhikrAllahuakbar => 'Allah ist größer.';

  @override
  String get dhikrLailahaillallah => 'Es gibt keinen Gott außer Allah.';

  @override
  String get dhikrAstaghfirullah => 'Ich bitte Allah um Vergebung.';

  @override
  String get dhikrSubhanallahWabihamdihi =>
      'Gepriesen sei Allah, und Ihm gebührt das Lob.';

  @override
  String get dhikrLahawla =>
      'Es gibt keine Macht und keine Kraft außer durch Allah.';

  @override
  String get dhikrSalawat => 'O Allah, segne Muhammad.';

  @override
  String get available => 'Verfügbar';

  @override
  String get inPreparation => 'In Vorbereitung';

  @override
  String get inPreparationNote =>
      'Diese Module werden mit geprüften Quellen erstellt und erscheinen, sobald sie fertig sind.';

  @override
  String phase(int n) {
    return 'Phase $n';
  }

  @override
  String get moduleWudu => 'Wudu (Waschung)';

  @override
  String get moduleLearnPrayer => 'Beten lernen';

  @override
  String get moduleDuas => 'Duas & Dhikr';

  @override
  String get moduleIslamBasics => 'Islam lernen';

  @override
  String get moduleRamadan => 'Ramadan-Center';

  @override
  String get moduleChildren => 'Kinder-Modus';

  @override
  String get moduleAi => 'SIRAJ AI';

  @override
  String get themeNatural => 'Natural';

  @override
  String get themeNight => 'Nacht';

  @override
  String get themeHeritage => 'Heritage';

  @override
  String get themeNaturalDesc =>
      'Elfenbein, Salbeigrün und Terrakotta – hell und ruhig.';

  @override
  String get themeNightDesc =>
      'Nachtblau, Lavendel und Silber – angenehm zum Lesen bei Nacht.';

  @override
  String get themeHeritageDesc =>
      'Sand, Olivgrün, Erdbraun und mattes Gold – traditionell.';

  @override
  String get appearance => 'Design';

  @override
  String get autoTheme => 'Automatischer Wechsel';

  @override
  String get autoThemeOff => 'Aus';

  @override
  String get autoThemeSystem => 'Mit Systemeinstellung';

  @override
  String get autoThemeSystemDesc =>
      'Nacht-Design, wenn das Gerät im Dunkelmodus ist.';

  @override
  String get autoThemePrayer => 'Nach Gebetszeiten';

  @override
  String get autoThemePrayerDesc =>
      'Nacht-Design von Maghrib bis Sonnenaufgang.';

  @override
  String get autoThemePrayerNeedsLocation =>
      'Benötigt einen Standort für Gebetszeiten.';

  @override
  String get autoThemeNote =>
      'Außerhalb der Nachtzeit bleibt dein gewähltes Design aktiv.';

  @override
  String get yourName => 'Dein Name';

  @override
  String get yourNameHint => 'Wie sollen wir dich begrüßen?';

  @override
  String get addYourName => 'Namen hinzufügen';

  @override
  String get localProfileNote => 'Lokal auf diesem Gerät gespeichert';

  @override
  String get cloudAccountNotConnected =>
      'Cloud-Konto & Synchronisierung: Das Supabase-Backend ist noch nicht verbunden (Phase 8). Alle Daten bleiben bis dahin auf diesem Gerät.';

  @override
  String get language => 'Sprache';

  @override
  String get systemLanguage => 'Gerätesprache';

  @override
  String get notSet => 'Nicht festgelegt';

  @override
  String get customizeHome => 'Startseite anpassen';

  @override
  String get privacyAndData => 'Datenschutz & Daten';

  @override
  String get privacySubtitle => 'Export und Löschung deiner Daten';

  @override
  String get sourcesTitle => 'Quellen & Lizenzen';

  @override
  String get sourcesSubtitle => 'Herkunft aller religiösen Inhalte';

  @override
  String get hijriAndGregorian => 'Hidschri- & gregorianisches Datum';

  @override
  String get shortcuts => 'Schnellzugriffe';

  @override
  String get exportData => 'Daten exportieren';

  @override
  String get exportDataDesc =>
      'Alle gespeicherten Daten als JSON (DSGVO Art. 20)';

  @override
  String get deleteAllData => 'Alle Daten löschen';

  @override
  String get deleteAllDataDesc =>
      'Entfernt alle SIRAJ-Daten von diesem Gerät (DSGVO Art. 17)';

  @override
  String get deleteAllDataBody =>
      'Name, Standort, Einstellungen, Lesezeichen, Lesefortschritt und Tasbih-Verlauf werden unwiderruflich gelöscht.';

  @override
  String get delete => 'Löschen';

  @override
  String get dataDeleted => 'Alle Daten wurden gelöscht.';

  @override
  String get close => 'Schließen';

  @override
  String get copy => 'Kopieren';

  @override
  String get copied => 'In die Zwischenablage kopiert';

  @override
  String get privacyLocalTitle => 'Deine Daten bleiben auf deinem Gerät';

  @override
  String get privacyLocalBody =>
      'SIRAJ speichert Name, Einstellungen, Standort, Lesefortschritt, Lesezeichen und Tasbih-Statistiken nur lokal. Es gibt kein Tracking und keine Werbung. Deine religiöse Aktivität wird niemals öffentlich angezeigt.';

  @override
  String get sourcesIntro =>
      'SIRAJ zeigt religiöse Inhalte nur aus nachvollziehbaren Quellen. Der Qurantext wird niemals durch KI erzeugt oder verändert.';

  @override
  String get quranText => 'Qurantext & Übersetzungen';

  @override
  String get transliteration => 'Umschrift';

  @override
  String get quranIntegrityNote =>
      'Alle Quran-Dateien sind mit SHA-256-Prüfsummen versiegelt; automatisierte Tests verhindern jede Veränderung.';

  @override
  String get otherSources => 'Weitere Quellen';

  @override
  String get prayerTimes => 'Gebetszeiten';

  @override
  String get hijriCalendar => 'Hidschri-Kalender';

  @override
  String get religiousDisclaimer =>
      'Übersetzungen geben die Bedeutung wieder und ersetzen nicht den arabischen Originaltext. Bei Fragen zu religiösen Urteilen wende dich an qualifizierte Gelehrte.';

  @override
  String get addFavorite => 'Zu Favoriten';

  @override
  String get removeFavorite => 'Aus Favoriten entfernen';

  @override
  String get favorites => 'Favoriten';

  @override
  String get noFavorites => 'Noch keine Favoriten';

  @override
  String get noFavoritesBody =>
      'Tippe auf das Herz bei einem Dua, um es hier zu speichern.';

  @override
  String get duasTitle => 'Duas & Dhikr';

  @override
  String duaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Duas',
      one: '1 Dua',
    );
    return '$_temp0';
  }

  @override
  String repeatCounter(int count, int total) {
    return '$count / $total';
  }

  @override
  String get resetCounter => 'Zähler zurücksetzen';

  @override
  String get meaningDraft =>
      'Bedeutung (SIRAJ-Übertragung, Prüfung ausstehend)';

  @override
  String get hadithEnglishSource =>
      'Hadith-Übersetzung (Englisch, aus der Quelle)';

  @override
  String hadithBookRef(int book, int hadith) {
    return 'Buch $book, Hadith $hadith';
  }

  @override
  String get hadithSourceNote =>
      'Arabischer Text und englische Übersetzung unverändert aus hadith-api (fawazahmed0, gemeinfrei).';

  @override
  String get reviewPending => 'Gelehrtenprüfung ausstehend';

  @override
  String get reviewPendingBody =>
      'Erklärungen, Umschriften und Bedeutungsübertragungen stammen vom SIRAJ-Team und werden noch von qualifizierten Gelehrten geprüft. Quran- und Hadithtexte selbst sind unverändert aus den angegebenen Quellen.';

  @override
  String get contentFallbackNote =>
      'Dieser Text liegt noch nicht in deiner Sprache vor.';

  @override
  String get contentLoadError => 'Inhalt konnte nicht geladen werden';

  @override
  String get contentReviewFooter =>
      'Alle Lerninhalte nennen ihre Quellen. Erklärungen des SIRAJ-Teams sind bis zur Gelehrtenprüfung gekennzeichnet.';

  @override
  String get openInQuran => 'Im Quran öffnen';

  @override
  String get beginnerMode => 'Anfängermodus';

  @override
  String get beginnerModeDesc =>
      'Zeigt Umschrift und Bedeutung unter dem arabischen Text';

  @override
  String get steps => 'Schritte';

  @override
  String stepsDone(int done, int total) {
    return '$done von $total';
  }

  @override
  String markStepDone(int n) {
    return 'Schritt $n erledigt';
  }

  @override
  String get madhabDifferences => 'Unterschiede der Rechtsschulen';

  @override
  String get madhabNote =>
      'Alle genannten Ansichten sind anerkannte Positionen. Folge der Rechtsschule deiner Gemeinde oder frage einen Gelehrten.';

  @override
  String get postureIllustration => 'Abbildung der Gebetshaltung';

  @override
  String get sectionSalah => 'Beten lernen';

  @override
  String get sectionBasics => 'Grundlagen des Islam';

  @override
  String get nawawiTitle => '40 Hadithe an-Nawawi';

  @override
  String get nawawiIntro =>
      'Die vollständige Sammlung des Imam an-Nawawi – arabischer Text und englische Übersetzung unverändert aus der Quelle.';

  @override
  String get prophetsTitle => 'Propheten im Quran';

  @override
  String get prophetsIntro =>
      'Die 25 im Quran namentlich genannten Propheten. Tippe auf einen Namen, um einen Vers zu lesen, der ihn erwähnt.';

  @override
  String get ramadanCenter => 'Ramadan-Zentrum';

  @override
  String ramadanDayOf(int day, int total) {
    return 'Tag $day von $total';
  }

  @override
  String ramadanStartsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Beginnt in $days Tagen',
      one: 'Beginnt in 1 Tag',
      zero: 'Beginnt heute Abend',
    );
    return '$_temp0';
  }

  @override
  String eidAlFitrOn(String date) {
    return 'Eid al-Fitr: $date';
  }

  @override
  String get ramadanDateNote =>
      'Berechnet nach Umm al-Qura. Der Beginn nach Mondsichtung kann um einen Tag abweichen – anpassbar unter Gebet → Einstellungen.';

  @override
  String get ramadanNeedsLocation =>
      'Standort festlegen, um Sahur- und Iftar-Zeiten zu sehen';

  @override
  String get suhoorEnds => 'Sahur endet (Fajr)';

  @override
  String get iftar => 'Iftar (Maghrib)';

  @override
  String get suhoorShort => 'Sahur';

  @override
  String get iftarShort => 'Iftar';

  @override
  String get fastingTracker => 'Fasten-Tracker';

  @override
  String get fastsKept => 'gefastet';

  @override
  String get fastsMissed => 'versäumt';

  @override
  String get qadaOutstanding => 'nachzuholen';

  @override
  String qadaMadeUp(int count) {
    return 'Nachgeholt: $count';
  }

  @override
  String get qadaAdd => '+1 nachgeholt';

  @override
  String get undo => 'Rückgängig';

  @override
  String get fastStatusFasted => 'Gefastet';

  @override
  String get fastStatusMissed => 'Versäumt';

  @override
  String get fastStatusExcused => 'Befreit (Krankheit, Reise …)';

  @override
  String get quranPlan => 'Quran-Plan: 30 Juz';

  @override
  String quranPlanDesc(int count) {
    return 'Ein Juz pro Tag – $count von 30 gelesen';
  }

  @override
  String get readNextJuz => 'Nächsten Juz lesen';

  @override
  String get dailyGoals => 'Tagesziele';

  @override
  String get addGoal => 'Ziel hinzufügen';

  @override
  String get goalHint => 'z. B. Tarawih beten';

  @override
  String get noGoals =>
      'Lege eigene Ziele für jeden Tag an – nur für dich sichtbar.';

  @override
  String get ramadanDuas => 'Duas im Ramadan';

  @override
  String get lessonFasting => 'Das Fasten – Grundlagen';

  @override
  String get eidInfo => 'Eid & Zakat al-Fitr';

  @override
  String get privateDataNote =>
      'Deine Fasten- und Zieldaten bleiben privat auf diesem Gerät.';

  @override
  String get zakatCalculator => 'Zakat-Rechner';

  @override
  String get zakatIntro =>
      'Berechnet 2,5 % auf zakatpflichtiges Vermögen, das ein Mondjahr lang den Nisab erreicht hat. Eingaben werden nicht gespeichert.';

  @override
  String get zakatPrices => 'Tagespreise (deine Währung)';

  @override
  String get zakatGoldPrice => 'Goldpreis pro Gramm';

  @override
  String get zakatSilverPrice => 'Silberpreis pro Gramm';

  @override
  String get zakatAssets => 'Vermögen';

  @override
  String get zakatCash => 'Bargeld & Guthaben';

  @override
  String get zakatGoldGrams => 'Gold';

  @override
  String get zakatSilverGrams => 'Silber';

  @override
  String get zakatTrade => 'Handelsware';

  @override
  String get zakatReceivables => 'Sichere Forderungen';

  @override
  String get zakatDebts => 'Fällige Schulden';

  @override
  String get nisabGold => 'Nisab Gold (85 g)';

  @override
  String get nisabSilver => 'Nisab Silber (595 g)';

  @override
  String get nisabGoldValue => 'Nisab (Gold)';

  @override
  String get nisabSilverValue => 'Nisab (Silber)';

  @override
  String get zakatNetAssets => 'Zakatpflichtiges Nettovermögen';

  @override
  String get zakatDue => 'Zakat (2,5 %)';

  @override
  String get zakatNotDue =>
      'Der Nisab ist nicht erreicht – keine Zakat fällig.';

  @override
  String get zakatEnterPrice =>
      'Bitte den aktuellen Preis des gewählten Metalls eingeben.';

  @override
  String get zakatDisclaimer =>
      'Hilfsmittel zur Orientierung. Für Sonderfälle (Unternehmen, Renten, Immobilien) frage einen Gelehrten.';

  @override
  String get zakatLearnMore => 'Mehr zur Zakat';

  @override
  String get kidsAlphabet => 'Arabisches Alphabet';

  @override
  String get kidsSurahs => 'Kurze Suren';

  @override
  String get kidsDuas => 'Kleine Duas';

  @override
  String get kidsQuiz => 'Quiz';

  @override
  String kidsLearnedOf(int done, int total) {
    return '$done von $total gelernt';
  }

  @override
  String kidsBestScore(int score) {
    return 'Bestes Ergebnis: $score';
  }

  @override
  String kidsStars(int count) {
    return 'Du hast $count Sterne gesammelt!';
  }

  @override
  String get kidsEnterDesc => 'Kindgerechte Oberfläche mit Eltern-PIN';

  @override
  String get kidsExit => 'Kindermodus verlassen';

  @override
  String get kidsLearned => 'Gelernt!';

  @override
  String get kidsMarkLearned => 'Ich kann es!';

  @override
  String kidsStatsParents(int count, int best) {
    return 'Quiz gespielt: $count · Bestes Ergebnis: $best';
  }

  @override
  String get letterForms => 'Formen: allein · Anfang · Mitte · Ende';

  @override
  String get letterFormsLegend => 'von rechts nach links';

  @override
  String get quizWhichLetter => 'Wie heißt dieser Buchstabe?';

  @override
  String get quizWhichProphet => 'Welcher Prophet ist das?';

  @override
  String quizAyahCount(String surah) {
    return 'Wie viele Verse hat die Sure $surah?';
  }

  @override
  String quizResult(int score, int total) {
    return '$score von $total richtig!';
  }

  @override
  String get quizAgain => 'Nochmal spielen';

  @override
  String get next => 'Weiter';

  @override
  String get ok => 'OK';

  @override
  String get parentControls => 'Eltern-Bereich';

  @override
  String get parentControlsDesc =>
      'Mit einer PIN kann der Kindermodus nur von Eltern verlassen werden. Die PIN wird nur verschlüsselt (gehasht) auf diesem Gerät gespeichert.';

  @override
  String get parentPin => 'Eltern-PIN';

  @override
  String get pinHint => '4–6 Ziffern';

  @override
  String get newPin => 'Neue PIN';

  @override
  String get setPin => 'PIN festlegen';

  @override
  String get changePin => 'PIN ändern';

  @override
  String get removePin => 'PIN entfernen';

  @override
  String get pinInvalid => 'Die PIN muss aus 4–6 Ziffern bestehen.';

  @override
  String get pinSaved => 'PIN gespeichert';

  @override
  String get wrongPin => 'Falsche PIN';

  @override
  String get resetKidsProgress => 'Fortschritt des Kindes zurücksetzen';

  @override
  String get aiIntro =>
      'SIRAJ KI antwortet ausschließlich mit Stellen aus der SIRAJ-Wissensbasis (Quran, Hadith, Lektionen) und nennt immer die Quelle. Quran- und Hadithtexte sind unverändert aus den Quellen; Erklärungen des SIRAJ-Teams sind bis zur Gelehrtenprüfung gekennzeichnet. Sie erzeugt keine eigenen religiösen Aussagen und ersetzt keine Fatwa. Deine Fragen werden nicht gespeichert.';

  @override
  String get aiHint => 'Frage stellen, z. B. „Wie mache ich Wudu?“';

  @override
  String get aiLoading => 'Wissensbasis wird geladen …';

  @override
  String get aiAsk => 'Fragen';

  @override
  String get aiSample1 => 'Wudu';

  @override
  String get aiSample2 => 'Fasten Ramadan';

  @override
  String get aiSample3 => 'Dua vor dem Schlafen';

  @override
  String get aiNoAnswer =>
      'Dazu finde ich keine verlässliche Stelle in der SIRAJ-Wissensbasis. Ich möchte nichts erfinden – bitte frage einen qualifizierten Gelehrten oder formuliere die Frage anders.';

  @override
  String get aiFoundSources => 'Passende Stellen mit Quellenangabe:';

  @override
  String get aiDifferences =>
      'Zu diesem Thema gibt es unterschiedliche Ansichten der Rechtsschulen – siehe die Lektion.';

  @override
  String get aiDisclaimer =>
      'Keine Fatwa. Bei persönlichen Fragen wende dich an einen Gelehrten.';

  @override
  String get qiblaAligned => 'Du schaust zur Qibla';

  @override
  String qiblaTurn(int degrees, String direction) {
    return '$degrees° nach $direction drehen';
  }

  @override
  String get directionLeft => 'links';

  @override
  String get directionRight => 'rechts';

  @override
  String get compassUnavailable =>
      'Auf diesem Gerät ist kein Kompasssensor verfügbar. Die Richtung wird als Winkel von Norden angezeigt.';

  @override
  String get compassCalibrate =>
      'Kompass ungenau: Bewege dein Gerät einige Male in Form einer Acht und halte Abstand zu Metall und Magneten.';

  @override
  String get compassHowTo =>
      'Halte das Gerät flach. Drehe dich, bis die Nadel oben auf die Markierung zeigt. Kompasssensoren zeigen magnetisch Nord; die Abweichung beträgt in Mitteleuropa nur wenige Grad.';

  @override
  String get notificationsTitle => 'Gebetserinnerungen';

  @override
  String get notificationsEnable => 'Erinnerungen aktivieren';

  @override
  String get notificationsEnableDesc =>
      'Werden auf dem Gerät für die nächsten 7 Tage geplant – ohne Server.';

  @override
  String get notificationsDenied =>
      'Benachrichtigungen wurden nicht erlaubt. Du kannst sie in den Systemeinstellungen freigeben.';

  @override
  String get notificationsUnsupported =>
      'Gebetserinnerungen sind in der Android- und iOS-App verfügbar, nicht im Browser.';

  @override
  String get notificationsNote =>
      'Es wird der Systemton verwendet. Ein Adhan-Ton wird ergänzt, sobald eine lizenzierte Aufnahme vorliegt. Die Zeiten folgen deinen Berechnungseinstellungen.';

  @override
  String get reminderNone => 'Nur zur Gebetszeit';

  @override
  String reminderBefore(int minutes) {
    return 'Zusätzlich $minutes Min. vorher';
  }

  @override
  String get soundOn => 'Ton an';

  @override
  String get soundOff => 'Lautlos';

  @override
  String notifPrayerBody(String prayer, String place) {
    return 'Zeit für $prayer in $place';
  }

  @override
  String notifReminderBody(String prayer, int minutes) {
    return '$prayer in $minutes Minuten';
  }

  @override
  String get playSurah => 'Rezitation abspielen';

  @override
  String get playFromHere => 'Ab hier abspielen';

  @override
  String get recitation => 'Rezitation (Audio)';

  @override
  String get playbackSpeed => 'Geschwindigkeit';

  @override
  String get repeatAyah => 'Jeden Vers wiederholen';

  @override
  String get audioSourceNote =>
      'Audio wird von EveryAyah.com gestreamt (Internet nötig) und läuft im Hintergrund weiter.';

  @override
  String get audioError =>
      'Audio konnte nicht geladen werden – Internetverbindung prüfen.';

  @override
  String get play => 'Abspielen';

  @override
  String get pause => 'Pause';

  @override
  String get stop => 'Stopp';

  @override
  String get saved => 'Gemerkt';

  @override
  String get fullTextSearch => 'Volltextsuche';

  @override
  String get fullTextSearchHint => 'Wort, Arabisch oder z. B. 2:255';

  @override
  String get fullTextSearchDesc =>
      'Durchsucht arabischen Text (ohne Vokalzeichen), Übersetzung und Umschrift. Mindestens 3 Zeichen.';

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Treffer',
      one: '1 Treffer',
      zero: 'Keine Treffer',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteAyahs =>
      'Markiere Verse mit dem Herz, um sie hier zu sammeln.';

  @override
  String get accountTitle => 'Konto & Synchronisierung';

  @override
  String get accountNotConfigured =>
      'Diese App-Version wurde ohne Cloud-Backend gebaut. Anmeldung und Synchronisierung sind deshalb nicht verfügbar – alle Daten bleiben auf diesem Gerät. Export und Löschen findest du unter „Datenschutz & Daten“.';

  @override
  String get accountSignedOutBody =>
      'Mit einem Konto kannst du Lesezeichen, Favoriten, Tasbih-Verlauf und Einstellungen zwischen Geräten synchronisieren. Ohne Konto funktioniert SIRAJ vollständig offline.';

  @override
  String get email => 'E-Mail';

  @override
  String get password => 'Passwort';

  @override
  String get signIn => 'Anmelden';

  @override
  String get signUp => 'Konto erstellen';

  @override
  String get signOut => 'Abmelden';

  @override
  String get invalidEmail => 'Bitte gib eine gültige E-Mail-Adresse ein';

  @override
  String get passwordTooShort => 'Mindestens 8 Zeichen';

  @override
  String get signUpConfirm =>
      'Fast geschafft: Bitte bestätige deine E-Mail-Adresse über den zugeschickten Link und melde dich dann an.';

  @override
  String signedInAs(String email) {
    return 'Angemeldet als $email';
  }

  @override
  String get syncNow => 'Jetzt synchronisieren';

  @override
  String syncDone(int bookmarks, int favorites, int tasbih) {
    return 'Synchronisiert: $bookmarks Lesezeichen, $favorites Favoriten, $tasbih Tasbih-Einträge';
  }

  @override
  String actionFailed(String error) {
    return 'Fehlgeschlagen: $error';
  }

  @override
  String get syncScopeNote =>
      'Synchronisiert werden Lesezeichen, Lesefortschritt, Favoriten (Ayat & Duas), Tasbih-Verlauf sowie Gebets- und App-Einstellungen. Standort nur auf ca. 100 m gerundet. Ramadan-Tagebuch, Lernfortschritt und Kinder-Modus bleiben auf dem Gerät.';

  @override
  String get exportCloudData => 'Cloud-Daten exportieren';

  @override
  String get deleteAccount => 'Konto löschen';

  @override
  String get deleteAccountBody =>
      'Dein Konto und alle in der Cloud gespeicherten Daten werden endgültig gelöscht. Daten auf diesem Gerät bleiben erhalten (löschbar unter „Datenschutz & Daten“).';

  @override
  String get accountDeleted => 'Konto gelöscht';

  @override
  String get accountOffline => 'Nur auf diesem Gerät';

  @override
  String get accountSignedOut => 'Nicht angemeldet';

  @override
  String get readingProgress => 'Lesefortschritt';

  @override
  String get yourReadingProgress => 'Dein Lesefortschritt';

  @override
  String juzOfTotal(int juz) {
    return 'Juz $juz von 30';
  }

  @override
  String get duasSubtitle => 'Tägliche Bittgebete und Gedenkformeln';

  @override
  String get islamicCalendar => 'Islamischer Kalender';

  @override
  String importantDays(int year) {
    return 'Wichtige Tage $year AH';
  }

  @override
  String get islamicNewYear => 'Islamisches Neujahr (1. Muharram)';

  @override
  String get dayOfAshura => 'ʿAschura (10. Muharram)';

  @override
  String get ramadanBegins => 'Beginn des Ramadan (1. Ramadan)';

  @override
  String get eidAlFitr => 'Eid al-Fitr (1. Schawwal)';

  @override
  String get dayOfArafah => 'Tag von ʿArafa (9. Dhu al-Hiddscha)';

  @override
  String get eidAlAdha => 'Eid al-Adha (10. Dhu al-Hiddscha)';

  @override
  String get shareAyah => 'Ayat teilen';

  @override
  String get shareAsImage => 'Als Bild teilen';

  @override
  String get shareAsText => 'Als Text teilen';

  @override
  String get backgroundColor => 'Hintergrundfarbe';

  @override
  String get bgEmerald => 'Smaragd';

  @override
  String get bgNight => 'Nachtblau';

  @override
  String get bgViolet => 'Violett';

  @override
  String get bgOlive => 'Olive';

  @override
  String get bgTerracotta => 'Terrakotta';

  @override
  String get bgSand => 'Sand';

  @override
  String get bgCream => 'Creme';

  @override
  String get bgBlack => 'Schwarz';

  @override
  String get ayahTools => 'Mehr zu diesem Vers';

  @override
  String ayahToolsTitle(String key) {
    return 'Vers $key';
  }

  @override
  String get personalNote => 'Persönliche Notiz';

  @override
  String get notePrivateHint =>
      'Nur auf diesem Gerät gespeichert. Wird nie geteilt oder synchronisiert; im Datenexport enthalten.';

  @override
  String get noteHint => 'Deine Gedanken zu diesem Vers …';

  @override
  String get noteSaved => 'Gespeichert';

  @override
  String get myNotes => 'Meine Notizen';

  @override
  String get compareTranslations => 'Übersetzungen';

  @override
  String get similarVerses => 'Ähnliche Verse';

  @override
  String get similarVersesNone =>
      'Zu diesem Vers gibt es keinen fast gleichlautenden Vers.';

  @override
  String get similarVersesNote =>
      'Automatisch aus dem geprüften Quran-Text ermittelt. Markiert sind die Wörter, die sich unterscheiden – hilfreich beim Auswendiglernen.';

  @override
  String get openVerse => 'Öffnen';

  @override
  String get hifzTitle => 'Hifz – Auswendiglernen';

  @override
  String get hifzIntro =>
      'Wähle die Verse, die du auswendig lernst. SIRAJ plant die Wiederholungen, spielt die Rezitation in Schleife ab und testet dich – alles auf deinem Gerät.';

  @override
  String get hifzCardEmpty => 'Lernplan für dein Auswendiglernen anlegen';

  @override
  String get hifzEmpty =>
      'Füge zuerst einen Abschnitt hinzu, den du auswendig lernst.';

  @override
  String get hifzAdd => 'Abschnitt hinzufügen';

  @override
  String get hifzRanges => 'Meine Abschnitte';

  @override
  String get hifzSurah => 'Sure';

  @override
  String get hifzFrom => 'Von Vers';

  @override
  String get hifzTo => 'Bis Vers';

  @override
  String get hifzInvalidRange => 'Bitte einen gültigen Versbereich eingeben.';

  @override
  String hifzDue(int count) {
    return 'Heute fällig: $count Verse';
  }

  @override
  String get hifzNothingDue => 'Heute ist keine Wiederholung fällig.';

  @override
  String get hifzStartReview => 'Wiederholen';

  @override
  String get hifzStartTest => 'Test';

  @override
  String hifzStrong(int strong, int total) {
    return '$strong von $total Versen gefestigt';
  }

  @override
  String get hifzListen => 'Anhören (3× pro Vers)';

  @override
  String get hifzRemove => 'Abschnitt entfernen';

  @override
  String get hifzScheduleNote =>
      'Wiederholungen folgen dem Prinzip der verteilten Wiederholung: Verse, die du sicher kannst, kommen seltener, schwache Verse öfter. Ein Vers gilt als gefestigt, wenn er drei Wochen Abstand übersteht.';

  @override
  String get hifzRecallPrompt =>
      'Sage den Vers auswendig auf und decke ihn dann auf.';

  @override
  String get hifzPrevious => 'Vorheriger Vers';

  @override
  String get hifzSurahStart => 'Anfang der Sure';

  @override
  String get hifzReveal => 'Aufdecken';

  @override
  String get recallAgain => 'Nochmal';

  @override
  String get recallHard => 'Schwer';

  @override
  String get recallGood => 'Gut';

  @override
  String get recallEasy => 'Leicht';

  @override
  String hifzSessionDone(int count) {
    return 'Geschafft – $count Wiederholungen heute.';
  }

  @override
  String get hifzQuestionNext => 'Welcher Vers kommt als Nächstes?';

  @override
  String get hifzQuestionSurah => 'Aus welcher Sure ist dieser Vers?';

  @override
  String get hifzQuestionWord => 'Welches Wort fehlt?';

  @override
  String get hifzCorrect => 'Richtig!';

  @override
  String get hifzWrong => 'Nicht ganz – die richtige Antwort ist markiert.';

  @override
  String hifzScore(int score, int total) {
    return 'Ergebnis: $score von $total';
  }

  @override
  String get quizRestart => 'Neuer Test';

  @override
  String get tomorrow => 'Morgen';

  @override
  String get sunset => 'Sonnenuntergang';

  @override
  String get endWarningOff => 'Keine Warnung vor Ende der Gebetszeit';

  @override
  String endWarningBefore(int minutes, String end) {
    return 'Warnung $minutes Min. vor Ende ($end)';
  }

  @override
  String notifEndBody(String prayer, String time) {
    return 'Die Zeit für $prayer endet um $time. Falls du noch nicht gebetet hast: jetzt ist die Gelegenheit.';
  }

  @override
  String get sunQiblaTitle => 'Qibla mit der Sonne finden';

  @override
  String get sunQiblaDesc =>
      'Ohne Kompass: Zu diesen Zeiten steht die Sonne an deinem Ort genau in Richtung Qibla oder genau gegenüber. Berechnet aus dem Sonnenstand – unabhängig vom Handy-Kompass.';

  @override
  String get sunQiblaNone =>
      'Heute und morgen steht die Sonne an deinem Ort nicht hoch genug in Qibla-Richtung.';

  @override
  String get sunQiblaFacing => 'Blicke zur Sonne – das ist die Qibla.';

  @override
  String get sunQiblaShadow =>
      'Die Sonne steht genau hinter der Qibla-Richtung: Der Schatten eines senkrechten Stabs zeigt zur Qibla.';

  @override
  String get prayerLogTitle => 'Gebets-Tagebuch';

  @override
  String get prayerLogDesc =>
      'Privat festhalten, wie du gebetet hast – mit Qada-Zähler';

  @override
  String get prayerLogPrivacy =>
      'Nur für dich: wird nur auf diesem Gerät gespeichert, nie geteilt, verglichen oder bewertet.';

  @override
  String get prayerNotYet => 'Die Zeit hat noch nicht begonnen.';

  @override
  String get markJamaah => 'In Gemeinschaft';

  @override
  String get markOnTime => 'Pünktlich';

  @override
  String get markLate => 'Später';

  @override
  String get markMissed => 'Verpasst';

  @override
  String get prayerLogOverview => 'Überblick';

  @override
  String get last30Days => 'Letzte 30 Tage';

  @override
  String logSummary(int prayed, int logged, int onTime) {
    return '$prayed von $logged eingetragenen Gebeten verrichtet, davon $onTime pünktlich';
  }

  @override
  String get logSummaryEmpty => 'Noch nichts eingetragen.';

  @override
  String get qadaTitle => 'Nachzuholende Gebete (Qada)';

  @override
  String prayerQadaOpen(int count) {
    return 'Offen: $count';
  }

  @override
  String get qadaMadeUpOne => '+1 nachgeholt';

  @override
  String get qadaUndo => 'Rückgängig';

  @override
  String get qadaEarlier => 'Frühere offene Gebete';

  @override
  String get qadaEarlierDesc =>
      'Anzahl der Gebete, die du schon vor SIRAJ nachholen wolltest. Tippe auf ein Gebet, um die Zahl zu ändern.';

  @override
  String get qadaNote =>
      'Als „verpasst“ eingetragene Gebete werden automatisch mitgezählt. Tippe auf ein Gebet, um frühere offene Gebete einzutragen. Für deine persönliche Situation frage bitte einen Gelehrten.';

  @override
  String get calendarNote =>
      'Berechnet nach dem Umm-al-Qura-Kalender. Nach örtlicher Mondsichtung kann ein Tag abweichen – anpassbar unter Gebet → Einstellungen.';

  @override
  String get previousMonth => 'Vorheriger Monat';

  @override
  String get nextMonth => 'Nächster Monat';

  @override
  String get quranName => 'Quran';

  @override
  String get personalSection => 'Persönlich';

  @override
  String get edit => 'Bearbeiten';

  @override
  String get khatmTitle => 'Khatm-Plan';

  @override
  String get khatmDesc =>
      'Lies den ganzen Quran bis zu einem Datum. Die tägliche Portion passt sich automatisch an, wenn du einen Tag auslässt.';

  @override
  String get khatmCardEmpty =>
      'Ziel setzen: den ganzen Quran bis zu einem Datum lesen';

  @override
  String get khatmStart => 'Plan starten';

  @override
  String get khatmTargetDate => 'Ziel-Datum';

  @override
  String get khatmAlreadyRead => 'Bereits gelesen bis Seite (0 = von vorn)';

  @override
  String khatmToday(int from, int to) {
    return 'Heute: Seite $from–$to';
  }

  @override
  String khatmPages(int count) {
    return '$count Seiten';
  }

  @override
  String khatmProgress(int done, int days) {
    return '$done von 604 Seiten · noch $days Tage';
  }

  @override
  String get khatmRead => 'Lesen';

  @override
  String get khatmMarkDone => 'Erledigt';

  @override
  String get khatmReadUpTo => 'Gelesen bis Seite …';

  @override
  String get khatmPageField => 'Seite (1–604)';

  @override
  String get khatmTodayDone => 'Heutige Portion geschafft';

  @override
  String get khatmOverdue =>
      'Das Ziel-Datum ist vorbei – die restlichen Seiten sind heute dran. Wähle gern ein neues Datum.';

  @override
  String get khatmFinished => 'Khatm abgeschlossen – möge Allah es annehmen.';

  @override
  String get khatmStop => 'Plan beenden';

  @override
  String get khatmNewDate => 'Neues Datum';

  @override
  String khatmLastRead(int page) {
    return 'Zuletzt im Leser: Seite $page – übernehmen';
  }

  @override
  String khatmPerDay(int count) {
    return '≈ $count Seiten pro Tag';
  }

  @override
  String get khatmUndo => 'Heutigen Eintrag zurücknehmen';

  @override
  String get hifzHideAlternate => 'Jedes zweite Wort verbergen';

  @override
  String get hifzHideAlternateDesc =>
      'Übung: Ergänze die verborgenen Wörter aus dem Gedächtnis, dann decke den ganzen Vers auf.';

  @override
  String get journalTitle => 'Reflexions-Tagebuch';

  @override
  String get journalDesc => 'Deine Gedanken – privat, nur auf diesem Gerät.';

  @override
  String get journalNew => 'Neuer Eintrag';

  @override
  String get journalEmpty => 'Noch keine Einträge.';

  @override
  String get journalPrompt => 'Impuls: Was sagt dir das Ayat des Tages heute?';

  @override
  String get journalHint => 'Was beschäftigt dich heute?';

  @override
  String get journalLinkAyah => 'Mit dem Ayat des Tages verknüpfen';

  @override
  String get journalDeleteConfirm => 'Diesen Eintrag löschen?';

  @override
  String get debtsTitle => 'Schulden-Buch';

  @override
  String get debtsDesc =>
      'Halte Schulden schriftlich fest, wie es der Quran in Sure 2, Vers 282 anweist. Nur auf diesem Gerät.';

  @override
  String get debtsReadAyah => 'Vers 2:282 lesen';

  @override
  String get debtOwedToMe => 'Man schuldet mir';

  @override
  String get debtIOwe => 'Ich schulde';

  @override
  String get debtAdd => 'Eintrag hinzufügen';

  @override
  String get debtPerson => 'Person';

  @override
  String get debtAmount => 'Betrag';

  @override
  String get debtCurrency => 'Währung';

  @override
  String get debtDate => 'Datum';

  @override
  String get debtDue => 'Fällig am';

  @override
  String get debtNoDue => 'Ohne Fälligkeit';

  @override
  String get debtWitness => 'Zeuge (optional)';

  @override
  String get debtNote => 'Notiz (optional)';

  @override
  String get debtOpenLabel => 'Offen';

  @override
  String get debtRepaid => 'Zurückgezahlt';

  @override
  String get debtForgiven => 'Erlassen';

  @override
  String get debtRepay => 'Rückzahlung eintragen';

  @override
  String get debtForgive => 'Erlassen';

  @override
  String get debtForgiveNote =>
      'Einen Schuldner zu entlasten oder die Schuld als Sadaqa zu erlassen, nennt der Quran besser für dich (2:280).';

  @override
  String get debtOverdue => 'Überfällig';

  @override
  String get debtsEmpty => 'Keine offenen Einträge.';

  @override
  String debtsOpenTotal(String amount) {
    return 'Offen: $amount';
  }

  @override
  String debtPaidOf(String paid, String total) {
    return '$paid von $total zurückgezahlt';
  }

  @override
  String get debtsClosed => 'Abgeschlossen';

  @override
  String get debtReopen => 'Wieder öffnen';

  @override
  String get invalidAmount => 'Bitte einen gültigen Betrag eingeben.';

  @override
  String get sadaqahTitle => 'Sadaqa-Buch';

  @override
  String get sadaqahDesc =>
      'Deine Spenden – privat, nur auf diesem Gerät. Hilft z. B. bei der Steuererklärung.';

  @override
  String get sadaqahAdd => 'Spende eintragen';

  @override
  String get sadaqahRecipient => 'Empfänger (optional)';

  @override
  String get sadaqahReceipt => 'Spendenquittung vorhanden';

  @override
  String sadaqahYear(int year) {
    return 'Jahr $year';
  }

  @override
  String get sadaqahTotal => 'Gesamt';

  @override
  String get sadaqahWithReceipt => 'Davon mit Quittung';

  @override
  String get sadaqahExport => 'Jahr als CSV teilen';

  @override
  String get sadaqahEmpty => 'Noch keine Spenden in diesem Jahr.';

  @override
  String get previousYear => 'Vorheriges Jahr';

  @override
  String get nextYear => 'Nächstes Jahr';

  @override
  String get icsTitle => 'Gebetszeiten in den Kalender';

  @override
  String get icsDesc =>
      'Erstellt eine Kalenderdatei (.ics) mit deinen Gebetszeiten – z. B. um sie im Arbeitskalender zu blockieren.';

  @override
  String get icsDays => 'Zeitraum';

  @override
  String icsDaysValue(int count) {
    return '$count Tage';
  }

  @override
  String get icsDuration => 'Dauer pro Gebet';

  @override
  String icsMinutes(int count) {
    return '$count Min.';
  }

  @override
  String get icsNeutral => 'Neutraler Titel „Beschäftigt“';

  @override
  String get icsNeutralDesc => 'Kollegen sehen nur, dass du beschäftigt bist.';

  @override
  String get icsBusy => 'Beschäftigt';

  @override
  String get icsShare => 'Kalenderdatei teilen';

  @override
  String get icsNote =>
      'Die Zeiten folgen deinem Ort und deiner Berechnungsmethode. Ändern sich diese, erstelle die Datei neu.';

  @override
  String get hifzSabaq => 'Sabaq (neu)';

  @override
  String get hifzSabqi => 'Sabqi (kürzlich)';

  @override
  String get hifzManzil => 'Manzil (gefestigt)';

  @override
  String get hifzSabaqDesc => 'Neue Verse, die noch nicht sicher sitzen';

  @override
  String get hifzSabqiDesc => 'Kürzlich gelernte Verse';

  @override
  String get hifzManzilDesc =>
      'Verse, die drei Wochen Abstand überstanden haben';

  @override
  String get hifzGroupsNote =>
      'Die drei Gruppen folgen der klassischen Einteilung der Hifz-Schulen: Sabaq = neue Lektion, Sabqi = jüngste Wiederholung, Manzil = Wiederholung des Gefestigten. Tippe auf eine Gruppe, um nur sie zu wiederholen (fällig / gesamt).';

  @override
  String get hifzReminderTitle => 'Hifz-Erinnerung';

  @override
  String get hifzReminderDesc =>
      'Nur an Tagen, an denen Verse zur Wiederholung fällig sind';

  @override
  String get hifzReminderTime => 'Uhrzeit';

  @override
  String notifHifzBody(int count) {
    return 'Heute sind $count Verse zur Wiederholung fällig.';
  }

  @override
  String get calendarExport => 'Islamische Tage in den Kalender (3 Jahre)';

  @override
  String get duaMemoTitle => 'Duas auswendig lernen';

  @override
  String get duaMemoEmpty =>
      'Tippe bei einem Dua auf das Hut-Symbol, um es zu lernen.';

  @override
  String get duaMemoHow =>
      'SIRAJ zeigt dir die Bedeutung, du sprichst das Dua auswendig und deckst es dann auf. Sichere Duas kommen seltener, schwache öfter.';

  @override
  String duaMemoDue(int count) {
    return 'Heute fällig: $count Duas';
  }

  @override
  String get duaMemoAdd => 'Auswendig lernen';

  @override
  String get duaMemoRemove => 'Aus der Lernliste entfernen';

  @override
  String get duaMemoPrompt =>
      'Sprich das Dua mit dieser Bedeutung auswendig, dann decke es auf.';

  @override
  String get habitsTitle => 'Gewohnheiten';

  @override
  String get habitsDesc =>
      'Gute Gewohnheiten für dich – ohne Serien, ohne Rangliste, nur auf diesem Gerät.';

  @override
  String get habitsEmpty => 'Noch keine Gewohnheiten.';

  @override
  String get habitAdd => 'Gewohnheit hinzufügen';

  @override
  String get habitName => 'Name';

  @override
  String habitSummary(int week, int month) {
    return 'An $week der letzten 7 Tage · an $month der letzten 30 Tage';
  }

  @override
  String habitDeleteConfirm(String name) {
    return '„$name“ samt Verlauf löschen?';
  }

  @override
  String get habitsNote =>
      'Bewusst ohne Serien-Zähler: ein verpasster Tag setzt nichts zurück.';

  @override
  String get habitSugQuran => 'Quran lesen';

  @override
  String get habitSugMorning => 'Morgen-Adhkar';

  @override
  String get habitSugEvening => 'Abend-Adhkar';

  @override
  String get habitSugSadaqah => 'Sadaqa geben';
}
