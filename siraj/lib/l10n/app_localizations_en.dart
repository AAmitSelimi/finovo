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
      'Without a compass sensor: point the top of your device north; the Qibla lies in the direction of the needle.';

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

  @override
  String get addFavorite => 'Add to favourites';

  @override
  String get removeFavorite => 'Remove from favourites';

  @override
  String get favorites => 'Favourites';

  @override
  String get noFavorites => 'No favourites yet';

  @override
  String get noFavoritesBody => 'Tap the heart on a dua to save it here.';

  @override
  String get duasTitle => 'Duas & Dhikr';

  @override
  String duaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count duas',
      one: '1 dua',
    );
    return '$_temp0';
  }

  @override
  String repeatCounter(int count, int total) {
    return '$count / $total';
  }

  @override
  String get resetCounter => 'Reset counter';

  @override
  String get meaningDraft => 'Meaning (SIRAJ rendering, review pending)';

  @override
  String get hadithEnglishSource => 'Hadith translation (English, from source)';

  @override
  String hadithBookRef(int book, int hadith) {
    return 'Book $book, hadith $hadith';
  }

  @override
  String get hadithSourceNote =>
      'Arabic text and English translation unchanged from hadith-api (fawazahmed0, public domain).';

  @override
  String get reviewPending => 'Scholar review pending';

  @override
  String get reviewPendingBody =>
      'Explanations, transliterations and renderings of meaning are by the SIRAJ team and are still being reviewed by qualified scholars. Quran and hadith texts themselves are unchanged from the cited sources.';

  @override
  String get contentFallbackNote =>
      'This text is not yet available in your language.';

  @override
  String get contentLoadError => 'Content could not be loaded';

  @override
  String get contentReviewFooter =>
      'All learning content cites its sources. Explanations by the SIRAJ team are marked until scholar review.';

  @override
  String get openInQuran => 'Open in Quran';

  @override
  String get beginnerMode => 'Beginner mode';

  @override
  String get beginnerModeDesc =>
      'Shows transliteration and meaning under the Arabic text';

  @override
  String get steps => 'Steps';

  @override
  String stepsDone(int done, int total) {
    return '$done of $total';
  }

  @override
  String markStepDone(int n) {
    return 'Step $n done';
  }

  @override
  String get madhabDifferences => 'Differences between schools';

  @override
  String get madhabNote =>
      'All views listed are recognised positions. Follow the school of your community or ask a scholar.';

  @override
  String get postureIllustration => 'Illustration of the prayer posture';

  @override
  String get sectionSalah => 'Learn to pray';

  @override
  String get sectionBasics => 'Foundations of Islam';

  @override
  String get nawawiTitle => 'An-Nawawi\'s Forty Hadith';

  @override
  String get nawawiIntro =>
      'Imam an-Nawawi’s complete collection – Arabic text and English translation unchanged from the source.';

  @override
  String get prophetsTitle => 'Prophets in the Quran';

  @override
  String get prophetsIntro =>
      'The 25 prophets named in the Quran. Tap a name to read a verse that mentions them.';

  @override
  String get ramadanCenter => 'Ramadan centre';

  @override
  String ramadanDayOf(int day, int total) {
    return 'Day $day of $total';
  }

  @override
  String ramadanStartsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Starts in $days days',
      one: 'Starts in 1 day',
      zero: 'Starts tonight',
    );
    return '$_temp0';
  }

  @override
  String eidAlFitrOn(String date) {
    return 'Eid al-Fitr: $date';
  }

  @override
  String get ramadanDateNote =>
      'Calculated with Umm al-Qura. The start by moon sighting may differ by a day – adjustable under Prayer → Settings.';

  @override
  String get ramadanNeedsLocation =>
      'Set your location to see suhoor and iftar times';

  @override
  String get suhoorEnds => 'Suhoor ends (Fajr)';

  @override
  String get iftar => 'Iftar (Maghrib)';

  @override
  String get suhoorShort => 'Suhoor';

  @override
  String get iftarShort => 'Iftar';

  @override
  String get fastingTracker => 'Fasting tracker';

  @override
  String get fastsKept => 'fasted';

  @override
  String get fastsMissed => 'missed';

  @override
  String get qadaOutstanding => 'to make up';

  @override
  String qadaMadeUp(int count) {
    return 'Made up: $count';
  }

  @override
  String get qadaAdd => '+1 made up';

  @override
  String get undo => 'Undo';

  @override
  String get fastStatusFasted => 'Fasted';

  @override
  String get fastStatusMissed => 'Missed';

  @override
  String get fastStatusExcused => 'Exempt (illness, travel …)';

  @override
  String get quranPlan => 'Quran plan: 30 juz';

  @override
  String quranPlanDesc(int count) {
    return 'One juz per day – $count of 30 read';
  }

  @override
  String get readNextJuz => 'Read next juz';

  @override
  String get dailyGoals => 'Daily goals';

  @override
  String get addGoal => 'Add goal';

  @override
  String get goalHint => 'e.g. pray Tarawih';

  @override
  String get noGoals =>
      'Create your own goals for each day – visible only to you.';

  @override
  String get ramadanDuas => 'Duas in Ramadan';

  @override
  String get lessonFasting => 'Fasting – basics';

  @override
  String get eidInfo => 'Eid & Zakat al-Fitr';

  @override
  String get privateDataNote =>
      'Your fasting and goal data stays private on this device.';

  @override
  String get zakatCalculator => 'Zakat calculator';

  @override
  String get zakatIntro =>
      'Calculates 2.5% on zakatable wealth that has reached the nisab for a lunar year. Inputs are not stored.';

  @override
  String get zakatPrices => 'Current prices (your currency)';

  @override
  String get zakatGoldPrice => 'Gold price per gram';

  @override
  String get zakatSilverPrice => 'Silver price per gram';

  @override
  String get zakatAssets => 'Assets';

  @override
  String get zakatCash => 'Cash & balances';

  @override
  String get zakatGoldGrams => 'Gold';

  @override
  String get zakatSilverGrams => 'Silver';

  @override
  String get zakatTrade => 'Trade goods';

  @override
  String get zakatReceivables => 'Recoverable receivables';

  @override
  String get zakatDebts => 'Debts due';

  @override
  String get nisabGold => 'Gold nisab (85 g)';

  @override
  String get nisabSilver => 'Silver nisab (595 g)';

  @override
  String get nisabGoldValue => 'Nisab (gold)';

  @override
  String get nisabSilverValue => 'Nisab (silver)';

  @override
  String get zakatNetAssets => 'Net zakatable wealth';

  @override
  String get zakatDue => 'Zakat (2.5%)';

  @override
  String get zakatNotDue => 'The nisab is not reached – no zakat due.';

  @override
  String get zakatEnterPrice =>
      'Please enter the current price of the selected metal.';

  @override
  String get zakatDisclaimer =>
      'A tool for orientation. For special cases (businesses, pensions, property) ask a scholar.';

  @override
  String get zakatLearnMore => 'More about zakat';

  @override
  String get kidsAlphabet => 'Arabic alphabet';

  @override
  String get kidsSurahs => 'Short surahs';

  @override
  String get kidsDuas => 'Little duas';

  @override
  String get kidsQuiz => 'Quiz';

  @override
  String kidsLearnedOf(int done, int total) {
    return '$done of $total learned';
  }

  @override
  String kidsBestScore(int score) {
    return 'Best score: $score';
  }

  @override
  String kidsStars(int count) {
    return 'You have collected $count stars!';
  }

  @override
  String get kidsEnterDesc => 'Child-friendly interface with parental PIN';

  @override
  String get kidsExit => 'Leave children’s mode';

  @override
  String get kidsLearned => 'Learned!';

  @override
  String get kidsMarkLearned => 'I know it!';

  @override
  String kidsStatsParents(int count, int best) {
    return 'Quizzes played: $count · Best score: $best';
  }

  @override
  String get letterForms => 'Forms: isolated · initial · medial · final';

  @override
  String get letterFormsLegend => 'right to left';

  @override
  String get quizWhichLetter => 'What is this letter called?';

  @override
  String get quizWhichProphet => 'Which prophet is this?';

  @override
  String quizAyahCount(String surah) {
    return 'How many verses does Surah $surah have?';
  }

  @override
  String quizResult(int score, int total) {
    return '$score of $total correct!';
  }

  @override
  String get quizAgain => 'Play again';

  @override
  String get next => 'Next';

  @override
  String get ok => 'OK';

  @override
  String get parentControls => 'Parental controls';

  @override
  String get parentControlsDesc =>
      'With a PIN only parents can leave children’s mode. The PIN is stored only hashed on this device.';

  @override
  String get parentPin => 'Parental PIN';

  @override
  String get pinHint => '4–6 digits';

  @override
  String get newPin => 'New PIN';

  @override
  String get setPin => 'Set PIN';

  @override
  String get changePin => 'Change PIN';

  @override
  String get removePin => 'Remove PIN';

  @override
  String get pinInvalid => 'The PIN must be 4–6 digits.';

  @override
  String get pinSaved => 'PIN saved';

  @override
  String get wrongPin => 'Wrong PIN';

  @override
  String get resetKidsProgress => 'Reset child’s progress';

  @override
  String get aiIntro =>
      'SIRAJ AI answers only with passages from the SIRAJ knowledge base (Quran, hadith, lessons) and always cites the source. Quran and hadith texts are unchanged from their sources; explanations by the SIRAJ team are marked until scholar review. It does not generate religious statements of its own and does not replace a fatwa. Your questions are not stored.';

  @override
  String get aiHint => 'Ask a question, e.g. “How do I make wudu?”';

  @override
  String get aiLoading => 'Loading knowledge base …';

  @override
  String get aiAsk => 'Ask';

  @override
  String get aiSample1 => 'Wudu';

  @override
  String get aiSample2 => 'Fasting Ramadan';

  @override
  String get aiSample3 => 'Dua before sleep';

  @override
  String get aiNoAnswer =>
      'I cannot find a reliable passage on this in the SIRAJ knowledge base. I will not make anything up – please ask a qualified scholar or rephrase your question.';

  @override
  String get aiFoundSources => 'Matching passages with their sources:';

  @override
  String get aiDifferences =>
      'There are differing views of the schools on this topic – see the lesson.';

  @override
  String get aiDisclaimer =>
      'Not a fatwa. For personal questions consult a scholar.';

  @override
  String get qiblaAligned => 'You are facing the Qibla';

  @override
  String qiblaTurn(int degrees, String direction) {
    return 'Turn $degrees° $direction';
  }

  @override
  String get directionLeft => 'left';

  @override
  String get directionRight => 'right';

  @override
  String get compassUnavailable =>
      'No compass sensor is available on this device. The direction is shown as an angle from north.';

  @override
  String get compassCalibrate =>
      'Compass inaccurate: move your device in a figure-eight a few times and keep away from metal and magnets.';

  @override
  String get compassHowTo =>
      'Hold the device flat. Turn until the needle points to the marker at the top. Compass sensors show magnetic north; in central Europe the difference is only a few degrees.';

  @override
  String get notificationsTitle => 'Prayer notifications';

  @override
  String get notificationsEnable => 'Enable notifications';

  @override
  String get notificationsEnableDesc =>
      'Scheduled on the device for the next 7 days – no server involved.';

  @override
  String get notificationsDenied =>
      'Notifications were not allowed. You can enable them in system settings.';

  @override
  String get notificationsUnsupported =>
      'Prayer notifications are available in the Android and iOS app, not in the browser.';

  @override
  String get notificationsNote =>
      'The system sound is used. An Adhan sound will be added once a licensed recording is available. Times follow your calculation settings.';

  @override
  String get reminderNone => 'At prayer time only';

  @override
  String reminderBefore(int minutes) {
    return 'Also $minutes min before';
  }

  @override
  String get soundOn => 'Sound on';

  @override
  String get soundOff => 'Silent';

  @override
  String notifPrayerBody(String prayer, String place) {
    return 'Time for $prayer in $place';
  }

  @override
  String notifReminderBody(String prayer, int minutes) {
    return '$prayer in $minutes minutes';
  }

  @override
  String get playSurah => 'Play recitation';

  @override
  String get playFromHere => 'Play from here';

  @override
  String get recitation => 'Recitation (audio)';

  @override
  String get playbackSpeed => 'Speed';

  @override
  String get repeatAyah => 'Repeat each verse';

  @override
  String get audioSourceNote =>
      'Audio is streamed from EveryAyah.com (internet required) and continues in the background.';

  @override
  String get audioError =>
      'Audio could not be loaded – check your internet connection.';

  @override
  String get play => 'Play';

  @override
  String get pause => 'Pause';

  @override
  String get stop => 'Stop';

  @override
  String get saved => 'Saved';

  @override
  String get fullTextSearch => 'Full-text search';

  @override
  String get fullTextSearchHint => 'Word, Arabic or e.g. 2:255';

  @override
  String get fullTextSearchDesc =>
      'Searches Arabic text (ignoring vowel marks), translation and transliteration. At least 3 characters.';

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count results',
      one: '1 result',
      zero: 'No results',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteAyahs =>
      'Mark verses with the heart to collect them here.';

  @override
  String get accountTitle => 'Account & sync';

  @override
  String get accountNotConfigured =>
      'This build of the app has no cloud backend, so sign-in and sync are not available – all data stays on this device. Export and deletion are under “Privacy & data”.';

  @override
  String get accountSignedOutBody =>
      'With an account you can sync bookmarks, favourites, tasbih history and settings between devices. Without one, SIRAJ works fully offline.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Sign in';

  @override
  String get signUp => 'Create account';

  @override
  String get signOut => 'Sign out';

  @override
  String get invalidEmail => 'Please enter a valid email address';

  @override
  String get passwordTooShort => 'At least 8 characters';

  @override
  String get signUpConfirm =>
      'Almost done: please confirm your email address via the link we sent, then sign in.';

  @override
  String signedInAs(String email) {
    return 'Signed in as $email';
  }

  @override
  String get syncNow => 'Sync now';

  @override
  String syncDone(int bookmarks, int favorites, int tasbih) {
    return 'Synced: $bookmarks bookmarks, $favorites favourites, $tasbih tasbih entries';
  }

  @override
  String actionFailed(String error) {
    return 'Failed: $error';
  }

  @override
  String get syncScopeNote =>
      'Synced: bookmarks, reading progress, favourites (ayahs & duas), tasbih history, prayer and app settings. Location is rounded to about 100 m. Ramadan journal, learning progress and children’s mode stay on the device.';

  @override
  String get exportCloudData => 'Export cloud data';

  @override
  String get deleteAccount => 'Delete account';

  @override
  String get deleteAccountBody =>
      'Your account and all data stored in the cloud will be permanently deleted. Data on this device is kept (it can be deleted under “Privacy & data”).';

  @override
  String get accountDeleted => 'Account deleted';

  @override
  String get accountOffline => 'On this device only';

  @override
  String get accountSignedOut => 'Not signed in';

  @override
  String get readingProgress => 'Reading progress';

  @override
  String get yourReadingProgress => 'Your reading progress';

  @override
  String juzOfTotal(int juz) {
    return 'Juz $juz of 30';
  }

  @override
  String get duasSubtitle => 'Daily supplications and remembrance';

  @override
  String get islamicCalendar => 'Islamic calendar';

  @override
  String importantDays(int year) {
    return 'Important days $year AH';
  }

  @override
  String get islamicNewYear => 'Islamic New Year (1 Muharram)';

  @override
  String get dayOfAshura => 'ʿAshura (10 Muharram)';

  @override
  String get ramadanBegins => 'Start of Ramadan (1 Ramadan)';

  @override
  String get eidAlFitr => 'Eid al-Fitr (1 Shawwal)';

  @override
  String get dayOfArafah => 'Day of ʿArafah (9 Dhu al-Hijjah)';

  @override
  String get eidAlAdha => 'Eid al-Adha (10 Dhu al-Hijjah)';

  @override
  String get shareAyah => 'Share verse';

  @override
  String get shareAsImage => 'Share as image';

  @override
  String get shareAsText => 'Share as text';

  @override
  String get backgroundColor => 'Background colour';

  @override
  String get bgEmerald => 'Emerald';

  @override
  String get bgNight => 'Night blue';

  @override
  String get bgViolet => 'Violet';

  @override
  String get bgOlive => 'Olive';

  @override
  String get bgTerracotta => 'Terracotta';

  @override
  String get bgSand => 'Sand';

  @override
  String get bgCream => 'Cream';

  @override
  String get bgBlack => 'Black';

  @override
  String get ayahTools => 'More on this verse';

  @override
  String ayahToolsTitle(String key) {
    return 'Verse $key';
  }

  @override
  String get personalNote => 'Personal note';

  @override
  String get notePrivateHint =>
      'Stored only on this device. Never shared or synced; included in your data export.';

  @override
  String get noteHint => 'Your reflections on this verse …';

  @override
  String get noteSaved => 'Saved';

  @override
  String get myNotes => 'My notes';

  @override
  String get compareTranslations => 'Translations';

  @override
  String get similarVerses => 'Similar verses';

  @override
  String get similarVersesNone =>
      'There is no near-identical verse to this one.';

  @override
  String get similarVersesNote =>
      'Found automatically in the verified Quran text. The words that differ are marked – helpful for memorisation.';

  @override
  String get openVerse => 'Open';

  @override
  String get hifzTitle => 'Hifz – memorisation';

  @override
  String get hifzIntro =>
      'Choose the verses you are memorising. SIRAJ schedules revision, loops the recitation and tests you – all on your device.';

  @override
  String get hifzCardEmpty => 'Set up a plan for your memorisation';

  @override
  String get hifzEmpty => 'First add a passage you are memorising.';

  @override
  String get hifzAdd => 'Add passage';

  @override
  String get hifzRanges => 'My passages';

  @override
  String get hifzSurah => 'Surah';

  @override
  String get hifzFrom => 'From verse';

  @override
  String get hifzTo => 'To verse';

  @override
  String get hifzInvalidRange => 'Please enter a valid verse range.';

  @override
  String hifzDue(int count) {
    return 'Due today: $count verses';
  }

  @override
  String get hifzNothingDue => 'Nothing is due for revision today.';

  @override
  String get hifzStartReview => 'Revise';

  @override
  String get hifzStartTest => 'Test';

  @override
  String hifzStrong(int strong, int total) {
    return '$strong of $total verses consolidated';
  }

  @override
  String get hifzListen => 'Listen (3× per verse)';

  @override
  String get hifzRemove => 'Remove passage';

  @override
  String get hifzScheduleNote =>
      'Revision follows spaced repetition: verses you know well come back less often, weak ones more often. A verse counts as consolidated once it survives a three-week gap.';

  @override
  String get hifzRecallPrompt =>
      'Recite the verse from memory, then reveal it.';

  @override
  String get hifzPrevious => 'Previous verse';

  @override
  String get hifzSurahStart => 'Beginning of the surah';

  @override
  String get hifzReveal => 'Reveal';

  @override
  String get recallAgain => 'Again';

  @override
  String get recallHard => 'Hard';

  @override
  String get recallGood => 'Good';

  @override
  String get recallEasy => 'Easy';

  @override
  String hifzSessionDone(int count) {
    return 'Done – $count revisions today.';
  }

  @override
  String get hifzQuestionNext => 'Which verse comes next?';

  @override
  String get hifzQuestionSurah => 'Which surah is this verse from?';

  @override
  String get hifzQuestionWord => 'Which word is missing?';

  @override
  String get hifzCorrect => 'Correct!';

  @override
  String get hifzWrong => 'Not quite – the correct answer is marked.';

  @override
  String hifzScore(int score, int total) {
    return 'Score: $score of $total';
  }

  @override
  String get quizRestart => 'New test';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get sunset => 'sunset';

  @override
  String get endWarningOff => 'No warning before the prayer time ends';

  @override
  String endWarningBefore(int minutes, String end) {
    return 'Warn $minutes min before it ends ($end)';
  }

  @override
  String notifEndBody(String prayer, String time) {
    return 'The time for $prayer ends at $time. If you have not prayed yet, now is the moment.';
  }

  @override
  String get sunQiblaTitle => 'Find the Qibla with the sun';

  @override
  String get sunQiblaDesc =>
      'No compass needed: at these times the sun stands exactly in the Qibla direction at your location, or exactly opposite. Calculated from the sun’s position – independent of the phone compass.';

  @override
  String get sunQiblaNone =>
      'Today and tomorrow the sun is not high enough in the Qibla direction at your location.';

  @override
  String get sunQiblaFacing => 'Face the sun – that is the Qibla.';

  @override
  String get sunQiblaShadow =>
      'The sun stands exactly opposite: the shadow of an upright stick points to the Qibla.';

  @override
  String get prayerLogTitle => 'Prayer diary';

  @override
  String get prayerLogDesc =>
      'Privately record how you prayed – with a qada counter';

  @override
  String get prayerLogPrivacy =>
      'Only for you: stored on this device only, never shared, compared or rated.';

  @override
  String get prayerNotYet => 'The time has not started yet.';

  @override
  String get markJamaah => 'In congregation';

  @override
  String get markOnTime => 'On time';

  @override
  String get markLate => 'Later';

  @override
  String get markMissed => 'Missed';

  @override
  String get prayerLogOverview => 'Overview';

  @override
  String get last30Days => 'Last 30 days';

  @override
  String logSummary(int prayed, int logged, int onTime) {
    return '$prayed of $logged recorded prayers performed, $onTime of them on time';
  }

  @override
  String get logSummaryEmpty => 'Nothing recorded yet.';

  @override
  String get qadaTitle => 'Prayers to make up (qada)';

  @override
  String prayerQadaOpen(int count) {
    return 'Outstanding: $count';
  }

  @override
  String get qadaMadeUpOne => '+1 made up';

  @override
  String get qadaUndo => 'Undo';

  @override
  String get qadaEarlier => 'Earlier missed prayers';

  @override
  String get qadaEarlierDesc =>
      'Number of prayers you already needed to make up before SIRAJ. Tap a prayer to change it.';

  @override
  String get qadaNote =>
      'Prayers marked “missed” are counted automatically. Tap a prayer to enter earlier missed prayers. For your personal situation, please ask a scholar.';

  @override
  String get calendarNote =>
      'Calculated with the Umm al-Qura calendar. Local moon sighting may differ by a day – adjustable under Prayer → Settings.';

  @override
  String get previousMonth => 'Previous month';

  @override
  String get nextMonth => 'Next month';

  @override
  String get quranName => 'Quran';

  @override
  String get personalSection => 'Personal';

  @override
  String get edit => 'Edit';

  @override
  String get khatmTitle => 'Khatm plan';

  @override
  String get khatmDesc =>
      'Read the whole Quran by a date you choose. The daily portion adjusts automatically when you miss a day.';

  @override
  String get khatmCardEmpty => 'Set a goal: read the whole Quran by a date';

  @override
  String get khatmStart => 'Start plan';

  @override
  String get khatmTargetDate => 'Target date';

  @override
  String get khatmAlreadyRead => 'Already read up to page (0 = from the start)';

  @override
  String khatmToday(int from, int to) {
    return 'Today: pages $from–$to';
  }

  @override
  String khatmPages(int count) {
    return '$count pages';
  }

  @override
  String khatmProgress(int done, int days) {
    return '$done of 604 pages · $days days left';
  }

  @override
  String get khatmRead => 'Read';

  @override
  String get khatmMarkDone => 'Done';

  @override
  String get khatmReadUpTo => 'Read up to page …';

  @override
  String get khatmPageField => 'Page (1–604)';

  @override
  String get khatmTodayDone => 'Today’s portion done';

  @override
  String get khatmOverdue =>
      'The target date has passed – the remaining pages are due today. Feel free to choose a new date.';

  @override
  String get khatmFinished => 'Khatm complete – may Allah accept it.';

  @override
  String get khatmStop => 'End plan';

  @override
  String get khatmNewDate => 'New date';

  @override
  String khatmLastRead(int page) {
    return 'Last opened in the reader: page $page – use it';
  }

  @override
  String khatmPerDay(int count) {
    return '≈ $count pages per day';
  }

  @override
  String get khatmUndo => 'Undo today’s entry';

  @override
  String get hifzHideAlternate => 'Hide every second word';

  @override
  String get hifzHideAlternateDesc =>
      'Exercise: recall the hidden words, then reveal the whole verse.';

  @override
  String get journalTitle => 'Reflection journal';

  @override
  String get journalDesc => 'Your thoughts – private, only on this device.';

  @override
  String get journalNew => 'New entry';

  @override
  String get journalEmpty => 'No entries yet.';

  @override
  String get journalPrompt => 'Prompt: what does today’s verse say to you?';

  @override
  String get journalHint => 'What is on your mind today?';

  @override
  String get journalLinkAyah => 'Link to the verse of the day';

  @override
  String get journalDeleteConfirm => 'Delete this entry?';

  @override
  String get debtsTitle => 'Debt ledger';

  @override
  String get debtsDesc =>
      'Write debts down, as the Quran instructs in surah 2, verse 282. Only on this device.';

  @override
  String get debtsReadAyah => 'Read verse 2:282';

  @override
  String get debtOwedToMe => 'Owed to me';

  @override
  String get debtIOwe => 'I owe';

  @override
  String get debtAdd => 'Add entry';

  @override
  String get debtPerson => 'Person';

  @override
  String get debtAmount => 'Amount';

  @override
  String get debtCurrency => 'Currency';

  @override
  String get debtDate => 'Date';

  @override
  String get debtDue => 'Due on';

  @override
  String get debtNoDue => 'No due date';

  @override
  String get debtWitness => 'Witness (optional)';

  @override
  String get debtNote => 'Note (optional)';

  @override
  String get debtOpenLabel => 'Open';

  @override
  String get debtRepaid => 'Repaid';

  @override
  String get debtForgiven => 'Forgiven';

  @override
  String get debtRepay => 'Record repayment';

  @override
  String get debtForgive => 'Forgive';

  @override
  String get debtForgiveNote =>
      'The Quran calls giving a debtor relief, or remitting the debt as charity, better for you (2:280).';

  @override
  String get debtOverdue => 'Overdue';

  @override
  String get debtsEmpty => 'No open entries.';

  @override
  String debtsOpenTotal(String amount) {
    return 'Open: $amount';
  }

  @override
  String debtPaidOf(String paid, String total) {
    return '$paid of $total repaid';
  }

  @override
  String get debtsClosed => 'Closed';

  @override
  String get debtReopen => 'Reopen';

  @override
  String get invalidAmount => 'Please enter a valid amount.';

  @override
  String get sadaqahTitle => 'Sadaqah log';

  @override
  String get sadaqahDesc =>
      'Your donations – private, only on this device. Helpful e.g. for your tax return.';

  @override
  String get sadaqahAdd => 'Add donation';

  @override
  String get sadaqahRecipient => 'Recipient (optional)';

  @override
  String get sadaqahReceipt => 'Donation receipt available';

  @override
  String sadaqahYear(int year) {
    return 'Year $year';
  }

  @override
  String get sadaqahTotal => 'Total';

  @override
  String get sadaqahWithReceipt => 'Of which with receipt';

  @override
  String get sadaqahExport => 'Share year as CSV';

  @override
  String get sadaqahEmpty => 'No donations this year yet.';

  @override
  String get previousYear => 'Previous year';

  @override
  String get nextYear => 'Next year';

  @override
  String get icsTitle => 'Prayer times to your calendar';

  @override
  String get icsDesc =>
      'Creates a calendar file (.ics) with your prayer times – e.g. to block them in your work calendar.';

  @override
  String get icsDays => 'Period';

  @override
  String icsDaysValue(int count) {
    return '$count days';
  }

  @override
  String get icsDuration => 'Duration per prayer';

  @override
  String icsMinutes(int count) {
    return '$count min';
  }

  @override
  String get icsNeutral => 'Neutral title “Busy”';

  @override
  String get icsNeutralDesc => 'Colleagues only see that you are busy.';

  @override
  String get icsBusy => 'Busy';

  @override
  String get icsShare => 'Share calendar file';

  @override
  String get icsNote =>
      'Times follow your location and calculation method. If they change, create the file again.';

  @override
  String get hifzSabaq => 'Sabaq (new)';

  @override
  String get hifzSabqi => 'Sabqi (recent)';

  @override
  String get hifzManzil => 'Manzil (established)';

  @override
  String get hifzSabaqDesc => 'New verses not yet recalled';

  @override
  String get hifzSabqiDesc => 'Recently memorised verses';

  @override
  String get hifzManzilDesc => 'Verses that held for three weeks';

  @override
  String get hifzGroupsNote =>
      'The three groups follow the classic division used in hifz schools: sabaq = new lesson, sabqi = recent revision, manzil = revision of what is established. Tap a group to revise only that group (due / total).';

  @override
  String get hifzReminderTitle => 'Hifz reminder';

  @override
  String get hifzReminderDesc =>
      'Only on days when verses are due for revision';

  @override
  String get hifzReminderTime => 'Time';

  @override
  String notifHifzBody(int count) {
    return '$count verses are due for revision today.';
  }

  @override
  String get calendarExport => 'Islamic days to your calendar (3 years)';

  @override
  String get duaMemoTitle => 'Learn duas by heart';

  @override
  String get duaMemoEmpty => 'Tap the cap icon on a dua to learn it.';

  @override
  String get duaMemoHow =>
      'SIRAJ shows the meaning, you recite the dua from memory and then reveal it. Duas you know come back less often, weak ones more often.';

  @override
  String duaMemoDue(int count) {
    return 'Due today: $count duas';
  }

  @override
  String get duaMemoAdd => 'Learn by heart';

  @override
  String get duaMemoRemove => 'Remove from learning list';

  @override
  String get duaMemoPrompt =>
      'Recite the dua with this meaning from memory, then reveal it.';

  @override
  String get habitsTitle => 'Habits';

  @override
  String get habitsDesc =>
      'Good habits for yourself – no streaks, no rankings, only on this device.';

  @override
  String get habitsEmpty => 'No habits yet.';

  @override
  String get habitAdd => 'Add habit';

  @override
  String get habitName => 'Name';

  @override
  String habitSummary(int week, int month) {
    return 'On $week of the last 7 days · on $month of the last 30 days';
  }

  @override
  String habitDeleteConfirm(String name) {
    return 'Delete “$name” and its history?';
  }

  @override
  String get habitsNote =>
      'Deliberately without streak counters: a missed day resets nothing.';

  @override
  String get habitSugQuran => 'Read Quran';

  @override
  String get habitSugMorning => 'Morning adhkar';

  @override
  String get habitSugEvening => 'Evening adhkar';

  @override
  String get habitSugSadaqah => 'Give sadaqah';
}
