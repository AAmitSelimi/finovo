// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appSlogan => 'Your Islamic companion for everyday life.';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Quran';

  @override
  String get navPrayer => 'Prayer';

  @override
  String get navLearn => 'Learn';

  @override
  String get navProfile => 'Profile';

  @override
  String get greeting => 'Assalamu Alaikum';

  @override
  String greetingWithName(String name) {
    return 'Assalamu Alaikum, $name';
  }

  @override
  String get greetingSubtitle => 'May Allah bless your day.';

  @override
  String get settings => 'Settings';

  @override
  String get nextPrayer => 'Next prayer';

  @override
  String inDuration(String duration) {
    return 'in $duration';
  }

  @override
  String durationHm(int h, int m) {
    return '$h h $m min';
  }

  @override
  String durationM(int m) {
    return '$m min';
  }

  @override
  String get prayerFajr => 'Fajr';

  @override
  String get prayerSunrise => 'Sunrise';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get setLocationTitle => 'Set your location';

  @override
  String get setLocationBody =>
      'Prayer times are calculated for your location – automatically or by choosing a city.';

  @override
  String get setLocationAction => 'Choose location';

  @override
  String get quranProgress => 'Quran progress';

  @override
  String pageOfTotal(int page, int total) {
    return 'Page $page of $total';
  }

  @override
  String get quranNotStarted =>
      'Start reading – your progress will appear here.';

  @override
  String get continueReading => 'Continue reading';

  @override
  String get startReading => 'Start reading';

  @override
  String get today => 'Today';

  @override
  String get ayahOfTheDay => 'Verse of the day';

  @override
  String surahRef(String name, int surah, int ayah) {
    return 'Surah $name ($surah:$ayah)';
  }

  @override
  String get shortcutTasbih => 'Tasbih counter';

  @override
  String get shortcutQuran => 'Read Quran';

  @override
  String get shortcutPrayerTimes => 'Prayer times';

  @override
  String get shortcutQibla => 'Qibla';

  @override
  String get errorLoading => 'Content could not be loaded.';

  @override
  String get prayerSettingsTitle => 'Prayer time settings';

  @override
  String get asrHanafi => 'Hanafi';

  @override
  String get asrStandard => 'Standard';

  @override
  String get change => 'Change';

  @override
  String get previousDay => 'Previous day';

  @override
  String get nextDay => 'Next day';

  @override
  String get prayerTimesNote =>
      'Calculated astronomically, available offline. Times are in this device’s time zone.';

  @override
  String get qiblaTitle => 'Qibla direction';

  @override
  String qiblaBearing(String degrees) {
    return '$degrees° clockwise from north';
  }

  @override
  String distanceToKaaba(String km) {
    return '$km km to the Kaaba';
  }

  @override
  String get qiblaHowTo =>
      'Point the top of your device north; the Qibla lies in the direction of the needle. The live sensor compass with calibration follows in phase 5.';

  @override
  String get currentLocation => 'Current location';

  @override
  String get locationErrorService => 'Location services are turned off.';

  @override
  String get locationErrorDenied => 'Location access was not allowed.';

  @override
  String get locationErrorDeniedForever =>
      'Location access permanently denied. Allow it in system settings or choose a city.';

  @override
  String get locationErrorUnavailable => 'Could not determine location.';

  @override
  String get manualCoordinates => 'Enter coordinates';

  @override
  String get locationName => 'Name (optional)';

  @override
  String get latitude => 'Latitude';

  @override
  String get longitude => 'Longitude';

  @override
  String get invalidCoordinates =>
      'Invalid coordinates (latitude −90…90, longitude −180…180).';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get locationTitle => 'Location';

  @override
  String get locationPrivacyNote =>
      'Your location is stored only on this device and used solely to calculate prayer times and Qibla.';

  @override
  String get useCurrentLocation => 'Use current location';

  @override
  String get searchCity => 'Search city';

  @override
  String get noResults => 'No results';

  @override
  String get calculationMethod => 'Calculation method';

  @override
  String get calculationMethodNote =>
      'Mosques in your area may follow their own timetable. Use the minute adjustments to match it if needed.';

  @override
  String get asrCalculation => 'Asr calculation';

  @override
  String get asrNote =>
      'Standard (Shafiʿi, Maliki, Hanbali): shadow length = 1× the object. Hanafi: shadow length = 2× the object (later Asr).';

  @override
  String get highLatitudeRule => 'High latitudes';

  @override
  String get highLatTwilight => 'Twilight angle (recommended)';

  @override
  String get highLatMiddle => 'Middle of the night';

  @override
  String get highLatSeventh => 'Seventh of the night';

  @override
  String get highLatitudeNote =>
      'In northern regions (e.g. Germany in summer) the sun may not reach the angle for Fajr and Isha. This rule defines the fallback calculation.';

  @override
  String get adjustments => 'Manual adjustment';

  @override
  String get adjustmentsNote =>
      'Shifts individual times by up to ±30 minutes, e.g. to match your mosque.';

  @override
  String get hijriAdjustment => 'Adjust Hijri date';

  @override
  String get daysShort => 'd';

  @override
  String get minutesShort => 'min';

  @override
  String get decrease => 'Decrease';

  @override
  String get increase => 'Increase';

  @override
  String get methodMwl => 'Muslim World League';

  @override
  String get methodTurkey => 'Diyanet (Turkey)';

  @override
  String get methodEgypt => 'Egyptian General Authority of Survey';

  @override
  String get methodKarachi => 'University of Karachi';

  @override
  String get methodUmmAlQura => 'Umm al-Qura (Makkah)';

  @override
  String get methodIsna => 'ISNA (North America)';

  @override
  String get methodMoonsighting => 'Moonsighting Committee';

  @override
  String get methodDubai => 'Dubai';

  @override
  String get methodKuwait => 'Kuwait';

  @override
  String get methodQatar => 'Qatar';

  @override
  String get methodSingapore => 'Singapore (MUIS)';

  @override
  String get surahs => 'Surahs';

  @override
  String get juz => 'Juz';

  @override
  String get bookmarks => 'Bookmarks';

  @override
  String get searchSurah => 'Search surah (name or number)';

  @override
  String juzNumber(int n) {
    return 'Juz $n';
  }

  @override
  String startsAt(String surah, String ref) {
    return 'Starts at $surah $ref';
  }

  @override
  String get noBookmarks => 'No bookmarks yet';

  @override
  String get noBookmarksBody =>
      'Tap the bookmark icon on a verse while reading.';

  @override
  String get meccan => 'Meccan';

  @override
  String get medinan => 'Medinan';

  @override
  String ayahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verses',
      one: '1 verse',
    );
    return '$_temp0';
  }

  @override
  String get readerSettings => 'Reading settings';

  @override
  String get previousSurah => 'Previous surah';

  @override
  String get nextSurah => 'Next surah';

  @override
  String get sajda => 'Prostration (sajda)';

  @override
  String get addBookmark => 'Add bookmark';

  @override
  String get removeBookmark => 'Remove bookmark';

  @override
  String get arabicFontSize => 'Arabic font size';

  @override
  String get showTransliteration => 'Show transliteration';

  @override
  String get translation => 'Translation';

  @override
  String get translationAuto => 'Same as app language';

  @override
  String get translationNone => 'No translation';

  @override
  String get targetReached => 'Target reached – may Allah accept it.';

  @override
  String get resetCounterTitle => 'Reset counter?';

  @override
  String get resetCounterBody =>
      'The current session is saved to history and the counter is set to 0.';

  @override
  String get reset => 'Reset';

  @override
  String get target => 'Target';

  @override
  String get noTarget => 'No target';

  @override
  String get customTarget => 'Custom target';

  @override
  String targetValue(int n) {
    return 'Target: $n';
  }

  @override
  String get tasbihTitle => 'Tasbih';

  @override
  String tasbihTapLabel(int count) {
    return 'Count, currently $count';
  }

  @override
  String get vibration => 'Vibration';

  @override
  String get last7Days => 'Last 7 days';

  @override
  String get sessionHistory => 'History';

  @override
  String get clear => 'Clear';

  @override
  String get noSessions => 'No completed sessions yet.';

  @override
  String get tasbihSourceNote =>
      'After each prayer, 33× each of Subḥāna-llāh, Al-ḥamdu li-llāh and Allāhu akbar – reported in Sahih Muslim 597, among others.';

  @override
  String get dhikrSubhanallah => 'Glory be to Allah.';

  @override
  String get dhikrAlhamdulillah => 'All praise is due to Allah.';

  @override
  String get dhikrAllahuakbar => 'Allah is the Greatest.';

  @override
  String get dhikrLailahaillallah => 'There is no god but Allah.';

  @override
  String get dhikrAstaghfirullah => 'I seek Allah’s forgiveness.';

  @override
  String get dhikrSubhanallahWabihamdihi =>
      'Glory be to Allah and praise be to Him.';

  @override
  String get dhikrLahawla =>
      'There is no power and no strength except through Allah.';

  @override
  String get dhikrSalawat => 'O Allah, send blessings upon Muhammad.';

  @override
  String get available => 'Available';

  @override
  String get inPreparation => 'In preparation';

  @override
  String get inPreparationNote =>
      'These modules are being built with verified sources and will appear once complete.';

  @override
  String phase(int n) {
    return 'Phase $n';
  }

  @override
  String get moduleWudu => 'Wudu (ablution)';

  @override
  String get moduleLearnPrayer => 'Learn to pray';

  @override
  String get moduleDuas => 'Duas & Dhikr';

  @override
  String get moduleIslamBasics => 'Learn Islam';

  @override
  String get moduleRamadan => 'Ramadan center';

  @override
  String get moduleChildren => 'Children’s mode';

  @override
  String get moduleAi => 'SIRAJ AI';

  @override
  String get themeNatural => 'Natural';

  @override
  String get themeNight => 'Night';

  @override
  String get themeHeritage => 'Heritage';

  @override
  String get themeNaturalDesc =>
      'Ivory, sage green and terracotta – bright and calm.';

  @override
  String get themeNightDesc =>
      'Navy, lavender and silver – comfortable for reading at night.';

  @override
  String get themeHeritageDesc =>
      'Sand, olive green, earth brown and muted gold – traditional.';

  @override
  String get appearance => 'Appearance';

  @override
  String get autoTheme => 'Automatic switching';

  @override
  String get autoThemeOff => 'Off';

  @override
  String get autoThemeSystem => 'Follow system';

  @override
  String get autoThemeSystemDesc =>
      'Night theme while the device is in dark mode.';

  @override
  String get autoThemePrayer => 'By prayer times';

  @override
  String get autoThemePrayerDesc => 'Night theme from Maghrib until sunrise.';

  @override
  String get autoThemePrayerNeedsLocation =>
      'Requires a location for prayer times.';

  @override
  String get autoThemeNote =>
      'Outside the night period your chosen theme stays active.';

  @override
  String get yourName => 'Your name';

  @override
  String get yourNameHint => 'How should we greet you?';

  @override
  String get addYourName => 'Add your name';

  @override
  String get localProfileNote => 'Stored locally on this device';

  @override
  String get cloudAccountNotConnected =>
      'Cloud account & sync: the Supabase backend is not connected yet (phase 8). Until then all data stays on this device.';

  @override
  String get language => 'Language';

  @override
  String get systemLanguage => 'Device language';

  @override
  String get notSet => 'Not set';

  @override
  String get customizeHome => 'Customize home';

  @override
  String get privacyAndData => 'Privacy & data';

  @override
  String get privacySubtitle => 'Export and delete your data';

  @override
  String get sourcesTitle => 'Sources & licences';

  @override
  String get sourcesSubtitle => 'Provenance of all religious content';

  @override
  String get hijriAndGregorian => 'Hijri & Gregorian date';

  @override
  String get shortcuts => 'Shortcuts';

  @override
  String get exportData => 'Export data';

  @override
  String get exportDataDesc => 'All stored data as JSON (GDPR Art. 20)';

  @override
  String get deleteAllData => 'Delete all data';

  @override
  String get deleteAllDataDesc =>
      'Removes all SIRAJ data from this device (GDPR Art. 17)';

  @override
  String get deleteAllDataBody =>
      'Name, location, settings, bookmarks, reading progress and tasbih history will be permanently deleted.';

  @override
  String get delete => 'Delete';

  @override
  String get dataDeleted => 'All data has been deleted.';

  @override
  String get close => 'Close';

  @override
  String get copy => 'Copy';

  @override
  String get copied => 'Copied to clipboard';

  @override
  String get privacyLocalTitle => 'Your data stays on your device';

  @override
  String get privacyLocalBody =>
      'SIRAJ stores name, settings, location, reading progress, bookmarks and tasbih statistics locally only. There is no tracking and no advertising. Your religious activity is never shown publicly.';

  @override
  String get sourcesIntro =>
      'SIRAJ only shows religious content from traceable sources. The Quran text is never generated or altered by AI.';

  @override
  String get quranText => 'Quran text & translations';

  @override
  String get transliteration => 'Transliteration';

  @override
  String get quranIntegrityNote =>
      'All Quran files are sealed with SHA-256 checksums; automated tests prevent any modification.';

  @override
  String get otherSources => 'Other sources';

  @override
  String get prayerTimes => 'Prayer times';

  @override
  String get hijriCalendar => 'Hijri calendar';

  @override
  String get religiousDisclaimer =>
      'Translations convey the meaning and do not replace the original Arabic text. For questions about religious rulings, consult qualified scholars.';
}
