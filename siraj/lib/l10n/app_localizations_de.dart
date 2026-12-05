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

  @override
  String get previous => 'Zurück';

  @override
  String get showMore => 'Mehr anzeigen';

  @override
  String get sourceLabel => 'Quelle';

  @override
  String get sectionQuranStudy => 'Quran-Studium';

  @override
  String get gNoun => 'Nomen';

  @override
  String get gVerb => 'Verb';

  @override
  String get gParticle => 'Partikel';

  @override
  String get gProperNoun => 'Eigenname';

  @override
  String get gAdjective => 'Adjektiv';

  @override
  String get gActiveParticiple => 'Aktivpartizip';

  @override
  String get gPassiveParticiple => 'Passivpartizip';

  @override
  String get gVerbalNoun => 'Verbalnomen (Masdar)';

  @override
  String get gPronoun => 'Pronomen';

  @override
  String get gDemonstrative => 'Demonstrativ';

  @override
  String get gRelative => 'Relativpronomen';

  @override
  String get gTimeAdverb => 'Zeitadverb';

  @override
  String get gPlaceAdverb => 'Ortsadverb';

  @override
  String get gInterrogative => 'Fragewort';

  @override
  String get gPerfect => 'Perfekt (abgeschlossen)';

  @override
  String get gImperfect => 'Imperfekt (unvollendet)';

  @override
  String get gImperative => 'Imperativ';

  @override
  String get gPassive => 'Passiv';

  @override
  String get gPerson1 => '1. Person';

  @override
  String get gPerson2 => '2. Person';

  @override
  String get gPerson3 => '3. Person';

  @override
  String get gMasculine => 'maskulin';

  @override
  String get gFeminine => 'feminin';

  @override
  String get gSingular => 'Singular';

  @override
  String get gDual => 'Dual';

  @override
  String get gPlural => 'Plural';

  @override
  String get gNominative => 'Nominativ';

  @override
  String get gAccusative => 'Akkusativ';

  @override
  String get gGenitive => 'Genitiv';

  @override
  String get gDefinite => 'bestimmt (mit al-)';

  @override
  String get gIndefinite => 'unbestimmt';

  @override
  String get gPreposition => 'Präposition';

  @override
  String get gConjunction => 'Konjunktion';

  @override
  String get gNegation => 'Verneinung';

  @override
  String gVerbForm(String form) {
    return 'Stamm $form';
  }

  @override
  String get wordStudyTitle => 'Quran-Arabisch';

  @override
  String get wordStudyShort => 'Wörter, Wurzeln, Grammatik, Lernkarten';

  @override
  String get wordStudyDesc =>
      'Die häufigsten Wörter des Quran mit Wurzel, Grammatik und allen Versen, in denen sie vorkommen. Füge Wörter zu deinen Lernkarten hinzu – sie werden wie beim Hifz in wachsenden Abständen wiederholt.';

  @override
  String get wordTitle => 'Wort';

  @override
  String get wordRoot => 'Wurzel';

  @override
  String get wordLemma => 'Grundform';

  @override
  String get wordAll => 'Alle';

  @override
  String get wordCards => 'Wort-Lernkarten';

  @override
  String get wordQuiz => 'Wort-Quiz';

  @override
  String get wordQuizFromDeck => 'Aus deinen Lernkarten';

  @override
  String get wordQuizFromTop => 'Aus den 300 häufigsten Wörtern';

  @override
  String get wordDeckAdd => 'Zu Lernkarten hinzufügen';

  @override
  String get wordDeckRemove => 'Aus Lernkarten entfernen';

  @override
  String get wordDeckEmpty =>
      'Noch keine Wörter. Tippe bei einem Wort auf das Karten-Symbol.';

  @override
  String get wordDeckEmptyShort => 'Noch leer';

  @override
  String get wordSearchHint => 'Arabisches Wort oder Wurzel (z. B. صبر)';

  @override
  String get wordNoResults => 'Nichts gefunden.';

  @override
  String get wordReviewPrompt =>
      'Erinnerst du dich an Wurzel und Form? Lies den Vers, dann decke auf.';

  @override
  String get wordQRoot => 'Zu welcher Wurzel gehört dieses Wort?';

  @override
  String get wordQPos => 'Welche Wortart ist das?';

  @override
  String get wordQVerse =>
      'In welchem Vers kommt dieses Wort vor? (Übersetzungen der ganzen Verse)';

  @override
  String get wordSourceNote =>
      'Wurzeln, Grundformen und Grammatik: Quranic Arabic Corpus (corpus.quran.com, GNU GPL), unverändert übernommen.';

  @override
  String get wordNoMeaningNote =>
      'Wort-für-Wort-Bedeutungen zeigt SIRAJ bewusst nicht: Dafür liegt keine geprüfte deutsche Quelle vor. Die Bedeutung erschließt sich aus der geprüften Übersetzung des ganzen Verses.';

  @override
  String wordOccurrences(int count) {
    return '$count× im Quran';
  }

  @override
  String wordInVerses(int count) {
    return 'in $count Versen';
  }

  @override
  String rootSummary(int lemmas, int verses) {
    return '$lemmas Wortformen · in $verses Versen';
  }

  @override
  String get ayahWordsTitle => 'Wörter des Verses';

  @override
  String get ayahWordsUnaligned =>
      'Die Worttrennung des Korpus weicht in diesem Vers leicht vom Mushaf-Text ab; die Wörter werden daher ohne Zuordnung zum Verswortlaut gezeigt.';

  @override
  String get topicsTitle => 'Quran-Themenfinder';

  @override
  String get topicsShort => 'Geduld, Dankbarkeit, Familie …';

  @override
  String get topicsDesc =>
      'Finde Verse zu einem Thema. Ein Thema ist über arabische Wörter festgelegt (z. B. Geduld = Wörter der Wurzel ص ب ر); die Verse werden über den Quranic Arabic Corpus gefunden, nicht von Hand ausgewählt.';

  @override
  String get topicsNotRuling =>
      'Keine Fatwa und keine Rechtsauskunft: Ein Vers allein ist kein Urteil. Lies den Zusammenhang und einen Tafsir, und frage bei Fragen zur Praxis eine qualifizierte Person.';

  @override
  String get topicsRootSearch => 'Eigene Wurzel suchen';

  @override
  String get topicsRootHint => 'Wurzelbuchstaben, z. B. رحم';

  @override
  String topicHow(String roots, int count) {
    return 'Verse mit Wörtern der Wurzel(n) $roots: $count Verse. Nicht jede Stelle behandelt das Thema ausführlich.';
  }

  @override
  String get topicStudyWord => 'Dieses Wort lernen';

  @override
  String get topicPatience => 'Geduld';

  @override
  String get topicGratitude => 'Dankbarkeit';

  @override
  String get topicJustice => 'Gerechtigkeit';

  @override
  String get topicForgiveness => 'Vergebung';

  @override
  String get topicFear => 'Angst und Trauer';

  @override
  String get topicFamily => 'Familie';

  @override
  String get topicMercy => 'Barmherzigkeit';

  @override
  String get topicRepentance => 'Reue (Tawba)';

  @override
  String get topicTrust => 'Gottvertrauen';

  @override
  String get topicTruthfulness => 'Wahrhaftigkeit';

  @override
  String get topicCharity => 'Sadaqa';

  @override
  String get topicRemembrance => 'Gedenken (Dhikr)';

  @override
  String get topicPrayer => 'Gebet';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String get tafsirCompare => 'Tafsir-Vergleich öffnen';

  @override
  String get tafsirChoose => 'Editionen nebeneinander';

  @override
  String get tafsirNoOwnLanguage =>
      'Für deine Sprache ist kein geprüfter Tafsir gebündelt; angezeigt werden die verfügbaren Sprachen.';

  @override
  String get tafsirNone => 'Für diesen Vers hat diese Edition keinen Eintrag.';

  @override
  String tafsirGrouped(String key) {
    return 'Gemeinsamer Eintrag ab Vers $key';
  }

  @override
  String get tafsirNote =>
      'Die Texte stehen wörtlich und vollständig da, mit Werk und Autor. SIRAJ fasst nicht zusammen, bewertet nicht und erzeugt keine Auslegung.';

  @override
  String get tafsirSourceLine =>
      'Quelle: quran.com / QUL (tarteel.ai) über spa5k/tafsir_api v1.2.3. Al-Mukhtasar: Tafsir Center for Quranic Studies (frei veröffentlicht über QuranEnc). Al-Jalalayn: klassisches Werk (15. Jh.).';

  @override
  String get journeysTitle => 'Suren-Lernreisen';

  @override
  String get journeysShort => 'Abschnitt für Abschnitt mit Tafsir';

  @override
  String get journeysDesc =>
      'Lerne eine Sure Abschnitt für Abschnitt: lesen, den Kommentar eines geprüften Tafsir wörtlich lesen, Schlüsselwörter verstehen, nachdenken und dich prüfen. Abschnitte folgen den Seiten des Madina-Mushaf.';

  @override
  String get journeysStarted => 'Begonnen';

  @override
  String get journeysSearch => 'Sure suchen (Name oder Nummer)';

  @override
  String journeySections(int count) {
    return '$count Abschnitte';
  }

  @override
  String journeySection(int n) {
    return 'Abschnitt $n';
  }

  @override
  String get journeySectionsTitle => 'Abschnitte';

  @override
  String journeyVerses(int from, int to) {
    return 'Verse $from–$to';
  }

  @override
  String journeyPage(int page) {
    return 'Seite $page';
  }

  @override
  String journeyPages(int from, int to) {
    return 'Seiten $from–$to';
  }

  @override
  String journeySajda(String verses) {
    return 'Niederwerfung bei Vers $verses';
  }

  @override
  String get journeyMetaSource =>
      'Offenbarungsort, Verszahl, Seiten und Niederwerfungen aus den Metadaten der Quran-Ausgabe (Tanzil). Bei einzelnen Suren gibt es unter Gelehrten abweichende Angaben zum Offenbarungsort.';

  @override
  String get journeyKeywords => 'Schlüsselwörter';

  @override
  String get journeyKeywordsNote =>
      'Berechnet aus dem Korpus: Wörter, die hier oft und im übrigen Quran seltener vorkommen. Keine inhaltliche Deutung.';

  @override
  String get journeyStep1 => '1 · Lesen';

  @override
  String get journeyStep2 => '2 · Kontext aus dem Tafsir';

  @override
  String get journeyStep3 => '3 · Nachdenken (privat)';

  @override
  String get journeyStep4 => '4 · Prüfe dich';

  @override
  String journeyTafsirFrom(String name, String author) {
    return 'Wörtlich aus: $name ($author)';
  }

  @override
  String journeyTafsirOn(String key) {
    return 'Zu Vers $key';
  }

  @override
  String get reflectQ1 =>
      'Welcher Vers dieses Abschnitts spricht dich am meisten an – und warum?';

  @override
  String get reflectQ2 => 'Was verstehst du nach dem Tafsir anders als vorher?';

  @override
  String get reflectQ3 => 'Was möchtest du dir davon für deinen Alltag merken?';

  @override
  String get journeyQTranslation => 'Welcher Vers hat diese Bedeutung?';

  @override
  String get journeyQNext => 'Welcher Vers folgt?';

  @override
  String get journeyNoQuiz =>
      'Für diesen Abschnitt gibt es nicht genug Verse für ein Quiz.';

  @override
  String get journeyMarkDone => 'Abschnitt abschließen';

  @override
  String get journeyMarkUndone => 'Als offen markieren';

  @override
  String get journeyReset => 'Fortschritt dieser Sure zurücksetzen';

  @override
  String get examTitle => 'Hifz-Prüfung';

  @override
  String get examCardDesc =>
      'Versanfänge, Versenden, fehlende Wörter, Reihenfolge – für jede Sure';

  @override
  String get examDesc =>
      'Wähle eine Sure oder einen Versbereich. Alle Fragen verwenden den geprüften Quran-Text wörtlich.';

  @override
  String get examSurah => 'Sure';

  @override
  String examRange(int from, int to) {
    return 'Verse $from–$to';
  }

  @override
  String get examKinds => 'Fragearten';

  @override
  String get examCount => 'Anzahl Fragen';

  @override
  String get examStart => 'Prüfung starten';

  @override
  String get examChange => 'Neue Prüfung';

  @override
  String get examEmpty =>
      'Für diese Auswahl lassen sich keine Fragen bilden. Wähle mehr Verse oder andere Fragearten.';

  @override
  String get examNote =>
      'Falsch beantwortete Verse, die du im Hifz lernst, kommen heute zur Wiederholung.';

  @override
  String get examMistakes => 'Fehler';

  @override
  String get examMistakesNote =>
      'Tippe auf einen Vers, um ihn im Mushaf zu lesen.';

  @override
  String get examUndo => 'Letzte Auswahl zurück';

  @override
  String get examQStart => 'Wie beginnt der Vers, der so endet?';

  @override
  String get examQEnd => 'Wie endet dieser Vers?';

  @override
  String get examQOrder => 'Tippe die Verse in der richtigen Reihenfolge an.';

  @override
  String get examKindNext => 'Nächster Vers';

  @override
  String get examKindSurah => 'Welche Sure';

  @override
  String get examKindWord => 'Fehlendes Wort';

  @override
  String get examKindStart => 'Versanfang';

  @override
  String get examKindEnd => 'Versende';

  @override
  String get examKindOrder => 'Reihenfolge';

  @override
  String get challengeTitle => 'Tägliche Challenge';

  @override
  String get challengeShort => '5 Fragen mit Quellen, jeden Tag neu';

  @override
  String get challengeDesc =>
      'Fünf Fragen zu Quran, Hadith, Propheten und Quran-Arabisch. Jede Antwort nennt ihre Quelle. Falsche Antworten kommen an den nächsten Tagen wieder; der Schwierigkeitsgrad passt sich an.';

  @override
  String get challengeCatQuran => 'Quran';

  @override
  String get challengeCatHadith => 'Hadith';

  @override
  String get challengeCatProphets => 'Propheten';

  @override
  String get challengeCatArabic => 'Arabisch';

  @override
  String challengeLevel(int level) {
    return 'Stufe $level';
  }

  @override
  String get challengeQSurah => 'Zu welcher Sure gehört dieser Vers?';

  @override
  String challengeQCount(String surah) {
    return 'Wie viele Verse hat die Sure $surah?';
  }

  @override
  String challengeQRev(String surah) {
    return 'Wurde die Sure $surah in Mekka oder in Medina offenbart (übliche Einteilung)?';
  }

  @override
  String get challengeQProphet =>
      'Welcher Prophet wird in diesem Vers genannt?';

  @override
  String get challengeQProphetName => 'Welcher Prophet ist das?';

  @override
  String get challengeQHadith =>
      'In welcher Sammlung steht diese Überlieferung?';

  @override
  String get challengeWrongAgain =>
      'Nicht ganz – diese Frage kommt in den nächsten Tagen wieder.';

  @override
  String challengeSourceQuran(String key) {
    return 'Quran $key';
  }

  @override
  String get challengeSourceMeta => 'Metadaten der Quran-Ausgabe (Tanzil)';

  @override
  String get challengeHadithEnglish =>
      'Der Hadith-Text steht in der geprüften englischen Übersetzung; eine geprüfte Übersetzung in deine Sprache ist nicht gebündelt.';

  @override
  String challengeDone(int right, int total) {
    return '$right von $total richtig';
  }

  @override
  String get challengeTomorrow => 'Morgen gibt es neue Fragen.';

  @override
  String challengeRetryNote(int count) {
    return '$count Fragen warten auf eine Wiederholung.';
  }

  @override
  String get challengeNoSeerah =>
      'Fragen zur Sira (Prophetenbiografie) gibt es noch nicht: Dafür ist keine geprüfte Quelle gebündelt.';

  @override
  String get planTitle => 'Mein Lernplan heute';

  @override
  String get planDesc =>
      'SIRAJ sammelt alles Fällige aus Hifz, Wort-Lernkarten und Duas. Zuerst Vergessenes, dann am längsten Überfälliges – bis zu deinem Tagesziel. Der Rest wartet auf morgen.';

  @override
  String get planToday => 'Heute';

  @override
  String planReviews(int count) {
    return '$count Wiederholungen';
  }

  @override
  String planForgotten(int count) {
    return '$count vergessen';
  }

  @override
  String planOverdue(int count) {
    return '$count überfällig';
  }

  @override
  String planDueToday(int count) {
    return '$count heute fällig';
  }

  @override
  String planDeferred(int count) {
    return '$count weitere Wiederholungen sind auf morgen verschoben (Tagesziel).';
  }

  @override
  String get planCapacity => 'Tagesziel (Wiederholungen)';

  @override
  String get planChallengeOpen => 'Noch offen';

  @override
  String get planChallengeDone => 'Heute erledigt';

  @override
  String get planAdapt => 'Anpassung an deine Ergebnisse';

  @override
  String planRate(int percent) {
    return 'In den letzten 14 Tagen waren $percent % deiner Antworten richtig.';
  }

  @override
  String get planNoData =>
      'Noch zu wenige Antworten für eine Auswertung (mindestens 10).';

  @override
  String planNewWords(int count) {
    return 'Empfehlung: $count neue Wörter pro Tag (weniger, wenn viel vergessen wird; mehr, wenn fast alles sitzt).';
  }

  @override
  String planAddWords(int count) {
    return '$count nächste häufige Wörter hinzufügen';
  }

  @override
  String get planWeak => 'Schwächen';

  @override
  String planWeakCards(String area, int count) {
    return '$area: $count oft vergessene Karten';
  }

  @override
  String get planWeakHint =>
      'Bereiche unter 70 % bekommen automatisch Vorrang, weil vergessene Karten zuerst kommen.';

  @override
  String get planPrivacy =>
      'Alle Lerndaten bleiben auf diesem Gerät. Keine Ranglisten, kein Vergleich mit anderen.';

  @override
  String get studioTitle => 'Audio-Lernstudio';

  @override
  String get studioShort => 'Wiederholen, Tempo, eigene Aufnahme';

  @override
  String get studioDesc =>
      'Höre einzelne Verse oder einen Bereich so oft du willst, im eigenen Tempo. Markiere Abschnitte zum Üben und nimm deine eigene Rezitation zum Vergleichen auf.';

  @override
  String get studioRepeat => 'Jeder Vers';

  @override
  String get studioCycles => 'Ganzer Bereich';

  @override
  String get studioSpeed => 'Tempo';

  @override
  String get studioPlay => 'Abspielen';

  @override
  String get studioStop => 'Stopp';

  @override
  String get studioMark => 'Markieren';

  @override
  String studioNow(String key) {
    return 'Jetzt: $key';
  }

  @override
  String get studioAudioError =>
      'Audio konnte nicht geladen werden (Internetverbindung nötig).';

  @override
  String studioMoreVerses(int count) {
    return '… und $count weitere Verse';
  }

  @override
  String get studioMarks => 'Markierte Abschnitte';

  @override
  String get studioMarksEmpty =>
      'Noch keine Markierungen. Wähle einen Bereich und tippe auf „Markieren“.';

  @override
  String get studioRecordTitle => 'Eigene Rezitation';

  @override
  String get studioRecordDesc =>
      'Nimm dich auf und höre dir die Aufnahme direkt nach dem Rezitator an. Die Aufnahme bleibt auf diesem Gerät.';

  @override
  String studioRecordStart(int surah, int from, int to) {
    return 'Aufnehmen ($surah:$from–$to)';
  }

  @override
  String get studioRecordStop => 'Aufnahme beenden';

  @override
  String get studioNoPermission =>
      'Kein Zugriff auf das Mikrofon. Erlaube ihn in den Einstellungen des Geräts.';

  @override
  String get studioPlayOwn => 'Meine Aufnahme';

  @override
  String get studioCompare => 'Vergleichen: erst Rezitator, dann ich';

  @override
  String get studioNoVerdict =>
      'SIRAJ bewertet deine Rezitation nicht automatisch und gibt kein Tajweed-Urteil. Lass deine Rezitation von einer qualifizierten Lehrperson prüfen.';

  @override
  String get studioPrivacy =>
      'Aufnahmen werden nicht hochgeladen. „Alle Daten löschen“ entfernt sie ebenfalls. Im Browser gelten sie nur bis zum Neuladen.';

  @override
  String get proTitle => 'SIRAJ Pro';

  @override
  String get proTagline =>
      'Unterstütze SIRAJ und erhalte zusätzliche Werkzeuge für Hifz und Lernen.';

  @override
  String get proFreeStays =>
      'Alle bisherigen Funktionen bleiben kostenlos – Quran, Gebetszeiten, Duas, Hifz und Lernen.';

  @override
  String get proIncludes => 'In Pro enthalten';

  @override
  String get proFeatureStats =>
      'Lernstatistik: Antworten und Trefferquote je Bereich über 12 Wochen';

  @override
  String get proFeatureSupport =>
      'Du unterstützt die Weiterentwicklung und die fachliche Prüfung der Inhalte';

  @override
  String get proActive => 'Pro ist aktiv';

  @override
  String proRenewsOn(String date) {
    return 'Verlängert sich am $date';
  }

  @override
  String proEndsOn(String date) {
    return 'Gekündigt – Pro bleibt bis $date aktiv';
  }

  @override
  String get proPlanMonthly => 'Monatsabo';

  @override
  String get proPlanYearly => 'Jahresabo';

  @override
  String proPlanOther(String plan) {
    return 'Abo ($plan)';
  }

  @override
  String get proTestPurchase => 'Testkauf (Lizenztester)';

  @override
  String get proGrace =>
      'Die letzte Zahlung ist fehlgeschlagen. Pro bleibt vorerst aktiv – bitte aktualisiere deine Zahlungsmethode in Google Play.';

  @override
  String get proOnHold =>
      'Pro ist pausiert, weil die Zahlung fehlgeschlagen ist. Aktualisiere deine Zahlungsmethode in Google Play, dann wird Pro automatisch wieder aktiv.';

  @override
  String get proPending =>
      'Die Zahlung ist noch ausstehend. Pro wird freigeschaltet, sobald Google Play die Zahlung bestätigt.';

  @override
  String get proExpired => 'Dein Pro-Abo ist abgelaufen.';

  @override
  String get proRevoked => 'Dieser Kauf wurde erstattet oder widerrufen.';

  @override
  String get proChoosePlan => 'Abo wählen';

  @override
  String get proSubscribe => 'Abonnieren';

  @override
  String get proRestore => 'Käufe wiederherstellen';

  @override
  String get proManage => 'Abo verwalten';

  @override
  String get proLoadingOffers => 'Angebote werden von Google Play geladen …';

  @override
  String get proNoOffers => 'Das Abo ist in Google Play noch nicht verfügbar.';

  @override
  String get proOffersError =>
      'Die Angebote konnten nicht von Google Play geladen werden.';

  @override
  String get proRetry => 'Erneut versuchen';

  @override
  String proUnitShortDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: 'Tag',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: 'Woche',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: 'Monat',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre',
      one: 'Jahr',
    );
    return '$_temp0';
  }

  @override
  String proUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Tage',
      one: '1 Tag',
    );
    return '$_temp0';
  }

  @override
  String proUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wochen',
      one: '1 Woche',
    );
    return '$_temp0';
  }

  @override
  String proUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Monate',
      one: '1 Monat',
    );
    return '$_temp0';
  }

  @override
  String proUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Jahre',
      one: '1 Jahr',
    );
    return '$_temp0';
  }

  @override
  String proPricePer(String price, String period) {
    return '$price / $period';
  }

  @override
  String proFreeFor(String duration) {
    return '$duration kostenlos';
  }

  @override
  String proIntroFor(String price, String period, String duration) {
    return '$price / $period für $duration';
  }

  @override
  String proThen(String price) {
    return 'danach $price';
  }

  @override
  String get proLegal =>
      'Das Abo verlängert sich automatisch zum angezeigten Preis, bis du es kündigst. Kündigen kannst du jederzeit in Google Play unter „Abos“; Pro bleibt bis zum Ende des bezahlten Zeitraums aktiv. Preise und Währung kommen direkt von Google Play.';

  @override
  String get proSignInNeeded =>
      'Melde dich an, damit Pro deinem SIRAJ-Konto zugeordnet wird und auf anderen Geräten wiederhergestellt werden kann.';

  @override
  String get proSignIn => 'Anmelden';

  @override
  String get proNoBackend =>
      'Diese App-Version wurde ohne Server gebaut. Pro ist hier nicht verfügbar; alle anderen Funktionen funktionieren offline.';

  @override
  String get proNotConfigured =>
      'Pro ist in dieser App-Version noch nicht eingerichtet.';

  @override
  String get proAndroidOnly =>
      'Pro kann derzeit nur in der Android-App über Google Play abgeschlossen werden. Ein bestehendes Abo gilt nach der Anmeldung auch hier.';

  @override
  String get proStoreUnavailable =>
      'Google Play ist auf diesem Gerät nicht verfügbar.';

  @override
  String get proPhasePurchasing => 'Google Play wird geöffnet …';

  @override
  String get proPhaseVerifying => 'Kauf wird bei Google Play bestätigt …';

  @override
  String get proPhaseSuccess => 'Danke! SIRAJ Pro ist jetzt aktiv.';

  @override
  String get proPhaseCanceled => 'Kauf abgebrochen. Es wurde nichts berechnet.';

  @override
  String get proPhaseFailed => 'Der Kauf konnte nicht abgeschlossen werden.';

  @override
  String get proPhaseRestoring => 'Käufe werden wiederhergestellt …';

  @override
  String get proPhaseRestored => 'Pro wurde wiederhergestellt.';

  @override
  String get proPhaseRestoredNone => 'Kein aktives Pro-Abo gefunden.';

  @override
  String get proErrNetwork =>
      'Keine Verbindung zum Server. Dein Kauf geht nicht verloren – SIRAJ prüft ihn beim nächsten Start erneut.';

  @override
  String get proErrOtherAccount =>
      'Dieses Abo gehört zu einem anderen SIRAJ-Konto. Melde dich mit dem Konto an, mit dem du es abgeschlossen hast.';

  @override
  String proErrCode(String code) {
    return 'Fehlercode: $code';
  }

  @override
  String proOffline(String date) {
    return 'Offline – zuletzt bestätigt am $date';
  }

  @override
  String get proStatusError =>
      'Der Pro-Status konnte gerade nicht geprüft werden.';

  @override
  String get proLocked => 'Diese Funktion gehört zu SIRAJ Pro.';

  @override
  String get proLearnMore => 'SIRAJ Pro ansehen';

  @override
  String get proProfileSubtitle =>
      'Hifz-Werkzeuge, Lernstatistik und Unterstützung';

  @override
  String get proAccountDeleteWarning =>
      'Hinweis: Ein laufendes Google-Play-Abo wird durch das Löschen des Kontos nicht gekündigt. Kündige es vorher unter „Abo verwalten“.';

  @override
  String get proMenuTitle => 'Pro-Funktionen';

  @override
  String get proMenuLocked =>
      'Diese Funktionen öffnen sich, sobald Pro aktiv ist.';

  @override
  String get proPreviewBuild =>
      'Vorschau-Build: Pro ist hier ohne Kauf freigeschaltet, nur zum Ansehen. Diese Version ist nicht für Google Play bestimmt.';

  @override
  String get statsTitle => 'Lernstatistik';

  @override
  String get statsDesc =>
      'Deine Antworten der letzten 12 Wochen aus Hifz, Duas, Wörtern, Challenge und Prüfung. Die Daten bleiben auf diesem Gerät.';

  @override
  String get statsWeekly => 'Antworten pro Woche';

  @override
  String get statsByArea => 'Nach Bereich (12 Wochen)';

  @override
  String get statsNoData => 'Noch keine Antworten in den letzten 12 Wochen.';

  @override
  String statsAreaLine(int answers, int rate) {
    return '$answers Antworten · $rate % richtig';
  }

  @override
  String statsWeekOf(String date, int answers) {
    return 'Woche ab $date: $answers Antworten';
  }

  @override
  String get statsKept => 'SIRAJ speichert die Antworten der letzten 90 Tage.';

  @override
  String get newRound => 'Neue Runde';

  @override
  String pageN(int n) {
    return 'Seite $n';
  }

  @override
  String get pageRight => 'Rechte Seite';

  @override
  String get pageLeft => 'Linke Seite';

  @override
  String get pageMemTitle => 'Seiten-Gedächtnis';

  @override
  String get pageMemShort => 'Auf welcher Mushaf-Seite steht ein Vers?';

  @override
  String get pageMemDesc =>
      'Huffaz merken sich, wo ein Vers im Mushaf steht. Übe Seitenzahl, rechte oder linke Seite und den Anfang einer Seite – nach dem Madina-Mushaf mit 604 Seiten.';

  @override
  String get pageMemSource => 'Verse aus';

  @override
  String get pageMemOwnHifz => 'Meine Hifz-Bereiche';

  @override
  String get pageMemSource604 =>
      'Seitenaufteilung: Madina-Mushaf (604 Seiten) nach den Tanzil-Metadaten. Im gedruckten Mushaf stehen ungerade Seiten rechts.';

  @override
  String get pageMemAskPage => 'Auf welcher Seite steht dieser Vers?';

  @override
  String get pageMemAskSide =>
      'Steht dieser Vers auf einer rechten oder linken Seite?';

  @override
  String pageMemAskStart(int page) {
    return 'Womit beginnt Seite $page?';
  }

  @override
  String get mutaTitle => 'Verwechslungs-Trainer';

  @override
  String get mutaShort => 'Fast gleiche Verse auseinanderhalten (Mutashabihat)';

  @override
  String get mutaDesc =>
      'Fast gleiche Verse nebeneinander, die Unterschiede Wort für Wort markiert. Im Drill erkennst du, welcher Vers welcher ist; verwechselte Paare kommen nach dem Hifz-Plan wieder.';

  @override
  String get mutaOnlyHifz => 'Nur Paare aus meinen Hifz-Bereichen';

  @override
  String mutaPairCount(int pairs, int saved) {
    return '$pairs Paare · $saved zum Wiederholen gemerkt';
  }

  @override
  String get mutaWhich => 'Welcher Vers ist das?';

  @override
  String get mutaCompare => 'Die Unterschiede';

  @override
  String get mutaSavedHint =>
      'Verwechselte Paare sind gemerkt und kommen in den nächsten Runden zuerst.';

  @override
  String get mutaBackToList => 'Zur Liste';

  @override
  String get mutaNone =>
      'In deinen Hifz-Bereichen gibt es keine fast gleichen Verse. Schalte den Filter aus, um alle Paare zu sehen.';

  @override
  String get mutaStartDrill => 'Drill starten (10 Fragen)';

  @override
  String get mutaSource =>
      'Paare aus einem Wortvergleich des geprüften Uthmani-Textes; markiert sind nur Wörter, die sich unterscheiden. Der Text selbst wird nicht verändert.';

  @override
  String get headsetTitle => 'Kopfhörer-Hifz';

  @override
  String get headsetShort =>
      'Ohne Bildschirm üben – Vers für Vers mit der Kopfhörer-Taste';

  @override
  String get headsetDesc =>
      'Für unterwegs: Vor jedem Vers hält die Wiedergabe an. Du rezitierst ihn selbst, dann drückst du Play – am Kopfhörer, auf dem Sperrbildschirm oder hier – und hörst ihn zur Kontrolle.';

  @override
  String get headsetRange => 'Hifz-Bereich';

  @override
  String get headsetHowTitle => 'So geht es';

  @override
  String get headsetHow =>
      '1. Starten, dann Play drücken: Du hörst den Vers vor dem Bereich als Einstieg (beginnt der Bereich mit Vers 1, rezitierst du gleich selbst).\n2. Die Wiedergabe hält an – rezitiere den nächsten Vers.\n3. Play drücken und vergleichen. Danach hält sie wieder an.';

  @override
  String get headsetStart => 'Vorbereiten';

  @override
  String get headsetYourTurn =>
      'Jetzt du: rezitiere diesen Vers, dann Play drücken.';

  @override
  String get headsetListening => 'Zum Vergleich: der Rezitator liest.';

  @override
  String get headsetPaused => 'Angehalten';

  @override
  String get headsetCheck => 'Anhören';

  @override
  String get headsetShowText => 'Text anzeigen';

  @override
  String headsetRatePrev(String ref) {
    return 'Wie gut konntest du $ref?';
  }

  @override
  String get headsetAgain => 'Nochmal';

  @override
  String get headsetKnew => 'Konnte ich';

  @override
  String get revAudioTitle => 'Tages-Revision (Audio)';

  @override
  String get revAudioShort => 'Die heute fälligen Hifz-Verse als Hörliste';

  @override
  String get revAudioDesc =>
      'SIRAJ stellt aus deinem Hifz-Plan die Verse zusammen, die heute zur Wiederholung fällig sind, und spielt sie nacheinander ab – auch im Hintergrund.';

  @override
  String revAudioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heute fällig: $count Verse',
      one: 'Heute fällig: 1 Vers',
      zero: 'Heute ist nichts fällig.',
    );
    return '$_temp0';
  }

  @override
  String get revAudioStepwise => 'Abfrage-Modus';

  @override
  String get revAudioStepwiseHint =>
      'Vor jedem Vers anhalten, damit du ihn zuerst selbst rezitierst';

  @override
  String get revAudioStart => 'Revision abspielen';

  @override
  String get audioHifzNoRanges =>
      'Lege zuerst im Hifz-Bereich fest, was du auswendig lernst.';

  @override
  String get audioHifzOpenHifz => 'Hifz öffnen';

  @override
  String get audioHifzPrivacy =>
      'Audio vom gewählten Rezitator (Internet nötig). Bewertungen fließen nur in deinen Hifz-Plan auf diesem Gerät.';

  @override
  String get palaceTitle => 'Gedächtnis-Palast';

  @override
  String get palaceShort =>
      'Abschnitte einer Sure mit eigenen Orten verknüpfen';

  @override
  String get palaceDesc =>
      'Eine bewährte Merktechnik: Ordne jedem Abschnitt einer Sure einen Ort oder ein Bild zu, etwa „Vers 1–5: Haustür“. Beim Rundgang rufst du die Abschnitte der Reihe nach ab. Die Orte kommen nur von dir.';

  @override
  String get palaceSurah => 'Sure';

  @override
  String get palaceAdd => 'Station hinzufügen';

  @override
  String get palaceFrom => 'Von Vers';

  @override
  String get palaceTo => 'Bis Vers';

  @override
  String get palacePlace => 'Ort oder Bild';

  @override
  String get palacePlaceHint => 'z. B. Haustür';

  @override
  String palaceErrRange(int count) {
    return 'Bitte Verse zwischen 1 und $count angeben (von ≤ bis).';
  }

  @override
  String get palaceErrOverlap =>
      'Diese Verse gehören schon zu einer anderen Station.';

  @override
  String get palaceErrEmpty => 'Bitte einen Ort eingeben.';

  @override
  String get palaceEmpty => 'Für diese Sure gibt es noch keine Stationen.';

  @override
  String get palaceWalk => 'Rundgang starten';

  @override
  String get palaceRecall =>
      'Welche Verse gehören zu diesem Ort? Rezitiere sie, dann prüfe.';

  @override
  String get palaceReveal => 'Verse zeigen';

  @override
  String palaceRange(int surah, int from, int to) {
    return 'Verse $surah:$from–$to';
  }

  @override
  String get palaceEndWalk => 'Rundgang beenden';

  @override
  String get weeklyTitle => 'Ein Vers – sieben Tage';

  @override
  String get weeklyShort => 'Jede Woche ein Vers, jeden Tag eine Stufe';

  @override
  String get weeklyDesc =>
      'Eine Woche mit einem Vers: lesen, Wörter, Tafsir, auswendig lernen, nachdenken, im Alltag umsetzen, Rückblick. Jeden Tag öffnet sich eine Stufe.';

  @override
  String get weeklyChoose => 'Anderen Vers wählen';

  @override
  String get weeklyRefLabel => 'Sure:Vers';

  @override
  String get weeklyRefInvalid => 'Diesen Vers gibt es nicht.';

  @override
  String weeklyDayTitle(int day, String title) {
    return 'Tag $day: $title';
  }

  @override
  String weeklyOpensOnDay(int day) {
    return 'Öffnet sich an Tag $day der Woche.';
  }

  @override
  String get weeklyStep1 => 'Lesen';

  @override
  String get weeklyStep2 => 'Wörter';

  @override
  String get weeklyStep3 => 'Tafsir';

  @override
  String get weeklyStep4 => 'Auswendig';

  @override
  String get weeklyStep5 => 'Nachdenken';

  @override
  String get weeklyStep6 => 'Umsetzen';

  @override
  String get weeklyStep7 => 'Rückblick';

  @override
  String get weeklyHint1 =>
      'Lies den Vers mit Übersetzung und höre ihn mehrmals.';

  @override
  String get weeklyHint2 => 'Sieh dir die Wörter, ihre Wurzeln und Formen an.';

  @override
  String get weeklyHint3 =>
      'Lies, was die Tafsir-Werke zu diesem Vers erklären.';

  @override
  String get weeklyHint4 =>
      'Lerne den Vers auswendig; er kommt dann in deinen Hifz-Plan.';

  @override
  String get weeklyHint5 =>
      'Was sagt dir dieser Vers persönlich? Schreib es in deinen Worten auf.';

  @override
  String get weeklyHint6 => 'Nimm dir eine konkrete Sache für den Alltag vor.';

  @override
  String get weeklyHint7 =>
      'Rezitiere den Vers aus dem Gedächtnis und lies deine Notizen der Woche.';

  @override
  String get weeklyListen => 'Anhören (3×)';

  @override
  String get weeklyOpenWords => 'Wörter öffnen';

  @override
  String get weeklyOpenTafsir => 'Tafsir öffnen';

  @override
  String get weeklyAddHifz => 'Zum Hifz-Plan hinzufügen';

  @override
  String get weeklyInHifz => 'Steht schon in deinem Hifz-Plan.';

  @override
  String get weeklyReflection => 'Meine Gedanken';

  @override
  String get weeklyIntention => 'Mein Vorsatz';

  @override
  String get capsuleTitle => 'Ramadan-Zeitkapsel';

  @override
  String get capsuleShort =>
      'Ein Brief an dich, der sich im nächsten Ramadan öffnet';

  @override
  String get capsuleDesc =>
      'Schreib dir selbst: Was nimmst du dir vor, wofür bist du dankbar? Der Brief wird versiegelt und öffnet sich erst, wenn der nächste Ramadan beginnt.';

  @override
  String get capsuleWrite => 'Dein Brief';

  @override
  String capsuleOpensOn(String date) {
    return 'Öffnet sich voraussichtlich am $date (1. Ramadan, berechnet).';
  }

  @override
  String get capsuleSeal => 'Versiegeln';

  @override
  String get capsuleSealTitle => 'Brief versiegeln?';

  @override
  String capsuleSealConfirm(String date) {
    return 'Bis $date kannst du den Brief nicht lesen und nicht ändern, nur löschen.';
  }

  @override
  String capsuleWrittenOn(String date) {
    return 'Geschrieben am $date';
  }

  @override
  String capsuleSealed(String date) {
    return 'Versiegelt bis $date';
  }

  @override
  String get capsuleDeleteConfirm => 'Diesen Brief endgültig löschen?';

  @override
  String get capsuleNote =>
      'Nur auf diesem Gerät gespeichert, nicht synchronisiert. Der Brief ist verborgen, aber nicht verschlüsselt, und im Datenexport enthalten. Das Datum ist berechnet (Umm al-Qura und deine Hijri-Korrektur) und kann von der Mondsichtung abweichen.';

  @override
  String get rootNetTitle => 'Wurzel-Netz';

  @override
  String get rootNetShort =>
      'Welche arabischen Wurzeln im Quran zusammen vorkommen';

  @override
  String get rootNetDesc =>
      'Wähle eine Wurzel: Das Netz zeigt die Wurzeln, die am stärksten mit ihr in denselben Versen stehen, und alle Wörter dieser Wurzel. Tippe auf eine Wurzel, um weiterzuwandern.';

  @override
  String get rootNetSearch => 'Wurzel eingeben (arabische Buchstaben)';

  @override
  String get rootNetNotFound => 'Diese Wurzel kommt im Quran nicht vor.';

  @override
  String get rootNetFrequent => 'Häufige Wurzeln';

  @override
  String get rootNetBack => 'Zurück';

  @override
  String rootNetVerses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count Versen',
      one: 'In 1 Vers',
    );
    return '$_temp0';
  }

  @override
  String rootNetShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gemeinsame Verse',
      one: '1 gemeinsamer Vers',
    );
    return '$_temp0';
  }

  @override
  String get rootNetOpenRoot => 'Verse ansehen';

  @override
  String get rootNetWords => 'Wörter dieser Wurzel';

  @override
  String get rootNetSource =>
      'Berechnet aus der Wortanalyse des Quranic Arabic Corpus (Lemmata und Wurzeln). Rangfolge: gemeinsame Verse im Verhältnis zu allen Versen beider Wurzeln. Bedeutungen werden nicht hinzugefügt.';

  @override
  String get hifzMapTitle => 'Hifz-Karte';

  @override
  String get hifzMapShort => 'Alle 604 Mushaf-Seiten auf einen Blick';

  @override
  String get hifzMapDesc =>
      'Jedes Kästchen ist eine Seite des Madina-Mushafs, nach Juz geordnet. Die Farbe zeigt, was davon in deinem Hifz-Plan steht und was schon gefestigt ist. Tippe auf eine Seite für Details.';

  @override
  String hifzMapPages(int done, int total) {
    return '$done von $total Seiten vollständig im Plan';
  }

  @override
  String hifzMapAyahs(int ayahs, int strong, String percent) {
    return '$ayahs Verse im Plan ($percent % des Quran), davon $strong gefestigt';
  }

  @override
  String get hifzMapNone => 'Nicht im Plan';

  @override
  String get hifzMapPartly => 'Teilweise';

  @override
  String get hifzMapLearning => 'Ganze Seite im Plan';

  @override
  String get hifzMapStrong => 'Ganze Seite gefestigt';

  @override
  String hifzMapPageLine(int inPlan, int total, int strong) {
    return '$inPlan von $total Versen im Plan, $strong gefestigt';
  }

  @override
  String get hifzMapSource =>
      'Seiten nach den Tanzil-Metadaten (Madina-Mushaf). „Gefestigt“ heißt: zuletzt mit mindestens drei Wochen Abstand richtig wiederholt.';

  @override
  String get plannerTitle => 'Hifz-Planer';

  @override
  String get plannerShort =>
      'Wiederholungen der nächsten 30 Tage und dein Zieldatum';

  @override
  String get plannerDesc =>
      'Sieh, wie viele Wiederholungen auf dich zukommen, und plane, wann du eine Sure oder den ganzen Quran in deinen Plan aufgenommen hast.';

  @override
  String get plannerForecast => 'Wiederholungen';

  @override
  String plannerToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Heute fällig: $count Verse',
      one: 'Heute fällig: 1 Vers',
      zero: 'Heute ist nichts fällig',
    );
    return '$_temp0';
  }

  @override
  String plannerWeek(int week, int peak) {
    return '7 Tage: $week Wiederholungen · höchstens $peak an einem Tag';
  }

  @override
  String plannerInDays(int days) {
    return 'in $days Tagen';
  }

  @override
  String get plannerForecastNote =>
      'Stand heute. Jede Wiederholung verschiebt den nächsten Termin, die Zahlen ändern sich also mit deinem Lernen.';

  @override
  String get plannerGoal => 'Ziel';

  @override
  String get plannerScope => 'Was möchtest du auswendig lernen?';

  @override
  String get plannerWholeQuran => 'Den ganzen Quran';

  @override
  String plannerPace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count neue Verse pro Tag',
      one: '1 neuer Vers pro Tag',
    );
    return '$_temp0';
  }

  @override
  String plannerRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Noch $count Verse nicht im Plan',
      one: 'Noch 1 Vers nicht im Plan',
    );
    return '$_temp0';
  }

  @override
  String plannerFinish(String date, int days) {
    return 'Geschafft am $date (in $days Tagen)';
  }

  @override
  String get plannerDone => 'Alles davon steht schon in deinem Plan.';

  @override
  String plannerByMonths(int months, int perDay) {
    return 'In $months Monaten: $perDay/Tag';
  }

  @override
  String get plannerNote =>
      'Reine Rechnung mit deinem Plan auf diesem Gerät. Neue Verse fügst du wie gewohnt im Hifz-Bereich hinzu.';

  @override
  String get coverageTitle => 'Wortschatz-Abdeckung';

  @override
  String get coverageShort => 'Wie viel des Quran-Wortschatzes du schon lernst';

  @override
  String get coverageDesc =>
      'Viele Wörter kommen im Quran sehr oft vor. Hier siehst du, welchen Anteil aller Inhaltswörter (Nomen und Verben) deine Lernwörter ausmachen und welche Wörter dir als Nächstes am meisten bringen.';

  @override
  String coverageLearning(String percent) {
    return 'Deine Lernwörter: $percent % aller Inhaltswörter im Quran';
  }

  @override
  String coverageStrong(String percent) {
    return 'Davon gefestigt: $percent %';
  }

  @override
  String coverageDeck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count Wörter in deinem Wortschatz',
      one: '1 Wort in deinem Wortschatz',
    );
    return '$_temp0';
  }

  @override
  String get coverageMilestones => 'Meilensteine';

  @override
  String coverageNeeded(int count, int percent) {
    return 'Die $count häufigsten Wörter machen $percent % aus';
  }

  @override
  String get coverageNext => 'Als Nächstes lohnend';

  @override
  String coverageGain(String percent) {
    return 'Diese zehn Wörter bringen dir zusammen weitere $percent %.';
  }

  @override
  String coverageWordLine(int count, String root) {
    return '$count× im Quran · Wurzel $root';
  }

  @override
  String coverageAddAll(int count) {
    return 'Alle $count zum Wortschatz hinzufügen';
  }

  @override
  String get coverageAll =>
      'Alle Inhaltswörter sind schon in deinem Wortschatz.';

  @override
  String coverageSource(int total, int content) {
    return 'Gezählt nach der Wortanalyse des Quranic Arabic Corpus: $total Wörter insgesamt, davon $content Inhaltswörter mit Wurzel. Partikeln werden nicht mitgezählt.';
  }

  @override
  String get guideTitle => 'Gebet animiert lernen';

  @override
  String get guideShort => 'Jede Bewegung mit Text, Bedeutung und Quelle';

  @override
  String guideFard(int n) {
    return 'Pflichtgebet (Fard) · $n Rakʿas';
  }

  @override
  String guideRakah(int n, int total) {
    return 'Rakʿa $n von $total';
  }

  @override
  String guideStepOf(int n, int total) {
    return 'Schritt $n von $total';
  }

  @override
  String get guideWhatToSay => 'Was wird gesagt';

  @override
  String get guideFatihaLater => 'Al-Fatiha rezitieren.';

  @override
  String get guideShowFatiha => 'Al-Fatiha (7 Verse) anzeigen';

  @override
  String get guidePlay => 'Abspielen';

  @override
  String get guidePause => 'Pause';

  @override
  String get guidePrev => 'Vorheriger Schritt';

  @override
  String get guideNext => 'Nächster Schritt';

  @override
  String get guideRestart => 'Von vorne';

  @override
  String get guideFigureNote =>
      'Die Figur zeigt den Ablauf von der Seite, zur Qibla (Pfeil) gewandt. Wo sich die Rechtsschulen unterscheiden, etwa bei der Haltung der Hände, steht es unten.';

  @override
  String get guidePoseQiyam => 'Stehen (Qiyām)';

  @override
  String get guidePoseTakbir => 'Eröffnungs-Takbīr';

  @override
  String get guidePoseFatiha => 'Rezitation';

  @override
  String get guidePoseSurah => 'Weitere Verse';

  @override
  String get guidePoseRuku => 'Verbeugung (Rukūʿ)';

  @override
  String get guidePoseItidal => 'Aufrichten (Iʿtidāl)';

  @override
  String get guidePoseSujud => 'Niederwerfung (Sujūd)';

  @override
  String get guidePoseJalsa => 'Sitzen zwischen den Niederwerfungen';

  @override
  String get guidePoseTashahhud => 'Sitzen mit Tashahhud';

  @override
  String get guidePoseSalawat => 'Salawat auf den Propheten ﷺ';

  @override
  String get guidePoseTaslimRight => 'Friedensgruß nach rechts';

  @override
  String get guidePoseTaslimLeft => 'Friedensgruß nach links';

  @override
  String get guideViewPhoto => 'Foto';

  @override
  String get guideViewDrawing => 'Zeichnung';

  @override
  String get guidePhotoAi =>
      'Bild mit KI erzeugt. Es zeigt die Haltung, keine echte Person.';

  @override
  String get guidePhotoMissing =>
      'Für diesen Schritt gibt es noch kein passendes Foto, deshalb siehst du die Zeichnung.';
}
