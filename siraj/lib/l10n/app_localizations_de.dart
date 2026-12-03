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
      'Richte die Oberseite deines Geräts nach Norden aus; die Qibla liegt in Richtung der Nadel. Der Live-Kompass mit Sensorkalibrierung folgt in Phase 5.';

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
}
