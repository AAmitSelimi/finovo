import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_de.dart';
import 'app_localizations_en.dart';
import 'app_localizations_it.dart';
import 'app_localizations_sq.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('de'),
    Locale('en'),
    Locale('it'),
    Locale('sq'),
    Locale('tr'),
  ];

  /// No description provided for @appSlogan.
  ///
  /// In de, this message translates to:
  /// **'Dein islamischer Begleiter im Alltag.'**
  String get appSlogan;

  /// No description provided for @navHome.
  ///
  /// In de, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navQuran.
  ///
  /// In de, this message translates to:
  /// **'Quran'**
  String get navQuran;

  /// No description provided for @navPrayer.
  ///
  /// In de, this message translates to:
  /// **'Gebet'**
  String get navPrayer;

  /// No description provided for @navLearn.
  ///
  /// In de, this message translates to:
  /// **'Lernen'**
  String get navLearn;

  /// No description provided for @navProfile.
  ///
  /// In de, this message translates to:
  /// **'Profil'**
  String get navProfile;

  /// No description provided for @greeting.
  ///
  /// In de, this message translates to:
  /// **'Assalamu Alaikum'**
  String get greeting;

  /// No description provided for @greetingWithName.
  ///
  /// In de, this message translates to:
  /// **'Assalamu Alaikum, {name}'**
  String greetingWithName(String name);

  /// No description provided for @greetingSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Möge Allah deinen Tag segnen.'**
  String get greetingSubtitle;

  /// No description provided for @settings.
  ///
  /// In de, this message translates to:
  /// **'Einstellungen'**
  String get settings;

  /// No description provided for @nextPrayer.
  ///
  /// In de, this message translates to:
  /// **'Nächstes Gebet'**
  String get nextPrayer;

  /// No description provided for @inDuration.
  ///
  /// In de, this message translates to:
  /// **'in {duration}'**
  String inDuration(String duration);

  /// No description provided for @durationHm.
  ///
  /// In de, this message translates to:
  /// **'{h} Std. {m} Min.'**
  String durationHm(int h, int m);

  /// No description provided for @durationM.
  ///
  /// In de, this message translates to:
  /// **'{m} Min.'**
  String durationM(int m);

  /// No description provided for @prayerFajr.
  ///
  /// In de, this message translates to:
  /// **'Fajr'**
  String get prayerFajr;

  /// No description provided for @prayerSunrise.
  ///
  /// In de, this message translates to:
  /// **'Sonnenaufgang'**
  String get prayerSunrise;

  /// No description provided for @prayerDhuhr.
  ///
  /// In de, this message translates to:
  /// **'Dhuhr'**
  String get prayerDhuhr;

  /// No description provided for @prayerAsr.
  ///
  /// In de, this message translates to:
  /// **'Asr'**
  String get prayerAsr;

  /// No description provided for @prayerMaghrib.
  ///
  /// In de, this message translates to:
  /// **'Maghrib'**
  String get prayerMaghrib;

  /// No description provided for @prayerIsha.
  ///
  /// In de, this message translates to:
  /// **'Ischa'**
  String get prayerIsha;

  /// No description provided for @setLocationTitle.
  ///
  /// In de, this message translates to:
  /// **'Standort festlegen'**
  String get setLocationTitle;

  /// No description provided for @setLocationBody.
  ///
  /// In de, this message translates to:
  /// **'Gebetszeiten werden für deinen Standort berechnet – automatisch oder per Stadtauswahl.'**
  String get setLocationBody;

  /// No description provided for @setLocationAction.
  ///
  /// In de, this message translates to:
  /// **'Standort wählen'**
  String get setLocationAction;

  /// No description provided for @quranProgress.
  ///
  /// In de, this message translates to:
  /// **'Quran-Fortschritt'**
  String get quranProgress;

  /// No description provided for @pageOfTotal.
  ///
  /// In de, this message translates to:
  /// **'Seite {page} von {total}'**
  String pageOfTotal(int page, int total);

  /// No description provided for @quranNotStarted.
  ///
  /// In de, this message translates to:
  /// **'Beginne mit dem Lesen – dein Fortschritt wird hier angezeigt.'**
  String get quranNotStarted;

  /// No description provided for @continueReading.
  ///
  /// In de, this message translates to:
  /// **'Weiterlesen'**
  String get continueReading;

  /// No description provided for @startReading.
  ///
  /// In de, this message translates to:
  /// **'Lesen beginnen'**
  String get startReading;

  /// No description provided for @today.
  ///
  /// In de, this message translates to:
  /// **'Heute'**
  String get today;

  /// No description provided for @ayahOfTheDay.
  ///
  /// In de, this message translates to:
  /// **'Ayat des Tages'**
  String get ayahOfTheDay;

  /// No description provided for @surahRef.
  ///
  /// In de, this message translates to:
  /// **'Sure {name} ({surah}:{ayah})'**
  String surahRef(String name, int surah, int ayah);

  /// No description provided for @shortcutTasbih.
  ///
  /// In de, this message translates to:
  /// **'Tasbih-Zähler'**
  String get shortcutTasbih;

  /// No description provided for @shortcutQuran.
  ///
  /// In de, this message translates to:
  /// **'Quran lesen'**
  String get shortcutQuran;

  /// No description provided for @shortcutPrayerTimes.
  ///
  /// In de, this message translates to:
  /// **'Gebetszeiten'**
  String get shortcutPrayerTimes;

  /// No description provided for @shortcutQibla.
  ///
  /// In de, this message translates to:
  /// **'Qibla'**
  String get shortcutQibla;

  /// No description provided for @errorLoading.
  ///
  /// In de, this message translates to:
  /// **'Inhalte konnten nicht geladen werden.'**
  String get errorLoading;

  /// No description provided for @prayerSettingsTitle.
  ///
  /// In de, this message translates to:
  /// **'Gebetszeiten-Einstellungen'**
  String get prayerSettingsTitle;

  /// No description provided for @asrHanafi.
  ///
  /// In de, this message translates to:
  /// **'Hanafi'**
  String get asrHanafi;

  /// No description provided for @asrStandard.
  ///
  /// In de, this message translates to:
  /// **'Standard'**
  String get asrStandard;

  /// No description provided for @change.
  ///
  /// In de, this message translates to:
  /// **'Ändern'**
  String get change;

  /// No description provided for @previousDay.
  ///
  /// In de, this message translates to:
  /// **'Vorheriger Tag'**
  String get previousDay;

  /// No description provided for @nextDay.
  ///
  /// In de, this message translates to:
  /// **'Nächster Tag'**
  String get nextDay;

  /// No description provided for @prayerTimesNote.
  ///
  /// In de, this message translates to:
  /// **'Astronomisch berechnet, offline verfügbar. Zeiten in der Zeitzone dieses Geräts.'**
  String get prayerTimesNote;

  /// No description provided for @qiblaTitle.
  ///
  /// In de, this message translates to:
  /// **'Qibla-Richtung'**
  String get qiblaTitle;

  /// No description provided for @qiblaBearing.
  ///
  /// In de, this message translates to:
  /// **'{degrees}° von Norden im Uhrzeigersinn'**
  String qiblaBearing(String degrees);

  /// No description provided for @distanceToKaaba.
  ///
  /// In de, this message translates to:
  /// **'{km} km bis zur Kaaba'**
  String distanceToKaaba(String km);

  /// No description provided for @qiblaHowTo.
  ///
  /// In de, this message translates to:
  /// **'Richte die Oberseite deines Geräts nach Norden aus; die Qibla liegt in Richtung der Nadel. Der Live-Kompass mit Sensorkalibrierung folgt in Phase 5.'**
  String get qiblaHowTo;

  /// No description provided for @currentLocation.
  ///
  /// In de, this message translates to:
  /// **'Aktueller Standort'**
  String get currentLocation;

  /// No description provided for @locationErrorService.
  ///
  /// In de, this message translates to:
  /// **'Ortungsdienste sind deaktiviert.'**
  String get locationErrorService;

  /// No description provided for @locationErrorDenied.
  ///
  /// In de, this message translates to:
  /// **'Standortzugriff wurde nicht erlaubt.'**
  String get locationErrorDenied;

  /// No description provided for @locationErrorDeniedForever.
  ///
  /// In de, this message translates to:
  /// **'Standortzugriff dauerhaft abgelehnt. Bitte in den Systemeinstellungen erlauben oder eine Stadt wählen.'**
  String get locationErrorDeniedForever;

  /// No description provided for @locationErrorUnavailable.
  ///
  /// In de, this message translates to:
  /// **'Standort konnte nicht ermittelt werden.'**
  String get locationErrorUnavailable;

  /// No description provided for @manualCoordinates.
  ///
  /// In de, this message translates to:
  /// **'Koordinaten eingeben'**
  String get manualCoordinates;

  /// No description provided for @locationName.
  ///
  /// In de, this message translates to:
  /// **'Name (optional)'**
  String get locationName;

  /// No description provided for @latitude.
  ///
  /// In de, this message translates to:
  /// **'Breitengrad'**
  String get latitude;

  /// No description provided for @longitude.
  ///
  /// In de, this message translates to:
  /// **'Längengrad'**
  String get longitude;

  /// No description provided for @invalidCoordinates.
  ///
  /// In de, this message translates to:
  /// **'Ungültige Koordinaten (Breite −90…90, Länge −180…180).'**
  String get invalidCoordinates;

  /// No description provided for @cancel.
  ///
  /// In de, this message translates to:
  /// **'Abbrechen'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In de, this message translates to:
  /// **'Speichern'**
  String get save;

  /// No description provided for @locationTitle.
  ///
  /// In de, this message translates to:
  /// **'Standort'**
  String get locationTitle;

  /// No description provided for @locationPrivacyNote.
  ///
  /// In de, this message translates to:
  /// **'Dein Standort wird nur auf diesem Gerät gespeichert und ausschließlich zur Berechnung von Gebetszeiten und Qibla verwendet.'**
  String get locationPrivacyNote;

  /// No description provided for @useCurrentLocation.
  ///
  /// In de, this message translates to:
  /// **'Aktuellen Standort verwenden'**
  String get useCurrentLocation;

  /// No description provided for @searchCity.
  ///
  /// In de, this message translates to:
  /// **'Stadt suchen'**
  String get searchCity;

  /// No description provided for @noResults.
  ///
  /// In de, this message translates to:
  /// **'Keine Treffer'**
  String get noResults;

  /// No description provided for @calculationMethod.
  ///
  /// In de, this message translates to:
  /// **'Berechnungsmethode'**
  String get calculationMethod;

  /// No description provided for @calculationMethodNote.
  ///
  /// In de, this message translates to:
  /// **'Moscheen in deiner Region nutzen evtl. einen eigenen Kalender. Gleiche die Zeiten bei Bedarf mit den Minuten-Anpassungen an.'**
  String get calculationMethodNote;

  /// No description provided for @asrCalculation.
  ///
  /// In de, this message translates to:
  /// **'Asr-Berechnung'**
  String get asrCalculation;

  /// No description provided for @asrNote.
  ///
  /// In de, this message translates to:
  /// **'Standard (Schafiʿi, Maliki, Hanbali): Schattenlänge = 1× Gegenstand. Hanafi: Schattenlänge = 2× Gegenstand (spätere Asr-Zeit).'**
  String get asrNote;

  /// No description provided for @highLatitudeRule.
  ///
  /// In de, this message translates to:
  /// **'Hohe Breitengrade'**
  String get highLatitudeRule;

  /// No description provided for @highLatTwilight.
  ///
  /// In de, this message translates to:
  /// **'Dämmerungswinkel (empfohlen)'**
  String get highLatTwilight;

  /// No description provided for @highLatMiddle.
  ///
  /// In de, this message translates to:
  /// **'Mitte der Nacht'**
  String get highLatMiddle;

  /// No description provided for @highLatSeventh.
  ///
  /// In de, this message translates to:
  /// **'Siebtel der Nacht'**
  String get highLatSeventh;

  /// No description provided for @highLatitudeNote.
  ///
  /// In de, this message translates to:
  /// **'Im Norden (z. B. Deutschland im Sommer) erreicht die Sonne nicht immer den Winkel für Fajr und Ischa. Diese Regel legt dann eine Ersatzberechnung fest.'**
  String get highLatitudeNote;

  /// No description provided for @adjustments.
  ///
  /// In de, this message translates to:
  /// **'Manuelle Anpassung'**
  String get adjustments;

  /// No description provided for @adjustmentsNote.
  ///
  /// In de, this message translates to:
  /// **'Verschiebt einzelne Zeiten um bis zu ±30 Minuten, z. B. um sie an deine Moschee anzupassen.'**
  String get adjustmentsNote;

  /// No description provided for @hijriAdjustment.
  ///
  /// In de, this message translates to:
  /// **'Hidschri-Datum anpassen'**
  String get hijriAdjustment;

  /// No description provided for @daysShort.
  ///
  /// In de, this message translates to:
  /// **'T.'**
  String get daysShort;

  /// No description provided for @minutesShort.
  ///
  /// In de, this message translates to:
  /// **'Min.'**
  String get minutesShort;

  /// No description provided for @decrease.
  ///
  /// In de, this message translates to:
  /// **'Verringern'**
  String get decrease;

  /// No description provided for @increase.
  ///
  /// In de, this message translates to:
  /// **'Erhöhen'**
  String get increase;

  /// No description provided for @methodMwl.
  ///
  /// In de, this message translates to:
  /// **'Muslimische Weltliga'**
  String get methodMwl;

  /// No description provided for @methodTurkey.
  ///
  /// In de, this message translates to:
  /// **'Diyanet (Türkei)'**
  String get methodTurkey;

  /// No description provided for @methodEgypt.
  ///
  /// In de, this message translates to:
  /// **'Ägyptische Vermessungsbehörde'**
  String get methodEgypt;

  /// No description provided for @methodKarachi.
  ///
  /// In de, this message translates to:
  /// **'Universität Karachi'**
  String get methodKarachi;

  /// No description provided for @methodUmmAlQura.
  ///
  /// In de, this message translates to:
  /// **'Umm al-Qura (Mekka)'**
  String get methodUmmAlQura;

  /// No description provided for @methodIsna.
  ///
  /// In de, this message translates to:
  /// **'ISNA (Nordamerika)'**
  String get methodIsna;

  /// No description provided for @methodMoonsighting.
  ///
  /// In de, this message translates to:
  /// **'Moonsighting Committee'**
  String get methodMoonsighting;

  /// No description provided for @methodDubai.
  ///
  /// In de, this message translates to:
  /// **'Dubai'**
  String get methodDubai;

  /// No description provided for @methodKuwait.
  ///
  /// In de, this message translates to:
  /// **'Kuwait'**
  String get methodKuwait;

  /// No description provided for @methodQatar.
  ///
  /// In de, this message translates to:
  /// **'Katar'**
  String get methodQatar;

  /// No description provided for @methodSingapore.
  ///
  /// In de, this message translates to:
  /// **'Singapur (MUIS)'**
  String get methodSingapore;

  /// No description provided for @surahs.
  ///
  /// In de, this message translates to:
  /// **'Suren'**
  String get surahs;

  /// No description provided for @juz.
  ///
  /// In de, this message translates to:
  /// **'Juz'**
  String get juz;

  /// No description provided for @bookmarks.
  ///
  /// In de, this message translates to:
  /// **'Lesezeichen'**
  String get bookmarks;

  /// No description provided for @searchSurah.
  ///
  /// In de, this message translates to:
  /// **'Sure suchen (Name oder Nummer)'**
  String get searchSurah;

  /// No description provided for @juzNumber.
  ///
  /// In de, this message translates to:
  /// **'Juz {n}'**
  String juzNumber(int n);

  /// No description provided for @startsAt.
  ///
  /// In de, this message translates to:
  /// **'Beginnt bei {surah} {ref}'**
  String startsAt(String surah, String ref);

  /// No description provided for @noBookmarks.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Lesezeichen'**
  String get noBookmarks;

  /// No description provided for @noBookmarksBody.
  ///
  /// In de, this message translates to:
  /// **'Tippe beim Lesen auf das Lesezeichen-Symbol eines Verses.'**
  String get noBookmarksBody;

  /// No description provided for @meccan.
  ///
  /// In de, this message translates to:
  /// **'mekkanisch'**
  String get meccan;

  /// No description provided for @medinan.
  ///
  /// In de, this message translates to:
  /// **'medinensisch'**
  String get medinan;

  /// No description provided for @ayahCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Vers} other{{count} Verse}}'**
  String ayahCount(int count);

  /// No description provided for @readerSettings.
  ///
  /// In de, this message translates to:
  /// **'Leseeinstellungen'**
  String get readerSettings;

  /// No description provided for @previousSurah.
  ///
  /// In de, this message translates to:
  /// **'Vorherige Sure'**
  String get previousSurah;

  /// No description provided for @nextSurah.
  ///
  /// In de, this message translates to:
  /// **'Nächste Sure'**
  String get nextSurah;

  /// No description provided for @sajda.
  ///
  /// In de, this message translates to:
  /// **'Niederwerfung (Sadschda)'**
  String get sajda;

  /// No description provided for @addBookmark.
  ///
  /// In de, this message translates to:
  /// **'Lesezeichen setzen'**
  String get addBookmark;

  /// No description provided for @removeBookmark.
  ///
  /// In de, this message translates to:
  /// **'Lesezeichen entfernen'**
  String get removeBookmark;

  /// No description provided for @arabicFontSize.
  ///
  /// In de, this message translates to:
  /// **'Arabische Schriftgröße'**
  String get arabicFontSize;

  /// No description provided for @showTransliteration.
  ///
  /// In de, this message translates to:
  /// **'Umschrift anzeigen'**
  String get showTransliteration;

  /// No description provided for @translation.
  ///
  /// In de, this message translates to:
  /// **'Übersetzung'**
  String get translation;

  /// No description provided for @translationAuto.
  ///
  /// In de, this message translates to:
  /// **'Wie App-Sprache'**
  String get translationAuto;

  /// No description provided for @translationNone.
  ///
  /// In de, this message translates to:
  /// **'Keine Übersetzung'**
  String get translationNone;

  /// No description provided for @targetReached.
  ///
  /// In de, this message translates to:
  /// **'Ziel erreicht – möge Allah es annehmen.'**
  String get targetReached;

  /// No description provided for @resetCounterTitle.
  ///
  /// In de, this message translates to:
  /// **'Zähler zurücksetzen?'**
  String get resetCounterTitle;

  /// No description provided for @resetCounterBody.
  ///
  /// In de, this message translates to:
  /// **'Die aktuelle Sitzung wird im Verlauf gespeichert und der Zähler auf 0 gesetzt.'**
  String get resetCounterBody;

  /// No description provided for @reset.
  ///
  /// In de, this message translates to:
  /// **'Zurücksetzen'**
  String get reset;

  /// No description provided for @target.
  ///
  /// In de, this message translates to:
  /// **'Ziel'**
  String get target;

  /// No description provided for @noTarget.
  ///
  /// In de, this message translates to:
  /// **'Ohne Ziel'**
  String get noTarget;

  /// No description provided for @customTarget.
  ///
  /// In de, this message translates to:
  /// **'Eigenes Ziel'**
  String get customTarget;

  /// No description provided for @targetValue.
  ///
  /// In de, this message translates to:
  /// **'Ziel: {n}'**
  String targetValue(int n);

  /// No description provided for @tasbihTitle.
  ///
  /// In de, this message translates to:
  /// **'Tasbih'**
  String get tasbihTitle;

  /// No description provided for @tasbihTapLabel.
  ///
  /// In de, this message translates to:
  /// **'Zählen, aktuell {count}'**
  String tasbihTapLabel(int count);

  /// No description provided for @vibration.
  ///
  /// In de, this message translates to:
  /// **'Vibration'**
  String get vibration;

  /// No description provided for @last7Days.
  ///
  /// In de, this message translates to:
  /// **'Letzte 7 Tage'**
  String get last7Days;

  /// No description provided for @sessionHistory.
  ///
  /// In de, this message translates to:
  /// **'Verlauf'**
  String get sessionHistory;

  /// No description provided for @clear.
  ///
  /// In de, this message translates to:
  /// **'Leeren'**
  String get clear;

  /// No description provided for @noSessions.
  ///
  /// In de, this message translates to:
  /// **'Noch keine abgeschlossenen Sitzungen.'**
  String get noSessions;

  /// No description provided for @tasbihSourceNote.
  ///
  /// In de, this message translates to:
  /// **'Nach jedem Gebet je 33× Subḥāna-llāh, Al-ḥamdu li-llāh und Allāhu akbar – überliefert u. a. in Sahih Muslim 597.'**
  String get tasbihSourceNote;

  /// No description provided for @dhikrSubhanallah.
  ///
  /// In de, this message translates to:
  /// **'Gepriesen sei Allah.'**
  String get dhikrSubhanallah;

  /// No description provided for @dhikrAlhamdulillah.
  ///
  /// In de, this message translates to:
  /// **'Alles Lob gebührt Allah.'**
  String get dhikrAlhamdulillah;

  /// No description provided for @dhikrAllahuakbar.
  ///
  /// In de, this message translates to:
  /// **'Allah ist größer.'**
  String get dhikrAllahuakbar;

  /// No description provided for @dhikrLailahaillallah.
  ///
  /// In de, this message translates to:
  /// **'Es gibt keinen Gott außer Allah.'**
  String get dhikrLailahaillallah;

  /// No description provided for @dhikrAstaghfirullah.
  ///
  /// In de, this message translates to:
  /// **'Ich bitte Allah um Vergebung.'**
  String get dhikrAstaghfirullah;

  /// No description provided for @dhikrSubhanallahWabihamdihi.
  ///
  /// In de, this message translates to:
  /// **'Gepriesen sei Allah, und Ihm gebührt das Lob.'**
  String get dhikrSubhanallahWabihamdihi;

  /// No description provided for @dhikrLahawla.
  ///
  /// In de, this message translates to:
  /// **'Es gibt keine Macht und keine Kraft außer durch Allah.'**
  String get dhikrLahawla;

  /// No description provided for @dhikrSalawat.
  ///
  /// In de, this message translates to:
  /// **'O Allah, segne Muhammad.'**
  String get dhikrSalawat;

  /// No description provided for @available.
  ///
  /// In de, this message translates to:
  /// **'Verfügbar'**
  String get available;

  /// No description provided for @inPreparation.
  ///
  /// In de, this message translates to:
  /// **'In Vorbereitung'**
  String get inPreparation;

  /// No description provided for @inPreparationNote.
  ///
  /// In de, this message translates to:
  /// **'Diese Module werden mit geprüften Quellen erstellt und erscheinen, sobald sie fertig sind.'**
  String get inPreparationNote;

  /// No description provided for @phase.
  ///
  /// In de, this message translates to:
  /// **'Phase {n}'**
  String phase(int n);

  /// No description provided for @moduleWudu.
  ///
  /// In de, this message translates to:
  /// **'Wudu (Waschung)'**
  String get moduleWudu;

  /// No description provided for @moduleLearnPrayer.
  ///
  /// In de, this message translates to:
  /// **'Beten lernen'**
  String get moduleLearnPrayer;

  /// No description provided for @moduleDuas.
  ///
  /// In de, this message translates to:
  /// **'Duas & Dhikr'**
  String get moduleDuas;

  /// No description provided for @moduleIslamBasics.
  ///
  /// In de, this message translates to:
  /// **'Islam lernen'**
  String get moduleIslamBasics;

  /// No description provided for @moduleRamadan.
  ///
  /// In de, this message translates to:
  /// **'Ramadan-Center'**
  String get moduleRamadan;

  /// No description provided for @moduleChildren.
  ///
  /// In de, this message translates to:
  /// **'Kinder-Modus'**
  String get moduleChildren;

  /// No description provided for @moduleAi.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ AI'**
  String get moduleAi;

  /// No description provided for @themeNatural.
  ///
  /// In de, this message translates to:
  /// **'Natural'**
  String get themeNatural;

  /// No description provided for @themeNight.
  ///
  /// In de, this message translates to:
  /// **'Nacht'**
  String get themeNight;

  /// No description provided for @themeHeritage.
  ///
  /// In de, this message translates to:
  /// **'Heritage'**
  String get themeHeritage;

  /// No description provided for @themeNaturalDesc.
  ///
  /// In de, this message translates to:
  /// **'Elfenbein, Salbeigrün und Terrakotta – hell und ruhig.'**
  String get themeNaturalDesc;

  /// No description provided for @themeNightDesc.
  ///
  /// In de, this message translates to:
  /// **'Nachtblau, Lavendel und Silber – angenehm zum Lesen bei Nacht.'**
  String get themeNightDesc;

  /// No description provided for @themeHeritageDesc.
  ///
  /// In de, this message translates to:
  /// **'Sand, Olivgrün, Erdbraun und mattes Gold – traditionell.'**
  String get themeHeritageDesc;

  /// No description provided for @appearance.
  ///
  /// In de, this message translates to:
  /// **'Design'**
  String get appearance;

  /// No description provided for @autoTheme.
  ///
  /// In de, this message translates to:
  /// **'Automatischer Wechsel'**
  String get autoTheme;

  /// No description provided for @autoThemeOff.
  ///
  /// In de, this message translates to:
  /// **'Aus'**
  String get autoThemeOff;

  /// No description provided for @autoThemeSystem.
  ///
  /// In de, this message translates to:
  /// **'Mit Systemeinstellung'**
  String get autoThemeSystem;

  /// No description provided for @autoThemeSystemDesc.
  ///
  /// In de, this message translates to:
  /// **'Nacht-Design, wenn das Gerät im Dunkelmodus ist.'**
  String get autoThemeSystemDesc;

  /// No description provided for @autoThemePrayer.
  ///
  /// In de, this message translates to:
  /// **'Nach Gebetszeiten'**
  String get autoThemePrayer;

  /// No description provided for @autoThemePrayerDesc.
  ///
  /// In de, this message translates to:
  /// **'Nacht-Design von Maghrib bis Sonnenaufgang.'**
  String get autoThemePrayerDesc;

  /// No description provided for @autoThemePrayerNeedsLocation.
  ///
  /// In de, this message translates to:
  /// **'Benötigt einen Standort für Gebetszeiten.'**
  String get autoThemePrayerNeedsLocation;

  /// No description provided for @autoThemeNote.
  ///
  /// In de, this message translates to:
  /// **'Außerhalb der Nachtzeit bleibt dein gewähltes Design aktiv.'**
  String get autoThemeNote;

  /// No description provided for @yourName.
  ///
  /// In de, this message translates to:
  /// **'Dein Name'**
  String get yourName;

  /// No description provided for @yourNameHint.
  ///
  /// In de, this message translates to:
  /// **'Wie sollen wir dich begrüßen?'**
  String get yourNameHint;

  /// No description provided for @addYourName.
  ///
  /// In de, this message translates to:
  /// **'Namen hinzufügen'**
  String get addYourName;

  /// No description provided for @localProfileNote.
  ///
  /// In de, this message translates to:
  /// **'Lokal auf diesem Gerät gespeichert'**
  String get localProfileNote;

  /// No description provided for @cloudAccountNotConnected.
  ///
  /// In de, this message translates to:
  /// **'Cloud-Konto & Synchronisierung: Das Supabase-Backend ist noch nicht verbunden (Phase 8). Alle Daten bleiben bis dahin auf diesem Gerät.'**
  String get cloudAccountNotConnected;

  /// No description provided for @language.
  ///
  /// In de, this message translates to:
  /// **'Sprache'**
  String get language;

  /// No description provided for @systemLanguage.
  ///
  /// In de, this message translates to:
  /// **'Gerätesprache'**
  String get systemLanguage;

  /// No description provided for @notSet.
  ///
  /// In de, this message translates to:
  /// **'Nicht festgelegt'**
  String get notSet;

  /// No description provided for @customizeHome.
  ///
  /// In de, this message translates to:
  /// **'Startseite anpassen'**
  String get customizeHome;

  /// No description provided for @privacyAndData.
  ///
  /// In de, this message translates to:
  /// **'Datenschutz & Daten'**
  String get privacyAndData;

  /// No description provided for @privacySubtitle.
  ///
  /// In de, this message translates to:
  /// **'Export und Löschung deiner Daten'**
  String get privacySubtitle;

  /// No description provided for @sourcesTitle.
  ///
  /// In de, this message translates to:
  /// **'Quellen & Lizenzen'**
  String get sourcesTitle;

  /// No description provided for @sourcesSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Herkunft aller religiösen Inhalte'**
  String get sourcesSubtitle;

  /// No description provided for @hijriAndGregorian.
  ///
  /// In de, this message translates to:
  /// **'Hidschri- & gregorianisches Datum'**
  String get hijriAndGregorian;

  /// No description provided for @shortcuts.
  ///
  /// In de, this message translates to:
  /// **'Schnellzugriffe'**
  String get shortcuts;

  /// No description provided for @exportData.
  ///
  /// In de, this message translates to:
  /// **'Daten exportieren'**
  String get exportData;

  /// No description provided for @exportDataDesc.
  ///
  /// In de, this message translates to:
  /// **'Alle gespeicherten Daten als JSON (DSGVO Art. 20)'**
  String get exportDataDesc;

  /// No description provided for @deleteAllData.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten löschen'**
  String get deleteAllData;

  /// No description provided for @deleteAllDataDesc.
  ///
  /// In de, this message translates to:
  /// **'Entfernt alle SIRAJ-Daten von diesem Gerät (DSGVO Art. 17)'**
  String get deleteAllDataDesc;

  /// No description provided for @deleteAllDataBody.
  ///
  /// In de, this message translates to:
  /// **'Name, Standort, Einstellungen, Lesezeichen, Lesefortschritt und Tasbih-Verlauf werden unwiderruflich gelöscht.'**
  String get deleteAllDataBody;

  /// No description provided for @delete.
  ///
  /// In de, this message translates to:
  /// **'Löschen'**
  String get delete;

  /// No description provided for @dataDeleted.
  ///
  /// In de, this message translates to:
  /// **'Alle Daten wurden gelöscht.'**
  String get dataDeleted;

  /// No description provided for @close.
  ///
  /// In de, this message translates to:
  /// **'Schließen'**
  String get close;

  /// No description provided for @copy.
  ///
  /// In de, this message translates to:
  /// **'Kopieren'**
  String get copy;

  /// No description provided for @copied.
  ///
  /// In de, this message translates to:
  /// **'In die Zwischenablage kopiert'**
  String get copied;

  /// No description provided for @privacyLocalTitle.
  ///
  /// In de, this message translates to:
  /// **'Deine Daten bleiben auf deinem Gerät'**
  String get privacyLocalTitle;

  /// No description provided for @privacyLocalBody.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ speichert Name, Einstellungen, Standort, Lesefortschritt, Lesezeichen und Tasbih-Statistiken nur lokal. Es gibt kein Tracking und keine Werbung. Deine religiöse Aktivität wird niemals öffentlich angezeigt.'**
  String get privacyLocalBody;

  /// No description provided for @sourcesIntro.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ zeigt religiöse Inhalte nur aus nachvollziehbaren Quellen. Der Qurantext wird niemals durch KI erzeugt oder verändert.'**
  String get sourcesIntro;

  /// No description provided for @quranText.
  ///
  /// In de, this message translates to:
  /// **'Qurantext & Übersetzungen'**
  String get quranText;

  /// No description provided for @transliteration.
  ///
  /// In de, this message translates to:
  /// **'Umschrift'**
  String get transliteration;

  /// No description provided for @quranIntegrityNote.
  ///
  /// In de, this message translates to:
  /// **'Alle Quran-Dateien sind mit SHA-256-Prüfsummen versiegelt; automatisierte Tests verhindern jede Veränderung.'**
  String get quranIntegrityNote;

  /// No description provided for @otherSources.
  ///
  /// In de, this message translates to:
  /// **'Weitere Quellen'**
  String get otherSources;

  /// No description provided for @prayerTimes.
  ///
  /// In de, this message translates to:
  /// **'Gebetszeiten'**
  String get prayerTimes;

  /// No description provided for @hijriCalendar.
  ///
  /// In de, this message translates to:
  /// **'Hidschri-Kalender'**
  String get hijriCalendar;

  /// No description provided for @religiousDisclaimer.
  ///
  /// In de, this message translates to:
  /// **'Übersetzungen geben die Bedeutung wieder und ersetzen nicht den arabischen Originaltext. Bei Fragen zu religiösen Urteilen wende dich an qualifizierte Gelehrte.'**
  String get religiousDisclaimer;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>[
    'ar',
    'de',
    'en',
    'it',
    'sq',
    'tr',
  ].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'de':
      return AppLocalizationsDe();
    case 'en':
      return AppLocalizationsEn();
    case 'it':
      return AppLocalizationsIt();
    case 'sq':
      return AppLocalizationsSq();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
