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
  /// **'Ohne Kompasssensor: Richte die Oberseite deines Geräts nach Norden aus; die Qibla liegt in Richtung der Nadel.'**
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

  /// No description provided for @addFavorite.
  ///
  /// In de, this message translates to:
  /// **'Zu Favoriten'**
  String get addFavorite;

  /// No description provided for @removeFavorite.
  ///
  /// In de, this message translates to:
  /// **'Aus Favoriten entfernen'**
  String get removeFavorite;

  /// No description provided for @favorites.
  ///
  /// In de, this message translates to:
  /// **'Favoriten'**
  String get favorites;

  /// No description provided for @noFavorites.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Favoriten'**
  String get noFavorites;

  /// No description provided for @noFavoritesBody.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf das Herz bei einem Dua, um es hier zu speichern.'**
  String get noFavoritesBody;

  /// No description provided for @duasTitle.
  ///
  /// In de, this message translates to:
  /// **'Duas & Dhikr'**
  String get duasTitle;

  /// No description provided for @duaCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Dua} other{{count} Duas}}'**
  String duaCount(int count);

  /// No description provided for @repeatCounter.
  ///
  /// In de, this message translates to:
  /// **'{count} / {total}'**
  String repeatCounter(int count, int total);

  /// No description provided for @resetCounter.
  ///
  /// In de, this message translates to:
  /// **'Zähler zurücksetzen'**
  String get resetCounter;

  /// No description provided for @meaningDraft.
  ///
  /// In de, this message translates to:
  /// **'Bedeutung (SIRAJ-Übertragung, Prüfung ausstehend)'**
  String get meaningDraft;

  /// No description provided for @hadithEnglishSource.
  ///
  /// In de, this message translates to:
  /// **'Hadith-Übersetzung (Englisch, aus der Quelle)'**
  String get hadithEnglishSource;

  /// No description provided for @hadithBookRef.
  ///
  /// In de, this message translates to:
  /// **'Buch {book}, Hadith {hadith}'**
  String hadithBookRef(int book, int hadith);

  /// No description provided for @hadithSourceNote.
  ///
  /// In de, this message translates to:
  /// **'Arabischer Text und englische Übersetzung unverändert aus hadith-api (fawazahmed0, gemeinfrei).'**
  String get hadithSourceNote;

  /// No description provided for @reviewPending.
  ///
  /// In de, this message translates to:
  /// **'Gelehrtenprüfung ausstehend'**
  String get reviewPending;

  /// No description provided for @reviewPendingBody.
  ///
  /// In de, this message translates to:
  /// **'Erklärungen, Umschriften und Bedeutungsübertragungen stammen vom SIRAJ-Team und werden noch von qualifizierten Gelehrten geprüft. Quran- und Hadithtexte selbst sind unverändert aus den angegebenen Quellen.'**
  String get reviewPendingBody;

  /// No description provided for @contentFallbackNote.
  ///
  /// In de, this message translates to:
  /// **'Dieser Text liegt noch nicht in deiner Sprache vor.'**
  String get contentFallbackNote;

  /// No description provided for @contentLoadError.
  ///
  /// In de, this message translates to:
  /// **'Inhalt konnte nicht geladen werden'**
  String get contentLoadError;

  /// No description provided for @contentReviewFooter.
  ///
  /// In de, this message translates to:
  /// **'Alle Lerninhalte nennen ihre Quellen. Erklärungen des SIRAJ-Teams sind bis zur Gelehrtenprüfung gekennzeichnet.'**
  String get contentReviewFooter;

  /// No description provided for @openInQuran.
  ///
  /// In de, this message translates to:
  /// **'Im Quran öffnen'**
  String get openInQuran;

  /// No description provided for @beginnerMode.
  ///
  /// In de, this message translates to:
  /// **'Anfängermodus'**
  String get beginnerMode;

  /// No description provided for @beginnerModeDesc.
  ///
  /// In de, this message translates to:
  /// **'Zeigt Umschrift und Bedeutung unter dem arabischen Text'**
  String get beginnerModeDesc;

  /// No description provided for @steps.
  ///
  /// In de, this message translates to:
  /// **'Schritte'**
  String get steps;

  /// No description provided for @stepsDone.
  ///
  /// In de, this message translates to:
  /// **'{done} von {total}'**
  String stepsDone(int done, int total);

  /// No description provided for @markStepDone.
  ///
  /// In de, this message translates to:
  /// **'Schritt {n} erledigt'**
  String markStepDone(int n);

  /// No description provided for @madhabDifferences.
  ///
  /// In de, this message translates to:
  /// **'Unterschiede der Rechtsschulen'**
  String get madhabDifferences;

  /// No description provided for @madhabNote.
  ///
  /// In de, this message translates to:
  /// **'Alle genannten Ansichten sind anerkannte Positionen. Folge der Rechtsschule deiner Gemeinde oder frage einen Gelehrten.'**
  String get madhabNote;

  /// No description provided for @postureIllustration.
  ///
  /// In de, this message translates to:
  /// **'Abbildung der Gebetshaltung'**
  String get postureIllustration;

  /// No description provided for @sectionSalah.
  ///
  /// In de, this message translates to:
  /// **'Beten lernen'**
  String get sectionSalah;

  /// No description provided for @sectionBasics.
  ///
  /// In de, this message translates to:
  /// **'Grundlagen des Islam'**
  String get sectionBasics;

  /// No description provided for @nawawiTitle.
  ///
  /// In de, this message translates to:
  /// **'40 Hadithe an-Nawawi'**
  String get nawawiTitle;

  /// No description provided for @nawawiIntro.
  ///
  /// In de, this message translates to:
  /// **'Die vollständige Sammlung des Imam an-Nawawi – arabischer Text und englische Übersetzung unverändert aus der Quelle.'**
  String get nawawiIntro;

  /// No description provided for @prophetsTitle.
  ///
  /// In de, this message translates to:
  /// **'Propheten im Quran'**
  String get prophetsTitle;

  /// No description provided for @prophetsIntro.
  ///
  /// In de, this message translates to:
  /// **'Die 25 im Quran namentlich genannten Propheten. Tippe auf einen Namen, um einen Vers zu lesen, der ihn erwähnt.'**
  String get prophetsIntro;

  /// No description provided for @ramadanCenter.
  ///
  /// In de, this message translates to:
  /// **'Ramadan-Zentrum'**
  String get ramadanCenter;

  /// No description provided for @ramadanDayOf.
  ///
  /// In de, this message translates to:
  /// **'Tag {day} von {total}'**
  String ramadanDayOf(int day, int total);

  /// No description provided for @ramadanStartsIn.
  ///
  /// In de, this message translates to:
  /// **'{days, plural, =0{Beginnt heute Abend} =1{Beginnt in 1 Tag} other{Beginnt in {days} Tagen}}'**
  String ramadanStartsIn(int days);

  /// No description provided for @eidAlFitrOn.
  ///
  /// In de, this message translates to:
  /// **'Eid al-Fitr: {date}'**
  String eidAlFitrOn(String date);

  /// No description provided for @ramadanDateNote.
  ///
  /// In de, this message translates to:
  /// **'Berechnet nach Umm al-Qura. Der Beginn nach Mondsichtung kann um einen Tag abweichen – anpassbar unter Gebet → Einstellungen.'**
  String get ramadanDateNote;

  /// No description provided for @ramadanNeedsLocation.
  ///
  /// In de, this message translates to:
  /// **'Standort festlegen, um Sahur- und Iftar-Zeiten zu sehen'**
  String get ramadanNeedsLocation;

  /// No description provided for @suhoorEnds.
  ///
  /// In de, this message translates to:
  /// **'Sahur endet (Fajr)'**
  String get suhoorEnds;

  /// No description provided for @iftar.
  ///
  /// In de, this message translates to:
  /// **'Iftar (Maghrib)'**
  String get iftar;

  /// No description provided for @suhoorShort.
  ///
  /// In de, this message translates to:
  /// **'Sahur'**
  String get suhoorShort;

  /// No description provided for @iftarShort.
  ///
  /// In de, this message translates to:
  /// **'Iftar'**
  String get iftarShort;

  /// No description provided for @fastingTracker.
  ///
  /// In de, this message translates to:
  /// **'Fasten-Tracker'**
  String get fastingTracker;

  /// No description provided for @fastsKept.
  ///
  /// In de, this message translates to:
  /// **'gefastet'**
  String get fastsKept;

  /// No description provided for @fastsMissed.
  ///
  /// In de, this message translates to:
  /// **'versäumt'**
  String get fastsMissed;

  /// No description provided for @qadaOutstanding.
  ///
  /// In de, this message translates to:
  /// **'nachzuholen'**
  String get qadaOutstanding;

  /// No description provided for @qadaMadeUp.
  ///
  /// In de, this message translates to:
  /// **'Nachgeholt: {count}'**
  String qadaMadeUp(int count);

  /// No description provided for @qadaAdd.
  ///
  /// In de, this message translates to:
  /// **'+1 nachgeholt'**
  String get qadaAdd;

  /// No description provided for @undo.
  ///
  /// In de, this message translates to:
  /// **'Rückgängig'**
  String get undo;

  /// No description provided for @fastStatusFasted.
  ///
  /// In de, this message translates to:
  /// **'Gefastet'**
  String get fastStatusFasted;

  /// No description provided for @fastStatusMissed.
  ///
  /// In de, this message translates to:
  /// **'Versäumt'**
  String get fastStatusMissed;

  /// No description provided for @fastStatusExcused.
  ///
  /// In de, this message translates to:
  /// **'Befreit (Krankheit, Reise …)'**
  String get fastStatusExcused;

  /// No description provided for @quranPlan.
  ///
  /// In de, this message translates to:
  /// **'Quran-Plan: 30 Juz'**
  String get quranPlan;

  /// No description provided for @quranPlanDesc.
  ///
  /// In de, this message translates to:
  /// **'Ein Juz pro Tag – {count} von 30 gelesen'**
  String quranPlanDesc(int count);

  /// No description provided for @readNextJuz.
  ///
  /// In de, this message translates to:
  /// **'Nächsten Juz lesen'**
  String get readNextJuz;

  /// No description provided for @dailyGoals.
  ///
  /// In de, this message translates to:
  /// **'Tagesziele'**
  String get dailyGoals;

  /// No description provided for @addGoal.
  ///
  /// In de, this message translates to:
  /// **'Ziel hinzufügen'**
  String get addGoal;

  /// No description provided for @goalHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Tarawih beten'**
  String get goalHint;

  /// No description provided for @noGoals.
  ///
  /// In de, this message translates to:
  /// **'Lege eigene Ziele für jeden Tag an – nur für dich sichtbar.'**
  String get noGoals;

  /// No description provided for @ramadanDuas.
  ///
  /// In de, this message translates to:
  /// **'Duas im Ramadan'**
  String get ramadanDuas;

  /// No description provided for @lessonFasting.
  ///
  /// In de, this message translates to:
  /// **'Das Fasten – Grundlagen'**
  String get lessonFasting;

  /// No description provided for @eidInfo.
  ///
  /// In de, this message translates to:
  /// **'Eid & Zakat al-Fitr'**
  String get eidInfo;

  /// No description provided for @privateDataNote.
  ///
  /// In de, this message translates to:
  /// **'Deine Fasten- und Zieldaten bleiben privat auf diesem Gerät.'**
  String get privateDataNote;

  /// No description provided for @zakatCalculator.
  ///
  /// In de, this message translates to:
  /// **'Zakat-Rechner'**
  String get zakatCalculator;

  /// No description provided for @zakatIntro.
  ///
  /// In de, this message translates to:
  /// **'Berechnet 2,5 % auf zakatpflichtiges Vermögen, das ein Mondjahr lang den Nisab erreicht hat. Eingaben werden nicht gespeichert.'**
  String get zakatIntro;

  /// No description provided for @zakatPrices.
  ///
  /// In de, this message translates to:
  /// **'Tagespreise (deine Währung)'**
  String get zakatPrices;

  /// No description provided for @zakatGoldPrice.
  ///
  /// In de, this message translates to:
  /// **'Goldpreis pro Gramm'**
  String get zakatGoldPrice;

  /// No description provided for @zakatSilverPrice.
  ///
  /// In de, this message translates to:
  /// **'Silberpreis pro Gramm'**
  String get zakatSilverPrice;

  /// No description provided for @zakatAssets.
  ///
  /// In de, this message translates to:
  /// **'Vermögen'**
  String get zakatAssets;

  /// No description provided for @zakatCash.
  ///
  /// In de, this message translates to:
  /// **'Bargeld & Guthaben'**
  String get zakatCash;

  /// No description provided for @zakatGoldGrams.
  ///
  /// In de, this message translates to:
  /// **'Gold'**
  String get zakatGoldGrams;

  /// No description provided for @zakatSilverGrams.
  ///
  /// In de, this message translates to:
  /// **'Silber'**
  String get zakatSilverGrams;

  /// No description provided for @zakatTrade.
  ///
  /// In de, this message translates to:
  /// **'Handelsware'**
  String get zakatTrade;

  /// No description provided for @zakatReceivables.
  ///
  /// In de, this message translates to:
  /// **'Sichere Forderungen'**
  String get zakatReceivables;

  /// No description provided for @zakatDebts.
  ///
  /// In de, this message translates to:
  /// **'Fällige Schulden'**
  String get zakatDebts;

  /// No description provided for @nisabGold.
  ///
  /// In de, this message translates to:
  /// **'Nisab Gold (85 g)'**
  String get nisabGold;

  /// No description provided for @nisabSilver.
  ///
  /// In de, this message translates to:
  /// **'Nisab Silber (595 g)'**
  String get nisabSilver;

  /// No description provided for @nisabGoldValue.
  ///
  /// In de, this message translates to:
  /// **'Nisab (Gold)'**
  String get nisabGoldValue;

  /// No description provided for @nisabSilverValue.
  ///
  /// In de, this message translates to:
  /// **'Nisab (Silber)'**
  String get nisabSilverValue;

  /// No description provided for @zakatNetAssets.
  ///
  /// In de, this message translates to:
  /// **'Zakatpflichtiges Nettovermögen'**
  String get zakatNetAssets;

  /// No description provided for @zakatDue.
  ///
  /// In de, this message translates to:
  /// **'Zakat (2,5 %)'**
  String get zakatDue;

  /// No description provided for @zakatNotDue.
  ///
  /// In de, this message translates to:
  /// **'Der Nisab ist nicht erreicht – keine Zakat fällig.'**
  String get zakatNotDue;

  /// No description provided for @zakatEnterPrice.
  ///
  /// In de, this message translates to:
  /// **'Bitte den aktuellen Preis des gewählten Metalls eingeben.'**
  String get zakatEnterPrice;

  /// No description provided for @zakatDisclaimer.
  ///
  /// In de, this message translates to:
  /// **'Hilfsmittel zur Orientierung. Für Sonderfälle (Unternehmen, Renten, Immobilien) frage einen Gelehrten.'**
  String get zakatDisclaimer;

  /// No description provided for @zakatLearnMore.
  ///
  /// In de, this message translates to:
  /// **'Mehr zur Zakat'**
  String get zakatLearnMore;

  /// No description provided for @kidsAlphabet.
  ///
  /// In de, this message translates to:
  /// **'Arabisches Alphabet'**
  String get kidsAlphabet;

  /// No description provided for @kidsSurahs.
  ///
  /// In de, this message translates to:
  /// **'Kurze Suren'**
  String get kidsSurahs;

  /// No description provided for @kidsDuas.
  ///
  /// In de, this message translates to:
  /// **'Kleine Duas'**
  String get kidsDuas;

  /// No description provided for @kidsQuiz.
  ///
  /// In de, this message translates to:
  /// **'Quiz'**
  String get kidsQuiz;

  /// No description provided for @kidsLearnedOf.
  ///
  /// In de, this message translates to:
  /// **'{done} von {total} gelernt'**
  String kidsLearnedOf(int done, int total);

  /// No description provided for @kidsBestScore.
  ///
  /// In de, this message translates to:
  /// **'Bestes Ergebnis: {score}'**
  String kidsBestScore(int score);

  /// No description provided for @kidsStars.
  ///
  /// In de, this message translates to:
  /// **'Du hast {count} Sterne gesammelt!'**
  String kidsStars(int count);

  /// No description provided for @kidsEnterDesc.
  ///
  /// In de, this message translates to:
  /// **'Kindgerechte Oberfläche mit Eltern-PIN'**
  String get kidsEnterDesc;

  /// No description provided for @kidsExit.
  ///
  /// In de, this message translates to:
  /// **'Kindermodus verlassen'**
  String get kidsExit;

  /// No description provided for @kidsLearned.
  ///
  /// In de, this message translates to:
  /// **'Gelernt!'**
  String get kidsLearned;

  /// No description provided for @kidsMarkLearned.
  ///
  /// In de, this message translates to:
  /// **'Ich kann es!'**
  String get kidsMarkLearned;

  /// No description provided for @kidsStatsParents.
  ///
  /// In de, this message translates to:
  /// **'Quiz gespielt: {count} · Bestes Ergebnis: {best}'**
  String kidsStatsParents(int count, int best);

  /// No description provided for @letterForms.
  ///
  /// In de, this message translates to:
  /// **'Formen: allein · Anfang · Mitte · Ende'**
  String get letterForms;

  /// No description provided for @letterFormsLegend.
  ///
  /// In de, this message translates to:
  /// **'von rechts nach links'**
  String get letterFormsLegend;

  /// No description provided for @quizWhichLetter.
  ///
  /// In de, this message translates to:
  /// **'Wie heißt dieser Buchstabe?'**
  String get quizWhichLetter;

  /// No description provided for @quizWhichProphet.
  ///
  /// In de, this message translates to:
  /// **'Welcher Prophet ist das?'**
  String get quizWhichProphet;

  /// No description provided for @quizAyahCount.
  ///
  /// In de, this message translates to:
  /// **'Wie viele Verse hat die Sure {surah}?'**
  String quizAyahCount(String surah);

  /// No description provided for @quizResult.
  ///
  /// In de, this message translates to:
  /// **'{score} von {total} richtig!'**
  String quizResult(int score, int total);

  /// No description provided for @quizAgain.
  ///
  /// In de, this message translates to:
  /// **'Nochmal spielen'**
  String get quizAgain;

  /// No description provided for @next.
  ///
  /// In de, this message translates to:
  /// **'Weiter'**
  String get next;

  /// No description provided for @ok.
  ///
  /// In de, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @parentControls.
  ///
  /// In de, this message translates to:
  /// **'Eltern-Bereich'**
  String get parentControls;

  /// No description provided for @parentControlsDesc.
  ///
  /// In de, this message translates to:
  /// **'Mit einer PIN kann der Kindermodus nur von Eltern verlassen werden. Die PIN wird nur verschlüsselt (gehasht) auf diesem Gerät gespeichert.'**
  String get parentControlsDesc;

  /// No description provided for @parentPin.
  ///
  /// In de, this message translates to:
  /// **'Eltern-PIN'**
  String get parentPin;

  /// No description provided for @pinHint.
  ///
  /// In de, this message translates to:
  /// **'4–6 Ziffern'**
  String get pinHint;

  /// No description provided for @newPin.
  ///
  /// In de, this message translates to:
  /// **'Neue PIN'**
  String get newPin;

  /// No description provided for @setPin.
  ///
  /// In de, this message translates to:
  /// **'PIN festlegen'**
  String get setPin;

  /// No description provided for @changePin.
  ///
  /// In de, this message translates to:
  /// **'PIN ändern'**
  String get changePin;

  /// No description provided for @removePin.
  ///
  /// In de, this message translates to:
  /// **'PIN entfernen'**
  String get removePin;

  /// No description provided for @pinInvalid.
  ///
  /// In de, this message translates to:
  /// **'Die PIN muss aus 4–6 Ziffern bestehen.'**
  String get pinInvalid;

  /// No description provided for @pinSaved.
  ///
  /// In de, this message translates to:
  /// **'PIN gespeichert'**
  String get pinSaved;

  /// No description provided for @wrongPin.
  ///
  /// In de, this message translates to:
  /// **'Falsche PIN'**
  String get wrongPin;

  /// No description provided for @resetKidsProgress.
  ///
  /// In de, this message translates to:
  /// **'Fortschritt des Kindes zurücksetzen'**
  String get resetKidsProgress;

  /// No description provided for @aiIntro.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ KI antwortet ausschließlich mit Stellen aus der SIRAJ-Wissensbasis (Quran, Hadith, Lektionen) und nennt immer die Quelle. Quran- und Hadithtexte sind unverändert aus den Quellen; Erklärungen des SIRAJ-Teams sind bis zur Gelehrtenprüfung gekennzeichnet. Sie erzeugt keine eigenen religiösen Aussagen und ersetzt keine Fatwa. Deine Fragen werden nicht gespeichert.'**
  String get aiIntro;

  /// No description provided for @aiHint.
  ///
  /// In de, this message translates to:
  /// **'Frage stellen, z. B. „Wie mache ich Wudu?“'**
  String get aiHint;

  /// No description provided for @aiLoading.
  ///
  /// In de, this message translates to:
  /// **'Wissensbasis wird geladen …'**
  String get aiLoading;

  /// No description provided for @aiAsk.
  ///
  /// In de, this message translates to:
  /// **'Fragen'**
  String get aiAsk;

  /// No description provided for @aiSample1.
  ///
  /// In de, this message translates to:
  /// **'Wudu'**
  String get aiSample1;

  /// No description provided for @aiSample2.
  ///
  /// In de, this message translates to:
  /// **'Fasten Ramadan'**
  String get aiSample2;

  /// No description provided for @aiSample3.
  ///
  /// In de, this message translates to:
  /// **'Dua vor dem Schlafen'**
  String get aiSample3;

  /// No description provided for @aiNoAnswer.
  ///
  /// In de, this message translates to:
  /// **'Dazu finde ich keine verlässliche Stelle in der SIRAJ-Wissensbasis. Ich möchte nichts erfinden – bitte frage einen qualifizierten Gelehrten oder formuliere die Frage anders.'**
  String get aiNoAnswer;

  /// No description provided for @aiFoundSources.
  ///
  /// In de, this message translates to:
  /// **'Passende Stellen mit Quellenangabe:'**
  String get aiFoundSources;

  /// No description provided for @aiDifferences.
  ///
  /// In de, this message translates to:
  /// **'Zu diesem Thema gibt es unterschiedliche Ansichten der Rechtsschulen – siehe die Lektion.'**
  String get aiDifferences;

  /// No description provided for @aiDisclaimer.
  ///
  /// In de, this message translates to:
  /// **'Keine Fatwa. Bei persönlichen Fragen wende dich an einen Gelehrten.'**
  String get aiDisclaimer;

  /// No description provided for @qiblaAligned.
  ///
  /// In de, this message translates to:
  /// **'Du schaust zur Qibla'**
  String get qiblaAligned;

  /// No description provided for @qiblaTurn.
  ///
  /// In de, this message translates to:
  /// **'{degrees}° nach {direction} drehen'**
  String qiblaTurn(int degrees, String direction);

  /// No description provided for @directionLeft.
  ///
  /// In de, this message translates to:
  /// **'links'**
  String get directionLeft;

  /// No description provided for @directionRight.
  ///
  /// In de, this message translates to:
  /// **'rechts'**
  String get directionRight;

  /// No description provided for @compassUnavailable.
  ///
  /// In de, this message translates to:
  /// **'Auf diesem Gerät ist kein Kompasssensor verfügbar. Die Richtung wird als Winkel von Norden angezeigt.'**
  String get compassUnavailable;

  /// No description provided for @compassCalibrate.
  ///
  /// In de, this message translates to:
  /// **'Kompass ungenau: Bewege dein Gerät einige Male in Form einer Acht und halte Abstand zu Metall und Magneten.'**
  String get compassCalibrate;

  /// No description provided for @compassHowTo.
  ///
  /// In de, this message translates to:
  /// **'Halte das Gerät flach. Drehe dich, bis die Nadel oben auf die Markierung zeigt. Kompasssensoren zeigen magnetisch Nord; die Abweichung beträgt in Mitteleuropa nur wenige Grad.'**
  String get compassHowTo;

  /// No description provided for @notificationsTitle.
  ///
  /// In de, this message translates to:
  /// **'Gebetserinnerungen'**
  String get notificationsTitle;

  /// No description provided for @notificationsEnable.
  ///
  /// In de, this message translates to:
  /// **'Erinnerungen aktivieren'**
  String get notificationsEnable;

  /// No description provided for @notificationsEnableDesc.
  ///
  /// In de, this message translates to:
  /// **'Werden auf dem Gerät für die nächsten 7 Tage geplant – ohne Server.'**
  String get notificationsEnableDesc;

  /// No description provided for @notificationsDenied.
  ///
  /// In de, this message translates to:
  /// **'Benachrichtigungen wurden nicht erlaubt. Du kannst sie in den Systemeinstellungen freigeben.'**
  String get notificationsDenied;

  /// No description provided for @notificationsUnsupported.
  ///
  /// In de, this message translates to:
  /// **'Gebetserinnerungen sind in der Android- und iOS-App verfügbar, nicht im Browser.'**
  String get notificationsUnsupported;

  /// No description provided for @notificationsNote.
  ///
  /// In de, this message translates to:
  /// **'Es wird der Systemton verwendet. Ein Adhan-Ton wird ergänzt, sobald eine lizenzierte Aufnahme vorliegt. Die Zeiten folgen deinen Berechnungseinstellungen.'**
  String get notificationsNote;

  /// No description provided for @reminderNone.
  ///
  /// In de, this message translates to:
  /// **'Nur zur Gebetszeit'**
  String get reminderNone;

  /// No description provided for @reminderBefore.
  ///
  /// In de, this message translates to:
  /// **'Zusätzlich {minutes} Min. vorher'**
  String reminderBefore(int minutes);

  /// No description provided for @soundOn.
  ///
  /// In de, this message translates to:
  /// **'Ton an'**
  String get soundOn;

  /// No description provided for @soundOff.
  ///
  /// In de, this message translates to:
  /// **'Lautlos'**
  String get soundOff;

  /// No description provided for @notifPrayerBody.
  ///
  /// In de, this message translates to:
  /// **'Zeit für {prayer} in {place}'**
  String notifPrayerBody(String prayer, String place);

  /// No description provided for @notifReminderBody.
  ///
  /// In de, this message translates to:
  /// **'{prayer} in {minutes} Minuten'**
  String notifReminderBody(String prayer, int minutes);

  /// No description provided for @playSurah.
  ///
  /// In de, this message translates to:
  /// **'Rezitation abspielen'**
  String get playSurah;

  /// No description provided for @playFromHere.
  ///
  /// In de, this message translates to:
  /// **'Ab hier abspielen'**
  String get playFromHere;

  /// No description provided for @recitation.
  ///
  /// In de, this message translates to:
  /// **'Rezitation (Audio)'**
  String get recitation;

  /// No description provided for @playbackSpeed.
  ///
  /// In de, this message translates to:
  /// **'Geschwindigkeit'**
  String get playbackSpeed;

  /// No description provided for @repeatAyah.
  ///
  /// In de, this message translates to:
  /// **'Jeden Vers wiederholen'**
  String get repeatAyah;

  /// No description provided for @audioSourceNote.
  ///
  /// In de, this message translates to:
  /// **'Audio wird von EveryAyah.com gestreamt (Internet nötig) und läuft im Hintergrund weiter.'**
  String get audioSourceNote;

  /// No description provided for @audioError.
  ///
  /// In de, this message translates to:
  /// **'Audio konnte nicht geladen werden – Internetverbindung prüfen.'**
  String get audioError;

  /// No description provided for @play.
  ///
  /// In de, this message translates to:
  /// **'Abspielen'**
  String get play;

  /// No description provided for @pause.
  ///
  /// In de, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @stop.
  ///
  /// In de, this message translates to:
  /// **'Stopp'**
  String get stop;

  /// No description provided for @saved.
  ///
  /// In de, this message translates to:
  /// **'Gemerkt'**
  String get saved;

  /// No description provided for @fullTextSearch.
  ///
  /// In de, this message translates to:
  /// **'Volltextsuche'**
  String get fullTextSearch;

  /// No description provided for @fullTextSearchHint.
  ///
  /// In de, this message translates to:
  /// **'Wort, Arabisch oder z. B. 2:255'**
  String get fullTextSearchHint;

  /// No description provided for @fullTextSearchDesc.
  ///
  /// In de, this message translates to:
  /// **'Durchsucht arabischen Text (ohne Vokalzeichen), Übersetzung und Umschrift. Mindestens 3 Zeichen.'**
  String get fullTextSearchDesc;

  /// No description provided for @searchResults.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Keine Treffer} =1{1 Treffer} other{{count} Treffer}}'**
  String searchResults(int count);

  /// No description provided for @noFavoriteAyahs.
  ///
  /// In de, this message translates to:
  /// **'Markiere Verse mit dem Herz, um sie hier zu sammeln.'**
  String get noFavoriteAyahs;

  /// No description provided for @accountTitle.
  ///
  /// In de, this message translates to:
  /// **'Konto & Synchronisierung'**
  String get accountTitle;

  /// No description provided for @accountNotConfigured.
  ///
  /// In de, this message translates to:
  /// **'Diese App-Version wurde ohne Cloud-Backend gebaut. Anmeldung und Synchronisierung sind deshalb nicht verfügbar – alle Daten bleiben auf diesem Gerät. Export und Löschen findest du unter „Datenschutz & Daten“.'**
  String get accountNotConfigured;

  /// No description provided for @accountSignedOutBody.
  ///
  /// In de, this message translates to:
  /// **'Mit einem Konto kannst du Lesezeichen, Favoriten, Tasbih-Verlauf und Einstellungen zwischen Geräten synchronisieren. Ohne Konto funktioniert SIRAJ vollständig offline.'**
  String get accountSignedOutBody;

  /// No description provided for @email.
  ///
  /// In de, this message translates to:
  /// **'E-Mail'**
  String get email;

  /// No description provided for @password.
  ///
  /// In de, this message translates to:
  /// **'Passwort'**
  String get password;

  /// No description provided for @signIn.
  ///
  /// In de, this message translates to:
  /// **'Anmelden'**
  String get signIn;

  /// No description provided for @signUp.
  ///
  /// In de, this message translates to:
  /// **'Konto erstellen'**
  String get signUp;

  /// No description provided for @signOut.
  ///
  /// In de, this message translates to:
  /// **'Abmelden'**
  String get signOut;

  /// No description provided for @invalidEmail.
  ///
  /// In de, this message translates to:
  /// **'Bitte gib eine gültige E-Mail-Adresse ein'**
  String get invalidEmail;

  /// No description provided for @passwordTooShort.
  ///
  /// In de, this message translates to:
  /// **'Mindestens 8 Zeichen'**
  String get passwordTooShort;

  /// No description provided for @signUpConfirm.
  ///
  /// In de, this message translates to:
  /// **'Fast geschafft: Bitte bestätige deine E-Mail-Adresse über den zugeschickten Link und melde dich dann an.'**
  String get signUpConfirm;

  /// No description provided for @signedInAs.
  ///
  /// In de, this message translates to:
  /// **'Angemeldet als {email}'**
  String signedInAs(String email);

  /// No description provided for @syncNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt synchronisieren'**
  String get syncNow;

  /// No description provided for @syncDone.
  ///
  /// In de, this message translates to:
  /// **'Synchronisiert: {bookmarks} Lesezeichen, {favorites} Favoriten, {tasbih} Tasbih-Einträge'**
  String syncDone(int bookmarks, int favorites, int tasbih);

  /// No description provided for @actionFailed.
  ///
  /// In de, this message translates to:
  /// **'Fehlgeschlagen: {error}'**
  String actionFailed(String error);

  /// No description provided for @syncScopeNote.
  ///
  /// In de, this message translates to:
  /// **'Synchronisiert werden Lesezeichen, Lesefortschritt, Favoriten (Ayat & Duas), Tasbih-Verlauf sowie Gebets- und App-Einstellungen. Standort nur auf ca. 100 m gerundet. Ramadan-Tagebuch, Lernfortschritt und Kinder-Modus bleiben auf dem Gerät.'**
  String get syncScopeNote;

  /// No description provided for @exportCloudData.
  ///
  /// In de, this message translates to:
  /// **'Cloud-Daten exportieren'**
  String get exportCloudData;

  /// No description provided for @deleteAccount.
  ///
  /// In de, this message translates to:
  /// **'Konto löschen'**
  String get deleteAccount;

  /// No description provided for @deleteAccountBody.
  ///
  /// In de, this message translates to:
  /// **'Dein Konto und alle in der Cloud gespeicherten Daten werden endgültig gelöscht. Daten auf diesem Gerät bleiben erhalten (löschbar unter „Datenschutz & Daten“).'**
  String get deleteAccountBody;

  /// No description provided for @accountDeleted.
  ///
  /// In de, this message translates to:
  /// **'Konto gelöscht'**
  String get accountDeleted;

  /// No description provided for @accountOffline.
  ///
  /// In de, this message translates to:
  /// **'Nur auf diesem Gerät'**
  String get accountOffline;

  /// No description provided for @accountSignedOut.
  ///
  /// In de, this message translates to:
  /// **'Nicht angemeldet'**
  String get accountSignedOut;

  /// No description provided for @readingProgress.
  ///
  /// In de, this message translates to:
  /// **'Lesefortschritt'**
  String get readingProgress;

  /// No description provided for @yourReadingProgress.
  ///
  /// In de, this message translates to:
  /// **'Dein Lesefortschritt'**
  String get yourReadingProgress;

  /// No description provided for @juzOfTotal.
  ///
  /// In de, this message translates to:
  /// **'Juz {juz} von 30'**
  String juzOfTotal(int juz);

  /// No description provided for @duasSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Tägliche Bittgebete und Gedenkformeln'**
  String get duasSubtitle;

  /// No description provided for @islamicCalendar.
  ///
  /// In de, this message translates to:
  /// **'Islamischer Kalender'**
  String get islamicCalendar;

  /// No description provided for @importantDays.
  ///
  /// In de, this message translates to:
  /// **'Wichtige Tage {year} AH'**
  String importantDays(int year);

  /// No description provided for @islamicNewYear.
  ///
  /// In de, this message translates to:
  /// **'Islamisches Neujahr (1. Muharram)'**
  String get islamicNewYear;

  /// No description provided for @dayOfAshura.
  ///
  /// In de, this message translates to:
  /// **'ʿAschura (10. Muharram)'**
  String get dayOfAshura;

  /// No description provided for @ramadanBegins.
  ///
  /// In de, this message translates to:
  /// **'Beginn des Ramadan (1. Ramadan)'**
  String get ramadanBegins;

  /// No description provided for @eidAlFitr.
  ///
  /// In de, this message translates to:
  /// **'Eid al-Fitr (1. Schawwal)'**
  String get eidAlFitr;

  /// No description provided for @dayOfArafah.
  ///
  /// In de, this message translates to:
  /// **'Tag von ʿArafa (9. Dhu al-Hiddscha)'**
  String get dayOfArafah;

  /// No description provided for @eidAlAdha.
  ///
  /// In de, this message translates to:
  /// **'Eid al-Adha (10. Dhu al-Hiddscha)'**
  String get eidAlAdha;

  /// No description provided for @shareAyah.
  ///
  /// In de, this message translates to:
  /// **'Ayat teilen'**
  String get shareAyah;

  /// No description provided for @shareAsImage.
  ///
  /// In de, this message translates to:
  /// **'Als Bild teilen'**
  String get shareAsImage;

  /// No description provided for @shareAsText.
  ///
  /// In de, this message translates to:
  /// **'Als Text teilen'**
  String get shareAsText;

  /// No description provided for @backgroundColor.
  ///
  /// In de, this message translates to:
  /// **'Hintergrundfarbe'**
  String get backgroundColor;

  /// No description provided for @bgEmerald.
  ///
  /// In de, this message translates to:
  /// **'Smaragd'**
  String get bgEmerald;

  /// No description provided for @bgNight.
  ///
  /// In de, this message translates to:
  /// **'Nachtblau'**
  String get bgNight;

  /// No description provided for @bgViolet.
  ///
  /// In de, this message translates to:
  /// **'Violett'**
  String get bgViolet;

  /// No description provided for @bgOlive.
  ///
  /// In de, this message translates to:
  /// **'Olive'**
  String get bgOlive;

  /// No description provided for @bgTerracotta.
  ///
  /// In de, this message translates to:
  /// **'Terrakotta'**
  String get bgTerracotta;

  /// No description provided for @bgSand.
  ///
  /// In de, this message translates to:
  /// **'Sand'**
  String get bgSand;

  /// No description provided for @bgCream.
  ///
  /// In de, this message translates to:
  /// **'Creme'**
  String get bgCream;

  /// No description provided for @bgBlack.
  ///
  /// In de, this message translates to:
  /// **'Schwarz'**
  String get bgBlack;

  /// No description provided for @ayahTools.
  ///
  /// In de, this message translates to:
  /// **'Mehr zu diesem Vers'**
  String get ayahTools;

  /// No description provided for @ayahToolsTitle.
  ///
  /// In de, this message translates to:
  /// **'Vers {key}'**
  String ayahToolsTitle(String key);

  /// No description provided for @personalNote.
  ///
  /// In de, this message translates to:
  /// **'Persönliche Notiz'**
  String get personalNote;

  /// No description provided for @notePrivateHint.
  ///
  /// In de, this message translates to:
  /// **'Nur auf diesem Gerät gespeichert. Wird nie geteilt oder synchronisiert; im Datenexport enthalten.'**
  String get notePrivateHint;

  /// No description provided for @noteHint.
  ///
  /// In de, this message translates to:
  /// **'Deine Gedanken zu diesem Vers …'**
  String get noteHint;

  /// No description provided for @noteSaved.
  ///
  /// In de, this message translates to:
  /// **'Gespeichert'**
  String get noteSaved;

  /// No description provided for @myNotes.
  ///
  /// In de, this message translates to:
  /// **'Meine Notizen'**
  String get myNotes;

  /// No description provided for @compareTranslations.
  ///
  /// In de, this message translates to:
  /// **'Übersetzungen'**
  String get compareTranslations;

  /// No description provided for @similarVerses.
  ///
  /// In de, this message translates to:
  /// **'Ähnliche Verse'**
  String get similarVerses;

  /// No description provided for @similarVersesNone.
  ///
  /// In de, this message translates to:
  /// **'Zu diesem Vers gibt es keinen fast gleichlautenden Vers.'**
  String get similarVersesNone;

  /// No description provided for @similarVersesNote.
  ///
  /// In de, this message translates to:
  /// **'Automatisch aus dem geprüften Quran-Text ermittelt. Markiert sind die Wörter, die sich unterscheiden – hilfreich beim Auswendiglernen.'**
  String get similarVersesNote;

  /// No description provided for @openVerse.
  ///
  /// In de, this message translates to:
  /// **'Öffnen'**
  String get openVerse;

  /// No description provided for @hifzTitle.
  ///
  /// In de, this message translates to:
  /// **'Hifz – Auswendiglernen'**
  String get hifzTitle;

  /// No description provided for @hifzIntro.
  ///
  /// In de, this message translates to:
  /// **'Wähle die Verse, die du auswendig lernst. SIRAJ plant die Wiederholungen, spielt die Rezitation in Schleife ab und testet dich – alles auf deinem Gerät.'**
  String get hifzIntro;

  /// No description provided for @hifzCardEmpty.
  ///
  /// In de, this message translates to:
  /// **'Lernplan für dein Auswendiglernen anlegen'**
  String get hifzCardEmpty;

  /// No description provided for @hifzEmpty.
  ///
  /// In de, this message translates to:
  /// **'Füge zuerst einen Abschnitt hinzu, den du auswendig lernst.'**
  String get hifzEmpty;

  /// No description provided for @hifzAdd.
  ///
  /// In de, this message translates to:
  /// **'Abschnitt hinzufügen'**
  String get hifzAdd;

  /// No description provided for @hifzRanges.
  ///
  /// In de, this message translates to:
  /// **'Meine Abschnitte'**
  String get hifzRanges;

  /// No description provided for @hifzSurah.
  ///
  /// In de, this message translates to:
  /// **'Sure'**
  String get hifzSurah;

  /// No description provided for @hifzFrom.
  ///
  /// In de, this message translates to:
  /// **'Von Vers'**
  String get hifzFrom;

  /// No description provided for @hifzTo.
  ///
  /// In de, this message translates to:
  /// **'Bis Vers'**
  String get hifzTo;

  /// No description provided for @hifzInvalidRange.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen gültigen Versbereich eingeben.'**
  String get hifzInvalidRange;

  /// No description provided for @hifzDue.
  ///
  /// In de, this message translates to:
  /// **'Heute fällig: {count} Verse'**
  String hifzDue(int count);

  /// No description provided for @hifzNothingDue.
  ///
  /// In de, this message translates to:
  /// **'Heute ist keine Wiederholung fällig.'**
  String get hifzNothingDue;

  /// No description provided for @hifzStartReview.
  ///
  /// In de, this message translates to:
  /// **'Wiederholen'**
  String get hifzStartReview;

  /// No description provided for @hifzStartTest.
  ///
  /// In de, this message translates to:
  /// **'Test'**
  String get hifzStartTest;

  /// No description provided for @hifzStrong.
  ///
  /// In de, this message translates to:
  /// **'{strong} von {total} Versen gefestigt'**
  String hifzStrong(int strong, int total);

  /// No description provided for @hifzListen.
  ///
  /// In de, this message translates to:
  /// **'Anhören (3× pro Vers)'**
  String get hifzListen;

  /// No description provided for @hifzRemove.
  ///
  /// In de, this message translates to:
  /// **'Abschnitt entfernen'**
  String get hifzRemove;

  /// No description provided for @hifzScheduleNote.
  ///
  /// In de, this message translates to:
  /// **'Wiederholungen folgen dem Prinzip der verteilten Wiederholung: Verse, die du sicher kannst, kommen seltener, schwache Verse öfter. Ein Vers gilt als gefestigt, wenn er drei Wochen Abstand übersteht.'**
  String get hifzScheduleNote;

  /// No description provided for @hifzRecallPrompt.
  ///
  /// In de, this message translates to:
  /// **'Sage den Vers auswendig auf und decke ihn dann auf.'**
  String get hifzRecallPrompt;

  /// No description provided for @hifzPrevious.
  ///
  /// In de, this message translates to:
  /// **'Vorheriger Vers'**
  String get hifzPrevious;

  /// No description provided for @hifzSurahStart.
  ///
  /// In de, this message translates to:
  /// **'Anfang der Sure'**
  String get hifzSurahStart;

  /// No description provided for @hifzReveal.
  ///
  /// In de, this message translates to:
  /// **'Aufdecken'**
  String get hifzReveal;

  /// No description provided for @recallAgain.
  ///
  /// In de, this message translates to:
  /// **'Nochmal'**
  String get recallAgain;

  /// No description provided for @recallHard.
  ///
  /// In de, this message translates to:
  /// **'Schwer'**
  String get recallHard;

  /// No description provided for @recallGood.
  ///
  /// In de, this message translates to:
  /// **'Gut'**
  String get recallGood;

  /// No description provided for @recallEasy.
  ///
  /// In de, this message translates to:
  /// **'Leicht'**
  String get recallEasy;

  /// No description provided for @hifzSessionDone.
  ///
  /// In de, this message translates to:
  /// **'Geschafft – {count} Wiederholungen heute.'**
  String hifzSessionDone(int count);

  /// No description provided for @hifzQuestionNext.
  ///
  /// In de, this message translates to:
  /// **'Welcher Vers kommt als Nächstes?'**
  String get hifzQuestionNext;

  /// No description provided for @hifzQuestionSurah.
  ///
  /// In de, this message translates to:
  /// **'Aus welcher Sure ist dieser Vers?'**
  String get hifzQuestionSurah;

  /// No description provided for @hifzQuestionWord.
  ///
  /// In de, this message translates to:
  /// **'Welches Wort fehlt?'**
  String get hifzQuestionWord;

  /// No description provided for @hifzCorrect.
  ///
  /// In de, this message translates to:
  /// **'Richtig!'**
  String get hifzCorrect;

  /// No description provided for @hifzWrong.
  ///
  /// In de, this message translates to:
  /// **'Nicht ganz – die richtige Antwort ist markiert.'**
  String get hifzWrong;

  /// No description provided for @hifzScore.
  ///
  /// In de, this message translates to:
  /// **'Ergebnis: {score} von {total}'**
  String hifzScore(int score, int total);

  /// No description provided for @quizRestart.
  ///
  /// In de, this message translates to:
  /// **'Neuer Test'**
  String get quizRestart;

  /// No description provided for @tomorrow.
  ///
  /// In de, this message translates to:
  /// **'Morgen'**
  String get tomorrow;

  /// No description provided for @sunset.
  ///
  /// In de, this message translates to:
  /// **'Sonnenuntergang'**
  String get sunset;

  /// No description provided for @endWarningOff.
  ///
  /// In de, this message translates to:
  /// **'Keine Warnung vor Ende der Gebetszeit'**
  String get endWarningOff;

  /// No description provided for @endWarningBefore.
  ///
  /// In de, this message translates to:
  /// **'Warnung {minutes} Min. vor Ende ({end})'**
  String endWarningBefore(int minutes, String end);

  /// No description provided for @notifEndBody.
  ///
  /// In de, this message translates to:
  /// **'Die Zeit für {prayer} endet um {time}. Falls du noch nicht gebetet hast: jetzt ist die Gelegenheit.'**
  String notifEndBody(String prayer, String time);

  /// No description provided for @sunQiblaTitle.
  ///
  /// In de, this message translates to:
  /// **'Qibla mit der Sonne finden'**
  String get sunQiblaTitle;

  /// No description provided for @sunQiblaDesc.
  ///
  /// In de, this message translates to:
  /// **'Ohne Kompass: Zu diesen Zeiten steht die Sonne an deinem Ort genau in Richtung Qibla oder genau gegenüber. Berechnet aus dem Sonnenstand – unabhängig vom Handy-Kompass.'**
  String get sunQiblaDesc;

  /// No description provided for @sunQiblaNone.
  ///
  /// In de, this message translates to:
  /// **'Heute und morgen steht die Sonne an deinem Ort nicht hoch genug in Qibla-Richtung.'**
  String get sunQiblaNone;

  /// No description provided for @sunQiblaFacing.
  ///
  /// In de, this message translates to:
  /// **'Blicke zur Sonne – das ist die Qibla.'**
  String get sunQiblaFacing;

  /// No description provided for @sunQiblaShadow.
  ///
  /// In de, this message translates to:
  /// **'Die Sonne steht genau hinter der Qibla-Richtung: Der Schatten eines senkrechten Stabs zeigt zur Qibla.'**
  String get sunQiblaShadow;

  /// No description provided for @prayerLogTitle.
  ///
  /// In de, this message translates to:
  /// **'Gebets-Tagebuch'**
  String get prayerLogTitle;

  /// No description provided for @prayerLogDesc.
  ///
  /// In de, this message translates to:
  /// **'Privat festhalten, wie du gebetet hast – mit Qada-Zähler'**
  String get prayerLogDesc;

  /// No description provided for @prayerLogPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Nur für dich: wird nur auf diesem Gerät gespeichert, nie geteilt, verglichen oder bewertet.'**
  String get prayerLogPrivacy;

  /// No description provided for @prayerNotYet.
  ///
  /// In de, this message translates to:
  /// **'Die Zeit hat noch nicht begonnen.'**
  String get prayerNotYet;

  /// No description provided for @markJamaah.
  ///
  /// In de, this message translates to:
  /// **'In Gemeinschaft'**
  String get markJamaah;

  /// No description provided for @markOnTime.
  ///
  /// In de, this message translates to:
  /// **'Pünktlich'**
  String get markOnTime;

  /// No description provided for @markLate.
  ///
  /// In de, this message translates to:
  /// **'Später'**
  String get markLate;

  /// No description provided for @markMissed.
  ///
  /// In de, this message translates to:
  /// **'Verpasst'**
  String get markMissed;

  /// No description provided for @prayerLogOverview.
  ///
  /// In de, this message translates to:
  /// **'Überblick'**
  String get prayerLogOverview;

  /// No description provided for @last30Days.
  ///
  /// In de, this message translates to:
  /// **'Letzte 30 Tage'**
  String get last30Days;

  /// No description provided for @logSummary.
  ///
  /// In de, this message translates to:
  /// **'{prayed} von {logged} eingetragenen Gebeten verrichtet, davon {onTime} pünktlich'**
  String logSummary(int prayed, int logged, int onTime);

  /// No description provided for @logSummaryEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch nichts eingetragen.'**
  String get logSummaryEmpty;

  /// No description provided for @qadaTitle.
  ///
  /// In de, this message translates to:
  /// **'Nachzuholende Gebete (Qada)'**
  String get qadaTitle;

  /// No description provided for @prayerQadaOpen.
  ///
  /// In de, this message translates to:
  /// **'Offen: {count}'**
  String prayerQadaOpen(int count);

  /// No description provided for @qadaMadeUpOne.
  ///
  /// In de, this message translates to:
  /// **'+1 nachgeholt'**
  String get qadaMadeUpOne;

  /// No description provided for @qadaUndo.
  ///
  /// In de, this message translates to:
  /// **'Rückgängig'**
  String get qadaUndo;

  /// No description provided for @qadaEarlier.
  ///
  /// In de, this message translates to:
  /// **'Frühere offene Gebete'**
  String get qadaEarlier;

  /// No description provided for @qadaEarlierDesc.
  ///
  /// In de, this message translates to:
  /// **'Anzahl der Gebete, die du schon vor SIRAJ nachholen wolltest. Tippe auf ein Gebet, um die Zahl zu ändern.'**
  String get qadaEarlierDesc;

  /// No description provided for @qadaNote.
  ///
  /// In de, this message translates to:
  /// **'Als „verpasst“ eingetragene Gebete werden automatisch mitgezählt. Tippe auf ein Gebet, um frühere offene Gebete einzutragen. Für deine persönliche Situation frage bitte einen Gelehrten.'**
  String get qadaNote;

  /// No description provided for @calendarNote.
  ///
  /// In de, this message translates to:
  /// **'Berechnet nach dem Umm-al-Qura-Kalender. Nach örtlicher Mondsichtung kann ein Tag abweichen – anpassbar unter Gebet → Einstellungen.'**
  String get calendarNote;

  /// No description provided for @previousMonth.
  ///
  /// In de, this message translates to:
  /// **'Vorheriger Monat'**
  String get previousMonth;

  /// No description provided for @nextMonth.
  ///
  /// In de, this message translates to:
  /// **'Nächster Monat'**
  String get nextMonth;

  /// No description provided for @quranName.
  ///
  /// In de, this message translates to:
  /// **'Quran'**
  String get quranName;

  /// No description provided for @personalSection.
  ///
  /// In de, this message translates to:
  /// **'Persönlich'**
  String get personalSection;

  /// No description provided for @edit.
  ///
  /// In de, this message translates to:
  /// **'Bearbeiten'**
  String get edit;

  /// No description provided for @khatmTitle.
  ///
  /// In de, this message translates to:
  /// **'Khatm-Plan'**
  String get khatmTitle;

  /// No description provided for @khatmDesc.
  ///
  /// In de, this message translates to:
  /// **'Lies den ganzen Quran bis zu einem Datum. Die tägliche Portion passt sich automatisch an, wenn du einen Tag auslässt.'**
  String get khatmDesc;

  /// No description provided for @khatmCardEmpty.
  ///
  /// In de, this message translates to:
  /// **'Ziel setzen: den ganzen Quran bis zu einem Datum lesen'**
  String get khatmCardEmpty;

  /// No description provided for @khatmStart.
  ///
  /// In de, this message translates to:
  /// **'Plan starten'**
  String get khatmStart;

  /// No description provided for @khatmTargetDate.
  ///
  /// In de, this message translates to:
  /// **'Ziel-Datum'**
  String get khatmTargetDate;

  /// No description provided for @khatmAlreadyRead.
  ///
  /// In de, this message translates to:
  /// **'Bereits gelesen bis Seite (0 = von vorn)'**
  String get khatmAlreadyRead;

  /// No description provided for @khatmToday.
  ///
  /// In de, this message translates to:
  /// **'Heute: Seite {from}–{to}'**
  String khatmToday(int from, int to);

  /// No description provided for @khatmPages.
  ///
  /// In de, this message translates to:
  /// **'{count} Seiten'**
  String khatmPages(int count);

  /// No description provided for @khatmProgress.
  ///
  /// In de, this message translates to:
  /// **'{done} von 604 Seiten · noch {days} Tage'**
  String khatmProgress(int done, int days);

  /// No description provided for @khatmRead.
  ///
  /// In de, this message translates to:
  /// **'Lesen'**
  String get khatmRead;

  /// No description provided for @khatmMarkDone.
  ///
  /// In de, this message translates to:
  /// **'Erledigt'**
  String get khatmMarkDone;

  /// No description provided for @khatmReadUpTo.
  ///
  /// In de, this message translates to:
  /// **'Gelesen bis Seite …'**
  String get khatmReadUpTo;

  /// No description provided for @khatmPageField.
  ///
  /// In de, this message translates to:
  /// **'Seite (1–604)'**
  String get khatmPageField;

  /// No description provided for @khatmTodayDone.
  ///
  /// In de, this message translates to:
  /// **'Heutige Portion geschafft'**
  String get khatmTodayDone;

  /// No description provided for @khatmOverdue.
  ///
  /// In de, this message translates to:
  /// **'Das Ziel-Datum ist vorbei – die restlichen Seiten sind heute dran. Wähle gern ein neues Datum.'**
  String get khatmOverdue;

  /// No description provided for @khatmFinished.
  ///
  /// In de, this message translates to:
  /// **'Khatm abgeschlossen – möge Allah es annehmen.'**
  String get khatmFinished;

  /// No description provided for @khatmStop.
  ///
  /// In de, this message translates to:
  /// **'Plan beenden'**
  String get khatmStop;

  /// No description provided for @khatmNewDate.
  ///
  /// In de, this message translates to:
  /// **'Neues Datum'**
  String get khatmNewDate;

  /// No description provided for @khatmLastRead.
  ///
  /// In de, this message translates to:
  /// **'Zuletzt im Leser: Seite {page} – übernehmen'**
  String khatmLastRead(int page);

  /// No description provided for @khatmPerDay.
  ///
  /// In de, this message translates to:
  /// **'≈ {count} Seiten pro Tag'**
  String khatmPerDay(int count);

  /// No description provided for @khatmUndo.
  ///
  /// In de, this message translates to:
  /// **'Heutigen Eintrag zurücknehmen'**
  String get khatmUndo;

  /// No description provided for @hifzHideAlternate.
  ///
  /// In de, this message translates to:
  /// **'Jedes zweite Wort verbergen'**
  String get hifzHideAlternate;

  /// No description provided for @hifzHideAlternateDesc.
  ///
  /// In de, this message translates to:
  /// **'Übung: Ergänze die verborgenen Wörter aus dem Gedächtnis, dann decke den ganzen Vers auf.'**
  String get hifzHideAlternateDesc;

  /// No description provided for @journalTitle.
  ///
  /// In de, this message translates to:
  /// **'Reflexions-Tagebuch'**
  String get journalTitle;

  /// No description provided for @journalDesc.
  ///
  /// In de, this message translates to:
  /// **'Deine Gedanken – privat, nur auf diesem Gerät.'**
  String get journalDesc;

  /// No description provided for @journalNew.
  ///
  /// In de, this message translates to:
  /// **'Neuer Eintrag'**
  String get journalNew;

  /// No description provided for @journalEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Einträge.'**
  String get journalEmpty;

  /// No description provided for @journalPrompt.
  ///
  /// In de, this message translates to:
  /// **'Impuls: Was sagt dir das Ayat des Tages heute?'**
  String get journalPrompt;

  /// No description provided for @journalHint.
  ///
  /// In de, this message translates to:
  /// **'Was beschäftigt dich heute?'**
  String get journalHint;

  /// No description provided for @journalLinkAyah.
  ///
  /// In de, this message translates to:
  /// **'Mit dem Ayat des Tages verknüpfen'**
  String get journalLinkAyah;

  /// No description provided for @journalDeleteConfirm.
  ///
  /// In de, this message translates to:
  /// **'Diesen Eintrag löschen?'**
  String get journalDeleteConfirm;

  /// No description provided for @debtsTitle.
  ///
  /// In de, this message translates to:
  /// **'Schulden-Buch'**
  String get debtsTitle;

  /// No description provided for @debtsDesc.
  ///
  /// In de, this message translates to:
  /// **'Halte Schulden schriftlich fest, wie es der Quran in Sure 2, Vers 282 anweist. Nur auf diesem Gerät.'**
  String get debtsDesc;

  /// No description provided for @debtsReadAyah.
  ///
  /// In de, this message translates to:
  /// **'Vers 2:282 lesen'**
  String get debtsReadAyah;

  /// No description provided for @debtOwedToMe.
  ///
  /// In de, this message translates to:
  /// **'Man schuldet mir'**
  String get debtOwedToMe;

  /// No description provided for @debtIOwe.
  ///
  /// In de, this message translates to:
  /// **'Ich schulde'**
  String get debtIOwe;

  /// No description provided for @debtAdd.
  ///
  /// In de, this message translates to:
  /// **'Eintrag hinzufügen'**
  String get debtAdd;

  /// No description provided for @debtPerson.
  ///
  /// In de, this message translates to:
  /// **'Person'**
  String get debtPerson;

  /// No description provided for @debtAmount.
  ///
  /// In de, this message translates to:
  /// **'Betrag'**
  String get debtAmount;

  /// No description provided for @debtCurrency.
  ///
  /// In de, this message translates to:
  /// **'Währung'**
  String get debtCurrency;

  /// No description provided for @debtDate.
  ///
  /// In de, this message translates to:
  /// **'Datum'**
  String get debtDate;

  /// No description provided for @debtDue.
  ///
  /// In de, this message translates to:
  /// **'Fällig am'**
  String get debtDue;

  /// No description provided for @debtNoDue.
  ///
  /// In de, this message translates to:
  /// **'Ohne Fälligkeit'**
  String get debtNoDue;

  /// No description provided for @debtWitness.
  ///
  /// In de, this message translates to:
  /// **'Zeuge (optional)'**
  String get debtWitness;

  /// No description provided for @debtNote.
  ///
  /// In de, this message translates to:
  /// **'Notiz (optional)'**
  String get debtNote;

  /// No description provided for @debtOpenLabel.
  ///
  /// In de, this message translates to:
  /// **'Offen'**
  String get debtOpenLabel;

  /// No description provided for @debtRepaid.
  ///
  /// In de, this message translates to:
  /// **'Zurückgezahlt'**
  String get debtRepaid;

  /// No description provided for @debtForgiven.
  ///
  /// In de, this message translates to:
  /// **'Erlassen'**
  String get debtForgiven;

  /// No description provided for @debtRepay.
  ///
  /// In de, this message translates to:
  /// **'Rückzahlung eintragen'**
  String get debtRepay;

  /// No description provided for @debtForgive.
  ///
  /// In de, this message translates to:
  /// **'Erlassen'**
  String get debtForgive;

  /// No description provided for @debtForgiveNote.
  ///
  /// In de, this message translates to:
  /// **'Einen Schuldner zu entlasten oder die Schuld als Sadaqa zu erlassen, nennt der Quran besser für dich (2:280).'**
  String get debtForgiveNote;

  /// No description provided for @debtOverdue.
  ///
  /// In de, this message translates to:
  /// **'Überfällig'**
  String get debtOverdue;

  /// No description provided for @debtsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Keine offenen Einträge.'**
  String get debtsEmpty;

  /// No description provided for @debtsOpenTotal.
  ///
  /// In de, this message translates to:
  /// **'Offen: {amount}'**
  String debtsOpenTotal(String amount);

  /// No description provided for @debtPaidOf.
  ///
  /// In de, this message translates to:
  /// **'{paid} von {total} zurückgezahlt'**
  String debtPaidOf(String paid, String total);

  /// No description provided for @debtsClosed.
  ///
  /// In de, this message translates to:
  /// **'Abgeschlossen'**
  String get debtsClosed;

  /// No description provided for @debtReopen.
  ///
  /// In de, this message translates to:
  /// **'Wieder öffnen'**
  String get debtReopen;

  /// No description provided for @invalidAmount.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen gültigen Betrag eingeben.'**
  String get invalidAmount;

  /// No description provided for @sadaqahTitle.
  ///
  /// In de, this message translates to:
  /// **'Sadaqa-Buch'**
  String get sadaqahTitle;

  /// No description provided for @sadaqahDesc.
  ///
  /// In de, this message translates to:
  /// **'Deine Spenden – privat, nur auf diesem Gerät. Hilft z. B. bei der Steuererklärung.'**
  String get sadaqahDesc;

  /// No description provided for @sadaqahAdd.
  ///
  /// In de, this message translates to:
  /// **'Spende eintragen'**
  String get sadaqahAdd;

  /// No description provided for @sadaqahRecipient.
  ///
  /// In de, this message translates to:
  /// **'Empfänger (optional)'**
  String get sadaqahRecipient;

  /// No description provided for @sadaqahReceipt.
  ///
  /// In de, this message translates to:
  /// **'Spendenquittung vorhanden'**
  String get sadaqahReceipt;

  /// No description provided for @sadaqahYear.
  ///
  /// In de, this message translates to:
  /// **'Jahr {year}'**
  String sadaqahYear(int year);

  /// No description provided for @sadaqahTotal.
  ///
  /// In de, this message translates to:
  /// **'Gesamt'**
  String get sadaqahTotal;

  /// No description provided for @sadaqahWithReceipt.
  ///
  /// In de, this message translates to:
  /// **'Davon mit Quittung'**
  String get sadaqahWithReceipt;

  /// No description provided for @sadaqahExport.
  ///
  /// In de, this message translates to:
  /// **'Jahr als CSV teilen'**
  String get sadaqahExport;

  /// No description provided for @sadaqahEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Spenden in diesem Jahr.'**
  String get sadaqahEmpty;

  /// No description provided for @previousYear.
  ///
  /// In de, this message translates to:
  /// **'Vorheriges Jahr'**
  String get previousYear;

  /// No description provided for @nextYear.
  ///
  /// In de, this message translates to:
  /// **'Nächstes Jahr'**
  String get nextYear;

  /// No description provided for @icsTitle.
  ///
  /// In de, this message translates to:
  /// **'Gebetszeiten in den Kalender'**
  String get icsTitle;

  /// No description provided for @icsDesc.
  ///
  /// In de, this message translates to:
  /// **'Erstellt eine Kalenderdatei (.ics) mit deinen Gebetszeiten – z. B. um sie im Arbeitskalender zu blockieren.'**
  String get icsDesc;

  /// No description provided for @icsDays.
  ///
  /// In de, this message translates to:
  /// **'Zeitraum'**
  String get icsDays;

  /// No description provided for @icsDaysValue.
  ///
  /// In de, this message translates to:
  /// **'{count} Tage'**
  String icsDaysValue(int count);

  /// No description provided for @icsDuration.
  ///
  /// In de, this message translates to:
  /// **'Dauer pro Gebet'**
  String get icsDuration;

  /// No description provided for @icsMinutes.
  ///
  /// In de, this message translates to:
  /// **'{count} Min.'**
  String icsMinutes(int count);

  /// No description provided for @icsNeutral.
  ///
  /// In de, this message translates to:
  /// **'Neutraler Titel „Beschäftigt“'**
  String get icsNeutral;

  /// No description provided for @icsNeutralDesc.
  ///
  /// In de, this message translates to:
  /// **'Kollegen sehen nur, dass du beschäftigt bist.'**
  String get icsNeutralDesc;

  /// No description provided for @icsBusy.
  ///
  /// In de, this message translates to:
  /// **'Beschäftigt'**
  String get icsBusy;

  /// No description provided for @icsShare.
  ///
  /// In de, this message translates to:
  /// **'Kalenderdatei teilen'**
  String get icsShare;

  /// No description provided for @icsNote.
  ///
  /// In de, this message translates to:
  /// **'Die Zeiten folgen deinem Ort und deiner Berechnungsmethode. Ändern sich diese, erstelle die Datei neu.'**
  String get icsNote;

  /// No description provided for @hifzSabaq.
  ///
  /// In de, this message translates to:
  /// **'Sabaq (neu)'**
  String get hifzSabaq;

  /// No description provided for @hifzSabqi.
  ///
  /// In de, this message translates to:
  /// **'Sabqi (kürzlich)'**
  String get hifzSabqi;

  /// No description provided for @hifzManzil.
  ///
  /// In de, this message translates to:
  /// **'Manzil (gefestigt)'**
  String get hifzManzil;

  /// No description provided for @hifzSabaqDesc.
  ///
  /// In de, this message translates to:
  /// **'Neue Verse, die noch nicht sicher sitzen'**
  String get hifzSabaqDesc;

  /// No description provided for @hifzSabqiDesc.
  ///
  /// In de, this message translates to:
  /// **'Kürzlich gelernte Verse'**
  String get hifzSabqiDesc;

  /// No description provided for @hifzManzilDesc.
  ///
  /// In de, this message translates to:
  /// **'Verse, die drei Wochen Abstand überstanden haben'**
  String get hifzManzilDesc;

  /// No description provided for @hifzGroupsNote.
  ///
  /// In de, this message translates to:
  /// **'Die drei Gruppen folgen der klassischen Einteilung der Hifz-Schulen: Sabaq = neue Lektion, Sabqi = jüngste Wiederholung, Manzil = Wiederholung des Gefestigten. Tippe auf eine Gruppe, um nur sie zu wiederholen (fällig / gesamt).'**
  String get hifzGroupsNote;

  /// No description provided for @hifzReminderTitle.
  ///
  /// In de, this message translates to:
  /// **'Hifz-Erinnerung'**
  String get hifzReminderTitle;

  /// No description provided for @hifzReminderDesc.
  ///
  /// In de, this message translates to:
  /// **'Nur an Tagen, an denen Verse zur Wiederholung fällig sind'**
  String get hifzReminderDesc;

  /// No description provided for @hifzReminderTime.
  ///
  /// In de, this message translates to:
  /// **'Uhrzeit'**
  String get hifzReminderTime;

  /// No description provided for @notifHifzBody.
  ///
  /// In de, this message translates to:
  /// **'Heute sind {count} Verse zur Wiederholung fällig.'**
  String notifHifzBody(int count);

  /// No description provided for @calendarExport.
  ///
  /// In de, this message translates to:
  /// **'Islamische Tage in den Kalender (3 Jahre)'**
  String get calendarExport;

  /// No description provided for @duaMemoTitle.
  ///
  /// In de, this message translates to:
  /// **'Duas auswendig lernen'**
  String get duaMemoTitle;

  /// No description provided for @duaMemoEmpty.
  ///
  /// In de, this message translates to:
  /// **'Tippe bei einem Dua auf das Hut-Symbol, um es zu lernen.'**
  String get duaMemoEmpty;

  /// No description provided for @duaMemoHow.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ zeigt dir die Bedeutung, du sprichst das Dua auswendig und deckst es dann auf. Sichere Duas kommen seltener, schwache öfter.'**
  String get duaMemoHow;

  /// No description provided for @duaMemoDue.
  ///
  /// In de, this message translates to:
  /// **'Heute fällig: {count} Duas'**
  String duaMemoDue(int count);

  /// No description provided for @duaMemoAdd.
  ///
  /// In de, this message translates to:
  /// **'Auswendig lernen'**
  String get duaMemoAdd;

  /// No description provided for @duaMemoRemove.
  ///
  /// In de, this message translates to:
  /// **'Aus der Lernliste entfernen'**
  String get duaMemoRemove;

  /// No description provided for @duaMemoPrompt.
  ///
  /// In de, this message translates to:
  /// **'Sprich das Dua mit dieser Bedeutung auswendig, dann decke es auf.'**
  String get duaMemoPrompt;

  /// No description provided for @habitsTitle.
  ///
  /// In de, this message translates to:
  /// **'Gewohnheiten'**
  String get habitsTitle;

  /// No description provided for @habitsDesc.
  ///
  /// In de, this message translates to:
  /// **'Gute Gewohnheiten für dich – ohne Serien, ohne Rangliste, nur auf diesem Gerät.'**
  String get habitsDesc;

  /// No description provided for @habitsEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Gewohnheiten.'**
  String get habitsEmpty;

  /// No description provided for @habitAdd.
  ///
  /// In de, this message translates to:
  /// **'Gewohnheit hinzufügen'**
  String get habitAdd;

  /// No description provided for @habitName.
  ///
  /// In de, this message translates to:
  /// **'Name'**
  String get habitName;

  /// No description provided for @habitSummary.
  ///
  /// In de, this message translates to:
  /// **'An {week} der letzten 7 Tage · an {month} der letzten 30 Tage'**
  String habitSummary(int week, int month);

  /// No description provided for @habitDeleteConfirm.
  ///
  /// In de, this message translates to:
  /// **'„{name}“ samt Verlauf löschen?'**
  String habitDeleteConfirm(String name);

  /// No description provided for @habitsNote.
  ///
  /// In de, this message translates to:
  /// **'Bewusst ohne Serien-Zähler: ein verpasster Tag setzt nichts zurück.'**
  String get habitsNote;

  /// No description provided for @habitSugQuran.
  ///
  /// In de, this message translates to:
  /// **'Quran lesen'**
  String get habitSugQuran;

  /// No description provided for @habitSugMorning.
  ///
  /// In de, this message translates to:
  /// **'Morgen-Adhkar'**
  String get habitSugMorning;

  /// No description provided for @habitSugEvening.
  ///
  /// In de, this message translates to:
  /// **'Abend-Adhkar'**
  String get habitSugEvening;

  /// No description provided for @habitSugSadaqah.
  ///
  /// In de, this message translates to:
  /// **'Sadaqa geben'**
  String get habitSugSadaqah;

  /// No description provided for @previous.
  ///
  /// In de, this message translates to:
  /// **'Zurück'**
  String get previous;

  /// No description provided for @showMore.
  ///
  /// In de, this message translates to:
  /// **'Mehr anzeigen'**
  String get showMore;

  /// No description provided for @sourceLabel.
  ///
  /// In de, this message translates to:
  /// **'Quelle'**
  String get sourceLabel;

  /// No description provided for @sectionQuranStudy.
  ///
  /// In de, this message translates to:
  /// **'Quran-Studium'**
  String get sectionQuranStudy;

  /// No description provided for @gNoun.
  ///
  /// In de, this message translates to:
  /// **'Nomen'**
  String get gNoun;

  /// No description provided for @gVerb.
  ///
  /// In de, this message translates to:
  /// **'Verb'**
  String get gVerb;

  /// No description provided for @gParticle.
  ///
  /// In de, this message translates to:
  /// **'Partikel'**
  String get gParticle;

  /// No description provided for @gProperNoun.
  ///
  /// In de, this message translates to:
  /// **'Eigenname'**
  String get gProperNoun;

  /// No description provided for @gAdjective.
  ///
  /// In de, this message translates to:
  /// **'Adjektiv'**
  String get gAdjective;

  /// No description provided for @gActiveParticiple.
  ///
  /// In de, this message translates to:
  /// **'Aktivpartizip'**
  String get gActiveParticiple;

  /// No description provided for @gPassiveParticiple.
  ///
  /// In de, this message translates to:
  /// **'Passivpartizip'**
  String get gPassiveParticiple;

  /// No description provided for @gVerbalNoun.
  ///
  /// In de, this message translates to:
  /// **'Verbalnomen (Masdar)'**
  String get gVerbalNoun;

  /// No description provided for @gPronoun.
  ///
  /// In de, this message translates to:
  /// **'Pronomen'**
  String get gPronoun;

  /// No description provided for @gDemonstrative.
  ///
  /// In de, this message translates to:
  /// **'Demonstrativ'**
  String get gDemonstrative;

  /// No description provided for @gRelative.
  ///
  /// In de, this message translates to:
  /// **'Relativpronomen'**
  String get gRelative;

  /// No description provided for @gTimeAdverb.
  ///
  /// In de, this message translates to:
  /// **'Zeitadverb'**
  String get gTimeAdverb;

  /// No description provided for @gPlaceAdverb.
  ///
  /// In de, this message translates to:
  /// **'Ortsadverb'**
  String get gPlaceAdverb;

  /// No description provided for @gInterrogative.
  ///
  /// In de, this message translates to:
  /// **'Fragewort'**
  String get gInterrogative;

  /// No description provided for @gPerfect.
  ///
  /// In de, this message translates to:
  /// **'Perfekt (abgeschlossen)'**
  String get gPerfect;

  /// No description provided for @gImperfect.
  ///
  /// In de, this message translates to:
  /// **'Imperfekt (unvollendet)'**
  String get gImperfect;

  /// No description provided for @gImperative.
  ///
  /// In de, this message translates to:
  /// **'Imperativ'**
  String get gImperative;

  /// No description provided for @gPassive.
  ///
  /// In de, this message translates to:
  /// **'Passiv'**
  String get gPassive;

  /// No description provided for @gPerson1.
  ///
  /// In de, this message translates to:
  /// **'1. Person'**
  String get gPerson1;

  /// No description provided for @gPerson2.
  ///
  /// In de, this message translates to:
  /// **'2. Person'**
  String get gPerson2;

  /// No description provided for @gPerson3.
  ///
  /// In de, this message translates to:
  /// **'3. Person'**
  String get gPerson3;

  /// No description provided for @gMasculine.
  ///
  /// In de, this message translates to:
  /// **'maskulin'**
  String get gMasculine;

  /// No description provided for @gFeminine.
  ///
  /// In de, this message translates to:
  /// **'feminin'**
  String get gFeminine;

  /// No description provided for @gSingular.
  ///
  /// In de, this message translates to:
  /// **'Singular'**
  String get gSingular;

  /// No description provided for @gDual.
  ///
  /// In de, this message translates to:
  /// **'Dual'**
  String get gDual;

  /// No description provided for @gPlural.
  ///
  /// In de, this message translates to:
  /// **'Plural'**
  String get gPlural;

  /// No description provided for @gNominative.
  ///
  /// In de, this message translates to:
  /// **'Nominativ'**
  String get gNominative;

  /// No description provided for @gAccusative.
  ///
  /// In de, this message translates to:
  /// **'Akkusativ'**
  String get gAccusative;

  /// No description provided for @gGenitive.
  ///
  /// In de, this message translates to:
  /// **'Genitiv'**
  String get gGenitive;

  /// No description provided for @gDefinite.
  ///
  /// In de, this message translates to:
  /// **'bestimmt (mit al-)'**
  String get gDefinite;

  /// No description provided for @gIndefinite.
  ///
  /// In de, this message translates to:
  /// **'unbestimmt'**
  String get gIndefinite;

  /// No description provided for @gPreposition.
  ///
  /// In de, this message translates to:
  /// **'Präposition'**
  String get gPreposition;

  /// No description provided for @gConjunction.
  ///
  /// In de, this message translates to:
  /// **'Konjunktion'**
  String get gConjunction;

  /// No description provided for @gNegation.
  ///
  /// In de, this message translates to:
  /// **'Verneinung'**
  String get gNegation;

  /// No description provided for @gVerbForm.
  ///
  /// In de, this message translates to:
  /// **'Stamm {form}'**
  String gVerbForm(String form);

  /// No description provided for @wordStudyTitle.
  ///
  /// In de, this message translates to:
  /// **'Quran-Arabisch'**
  String get wordStudyTitle;

  /// No description provided for @wordStudyShort.
  ///
  /// In de, this message translates to:
  /// **'Wörter, Wurzeln, Grammatik, Lernkarten'**
  String get wordStudyShort;

  /// No description provided for @wordStudyDesc.
  ///
  /// In de, this message translates to:
  /// **'Die häufigsten Wörter des Quran mit Wurzel, Grammatik und allen Versen, in denen sie vorkommen. Füge Wörter zu deinen Lernkarten hinzu – sie werden wie beim Hifz in wachsenden Abständen wiederholt.'**
  String get wordStudyDesc;

  /// No description provided for @wordTitle.
  ///
  /// In de, this message translates to:
  /// **'Wort'**
  String get wordTitle;

  /// No description provided for @wordRoot.
  ///
  /// In de, this message translates to:
  /// **'Wurzel'**
  String get wordRoot;

  /// No description provided for @wordLemma.
  ///
  /// In de, this message translates to:
  /// **'Grundform'**
  String get wordLemma;

  /// No description provided for @wordAll.
  ///
  /// In de, this message translates to:
  /// **'Alle'**
  String get wordAll;

  /// No description provided for @wordCards.
  ///
  /// In de, this message translates to:
  /// **'Wort-Lernkarten'**
  String get wordCards;

  /// No description provided for @wordQuiz.
  ///
  /// In de, this message translates to:
  /// **'Wort-Quiz'**
  String get wordQuiz;

  /// No description provided for @wordQuizFromDeck.
  ///
  /// In de, this message translates to:
  /// **'Aus deinen Lernkarten'**
  String get wordQuizFromDeck;

  /// No description provided for @wordQuizFromTop.
  ///
  /// In de, this message translates to:
  /// **'Aus den 300 häufigsten Wörtern'**
  String get wordQuizFromTop;

  /// No description provided for @wordDeckAdd.
  ///
  /// In de, this message translates to:
  /// **'Zu Lernkarten hinzufügen'**
  String get wordDeckAdd;

  /// No description provided for @wordDeckRemove.
  ///
  /// In de, this message translates to:
  /// **'Aus Lernkarten entfernen'**
  String get wordDeckRemove;

  /// No description provided for @wordDeckEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Wörter. Tippe bei einem Wort auf das Karten-Symbol.'**
  String get wordDeckEmpty;

  /// No description provided for @wordDeckEmptyShort.
  ///
  /// In de, this message translates to:
  /// **'Noch leer'**
  String get wordDeckEmptyShort;

  /// No description provided for @wordSearchHint.
  ///
  /// In de, this message translates to:
  /// **'Arabisches Wort oder Wurzel (z. B. صبر)'**
  String get wordSearchHint;

  /// No description provided for @wordNoResults.
  ///
  /// In de, this message translates to:
  /// **'Nichts gefunden.'**
  String get wordNoResults;

  /// No description provided for @wordReviewPrompt.
  ///
  /// In de, this message translates to:
  /// **'Erinnerst du dich an Wurzel und Form? Lies den Vers, dann decke auf.'**
  String get wordReviewPrompt;

  /// No description provided for @wordQRoot.
  ///
  /// In de, this message translates to:
  /// **'Zu welcher Wurzel gehört dieses Wort?'**
  String get wordQRoot;

  /// No description provided for @wordQPos.
  ///
  /// In de, this message translates to:
  /// **'Welche Wortart ist das?'**
  String get wordQPos;

  /// No description provided for @wordQVerse.
  ///
  /// In de, this message translates to:
  /// **'In welchem Vers kommt dieses Wort vor? (Übersetzungen der ganzen Verse)'**
  String get wordQVerse;

  /// No description provided for @wordSourceNote.
  ///
  /// In de, this message translates to:
  /// **'Wurzeln, Grundformen und Grammatik: Quranic Arabic Corpus (corpus.quran.com, GNU GPL), unverändert übernommen.'**
  String get wordSourceNote;

  /// No description provided for @wordNoMeaningNote.
  ///
  /// In de, this message translates to:
  /// **'Wort-für-Wort-Bedeutungen zeigt SIRAJ bewusst nicht: Dafür liegt keine geprüfte deutsche Quelle vor. Die Bedeutung erschließt sich aus der geprüften Übersetzung des ganzen Verses.'**
  String get wordNoMeaningNote;

  /// No description provided for @wordOccurrences.
  ///
  /// In de, this message translates to:
  /// **'{count}× im Quran'**
  String wordOccurrences(int count);

  /// No description provided for @wordInVerses.
  ///
  /// In de, this message translates to:
  /// **'in {count} Versen'**
  String wordInVerses(int count);

  /// No description provided for @rootSummary.
  ///
  /// In de, this message translates to:
  /// **'{lemmas} Wortformen · in {verses} Versen'**
  String rootSummary(int lemmas, int verses);

  /// No description provided for @ayahWordsTitle.
  ///
  /// In de, this message translates to:
  /// **'Wörter des Verses'**
  String get ayahWordsTitle;

  /// No description provided for @ayahWordsUnaligned.
  ///
  /// In de, this message translates to:
  /// **'Die Worttrennung des Korpus weicht in diesem Vers leicht vom Mushaf-Text ab; die Wörter werden daher ohne Zuordnung zum Verswortlaut gezeigt.'**
  String get ayahWordsUnaligned;

  /// No description provided for @topicsTitle.
  ///
  /// In de, this message translates to:
  /// **'Quran-Themenfinder'**
  String get topicsTitle;

  /// No description provided for @topicsShort.
  ///
  /// In de, this message translates to:
  /// **'Geduld, Dankbarkeit, Familie …'**
  String get topicsShort;

  /// No description provided for @topicsDesc.
  ///
  /// In de, this message translates to:
  /// **'Finde Verse zu einem Thema. Ein Thema ist über arabische Wörter festgelegt (z. B. Geduld = Wörter der Wurzel ص ب ر); die Verse werden über den Quranic Arabic Corpus gefunden, nicht von Hand ausgewählt.'**
  String get topicsDesc;

  /// No description provided for @topicsNotRuling.
  ///
  /// In de, this message translates to:
  /// **'Keine Fatwa und keine Rechtsauskunft: Ein Vers allein ist kein Urteil. Lies den Zusammenhang und einen Tafsir, und frage bei Fragen zur Praxis eine qualifizierte Person.'**
  String get topicsNotRuling;

  /// No description provided for @topicsRootSearch.
  ///
  /// In de, this message translates to:
  /// **'Eigene Wurzel suchen'**
  String get topicsRootSearch;

  /// No description provided for @topicsRootHint.
  ///
  /// In de, this message translates to:
  /// **'Wurzelbuchstaben, z. B. رحم'**
  String get topicsRootHint;

  /// No description provided for @topicHow.
  ///
  /// In de, this message translates to:
  /// **'Verse mit Wörtern der Wurzel(n) {roots}: {count} Verse. Nicht jede Stelle behandelt das Thema ausführlich.'**
  String topicHow(String roots, int count);

  /// No description provided for @topicStudyWord.
  ///
  /// In de, this message translates to:
  /// **'Dieses Wort lernen'**
  String get topicStudyWord;

  /// No description provided for @topicPatience.
  ///
  /// In de, this message translates to:
  /// **'Geduld'**
  String get topicPatience;

  /// No description provided for @topicGratitude.
  ///
  /// In de, this message translates to:
  /// **'Dankbarkeit'**
  String get topicGratitude;

  /// No description provided for @topicJustice.
  ///
  /// In de, this message translates to:
  /// **'Gerechtigkeit'**
  String get topicJustice;

  /// No description provided for @topicForgiveness.
  ///
  /// In de, this message translates to:
  /// **'Vergebung'**
  String get topicForgiveness;

  /// No description provided for @topicFear.
  ///
  /// In de, this message translates to:
  /// **'Angst und Trauer'**
  String get topicFear;

  /// No description provided for @topicFamily.
  ///
  /// In de, this message translates to:
  /// **'Familie'**
  String get topicFamily;

  /// No description provided for @topicMercy.
  ///
  /// In de, this message translates to:
  /// **'Barmherzigkeit'**
  String get topicMercy;

  /// No description provided for @topicRepentance.
  ///
  /// In de, this message translates to:
  /// **'Reue (Tawba)'**
  String get topicRepentance;

  /// No description provided for @topicTrust.
  ///
  /// In de, this message translates to:
  /// **'Gottvertrauen'**
  String get topicTrust;

  /// No description provided for @topicTruthfulness.
  ///
  /// In de, this message translates to:
  /// **'Wahrhaftigkeit'**
  String get topicTruthfulness;

  /// No description provided for @topicCharity.
  ///
  /// In de, this message translates to:
  /// **'Sadaqa'**
  String get topicCharity;

  /// No description provided for @topicRemembrance.
  ///
  /// In de, this message translates to:
  /// **'Gedenken (Dhikr)'**
  String get topicRemembrance;

  /// No description provided for @topicPrayer.
  ///
  /// In de, this message translates to:
  /// **'Gebet'**
  String get topicPrayer;

  /// No description provided for @tafsirTitle.
  ///
  /// In de, this message translates to:
  /// **'Tafsir'**
  String get tafsirTitle;

  /// No description provided for @tafsirCompare.
  ///
  /// In de, this message translates to:
  /// **'Tafsir-Vergleich öffnen'**
  String get tafsirCompare;

  /// No description provided for @tafsirChoose.
  ///
  /// In de, this message translates to:
  /// **'Editionen nebeneinander'**
  String get tafsirChoose;

  /// No description provided for @tafsirNoOwnLanguage.
  ///
  /// In de, this message translates to:
  /// **'Für deine Sprache ist kein geprüfter Tafsir gebündelt; angezeigt werden die verfügbaren Sprachen.'**
  String get tafsirNoOwnLanguage;

  /// No description provided for @tafsirNone.
  ///
  /// In de, this message translates to:
  /// **'Für diesen Vers hat diese Edition keinen Eintrag.'**
  String get tafsirNone;

  /// No description provided for @tafsirGrouped.
  ///
  /// In de, this message translates to:
  /// **'Gemeinsamer Eintrag ab Vers {key}'**
  String tafsirGrouped(String key);

  /// No description provided for @tafsirNote.
  ///
  /// In de, this message translates to:
  /// **'Die Texte stehen wörtlich und vollständig da, mit Werk und Autor. SIRAJ fasst nicht zusammen, bewertet nicht und erzeugt keine Auslegung.'**
  String get tafsirNote;

  /// No description provided for @tafsirSourceLine.
  ///
  /// In de, this message translates to:
  /// **'Quelle: quran.com / QUL (tarteel.ai) über spa5k/tafsir_api v1.2.3. Al-Mukhtasar: Tafsir Center for Quranic Studies (frei veröffentlicht über QuranEnc). Al-Jalalayn: klassisches Werk (15. Jh.).'**
  String get tafsirSourceLine;

  /// No description provided for @journeysTitle.
  ///
  /// In de, this message translates to:
  /// **'Suren-Lernreisen'**
  String get journeysTitle;

  /// No description provided for @journeysShort.
  ///
  /// In de, this message translates to:
  /// **'Abschnitt für Abschnitt mit Tafsir'**
  String get journeysShort;

  /// No description provided for @journeysDesc.
  ///
  /// In de, this message translates to:
  /// **'Lerne eine Sure Abschnitt für Abschnitt: lesen, den Kommentar eines geprüften Tafsir wörtlich lesen, Schlüsselwörter verstehen, nachdenken und dich prüfen. Abschnitte folgen den Seiten des Madina-Mushaf.'**
  String get journeysDesc;

  /// No description provided for @journeysStarted.
  ///
  /// In de, this message translates to:
  /// **'Begonnen'**
  String get journeysStarted;

  /// No description provided for @journeysSearch.
  ///
  /// In de, this message translates to:
  /// **'Sure suchen (Name oder Nummer)'**
  String get journeysSearch;

  /// No description provided for @journeySections.
  ///
  /// In de, this message translates to:
  /// **'{count} Abschnitte'**
  String journeySections(int count);

  /// No description provided for @journeySection.
  ///
  /// In de, this message translates to:
  /// **'Abschnitt {n}'**
  String journeySection(int n);

  /// No description provided for @journeySectionsTitle.
  ///
  /// In de, this message translates to:
  /// **'Abschnitte'**
  String get journeySectionsTitle;

  /// No description provided for @journeyVerses.
  ///
  /// In de, this message translates to:
  /// **'Verse {from}–{to}'**
  String journeyVerses(int from, int to);

  /// No description provided for @journeyPage.
  ///
  /// In de, this message translates to:
  /// **'Seite {page}'**
  String journeyPage(int page);

  /// No description provided for @journeyPages.
  ///
  /// In de, this message translates to:
  /// **'Seiten {from}–{to}'**
  String journeyPages(int from, int to);

  /// No description provided for @journeySajda.
  ///
  /// In de, this message translates to:
  /// **'Niederwerfung bei Vers {verses}'**
  String journeySajda(String verses);

  /// No description provided for @journeyMetaSource.
  ///
  /// In de, this message translates to:
  /// **'Offenbarungsort, Verszahl, Seiten und Niederwerfungen aus den Metadaten der Quran-Ausgabe (Tanzil). Bei einzelnen Suren gibt es unter Gelehrten abweichende Angaben zum Offenbarungsort.'**
  String get journeyMetaSource;

  /// No description provided for @journeyKeywords.
  ///
  /// In de, this message translates to:
  /// **'Schlüsselwörter'**
  String get journeyKeywords;

  /// No description provided for @journeyKeywordsNote.
  ///
  /// In de, this message translates to:
  /// **'Berechnet aus dem Korpus: Wörter, die hier oft und im übrigen Quran seltener vorkommen. Keine inhaltliche Deutung.'**
  String get journeyKeywordsNote;

  /// No description provided for @journeyStep1.
  ///
  /// In de, this message translates to:
  /// **'1 · Lesen'**
  String get journeyStep1;

  /// No description provided for @journeyStep2.
  ///
  /// In de, this message translates to:
  /// **'2 · Kontext aus dem Tafsir'**
  String get journeyStep2;

  /// No description provided for @journeyStep3.
  ///
  /// In de, this message translates to:
  /// **'3 · Nachdenken (privat)'**
  String get journeyStep3;

  /// No description provided for @journeyStep4.
  ///
  /// In de, this message translates to:
  /// **'4 · Prüfe dich'**
  String get journeyStep4;

  /// No description provided for @journeyTafsirFrom.
  ///
  /// In de, this message translates to:
  /// **'Wörtlich aus: {name} ({author})'**
  String journeyTafsirFrom(String name, String author);

  /// No description provided for @journeyTafsirOn.
  ///
  /// In de, this message translates to:
  /// **'Zu Vers {key}'**
  String journeyTafsirOn(String key);

  /// No description provided for @reflectQ1.
  ///
  /// In de, this message translates to:
  /// **'Welcher Vers dieses Abschnitts spricht dich am meisten an – und warum?'**
  String get reflectQ1;

  /// No description provided for @reflectQ2.
  ///
  /// In de, this message translates to:
  /// **'Was verstehst du nach dem Tafsir anders als vorher?'**
  String get reflectQ2;

  /// No description provided for @reflectQ3.
  ///
  /// In de, this message translates to:
  /// **'Was möchtest du dir davon für deinen Alltag merken?'**
  String get reflectQ3;

  /// No description provided for @journeyQTranslation.
  ///
  /// In de, this message translates to:
  /// **'Welcher Vers hat diese Bedeutung?'**
  String get journeyQTranslation;

  /// No description provided for @journeyQNext.
  ///
  /// In de, this message translates to:
  /// **'Welcher Vers folgt?'**
  String get journeyQNext;

  /// No description provided for @journeyNoQuiz.
  ///
  /// In de, this message translates to:
  /// **'Für diesen Abschnitt gibt es nicht genug Verse für ein Quiz.'**
  String get journeyNoQuiz;

  /// No description provided for @journeyMarkDone.
  ///
  /// In de, this message translates to:
  /// **'Abschnitt abschließen'**
  String get journeyMarkDone;

  /// No description provided for @journeyMarkUndone.
  ///
  /// In de, this message translates to:
  /// **'Als offen markieren'**
  String get journeyMarkUndone;

  /// No description provided for @journeyReset.
  ///
  /// In de, this message translates to:
  /// **'Fortschritt dieser Sure zurücksetzen'**
  String get journeyReset;

  /// No description provided for @examTitle.
  ///
  /// In de, this message translates to:
  /// **'Hifz-Prüfung'**
  String get examTitle;

  /// No description provided for @examCardDesc.
  ///
  /// In de, this message translates to:
  /// **'Versanfänge, Versenden, fehlende Wörter, Reihenfolge – für jede Sure'**
  String get examCardDesc;

  /// No description provided for @examDesc.
  ///
  /// In de, this message translates to:
  /// **'Wähle eine Sure oder einen Versbereich. Alle Fragen verwenden den geprüften Quran-Text wörtlich.'**
  String get examDesc;

  /// No description provided for @examSurah.
  ///
  /// In de, this message translates to:
  /// **'Sure'**
  String get examSurah;

  /// No description provided for @examRange.
  ///
  /// In de, this message translates to:
  /// **'Verse {from}–{to}'**
  String examRange(int from, int to);

  /// No description provided for @examKinds.
  ///
  /// In de, this message translates to:
  /// **'Fragearten'**
  String get examKinds;

  /// No description provided for @examCount.
  ///
  /// In de, this message translates to:
  /// **'Anzahl Fragen'**
  String get examCount;

  /// No description provided for @examStart.
  ///
  /// In de, this message translates to:
  /// **'Prüfung starten'**
  String get examStart;

  /// No description provided for @examChange.
  ///
  /// In de, this message translates to:
  /// **'Neue Prüfung'**
  String get examChange;

  /// No description provided for @examEmpty.
  ///
  /// In de, this message translates to:
  /// **'Für diese Auswahl lassen sich keine Fragen bilden. Wähle mehr Verse oder andere Fragearten.'**
  String get examEmpty;

  /// No description provided for @examNote.
  ///
  /// In de, this message translates to:
  /// **'Falsch beantwortete Verse, die du im Hifz lernst, kommen heute zur Wiederholung.'**
  String get examNote;

  /// No description provided for @examMistakes.
  ///
  /// In de, this message translates to:
  /// **'Fehler'**
  String get examMistakes;

  /// No description provided for @examMistakesNote.
  ///
  /// In de, this message translates to:
  /// **'Tippe auf einen Vers, um ihn im Mushaf zu lesen.'**
  String get examMistakesNote;

  /// No description provided for @examUndo.
  ///
  /// In de, this message translates to:
  /// **'Letzte Auswahl zurück'**
  String get examUndo;

  /// No description provided for @examQStart.
  ///
  /// In de, this message translates to:
  /// **'Wie beginnt der Vers, der so endet?'**
  String get examQStart;

  /// No description provided for @examQEnd.
  ///
  /// In de, this message translates to:
  /// **'Wie endet dieser Vers?'**
  String get examQEnd;

  /// No description provided for @examQOrder.
  ///
  /// In de, this message translates to:
  /// **'Tippe die Verse in der richtigen Reihenfolge an.'**
  String get examQOrder;

  /// No description provided for @examKindNext.
  ///
  /// In de, this message translates to:
  /// **'Nächster Vers'**
  String get examKindNext;

  /// No description provided for @examKindSurah.
  ///
  /// In de, this message translates to:
  /// **'Welche Sure'**
  String get examKindSurah;

  /// No description provided for @examKindWord.
  ///
  /// In de, this message translates to:
  /// **'Fehlendes Wort'**
  String get examKindWord;

  /// No description provided for @examKindStart.
  ///
  /// In de, this message translates to:
  /// **'Versanfang'**
  String get examKindStart;

  /// No description provided for @examKindEnd.
  ///
  /// In de, this message translates to:
  /// **'Versende'**
  String get examKindEnd;

  /// No description provided for @examKindOrder.
  ///
  /// In de, this message translates to:
  /// **'Reihenfolge'**
  String get examKindOrder;

  /// No description provided for @challengeTitle.
  ///
  /// In de, this message translates to:
  /// **'Tägliche Challenge'**
  String get challengeTitle;

  /// No description provided for @challengeShort.
  ///
  /// In de, this message translates to:
  /// **'5 Fragen mit Quellen, jeden Tag neu'**
  String get challengeShort;

  /// No description provided for @challengeDesc.
  ///
  /// In de, this message translates to:
  /// **'Fünf Fragen zu Quran, Hadith, Propheten und Quran-Arabisch. Jede Antwort nennt ihre Quelle. Falsche Antworten kommen an den nächsten Tagen wieder; der Schwierigkeitsgrad passt sich an.'**
  String get challengeDesc;

  /// No description provided for @challengeCatQuran.
  ///
  /// In de, this message translates to:
  /// **'Quran'**
  String get challengeCatQuran;

  /// No description provided for @challengeCatHadith.
  ///
  /// In de, this message translates to:
  /// **'Hadith'**
  String get challengeCatHadith;

  /// No description provided for @challengeCatProphets.
  ///
  /// In de, this message translates to:
  /// **'Propheten'**
  String get challengeCatProphets;

  /// No description provided for @challengeCatArabic.
  ///
  /// In de, this message translates to:
  /// **'Arabisch'**
  String get challengeCatArabic;

  /// No description provided for @challengeLevel.
  ///
  /// In de, this message translates to:
  /// **'Stufe {level}'**
  String challengeLevel(int level);

  /// No description provided for @challengeQSurah.
  ///
  /// In de, this message translates to:
  /// **'Zu welcher Sure gehört dieser Vers?'**
  String get challengeQSurah;

  /// No description provided for @challengeQCount.
  ///
  /// In de, this message translates to:
  /// **'Wie viele Verse hat die Sure {surah}?'**
  String challengeQCount(String surah);

  /// No description provided for @challengeQRev.
  ///
  /// In de, this message translates to:
  /// **'Wurde die Sure {surah} in Mekka oder in Medina offenbart (übliche Einteilung)?'**
  String challengeQRev(String surah);

  /// No description provided for @challengeQProphet.
  ///
  /// In de, this message translates to:
  /// **'Welcher Prophet wird in diesem Vers genannt?'**
  String get challengeQProphet;

  /// No description provided for @challengeQProphetName.
  ///
  /// In de, this message translates to:
  /// **'Welcher Prophet ist das?'**
  String get challengeQProphetName;

  /// No description provided for @challengeQHadith.
  ///
  /// In de, this message translates to:
  /// **'In welcher Sammlung steht diese Überlieferung?'**
  String get challengeQHadith;

  /// No description provided for @challengeWrongAgain.
  ///
  /// In de, this message translates to:
  /// **'Nicht ganz – diese Frage kommt in den nächsten Tagen wieder.'**
  String get challengeWrongAgain;

  /// No description provided for @challengeSourceQuran.
  ///
  /// In de, this message translates to:
  /// **'Quran {key}'**
  String challengeSourceQuran(String key);

  /// No description provided for @challengeSourceMeta.
  ///
  /// In de, this message translates to:
  /// **'Metadaten der Quran-Ausgabe (Tanzil)'**
  String get challengeSourceMeta;

  /// No description provided for @challengeHadithEnglish.
  ///
  /// In de, this message translates to:
  /// **'Der Hadith-Text steht in der geprüften englischen Übersetzung; eine geprüfte Übersetzung in deine Sprache ist nicht gebündelt.'**
  String get challengeHadithEnglish;

  /// No description provided for @challengeDone.
  ///
  /// In de, this message translates to:
  /// **'{right} von {total} richtig'**
  String challengeDone(int right, int total);

  /// No description provided for @challengeTomorrow.
  ///
  /// In de, this message translates to:
  /// **'Morgen gibt es neue Fragen.'**
  String get challengeTomorrow;

  /// No description provided for @challengeRetryNote.
  ///
  /// In de, this message translates to:
  /// **'{count} Fragen warten auf eine Wiederholung.'**
  String challengeRetryNote(int count);

  /// No description provided for @challengeNoSeerah.
  ///
  /// In de, this message translates to:
  /// **'Fragen zur Sira (Prophetenbiografie) gibt es noch nicht: Dafür ist keine geprüfte Quelle gebündelt.'**
  String get challengeNoSeerah;

  /// No description provided for @planTitle.
  ///
  /// In de, this message translates to:
  /// **'Mein Lernplan heute'**
  String get planTitle;

  /// No description provided for @planDesc.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ sammelt alles Fällige aus Hifz, Wort-Lernkarten und Duas. Zuerst Vergessenes, dann am längsten Überfälliges – bis zu deinem Tagesziel. Der Rest wartet auf morgen.'**
  String get planDesc;

  /// No description provided for @planToday.
  ///
  /// In de, this message translates to:
  /// **'Heute'**
  String get planToday;

  /// No description provided for @planReviews.
  ///
  /// In de, this message translates to:
  /// **'{count} Wiederholungen'**
  String planReviews(int count);

  /// No description provided for @planForgotten.
  ///
  /// In de, this message translates to:
  /// **'{count} vergessen'**
  String planForgotten(int count);

  /// No description provided for @planOverdue.
  ///
  /// In de, this message translates to:
  /// **'{count} überfällig'**
  String planOverdue(int count);

  /// No description provided for @planDueToday.
  ///
  /// In de, this message translates to:
  /// **'{count} heute fällig'**
  String planDueToday(int count);

  /// No description provided for @planDeferred.
  ///
  /// In de, this message translates to:
  /// **'{count} weitere Wiederholungen sind auf morgen verschoben (Tagesziel).'**
  String planDeferred(int count);

  /// No description provided for @planCapacity.
  ///
  /// In de, this message translates to:
  /// **'Tagesziel (Wiederholungen)'**
  String get planCapacity;

  /// No description provided for @planChallengeOpen.
  ///
  /// In de, this message translates to:
  /// **'Noch offen'**
  String get planChallengeOpen;

  /// No description provided for @planChallengeDone.
  ///
  /// In de, this message translates to:
  /// **'Heute erledigt'**
  String get planChallengeDone;

  /// No description provided for @planAdapt.
  ///
  /// In de, this message translates to:
  /// **'Anpassung an deine Ergebnisse'**
  String get planAdapt;

  /// No description provided for @planRate.
  ///
  /// In de, this message translates to:
  /// **'In den letzten 14 Tagen waren {percent} % deiner Antworten richtig.'**
  String planRate(int percent);

  /// No description provided for @planNoData.
  ///
  /// In de, this message translates to:
  /// **'Noch zu wenige Antworten für eine Auswertung (mindestens 10).'**
  String get planNoData;

  /// No description provided for @planNewWords.
  ///
  /// In de, this message translates to:
  /// **'Empfehlung: {count} neue Wörter pro Tag (weniger, wenn viel vergessen wird; mehr, wenn fast alles sitzt).'**
  String planNewWords(int count);

  /// No description provided for @planAddWords.
  ///
  /// In de, this message translates to:
  /// **'{count} nächste häufige Wörter hinzufügen'**
  String planAddWords(int count);

  /// No description provided for @planWeak.
  ///
  /// In de, this message translates to:
  /// **'Schwächen'**
  String get planWeak;

  /// No description provided for @planWeakCards.
  ///
  /// In de, this message translates to:
  /// **'{area}: {count} oft vergessene Karten'**
  String planWeakCards(String area, int count);

  /// No description provided for @planWeakHint.
  ///
  /// In de, this message translates to:
  /// **'Bereiche unter 70 % bekommen automatisch Vorrang, weil vergessene Karten zuerst kommen.'**
  String get planWeakHint;

  /// No description provided for @planPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Alle Lerndaten bleiben auf diesem Gerät. Keine Ranglisten, kein Vergleich mit anderen.'**
  String get planPrivacy;

  /// No description provided for @studioTitle.
  ///
  /// In de, this message translates to:
  /// **'Audio-Lernstudio'**
  String get studioTitle;

  /// No description provided for @studioShort.
  ///
  /// In de, this message translates to:
  /// **'Wiederholen, Tempo, eigene Aufnahme'**
  String get studioShort;

  /// No description provided for @studioDesc.
  ///
  /// In de, this message translates to:
  /// **'Höre einzelne Verse oder einen Bereich so oft du willst, im eigenen Tempo. Markiere Abschnitte zum Üben und nimm deine eigene Rezitation zum Vergleichen auf.'**
  String get studioDesc;

  /// No description provided for @studioRepeat.
  ///
  /// In de, this message translates to:
  /// **'Jeder Vers'**
  String get studioRepeat;

  /// No description provided for @studioCycles.
  ///
  /// In de, this message translates to:
  /// **'Ganzer Bereich'**
  String get studioCycles;

  /// No description provided for @studioSpeed.
  ///
  /// In de, this message translates to:
  /// **'Tempo'**
  String get studioSpeed;

  /// No description provided for @studioPlay.
  ///
  /// In de, this message translates to:
  /// **'Abspielen'**
  String get studioPlay;

  /// No description provided for @studioStop.
  ///
  /// In de, this message translates to:
  /// **'Stopp'**
  String get studioStop;

  /// No description provided for @studioMark.
  ///
  /// In de, this message translates to:
  /// **'Markieren'**
  String get studioMark;

  /// No description provided for @studioNow.
  ///
  /// In de, this message translates to:
  /// **'Jetzt: {key}'**
  String studioNow(String key);

  /// No description provided for @studioAudioError.
  ///
  /// In de, this message translates to:
  /// **'Audio konnte nicht geladen werden (Internetverbindung nötig).'**
  String get studioAudioError;

  /// No description provided for @studioMoreVerses.
  ///
  /// In de, this message translates to:
  /// **'… und {count} weitere Verse'**
  String studioMoreVerses(int count);

  /// No description provided for @studioMarks.
  ///
  /// In de, this message translates to:
  /// **'Markierte Abschnitte'**
  String get studioMarks;

  /// No description provided for @studioMarksEmpty.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Markierungen. Wähle einen Bereich und tippe auf „Markieren“.'**
  String get studioMarksEmpty;

  /// No description provided for @studioRecordTitle.
  ///
  /// In de, this message translates to:
  /// **'Eigene Rezitation'**
  String get studioRecordTitle;

  /// No description provided for @studioRecordDesc.
  ///
  /// In de, this message translates to:
  /// **'Nimm dich auf und höre dir die Aufnahme direkt nach dem Rezitator an. Die Aufnahme bleibt auf diesem Gerät.'**
  String get studioRecordDesc;

  /// No description provided for @studioRecordStart.
  ///
  /// In de, this message translates to:
  /// **'Aufnehmen ({surah}:{from}–{to})'**
  String studioRecordStart(int surah, int from, int to);

  /// No description provided for @studioRecordStop.
  ///
  /// In de, this message translates to:
  /// **'Aufnahme beenden'**
  String get studioRecordStop;

  /// No description provided for @studioNoPermission.
  ///
  /// In de, this message translates to:
  /// **'Kein Zugriff auf das Mikrofon. Erlaube ihn in den Einstellungen des Geräts.'**
  String get studioNoPermission;

  /// No description provided for @studioPlayOwn.
  ///
  /// In de, this message translates to:
  /// **'Meine Aufnahme'**
  String get studioPlayOwn;

  /// No description provided for @studioCompare.
  ///
  /// In de, this message translates to:
  /// **'Vergleichen: erst Rezitator, dann ich'**
  String get studioCompare;

  /// No description provided for @studioNoVerdict.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ bewertet deine Rezitation nicht automatisch und gibt kein Tajweed-Urteil. Lass deine Rezitation von einer qualifizierten Lehrperson prüfen.'**
  String get studioNoVerdict;

  /// No description provided for @studioPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Aufnahmen werden nicht hochgeladen. „Alle Daten löschen“ entfernt sie ebenfalls. Im Browser gelten sie nur bis zum Neuladen.'**
  String get studioPrivacy;

  /// No description provided for @proTitle.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ Pro'**
  String get proTitle;

  /// No description provided for @proTagline.
  ///
  /// In de, this message translates to:
  /// **'Unterstütze SIRAJ und erhalte zusätzliche Werkzeuge für Hifz und Lernen.'**
  String get proTagline;

  /// No description provided for @proFreeStays.
  ///
  /// In de, this message translates to:
  /// **'Alle bisherigen Funktionen bleiben kostenlos – Quran, Gebetszeiten, Duas, Hifz und Lernen.'**
  String get proFreeStays;

  /// No description provided for @proIncludes.
  ///
  /// In de, this message translates to:
  /// **'In Pro enthalten'**
  String get proIncludes;

  /// No description provided for @proFeatureStats.
  ///
  /// In de, this message translates to:
  /// **'Lernstatistik: Antworten und Trefferquote je Bereich über 12 Wochen'**
  String get proFeatureStats;

  /// No description provided for @proFeatureSupport.
  ///
  /// In de, this message translates to:
  /// **'Du unterstützt die Weiterentwicklung und die fachliche Prüfung der Inhalte'**
  String get proFeatureSupport;

  /// No description provided for @proActive.
  ///
  /// In de, this message translates to:
  /// **'Pro ist aktiv'**
  String get proActive;

  /// No description provided for @proRenewsOn.
  ///
  /// In de, this message translates to:
  /// **'Verlängert sich am {date}'**
  String proRenewsOn(String date);

  /// No description provided for @proEndsOn.
  ///
  /// In de, this message translates to:
  /// **'Gekündigt – Pro bleibt bis {date} aktiv'**
  String proEndsOn(String date);

  /// No description provided for @proPlanMonthly.
  ///
  /// In de, this message translates to:
  /// **'Monatsabo'**
  String get proPlanMonthly;

  /// No description provided for @proPlanYearly.
  ///
  /// In de, this message translates to:
  /// **'Jahresabo'**
  String get proPlanYearly;

  /// No description provided for @proPlanOther.
  ///
  /// In de, this message translates to:
  /// **'Abo ({plan})'**
  String proPlanOther(String plan);

  /// No description provided for @proTestPurchase.
  ///
  /// In de, this message translates to:
  /// **'Testkauf (Lizenztester)'**
  String get proTestPurchase;

  /// No description provided for @proGrace.
  ///
  /// In de, this message translates to:
  /// **'Die letzte Zahlung ist fehlgeschlagen. Pro bleibt vorerst aktiv – bitte aktualisiere deine Zahlungsmethode in Google Play.'**
  String get proGrace;

  /// No description provided for @proOnHold.
  ///
  /// In de, this message translates to:
  /// **'Pro ist pausiert, weil die Zahlung fehlgeschlagen ist. Aktualisiere deine Zahlungsmethode in Google Play, dann wird Pro automatisch wieder aktiv.'**
  String get proOnHold;

  /// No description provided for @proPending.
  ///
  /// In de, this message translates to:
  /// **'Die Zahlung ist noch ausstehend. Pro wird freigeschaltet, sobald Google Play die Zahlung bestätigt.'**
  String get proPending;

  /// No description provided for @proExpired.
  ///
  /// In de, this message translates to:
  /// **'Dein Pro-Abo ist abgelaufen.'**
  String get proExpired;

  /// No description provided for @proRevoked.
  ///
  /// In de, this message translates to:
  /// **'Dieser Kauf wurde erstattet oder widerrufen.'**
  String get proRevoked;

  /// No description provided for @proChoosePlan.
  ///
  /// In de, this message translates to:
  /// **'Abo wählen'**
  String get proChoosePlan;

  /// No description provided for @proSubscribe.
  ///
  /// In de, this message translates to:
  /// **'Abonnieren'**
  String get proSubscribe;

  /// No description provided for @proRestore.
  ///
  /// In de, this message translates to:
  /// **'Käufe wiederherstellen'**
  String get proRestore;

  /// No description provided for @proManage.
  ///
  /// In de, this message translates to:
  /// **'Abo verwalten'**
  String get proManage;

  /// No description provided for @proLoadingOffers.
  ///
  /// In de, this message translates to:
  /// **'Angebote werden von Google Play geladen …'**
  String get proLoadingOffers;

  /// No description provided for @proNoOffers.
  ///
  /// In de, this message translates to:
  /// **'Das Abo ist in Google Play noch nicht verfügbar.'**
  String get proNoOffers;

  /// No description provided for @proOffersError.
  ///
  /// In de, this message translates to:
  /// **'Die Angebote konnten nicht von Google Play geladen werden.'**
  String get proOffersError;

  /// No description provided for @proRetry.
  ///
  /// In de, this message translates to:
  /// **'Erneut versuchen'**
  String get proRetry;

  /// No description provided for @proUnitShortDay.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Tag} other{{count} Tage}}'**
  String proUnitShortDay(int count);

  /// No description provided for @proUnitShortWeek.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Woche} other{{count} Wochen}}'**
  String proUnitShortWeek(int count);

  /// No description provided for @proUnitShortMonth.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Monat} other{{count} Monate}}'**
  String proUnitShortMonth(int count);

  /// No description provided for @proUnitShortYear.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Jahr} other{{count} Jahre}}'**
  String proUnitShortYear(int count);

  /// No description provided for @proUnitDay.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Tag} other{{count} Tage}}'**
  String proUnitDay(int count);

  /// No description provided for @proUnitWeek.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Woche} other{{count} Wochen}}'**
  String proUnitWeek(int count);

  /// No description provided for @proUnitMonth.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Monat} other{{count} Monate}}'**
  String proUnitMonth(int count);

  /// No description provided for @proUnitYear.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Jahr} other{{count} Jahre}}'**
  String proUnitYear(int count);

  /// No description provided for @proPricePer.
  ///
  /// In de, this message translates to:
  /// **'{price} / {period}'**
  String proPricePer(String price, String period);

  /// No description provided for @proFreeFor.
  ///
  /// In de, this message translates to:
  /// **'{duration} kostenlos'**
  String proFreeFor(String duration);

  /// No description provided for @proIntroFor.
  ///
  /// In de, this message translates to:
  /// **'{price} / {period} für {duration}'**
  String proIntroFor(String price, String period, String duration);

  /// No description provided for @proThen.
  ///
  /// In de, this message translates to:
  /// **'danach {price}'**
  String proThen(String price);

  /// No description provided for @proLegal.
  ///
  /// In de, this message translates to:
  /// **'Das Abo verlängert sich automatisch zum angezeigten Preis, bis du es kündigst. Kündigen kannst du jederzeit in Google Play unter „Abos“; Pro bleibt bis zum Ende des bezahlten Zeitraums aktiv. Preise und Währung kommen direkt von Google Play.'**
  String get proLegal;

  /// No description provided for @proSignInNeeded.
  ///
  /// In de, this message translates to:
  /// **'Melde dich an, damit Pro deinem SIRAJ-Konto zugeordnet wird und auf anderen Geräten wiederhergestellt werden kann.'**
  String get proSignInNeeded;

  /// No description provided for @proSignIn.
  ///
  /// In de, this message translates to:
  /// **'Anmelden'**
  String get proSignIn;

  /// No description provided for @proNoBackend.
  ///
  /// In de, this message translates to:
  /// **'Diese App-Version wurde ohne Server gebaut. Pro ist hier nicht verfügbar; alle anderen Funktionen funktionieren offline.'**
  String get proNoBackend;

  /// No description provided for @proNotConfigured.
  ///
  /// In de, this message translates to:
  /// **'Pro ist in dieser App-Version noch nicht eingerichtet.'**
  String get proNotConfigured;

  /// No description provided for @proAndroidOnly.
  ///
  /// In de, this message translates to:
  /// **'Pro kann derzeit nur in der Android-App über Google Play abgeschlossen werden. Ein bestehendes Abo gilt nach der Anmeldung auch hier.'**
  String get proAndroidOnly;

  /// No description provided for @proStoreUnavailable.
  ///
  /// In de, this message translates to:
  /// **'Google Play ist auf diesem Gerät nicht verfügbar.'**
  String get proStoreUnavailable;

  /// No description provided for @proPhasePurchasing.
  ///
  /// In de, this message translates to:
  /// **'Google Play wird geöffnet …'**
  String get proPhasePurchasing;

  /// No description provided for @proPhaseVerifying.
  ///
  /// In de, this message translates to:
  /// **'Kauf wird bei Google Play bestätigt …'**
  String get proPhaseVerifying;

  /// No description provided for @proPhaseSuccess.
  ///
  /// In de, this message translates to:
  /// **'Danke! SIRAJ Pro ist jetzt aktiv.'**
  String get proPhaseSuccess;

  /// No description provided for @proPhaseCanceled.
  ///
  /// In de, this message translates to:
  /// **'Kauf abgebrochen. Es wurde nichts berechnet.'**
  String get proPhaseCanceled;

  /// No description provided for @proPhaseFailed.
  ///
  /// In de, this message translates to:
  /// **'Der Kauf konnte nicht abgeschlossen werden.'**
  String get proPhaseFailed;

  /// No description provided for @proPhaseRestoring.
  ///
  /// In de, this message translates to:
  /// **'Käufe werden wiederhergestellt …'**
  String get proPhaseRestoring;

  /// No description provided for @proPhaseRestored.
  ///
  /// In de, this message translates to:
  /// **'Pro wurde wiederhergestellt.'**
  String get proPhaseRestored;

  /// No description provided for @proPhaseRestoredNone.
  ///
  /// In de, this message translates to:
  /// **'Kein aktives Pro-Abo gefunden.'**
  String get proPhaseRestoredNone;

  /// No description provided for @proErrNetwork.
  ///
  /// In de, this message translates to:
  /// **'Keine Verbindung zum Server. Dein Kauf geht nicht verloren – SIRAJ prüft ihn beim nächsten Start erneut.'**
  String get proErrNetwork;

  /// No description provided for @proErrOtherAccount.
  ///
  /// In de, this message translates to:
  /// **'Dieses Abo gehört zu einem anderen SIRAJ-Konto. Melde dich mit dem Konto an, mit dem du es abgeschlossen hast.'**
  String get proErrOtherAccount;

  /// No description provided for @proErrCode.
  ///
  /// In de, this message translates to:
  /// **'Fehlercode: {code}'**
  String proErrCode(String code);

  /// No description provided for @proOffline.
  ///
  /// In de, this message translates to:
  /// **'Offline – zuletzt bestätigt am {date}'**
  String proOffline(String date);

  /// No description provided for @proStatusError.
  ///
  /// In de, this message translates to:
  /// **'Der Pro-Status konnte gerade nicht geprüft werden.'**
  String get proStatusError;

  /// No description provided for @proLocked.
  ///
  /// In de, this message translates to:
  /// **'Diese Funktion gehört zu SIRAJ Pro.'**
  String get proLocked;

  /// No description provided for @proLearnMore.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ Pro ansehen'**
  String get proLearnMore;

  /// No description provided for @proProfileSubtitle.
  ///
  /// In de, this message translates to:
  /// **'Hifz-Werkzeuge, Lernstatistik und Unterstützung'**
  String get proProfileSubtitle;

  /// No description provided for @proAccountDeleteWarning.
  ///
  /// In de, this message translates to:
  /// **'Hinweis: Ein laufendes Google-Play-Abo wird durch das Löschen des Kontos nicht gekündigt. Kündige es vorher unter „Abo verwalten“.'**
  String get proAccountDeleteWarning;

  /// No description provided for @proMenuTitle.
  ///
  /// In de, this message translates to:
  /// **'Pro-Funktionen'**
  String get proMenuTitle;

  /// No description provided for @proMenuLocked.
  ///
  /// In de, this message translates to:
  /// **'Diese Funktionen öffnen sich, sobald Pro aktiv ist.'**
  String get proMenuLocked;

  /// No description provided for @proPreviewBuild.
  ///
  /// In de, this message translates to:
  /// **'Vorschau-Build: Pro ist hier ohne Kauf freigeschaltet, nur zum Ansehen. Diese Version ist nicht für Google Play bestimmt.'**
  String get proPreviewBuild;

  /// No description provided for @statsTitle.
  ///
  /// In de, this message translates to:
  /// **'Lernstatistik'**
  String get statsTitle;

  /// No description provided for @statsDesc.
  ///
  /// In de, this message translates to:
  /// **'Deine Antworten der letzten 12 Wochen aus Hifz, Duas, Wörtern, Challenge und Prüfung. Die Daten bleiben auf diesem Gerät.'**
  String get statsDesc;

  /// No description provided for @statsWeekly.
  ///
  /// In de, this message translates to:
  /// **'Antworten pro Woche'**
  String get statsWeekly;

  /// No description provided for @statsByArea.
  ///
  /// In de, this message translates to:
  /// **'Nach Bereich (12 Wochen)'**
  String get statsByArea;

  /// No description provided for @statsNoData.
  ///
  /// In de, this message translates to:
  /// **'Noch keine Antworten in den letzten 12 Wochen.'**
  String get statsNoData;

  /// No description provided for @statsAreaLine.
  ///
  /// In de, this message translates to:
  /// **'{answers} Antworten · {rate} % richtig'**
  String statsAreaLine(int answers, int rate);

  /// No description provided for @statsWeekOf.
  ///
  /// In de, this message translates to:
  /// **'Woche ab {date}: {answers} Antworten'**
  String statsWeekOf(String date, int answers);

  /// No description provided for @statsKept.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ speichert die Antworten der letzten 90 Tage.'**
  String get statsKept;

  /// No description provided for @newRound.
  ///
  /// In de, this message translates to:
  /// **'Neue Runde'**
  String get newRound;

  /// No description provided for @pageN.
  ///
  /// In de, this message translates to:
  /// **'Seite {n}'**
  String pageN(int n);

  /// No description provided for @pageRight.
  ///
  /// In de, this message translates to:
  /// **'Rechte Seite'**
  String get pageRight;

  /// No description provided for @pageLeft.
  ///
  /// In de, this message translates to:
  /// **'Linke Seite'**
  String get pageLeft;

  /// No description provided for @pageMemTitle.
  ///
  /// In de, this message translates to:
  /// **'Seiten-Gedächtnis'**
  String get pageMemTitle;

  /// No description provided for @pageMemShort.
  ///
  /// In de, this message translates to:
  /// **'Auf welcher Mushaf-Seite steht ein Vers?'**
  String get pageMemShort;

  /// No description provided for @pageMemDesc.
  ///
  /// In de, this message translates to:
  /// **'Huffaz merken sich, wo ein Vers im Mushaf steht. Übe Seitenzahl, rechte oder linke Seite und den Anfang einer Seite – nach dem Madina-Mushaf mit 604 Seiten.'**
  String get pageMemDesc;

  /// No description provided for @pageMemSource.
  ///
  /// In de, this message translates to:
  /// **'Verse aus'**
  String get pageMemSource;

  /// No description provided for @pageMemOwnHifz.
  ///
  /// In de, this message translates to:
  /// **'Meine Hifz-Bereiche'**
  String get pageMemOwnHifz;

  /// No description provided for @pageMemSource604.
  ///
  /// In de, this message translates to:
  /// **'Seitenaufteilung: Madina-Mushaf (604 Seiten) nach den Tanzil-Metadaten. Im gedruckten Mushaf stehen ungerade Seiten rechts.'**
  String get pageMemSource604;

  /// No description provided for @pageMemAskPage.
  ///
  /// In de, this message translates to:
  /// **'Auf welcher Seite steht dieser Vers?'**
  String get pageMemAskPage;

  /// No description provided for @pageMemAskSide.
  ///
  /// In de, this message translates to:
  /// **'Steht dieser Vers auf einer rechten oder linken Seite?'**
  String get pageMemAskSide;

  /// No description provided for @pageMemAskStart.
  ///
  /// In de, this message translates to:
  /// **'Womit beginnt Seite {page}?'**
  String pageMemAskStart(int page);

  /// No description provided for @mutaTitle.
  ///
  /// In de, this message translates to:
  /// **'Verwechslungs-Trainer'**
  String get mutaTitle;

  /// No description provided for @mutaShort.
  ///
  /// In de, this message translates to:
  /// **'Fast gleiche Verse auseinanderhalten (Mutashabihat)'**
  String get mutaShort;

  /// No description provided for @mutaDesc.
  ///
  /// In de, this message translates to:
  /// **'Fast gleiche Verse nebeneinander, die Unterschiede Wort für Wort markiert. Im Drill erkennst du, welcher Vers welcher ist; verwechselte Paare kommen nach dem Hifz-Plan wieder.'**
  String get mutaDesc;

  /// No description provided for @mutaOnlyHifz.
  ///
  /// In de, this message translates to:
  /// **'Nur Paare aus meinen Hifz-Bereichen'**
  String get mutaOnlyHifz;

  /// No description provided for @mutaPairCount.
  ///
  /// In de, this message translates to:
  /// **'{pairs} Paare · {saved} zum Wiederholen gemerkt'**
  String mutaPairCount(int pairs, int saved);

  /// No description provided for @mutaWhich.
  ///
  /// In de, this message translates to:
  /// **'Welcher Vers ist das?'**
  String get mutaWhich;

  /// No description provided for @mutaCompare.
  ///
  /// In de, this message translates to:
  /// **'Die Unterschiede'**
  String get mutaCompare;

  /// No description provided for @mutaSavedHint.
  ///
  /// In de, this message translates to:
  /// **'Verwechselte Paare sind gemerkt und kommen in den nächsten Runden zuerst.'**
  String get mutaSavedHint;

  /// No description provided for @mutaBackToList.
  ///
  /// In de, this message translates to:
  /// **'Zur Liste'**
  String get mutaBackToList;

  /// No description provided for @mutaNone.
  ///
  /// In de, this message translates to:
  /// **'In deinen Hifz-Bereichen gibt es keine fast gleichen Verse. Schalte den Filter aus, um alle Paare zu sehen.'**
  String get mutaNone;

  /// No description provided for @mutaStartDrill.
  ///
  /// In de, this message translates to:
  /// **'Drill starten (10 Fragen)'**
  String get mutaStartDrill;

  /// No description provided for @mutaSource.
  ///
  /// In de, this message translates to:
  /// **'Paare aus einem Wortvergleich des geprüften Uthmani-Textes; markiert sind nur Wörter, die sich unterscheiden. Der Text selbst wird nicht verändert.'**
  String get mutaSource;

  /// No description provided for @headsetTitle.
  ///
  /// In de, this message translates to:
  /// **'Kopfhörer-Hifz'**
  String get headsetTitle;

  /// No description provided for @headsetShort.
  ///
  /// In de, this message translates to:
  /// **'Ohne Bildschirm üben – Vers für Vers mit der Kopfhörer-Taste'**
  String get headsetShort;

  /// No description provided for @headsetDesc.
  ///
  /// In de, this message translates to:
  /// **'Für unterwegs: Vor jedem Vers hält die Wiedergabe an. Du rezitierst ihn selbst, dann drückst du Play – am Kopfhörer, auf dem Sperrbildschirm oder hier – und hörst ihn zur Kontrolle.'**
  String get headsetDesc;

  /// No description provided for @headsetRange.
  ///
  /// In de, this message translates to:
  /// **'Hifz-Bereich'**
  String get headsetRange;

  /// No description provided for @headsetHowTitle.
  ///
  /// In de, this message translates to:
  /// **'So geht es'**
  String get headsetHowTitle;

  /// No description provided for @headsetHow.
  ///
  /// In de, this message translates to:
  /// **'1. Starten, dann Play drücken: Du hörst den Vers vor dem Bereich als Einstieg (beginnt der Bereich mit Vers 1, rezitierst du gleich selbst).\n2. Die Wiedergabe hält an – rezitiere den nächsten Vers.\n3. Play drücken und vergleichen. Danach hält sie wieder an.'**
  String get headsetHow;

  /// No description provided for @headsetStart.
  ///
  /// In de, this message translates to:
  /// **'Vorbereiten'**
  String get headsetStart;

  /// No description provided for @headsetYourTurn.
  ///
  /// In de, this message translates to:
  /// **'Jetzt du: rezitiere diesen Vers, dann Play drücken.'**
  String get headsetYourTurn;

  /// No description provided for @headsetListening.
  ///
  /// In de, this message translates to:
  /// **'Zum Vergleich: der Rezitator liest.'**
  String get headsetListening;

  /// No description provided for @headsetPaused.
  ///
  /// In de, this message translates to:
  /// **'Angehalten'**
  String get headsetPaused;

  /// No description provided for @headsetCheck.
  ///
  /// In de, this message translates to:
  /// **'Anhören'**
  String get headsetCheck;

  /// No description provided for @headsetShowText.
  ///
  /// In de, this message translates to:
  /// **'Text anzeigen'**
  String get headsetShowText;

  /// No description provided for @headsetRatePrev.
  ///
  /// In de, this message translates to:
  /// **'Wie gut konntest du {ref}?'**
  String headsetRatePrev(String ref);

  /// No description provided for @headsetAgain.
  ///
  /// In de, this message translates to:
  /// **'Nochmal'**
  String get headsetAgain;

  /// No description provided for @headsetKnew.
  ///
  /// In de, this message translates to:
  /// **'Konnte ich'**
  String get headsetKnew;

  /// No description provided for @revAudioTitle.
  ///
  /// In de, this message translates to:
  /// **'Tages-Revision (Audio)'**
  String get revAudioTitle;

  /// No description provided for @revAudioShort.
  ///
  /// In de, this message translates to:
  /// **'Die heute fälligen Hifz-Verse als Hörliste'**
  String get revAudioShort;

  /// No description provided for @revAudioDesc.
  ///
  /// In de, this message translates to:
  /// **'SIRAJ stellt aus deinem Hifz-Plan die Verse zusammen, die heute zur Wiederholung fällig sind, und spielt sie nacheinander ab – auch im Hintergrund.'**
  String get revAudioDesc;

  /// No description provided for @revAudioCount.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Heute ist nichts fällig.} =1{Heute fällig: 1 Vers} other{Heute fällig: {count} Verse}}'**
  String revAudioCount(int count);

  /// No description provided for @revAudioStepwise.
  ///
  /// In de, this message translates to:
  /// **'Abfrage-Modus'**
  String get revAudioStepwise;

  /// No description provided for @revAudioStepwiseHint.
  ///
  /// In de, this message translates to:
  /// **'Vor jedem Vers anhalten, damit du ihn zuerst selbst rezitierst'**
  String get revAudioStepwiseHint;

  /// No description provided for @revAudioStart.
  ///
  /// In de, this message translates to:
  /// **'Revision abspielen'**
  String get revAudioStart;

  /// No description provided for @audioHifzNoRanges.
  ///
  /// In de, this message translates to:
  /// **'Lege zuerst im Hifz-Bereich fest, was du auswendig lernst.'**
  String get audioHifzNoRanges;

  /// No description provided for @audioHifzOpenHifz.
  ///
  /// In de, this message translates to:
  /// **'Hifz öffnen'**
  String get audioHifzOpenHifz;

  /// No description provided for @audioHifzPrivacy.
  ///
  /// In de, this message translates to:
  /// **'Audio vom gewählten Rezitator (Internet nötig). Bewertungen fließen nur in deinen Hifz-Plan auf diesem Gerät.'**
  String get audioHifzPrivacy;

  /// No description provided for @palaceTitle.
  ///
  /// In de, this message translates to:
  /// **'Gedächtnis-Palast'**
  String get palaceTitle;

  /// No description provided for @palaceShort.
  ///
  /// In de, this message translates to:
  /// **'Abschnitte einer Sure mit eigenen Orten verknüpfen'**
  String get palaceShort;

  /// No description provided for @palaceDesc.
  ///
  /// In de, this message translates to:
  /// **'Eine bewährte Merktechnik: Ordne jedem Abschnitt einer Sure einen Ort oder ein Bild zu, etwa „Vers 1–5: Haustür“. Beim Rundgang rufst du die Abschnitte der Reihe nach ab. Die Orte kommen nur von dir.'**
  String get palaceDesc;

  /// No description provided for @palaceSurah.
  ///
  /// In de, this message translates to:
  /// **'Sure'**
  String get palaceSurah;

  /// No description provided for @palaceAdd.
  ///
  /// In de, this message translates to:
  /// **'Station hinzufügen'**
  String get palaceAdd;

  /// No description provided for @palaceFrom.
  ///
  /// In de, this message translates to:
  /// **'Von Vers'**
  String get palaceFrom;

  /// No description provided for @palaceTo.
  ///
  /// In de, this message translates to:
  /// **'Bis Vers'**
  String get palaceTo;

  /// No description provided for @palacePlace.
  ///
  /// In de, this message translates to:
  /// **'Ort oder Bild'**
  String get palacePlace;

  /// No description provided for @palacePlaceHint.
  ///
  /// In de, this message translates to:
  /// **'z. B. Haustür'**
  String get palacePlaceHint;

  /// No description provided for @palaceErrRange.
  ///
  /// In de, this message translates to:
  /// **'Bitte Verse zwischen 1 und {count} angeben (von ≤ bis).'**
  String palaceErrRange(int count);

  /// No description provided for @palaceErrOverlap.
  ///
  /// In de, this message translates to:
  /// **'Diese Verse gehören schon zu einer anderen Station.'**
  String get palaceErrOverlap;

  /// No description provided for @palaceErrEmpty.
  ///
  /// In de, this message translates to:
  /// **'Bitte einen Ort eingeben.'**
  String get palaceErrEmpty;

  /// No description provided for @palaceEmpty.
  ///
  /// In de, this message translates to:
  /// **'Für diese Sure gibt es noch keine Stationen.'**
  String get palaceEmpty;

  /// No description provided for @palaceWalk.
  ///
  /// In de, this message translates to:
  /// **'Rundgang starten'**
  String get palaceWalk;

  /// No description provided for @palaceRecall.
  ///
  /// In de, this message translates to:
  /// **'Welche Verse gehören zu diesem Ort? Rezitiere sie, dann prüfe.'**
  String get palaceRecall;

  /// No description provided for @palaceReveal.
  ///
  /// In de, this message translates to:
  /// **'Verse zeigen'**
  String get palaceReveal;

  /// No description provided for @palaceRange.
  ///
  /// In de, this message translates to:
  /// **'Verse {surah}:{from}–{to}'**
  String palaceRange(int surah, int from, int to);

  /// No description provided for @palaceEndWalk.
  ///
  /// In de, this message translates to:
  /// **'Rundgang beenden'**
  String get palaceEndWalk;

  /// No description provided for @weeklyTitle.
  ///
  /// In de, this message translates to:
  /// **'Ein Vers – sieben Tage'**
  String get weeklyTitle;

  /// No description provided for @weeklyShort.
  ///
  /// In de, this message translates to:
  /// **'Jede Woche ein Vers, jeden Tag eine Stufe'**
  String get weeklyShort;

  /// No description provided for @weeklyDesc.
  ///
  /// In de, this message translates to:
  /// **'Eine Woche mit einem Vers: lesen, Wörter, Tafsir, auswendig lernen, nachdenken, im Alltag umsetzen, Rückblick. Jeden Tag öffnet sich eine Stufe.'**
  String get weeklyDesc;

  /// No description provided for @weeklyChoose.
  ///
  /// In de, this message translates to:
  /// **'Anderen Vers wählen'**
  String get weeklyChoose;

  /// No description provided for @weeklyRefLabel.
  ///
  /// In de, this message translates to:
  /// **'Sure:Vers'**
  String get weeklyRefLabel;

  /// No description provided for @weeklyRefInvalid.
  ///
  /// In de, this message translates to:
  /// **'Diesen Vers gibt es nicht.'**
  String get weeklyRefInvalid;

  /// No description provided for @weeklyDayTitle.
  ///
  /// In de, this message translates to:
  /// **'Tag {day}: {title}'**
  String weeklyDayTitle(int day, String title);

  /// No description provided for @weeklyOpensOnDay.
  ///
  /// In de, this message translates to:
  /// **'Öffnet sich an Tag {day} der Woche.'**
  String weeklyOpensOnDay(int day);

  /// No description provided for @weeklyStep1.
  ///
  /// In de, this message translates to:
  /// **'Lesen'**
  String get weeklyStep1;

  /// No description provided for @weeklyStep2.
  ///
  /// In de, this message translates to:
  /// **'Wörter'**
  String get weeklyStep2;

  /// No description provided for @weeklyStep3.
  ///
  /// In de, this message translates to:
  /// **'Tafsir'**
  String get weeklyStep3;

  /// No description provided for @weeklyStep4.
  ///
  /// In de, this message translates to:
  /// **'Auswendig'**
  String get weeklyStep4;

  /// No description provided for @weeklyStep5.
  ///
  /// In de, this message translates to:
  /// **'Nachdenken'**
  String get weeklyStep5;

  /// No description provided for @weeklyStep6.
  ///
  /// In de, this message translates to:
  /// **'Umsetzen'**
  String get weeklyStep6;

  /// No description provided for @weeklyStep7.
  ///
  /// In de, this message translates to:
  /// **'Rückblick'**
  String get weeklyStep7;

  /// No description provided for @weeklyHint1.
  ///
  /// In de, this message translates to:
  /// **'Lies den Vers mit Übersetzung und höre ihn mehrmals.'**
  String get weeklyHint1;

  /// No description provided for @weeklyHint2.
  ///
  /// In de, this message translates to:
  /// **'Sieh dir die Wörter, ihre Wurzeln und Formen an.'**
  String get weeklyHint2;

  /// No description provided for @weeklyHint3.
  ///
  /// In de, this message translates to:
  /// **'Lies, was die Tafsir-Werke zu diesem Vers erklären.'**
  String get weeklyHint3;

  /// No description provided for @weeklyHint4.
  ///
  /// In de, this message translates to:
  /// **'Lerne den Vers auswendig; er kommt dann in deinen Hifz-Plan.'**
  String get weeklyHint4;

  /// No description provided for @weeklyHint5.
  ///
  /// In de, this message translates to:
  /// **'Was sagt dir dieser Vers persönlich? Schreib es in deinen Worten auf.'**
  String get weeklyHint5;

  /// No description provided for @weeklyHint6.
  ///
  /// In de, this message translates to:
  /// **'Nimm dir eine konkrete Sache für den Alltag vor.'**
  String get weeklyHint6;

  /// No description provided for @weeklyHint7.
  ///
  /// In de, this message translates to:
  /// **'Rezitiere den Vers aus dem Gedächtnis und lies deine Notizen der Woche.'**
  String get weeklyHint7;

  /// No description provided for @weeklyListen.
  ///
  /// In de, this message translates to:
  /// **'Anhören (3×)'**
  String get weeklyListen;

  /// No description provided for @weeklyOpenWords.
  ///
  /// In de, this message translates to:
  /// **'Wörter öffnen'**
  String get weeklyOpenWords;

  /// No description provided for @weeklyOpenTafsir.
  ///
  /// In de, this message translates to:
  /// **'Tafsir öffnen'**
  String get weeklyOpenTafsir;

  /// No description provided for @weeklyAddHifz.
  ///
  /// In de, this message translates to:
  /// **'Zum Hifz-Plan hinzufügen'**
  String get weeklyAddHifz;

  /// No description provided for @weeklyInHifz.
  ///
  /// In de, this message translates to:
  /// **'Steht schon in deinem Hifz-Plan.'**
  String get weeklyInHifz;

  /// No description provided for @weeklyReflection.
  ///
  /// In de, this message translates to:
  /// **'Meine Gedanken'**
  String get weeklyReflection;

  /// No description provided for @weeklyIntention.
  ///
  /// In de, this message translates to:
  /// **'Mein Vorsatz'**
  String get weeklyIntention;

  /// No description provided for @capsuleTitle.
  ///
  /// In de, this message translates to:
  /// **'Ramadan-Zeitkapsel'**
  String get capsuleTitle;

  /// No description provided for @capsuleShort.
  ///
  /// In de, this message translates to:
  /// **'Ein Brief an dich, der sich im nächsten Ramadan öffnet'**
  String get capsuleShort;

  /// No description provided for @capsuleDesc.
  ///
  /// In de, this message translates to:
  /// **'Schreib dir selbst: Was nimmst du dir vor, wofür bist du dankbar? Der Brief wird versiegelt und öffnet sich erst, wenn der nächste Ramadan beginnt.'**
  String get capsuleDesc;

  /// No description provided for @capsuleWrite.
  ///
  /// In de, this message translates to:
  /// **'Dein Brief'**
  String get capsuleWrite;

  /// No description provided for @capsuleOpensOn.
  ///
  /// In de, this message translates to:
  /// **'Öffnet sich voraussichtlich am {date} (1. Ramadan, berechnet).'**
  String capsuleOpensOn(String date);

  /// No description provided for @capsuleSeal.
  ///
  /// In de, this message translates to:
  /// **'Versiegeln'**
  String get capsuleSeal;

  /// No description provided for @capsuleSealTitle.
  ///
  /// In de, this message translates to:
  /// **'Brief versiegeln?'**
  String get capsuleSealTitle;

  /// No description provided for @capsuleSealConfirm.
  ///
  /// In de, this message translates to:
  /// **'Bis {date} kannst du den Brief nicht lesen und nicht ändern, nur löschen.'**
  String capsuleSealConfirm(String date);

  /// No description provided for @capsuleWrittenOn.
  ///
  /// In de, this message translates to:
  /// **'Geschrieben am {date}'**
  String capsuleWrittenOn(String date);

  /// No description provided for @capsuleSealed.
  ///
  /// In de, this message translates to:
  /// **'Versiegelt bis {date}'**
  String capsuleSealed(String date);

  /// No description provided for @capsuleDeleteConfirm.
  ///
  /// In de, this message translates to:
  /// **'Diesen Brief endgültig löschen?'**
  String get capsuleDeleteConfirm;

  /// No description provided for @capsuleNote.
  ///
  /// In de, this message translates to:
  /// **'Nur auf diesem Gerät gespeichert, nicht synchronisiert. Der Brief ist verborgen, aber nicht verschlüsselt, und im Datenexport enthalten. Das Datum ist berechnet (Umm al-Qura und deine Hijri-Korrektur) und kann von der Mondsichtung abweichen.'**
  String get capsuleNote;

  /// No description provided for @rootNetTitle.
  ///
  /// In de, this message translates to:
  /// **'Wurzel-Netz'**
  String get rootNetTitle;

  /// No description provided for @rootNetShort.
  ///
  /// In de, this message translates to:
  /// **'Welche arabischen Wurzeln im Quran zusammen vorkommen'**
  String get rootNetShort;

  /// No description provided for @rootNetDesc.
  ///
  /// In de, this message translates to:
  /// **'Wähle eine Wurzel: Das Netz zeigt die Wurzeln, die am stärksten mit ihr in denselben Versen stehen, und alle Wörter dieser Wurzel. Tippe auf eine Wurzel, um weiterzuwandern.'**
  String get rootNetDesc;

  /// No description provided for @rootNetSearch.
  ///
  /// In de, this message translates to:
  /// **'Wurzel eingeben (arabische Buchstaben)'**
  String get rootNetSearch;

  /// No description provided for @rootNetNotFound.
  ///
  /// In de, this message translates to:
  /// **'Diese Wurzel kommt im Quran nicht vor.'**
  String get rootNetNotFound;

  /// No description provided for @rootNetFrequent.
  ///
  /// In de, this message translates to:
  /// **'Häufige Wurzeln'**
  String get rootNetFrequent;

  /// No description provided for @rootNetBack.
  ///
  /// In de, this message translates to:
  /// **'Zurück'**
  String get rootNetBack;

  /// No description provided for @rootNetVerses.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{In 1 Vers} other{In {count} Versen}}'**
  String rootNetVerses(int count);

  /// No description provided for @rootNetShared.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 gemeinsamer Vers} other{{count} gemeinsame Verse}}'**
  String rootNetShared(int count);

  /// No description provided for @rootNetOpenRoot.
  ///
  /// In de, this message translates to:
  /// **'Verse ansehen'**
  String get rootNetOpenRoot;

  /// No description provided for @rootNetWords.
  ///
  /// In de, this message translates to:
  /// **'Wörter dieser Wurzel'**
  String get rootNetWords;

  /// No description provided for @rootNetSource.
  ///
  /// In de, this message translates to:
  /// **'Berechnet aus der Wortanalyse des Quranic Arabic Corpus (Lemmata und Wurzeln). Rangfolge: gemeinsame Verse im Verhältnis zu allen Versen beider Wurzeln. Bedeutungen werden nicht hinzugefügt.'**
  String get rootNetSource;

  /// No description provided for @hifzMapTitle.
  ///
  /// In de, this message translates to:
  /// **'Hifz-Karte'**
  String get hifzMapTitle;

  /// No description provided for @hifzMapShort.
  ///
  /// In de, this message translates to:
  /// **'Alle 604 Mushaf-Seiten auf einen Blick'**
  String get hifzMapShort;

  /// No description provided for @hifzMapDesc.
  ///
  /// In de, this message translates to:
  /// **'Jedes Kästchen ist eine Seite des Madina-Mushafs, nach Juz geordnet. Die Farbe zeigt, was davon in deinem Hifz-Plan steht und was schon gefestigt ist. Tippe auf eine Seite für Details.'**
  String get hifzMapDesc;

  /// No description provided for @hifzMapPages.
  ///
  /// In de, this message translates to:
  /// **'{done} von {total} Seiten vollständig im Plan'**
  String hifzMapPages(int done, int total);

  /// No description provided for @hifzMapAyahs.
  ///
  /// In de, this message translates to:
  /// **'{ayahs} Verse im Plan ({percent} % des Quran), davon {strong} gefestigt'**
  String hifzMapAyahs(int ayahs, int strong, String percent);

  /// No description provided for @hifzMapNone.
  ///
  /// In de, this message translates to:
  /// **'Nicht im Plan'**
  String get hifzMapNone;

  /// No description provided for @hifzMapPartly.
  ///
  /// In de, this message translates to:
  /// **'Teilweise'**
  String get hifzMapPartly;

  /// No description provided for @hifzMapLearning.
  ///
  /// In de, this message translates to:
  /// **'Ganze Seite im Plan'**
  String get hifzMapLearning;

  /// No description provided for @hifzMapStrong.
  ///
  /// In de, this message translates to:
  /// **'Ganze Seite gefestigt'**
  String get hifzMapStrong;

  /// No description provided for @hifzMapPageLine.
  ///
  /// In de, this message translates to:
  /// **'{inPlan} von {total} Versen im Plan, {strong} gefestigt'**
  String hifzMapPageLine(int inPlan, int total, int strong);

  /// No description provided for @hifzMapSource.
  ///
  /// In de, this message translates to:
  /// **'Seiten nach den Tanzil-Metadaten (Madina-Mushaf). „Gefestigt“ heißt: zuletzt mit mindestens drei Wochen Abstand richtig wiederholt.'**
  String get hifzMapSource;

  /// No description provided for @plannerTitle.
  ///
  /// In de, this message translates to:
  /// **'Hifz-Planer'**
  String get plannerTitle;

  /// No description provided for @plannerShort.
  ///
  /// In de, this message translates to:
  /// **'Wiederholungen der nächsten 30 Tage und dein Zieldatum'**
  String get plannerShort;

  /// No description provided for @plannerDesc.
  ///
  /// In de, this message translates to:
  /// **'Sieh, wie viele Wiederholungen auf dich zukommen, und plane, wann du eine Sure oder den ganzen Quran in deinen Plan aufgenommen hast.'**
  String get plannerDesc;

  /// No description provided for @plannerForecast.
  ///
  /// In de, this message translates to:
  /// **'Wiederholungen'**
  String get plannerForecast;

  /// No description provided for @plannerToday.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =0{Heute ist nichts fällig} =1{Heute fällig: 1 Vers} other{Heute fällig: {count} Verse}}'**
  String plannerToday(int count);

  /// No description provided for @plannerWeek.
  ///
  /// In de, this message translates to:
  /// **'7 Tage: {week} Wiederholungen · höchstens {peak} an einem Tag'**
  String plannerWeek(int week, int peak);

  /// No description provided for @plannerInDays.
  ///
  /// In de, this message translates to:
  /// **'in {days} Tagen'**
  String plannerInDays(int days);

  /// No description provided for @plannerForecastNote.
  ///
  /// In de, this message translates to:
  /// **'Stand heute. Jede Wiederholung verschiebt den nächsten Termin, die Zahlen ändern sich also mit deinem Lernen.'**
  String get plannerForecastNote;

  /// No description provided for @plannerGoal.
  ///
  /// In de, this message translates to:
  /// **'Ziel'**
  String get plannerGoal;

  /// No description provided for @plannerScope.
  ///
  /// In de, this message translates to:
  /// **'Was möchtest du auswendig lernen?'**
  String get plannerScope;

  /// No description provided for @plannerWholeQuran.
  ///
  /// In de, this message translates to:
  /// **'Den ganzen Quran'**
  String get plannerWholeQuran;

  /// No description provided for @plannerPace.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 neuer Vers pro Tag} other{{count} neue Verse pro Tag}}'**
  String plannerPace(int count);

  /// No description provided for @plannerRemaining.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{Noch 1 Vers nicht im Plan} other{Noch {count} Verse nicht im Plan}}'**
  String plannerRemaining(int count);

  /// No description provided for @plannerFinish.
  ///
  /// In de, this message translates to:
  /// **'Geschafft am {date} (in {days} Tagen)'**
  String plannerFinish(String date, int days);

  /// No description provided for @plannerDone.
  ///
  /// In de, this message translates to:
  /// **'Alles davon steht schon in deinem Plan.'**
  String get plannerDone;

  /// No description provided for @plannerByMonths.
  ///
  /// In de, this message translates to:
  /// **'In {months} Monaten: {perDay}/Tag'**
  String plannerByMonths(int months, int perDay);

  /// No description provided for @plannerNote.
  ///
  /// In de, this message translates to:
  /// **'Reine Rechnung mit deinem Plan auf diesem Gerät. Neue Verse fügst du wie gewohnt im Hifz-Bereich hinzu.'**
  String get plannerNote;

  /// No description provided for @coverageTitle.
  ///
  /// In de, this message translates to:
  /// **'Wortschatz-Abdeckung'**
  String get coverageTitle;

  /// No description provided for @coverageShort.
  ///
  /// In de, this message translates to:
  /// **'Wie viel des Quran-Wortschatzes du schon lernst'**
  String get coverageShort;

  /// No description provided for @coverageDesc.
  ///
  /// In de, this message translates to:
  /// **'Viele Wörter kommen im Quran sehr oft vor. Hier siehst du, welchen Anteil aller Inhaltswörter (Nomen und Verben) deine Lernwörter ausmachen und welche Wörter dir als Nächstes am meisten bringen.'**
  String get coverageDesc;

  /// No description provided for @coverageLearning.
  ///
  /// In de, this message translates to:
  /// **'Deine Lernwörter: {percent} % aller Inhaltswörter im Quran'**
  String coverageLearning(String percent);

  /// No description provided for @coverageStrong.
  ///
  /// In de, this message translates to:
  /// **'Davon gefestigt: {percent} %'**
  String coverageStrong(String percent);

  /// No description provided for @coverageDeck.
  ///
  /// In de, this message translates to:
  /// **'{count, plural, =1{1 Wort in deinem Wortschatz} other{{count} Wörter in deinem Wortschatz}}'**
  String coverageDeck(int count);

  /// No description provided for @coverageMilestones.
  ///
  /// In de, this message translates to:
  /// **'Meilensteine'**
  String get coverageMilestones;

  /// No description provided for @coverageNeeded.
  ///
  /// In de, this message translates to:
  /// **'Die {count} häufigsten Wörter machen {percent} % aus'**
  String coverageNeeded(int count, int percent);

  /// No description provided for @coverageNext.
  ///
  /// In de, this message translates to:
  /// **'Als Nächstes lohnend'**
  String get coverageNext;

  /// No description provided for @coverageGain.
  ///
  /// In de, this message translates to:
  /// **'Diese zehn Wörter bringen dir zusammen weitere {percent} %.'**
  String coverageGain(String percent);

  /// No description provided for @coverageWordLine.
  ///
  /// In de, this message translates to:
  /// **'{count}× im Quran · Wurzel {root}'**
  String coverageWordLine(int count, String root);

  /// No description provided for @coverageAddAll.
  ///
  /// In de, this message translates to:
  /// **'Alle {count} zum Wortschatz hinzufügen'**
  String coverageAddAll(int count);

  /// No description provided for @coverageAll.
  ///
  /// In de, this message translates to:
  /// **'Alle Inhaltswörter sind schon in deinem Wortschatz.'**
  String get coverageAll;

  /// No description provided for @coverageSource.
  ///
  /// In de, this message translates to:
  /// **'Gezählt nach der Wortanalyse des Quranic Arabic Corpus: {total} Wörter insgesamt, davon {content} Inhaltswörter mit Wurzel. Partikeln werden nicht mitgezählt.'**
  String coverageSource(int total, int content);

  /// No description provided for @guideTitle.
  ///
  /// In de, this message translates to:
  /// **'Gebet animiert lernen'**
  String get guideTitle;

  /// No description provided for @guideShort.
  ///
  /// In de, this message translates to:
  /// **'Jede Bewegung mit Text, Bedeutung und Quelle'**
  String get guideShort;

  /// No description provided for @guideFard.
  ///
  /// In de, this message translates to:
  /// **'Pflichtgebet (Fard) · {n} Rakʿas'**
  String guideFard(int n);

  /// No description provided for @guideRakah.
  ///
  /// In de, this message translates to:
  /// **'Rakʿa {n} von {total}'**
  String guideRakah(int n, int total);

  /// No description provided for @guideStepOf.
  ///
  /// In de, this message translates to:
  /// **'Schritt {n} von {total}'**
  String guideStepOf(int n, int total);

  /// No description provided for @guideWhatToSay.
  ///
  /// In de, this message translates to:
  /// **'Was wird gesagt'**
  String get guideWhatToSay;

  /// No description provided for @guideFatihaLater.
  ///
  /// In de, this message translates to:
  /// **'Al-Fatiha rezitieren.'**
  String get guideFatihaLater;

  /// No description provided for @guideShowFatiha.
  ///
  /// In de, this message translates to:
  /// **'Al-Fatiha (7 Verse) anzeigen'**
  String get guideShowFatiha;

  /// No description provided for @guidePlay.
  ///
  /// In de, this message translates to:
  /// **'Abspielen'**
  String get guidePlay;

  /// No description provided for @guidePause.
  ///
  /// In de, this message translates to:
  /// **'Pause'**
  String get guidePause;

  /// No description provided for @guidePrev.
  ///
  /// In de, this message translates to:
  /// **'Vorheriger Schritt'**
  String get guidePrev;

  /// No description provided for @guideNext.
  ///
  /// In de, this message translates to:
  /// **'Nächster Schritt'**
  String get guideNext;

  /// No description provided for @guideRestart.
  ///
  /// In de, this message translates to:
  /// **'Von vorne'**
  String get guideRestart;

  /// No description provided for @guideFigureNote.
  ///
  /// In de, this message translates to:
  /// **'Die Figur zeigt den Ablauf von der Seite, zur Qibla (Pfeil) gewandt. Wo sich die Rechtsschulen unterscheiden, etwa bei der Haltung der Hände, steht es unten.'**
  String get guideFigureNote;

  /// No description provided for @guidePoseQiyam.
  ///
  /// In de, this message translates to:
  /// **'Stehen (Qiyām)'**
  String get guidePoseQiyam;

  /// No description provided for @guidePoseTakbir.
  ///
  /// In de, this message translates to:
  /// **'Eröffnungs-Takbīr'**
  String get guidePoseTakbir;

  /// No description provided for @guidePoseFatiha.
  ///
  /// In de, this message translates to:
  /// **'Rezitation'**
  String get guidePoseFatiha;

  /// No description provided for @guidePoseSurah.
  ///
  /// In de, this message translates to:
  /// **'Weitere Verse'**
  String get guidePoseSurah;

  /// No description provided for @guidePoseRuku.
  ///
  /// In de, this message translates to:
  /// **'Verbeugung (Rukūʿ)'**
  String get guidePoseRuku;

  /// No description provided for @guidePoseItidal.
  ///
  /// In de, this message translates to:
  /// **'Aufrichten (Iʿtidāl)'**
  String get guidePoseItidal;

  /// No description provided for @guidePoseSujud.
  ///
  /// In de, this message translates to:
  /// **'Niederwerfung (Sujūd)'**
  String get guidePoseSujud;

  /// No description provided for @guidePoseJalsa.
  ///
  /// In de, this message translates to:
  /// **'Sitzen zwischen den Niederwerfungen'**
  String get guidePoseJalsa;

  /// No description provided for @guidePoseTashahhud.
  ///
  /// In de, this message translates to:
  /// **'Sitzen mit Tashahhud'**
  String get guidePoseTashahhud;

  /// No description provided for @guidePoseSalawat.
  ///
  /// In de, this message translates to:
  /// **'Salawat auf den Propheten ﷺ'**
  String get guidePoseSalawat;

  /// No description provided for @guidePoseTaslimRight.
  ///
  /// In de, this message translates to:
  /// **'Friedensgruß nach rechts'**
  String get guidePoseTaslimRight;

  /// No description provided for @guidePoseTaslimLeft.
  ///
  /// In de, this message translates to:
  /// **'Friedensgruß nach links'**
  String get guidePoseTaslimLeft;

  /// No description provided for @guideViewPhoto.
  ///
  /// In de, this message translates to:
  /// **'Foto'**
  String get guideViewPhoto;

  /// No description provided for @guideViewDrawing.
  ///
  /// In de, this message translates to:
  /// **'Zeichnung'**
  String get guideViewDrawing;

  /// No description provided for @guidePhotoAi.
  ///
  /// In de, this message translates to:
  /// **'Bild mit KI erzeugt. Es zeigt die Haltung, keine echte Person.'**
  String get guidePhotoAi;

  /// No description provided for @guidePhotoMissing.
  ///
  /// In de, this message translates to:
  /// **'Für diesen Schritt gibt es noch kein passendes Foto, deshalb siehst du die Zeichnung.'**
  String get guidePhotoMissing;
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
