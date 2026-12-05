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

  @override
  String get previous => 'Previous';

  @override
  String get showMore => 'Show more';

  @override
  String get sourceLabel => 'Source';

  @override
  String get sectionQuranStudy => 'Quran study';

  @override
  String get gNoun => 'Noun';

  @override
  String get gVerb => 'Verb';

  @override
  String get gParticle => 'Particle';

  @override
  String get gProperNoun => 'Proper noun';

  @override
  String get gAdjective => 'Adjective';

  @override
  String get gActiveParticiple => 'Active participle';

  @override
  String get gPassiveParticiple => 'Passive participle';

  @override
  String get gVerbalNoun => 'Verbal noun (masdar)';

  @override
  String get gPronoun => 'Pronoun';

  @override
  String get gDemonstrative => 'Demonstrative';

  @override
  String get gRelative => 'Relative pronoun';

  @override
  String get gTimeAdverb => 'Time adverb';

  @override
  String get gPlaceAdverb => 'Place adverb';

  @override
  String get gInterrogative => 'Interrogative';

  @override
  String get gPerfect => 'Perfect (completed)';

  @override
  String get gImperfect => 'Imperfect (ongoing)';

  @override
  String get gImperative => 'Imperative';

  @override
  String get gPassive => 'Passive';

  @override
  String get gPerson1 => '1st person';

  @override
  String get gPerson2 => '2nd person';

  @override
  String get gPerson3 => '3rd person';

  @override
  String get gMasculine => 'masculine';

  @override
  String get gFeminine => 'feminine';

  @override
  String get gSingular => 'singular';

  @override
  String get gDual => 'dual';

  @override
  String get gPlural => 'plural';

  @override
  String get gNominative => 'nominative';

  @override
  String get gAccusative => 'accusative';

  @override
  String get gGenitive => 'genitive';

  @override
  String get gDefinite => 'definite (with al-)';

  @override
  String get gIndefinite => 'indefinite';

  @override
  String get gPreposition => 'Preposition';

  @override
  String get gConjunction => 'Conjunction';

  @override
  String get gNegation => 'Negation';

  @override
  String gVerbForm(String form) {
    return 'Form $form';
  }

  @override
  String get wordStudyTitle => 'Quranic Arabic';

  @override
  String get wordStudyShort => 'Words, roots, grammar, flashcards';

  @override
  String get wordStudyDesc =>
      'The most frequent words of the Quran with root, grammar and every verse they occur in. Add words to your flashcards – they come back at growing intervals, like Hifz.';

  @override
  String get wordTitle => 'Word';

  @override
  String get wordRoot => 'Root';

  @override
  String get wordLemma => 'Lemma';

  @override
  String get wordAll => 'All';

  @override
  String get wordCards => 'Word flashcards';

  @override
  String get wordQuiz => 'Word quiz';

  @override
  String get wordQuizFromDeck => 'From your flashcards';

  @override
  String get wordQuizFromTop => 'From the 300 most frequent words';

  @override
  String get wordDeckAdd => 'Add to flashcards';

  @override
  String get wordDeckRemove => 'Remove from flashcards';

  @override
  String get wordDeckEmpty => 'No words yet. Tap the card icon on a word.';

  @override
  String get wordDeckEmptyShort => 'Still empty';

  @override
  String get wordSearchHint => 'Arabic word or root (e.g. صبر)';

  @override
  String get wordNoResults => 'Nothing found.';

  @override
  String get wordReviewPrompt =>
      'Do you remember root and form? Read the verse, then reveal.';

  @override
  String get wordQRoot => 'Which root does this word belong to?';

  @override
  String get wordQPos => 'Which word type is this?';

  @override
  String get wordQVerse =>
      'In which verse does this word occur? (translations of whole verses)';

  @override
  String get wordSourceNote =>
      'Roots, lemmas and grammar: Quranic Arabic Corpus (corpus.quran.com, GNU GPL), taken unchanged.';

  @override
  String get wordNoMeaningNote =>
      'SIRAJ deliberately shows no word-by-word meanings: there is no verified source for all languages. The meaning comes from the verified translation of the whole verse.';

  @override
  String wordOccurrences(int count) {
    return '$count× in the Quran';
  }

  @override
  String wordInVerses(int count) {
    return 'in $count verses';
  }

  @override
  String rootSummary(int lemmas, int verses) {
    return '$lemmas words · in $verses verses';
  }

  @override
  String get ayahWordsTitle => 'Words of the verse';

  @override
  String get ayahWordsUnaligned =>
      'The corpus splits this verse slightly differently from the Mushaf text, so the words are shown without matching them to the verse.';

  @override
  String get topicsTitle => 'Quran topic finder';

  @override
  String get topicsShort => 'Patience, gratitude, family …';

  @override
  String get topicsDesc =>
      'Find verses on a topic. A topic is defined by Arabic words (e.g. patience = words of the root ص ب ر); the verses are found through the Quranic Arabic Corpus, not hand-picked.';

  @override
  String get topicsNotRuling =>
      'Not a fatwa or legal ruling: a single verse is not a verdict. Read the context and a tafsir, and ask a qualified person about practice.';

  @override
  String get topicsRootSearch => 'Search your own root';

  @override
  String get topicsRootHint => 'Root letters, e.g. رحم';

  @override
  String topicHow(String roots, int count) {
    return 'Verses with words of the root(s) $roots: $count verses. Not every place treats the topic in depth.';
  }

  @override
  String get topicStudyWord => 'Study this word';

  @override
  String get topicPatience => 'Patience';

  @override
  String get topicGratitude => 'Gratitude';

  @override
  String get topicJustice => 'Justice';

  @override
  String get topicForgiveness => 'Forgiveness';

  @override
  String get topicFear => 'Fear and grief';

  @override
  String get topicFamily => 'Family';

  @override
  String get topicMercy => 'Mercy';

  @override
  String get topicRepentance => 'Repentance (tawba)';

  @override
  String get topicTrust => 'Trust in Allah';

  @override
  String get topicTruthfulness => 'Truthfulness';

  @override
  String get topicCharity => 'Charity';

  @override
  String get topicRemembrance => 'Remembrance (dhikr)';

  @override
  String get topicPrayer => 'Prayer';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String get tafsirCompare => 'Open tafsir comparison';

  @override
  String get tafsirChoose => 'Editions side by side';

  @override
  String get tafsirNoOwnLanguage =>
      'No verified tafsir is bundled for your language; the available languages are shown.';

  @override
  String get tafsirNone => 'This edition has no entry for this verse.';

  @override
  String tafsirGrouped(String key) {
    return 'Shared entry starting at verse $key';
  }

  @override
  String get tafsirNote =>
      'The texts are quoted verbatim and in full, with work and author. SIRAJ does not summarise, rate or generate interpretation.';

  @override
  String get tafsirSourceLine =>
      'Source: quran.com / QUL (tarteel.ai) via spa5k/tafsir_api v1.2.3. Al-Mukhtasar: Tafsir Center for Quranic Studies (freely published via QuranEnc). Al-Jalalayn: classical work (15th c.).';

  @override
  String get journeysTitle => 'Surah journeys';

  @override
  String get journeysShort => 'Section by section with tafsir';

  @override
  String get journeysDesc =>
      'Learn a surah section by section: read, read a verified tafsir verbatim, understand key words, reflect and test yourself. Sections follow the pages of the Madinah Mushaf.';

  @override
  String get journeysStarted => 'Started';

  @override
  String get journeysSearch => 'Search surah (name or number)';

  @override
  String journeySections(int count) {
    return '$count sections';
  }

  @override
  String journeySection(int n) {
    return 'Section $n';
  }

  @override
  String get journeySectionsTitle => 'Sections';

  @override
  String journeyVerses(int from, int to) {
    return 'Verses $from–$to';
  }

  @override
  String journeyPage(int page) {
    return 'Page $page';
  }

  @override
  String journeyPages(int from, int to) {
    return 'Pages $from–$to';
  }

  @override
  String journeySajda(String verses) {
    return 'Prostration at verse $verses';
  }

  @override
  String get journeyMetaSource =>
      'Place of revelation, verse count, pages and prostrations from the Quran edition metadata (Tanzil). Scholars differ on the place of revelation of a few surahs.';

  @override
  String get journeyKeywords => 'Key words';

  @override
  String get journeyKeywordsNote =>
      'Computed from the corpus: words frequent here and rarer elsewhere in the Quran. No interpretation.';

  @override
  String get journeyStep1 => '1 · Read';

  @override
  String get journeyStep2 => '2 · Context from tafsir';

  @override
  String get journeyStep3 => '3 · Reflect (private)';

  @override
  String get journeyStep4 => '4 · Test yourself';

  @override
  String journeyTafsirFrom(String name, String author) {
    return 'Verbatim from: $name ($author)';
  }

  @override
  String journeyTafsirOn(String key) {
    return 'On verse $key';
  }

  @override
  String get reflectQ1 =>
      'Which verse of this section speaks to you most – and why?';

  @override
  String get reflectQ2 =>
      'What do you understand differently after the tafsir?';

  @override
  String get reflectQ3 =>
      'What do you want to keep from it for your daily life?';

  @override
  String get journeyQTranslation => 'Which verse has this meaning?';

  @override
  String get journeyQNext => 'Which verse follows?';

  @override
  String get journeyNoQuiz => 'Not enough verses for a quiz in this section.';

  @override
  String get journeyMarkDone => 'Complete section';

  @override
  String get journeyMarkUndone => 'Mark as open';

  @override
  String get journeyReset => 'Reset progress of this surah';

  @override
  String get examTitle => 'Hifz exam';

  @override
  String get examCardDesc =>
      'Verse beginnings, endings, missing words, order – for any surah';

  @override
  String get examDesc =>
      'Choose a surah or a range of verses. All questions use the verified Quran text verbatim.';

  @override
  String get examSurah => 'Surah';

  @override
  String examRange(int from, int to) {
    return 'Verses $from–$to';
  }

  @override
  String get examKinds => 'Question types';

  @override
  String get examCount => 'Number of questions';

  @override
  String get examStart => 'Start exam';

  @override
  String get examChange => 'New exam';

  @override
  String get examEmpty =>
      'No questions can be built for this selection. Choose more verses or other question types.';

  @override
  String get examNote =>
      'Wrongly answered verses that you memorise in Hifz come back for revision today.';

  @override
  String get examMistakes => 'Mistakes';

  @override
  String get examMistakesNote => 'Tap a verse to read it in the Mushaf.';

  @override
  String get examUndo => 'Undo last pick';

  @override
  String get examQStart => 'How does the verse that ends like this begin?';

  @override
  String get examQEnd => 'How does this verse end?';

  @override
  String get examQOrder => 'Tap the verses in the right order.';

  @override
  String get examKindNext => 'Next verse';

  @override
  String get examKindSurah => 'Which surah';

  @override
  String get examKindWord => 'Missing word';

  @override
  String get examKindStart => 'Verse beginning';

  @override
  String get examKindEnd => 'Verse ending';

  @override
  String get examKindOrder => 'Order';

  @override
  String get challengeTitle => 'Daily challenge';

  @override
  String get challengeShort => '5 questions with sources, new every day';

  @override
  String get challengeDesc =>
      'Five questions on Quran, hadith, prophets and Quranic Arabic. Every answer names its source. Wrong answers come back on the next days; the difficulty adapts.';

  @override
  String get challengeCatQuran => 'Quran';

  @override
  String get challengeCatHadith => 'Hadith';

  @override
  String get challengeCatProphets => 'Prophets';

  @override
  String get challengeCatArabic => 'Arabic';

  @override
  String challengeLevel(int level) {
    return 'Level $level';
  }

  @override
  String get challengeQSurah => 'Which surah is this verse from?';

  @override
  String challengeQCount(String surah) {
    return 'How many verses does surah $surah have?';
  }

  @override
  String challengeQRev(String surah) {
    return 'Was surah $surah revealed in Makkah or Madinah (common classification)?';
  }

  @override
  String get challengeQProphet => 'Which prophet is named in this verse?';

  @override
  String get challengeQProphetName => 'Which prophet is this?';

  @override
  String get challengeQHadith => 'Which collection is this narration from?';

  @override
  String get challengeWrongAgain =>
      'Not quite – this question comes back in the next days.';

  @override
  String challengeSourceQuran(String key) {
    return 'Quran $key';
  }

  @override
  String get challengeSourceMeta => 'Quran edition metadata (Tanzil)';

  @override
  String get challengeHadithEnglish =>
      'The hadith text is shown in its verified English translation; no verified translation into your language is bundled.';

  @override
  String challengeDone(int right, int total) {
    return '$right of $total correct';
  }

  @override
  String get challengeTomorrow => 'New questions tomorrow.';

  @override
  String challengeRetryNote(int count) {
    return '$count questions are waiting to be asked again.';
  }

  @override
  String get challengeNoSeerah =>
      'There are no Seerah questions yet: no verified source is bundled for it.';

  @override
  String get planTitle => 'My study plan today';

  @override
  String get planDesc =>
      'SIRAJ collects everything due from Hifz, word flashcards and duas. Forgotten items first, then the longest overdue – up to your daily target. The rest waits for tomorrow.';

  @override
  String get planToday => 'Today';

  @override
  String planReviews(int count) {
    return '$count reviews';
  }

  @override
  String planForgotten(int count) {
    return '$count forgotten';
  }

  @override
  String planOverdue(int count) {
    return '$count overdue';
  }

  @override
  String planDueToday(int count) {
    return '$count due today';
  }

  @override
  String planDeferred(int count) {
    return '$count more reviews are moved to tomorrow (daily target).';
  }

  @override
  String get planCapacity => 'Daily target (reviews)';

  @override
  String get planChallengeOpen => 'Still open';

  @override
  String get planChallengeDone => 'Done today';

  @override
  String get planAdapt => 'Adapting to your results';

  @override
  String planRate(int percent) {
    return 'In the last 14 days, $percent % of your answers were correct.';
  }

  @override
  String get planNoData =>
      'Not enough answers yet for an evaluation (at least 10).';

  @override
  String planNewWords(int count) {
    return 'Recommendation: $count new words per day (fewer when much is forgotten, more when almost everything sticks).';
  }

  @override
  String planAddWords(int count) {
    return 'Add the next $count frequent words';
  }

  @override
  String get planWeak => 'Weak areas';

  @override
  String planWeakCards(String area, int count) {
    return '$area: $count often forgotten cards';
  }

  @override
  String get planWeakHint =>
      'Areas below 70 % get priority automatically, because forgotten cards come first.';

  @override
  String get planPrivacy =>
      'All study data stays on this device. No leaderboards, no comparison with others.';

  @override
  String get studioTitle => 'Audio study studio';

  @override
  String get studioShort => 'Repeat, speed, own recording';

  @override
  String get studioDesc =>
      'Listen to single verses or a range as often as you like, at your own pace. Mark sections to practise and record your own recitation to compare.';

  @override
  String get studioRepeat => 'Each verse';

  @override
  String get studioCycles => 'Whole range';

  @override
  String get studioSpeed => 'Speed';

  @override
  String get studioPlay => 'Play';

  @override
  String get studioStop => 'Stop';

  @override
  String get studioMark => 'Mark';

  @override
  String studioNow(String key) {
    return 'Now: $key';
  }

  @override
  String get studioAudioError =>
      'Audio could not be loaded (internet connection needed).';

  @override
  String studioMoreVerses(int count) {
    return '… and $count more verses';
  }

  @override
  String get studioMarks => 'Marked sections';

  @override
  String get studioMarksEmpty => 'No marks yet. Choose a range and tap “Mark”.';

  @override
  String get studioRecordTitle => 'Your own recitation';

  @override
  String get studioRecordDesc =>
      'Record yourself and listen to it right after the reciter. The recording stays on this device.';

  @override
  String studioRecordStart(int surah, int from, int to) {
    return 'Record ($surah:$from–$to)';
  }

  @override
  String get studioRecordStop => 'Stop recording';

  @override
  String get studioNoPermission =>
      'No microphone access. Allow it in the device settings.';

  @override
  String get studioPlayOwn => 'My recording';

  @override
  String get studioCompare => 'Compare: reciter first, then me';

  @override
  String get studioNoVerdict =>
      'SIRAJ does not rate your recitation automatically and gives no tajweed verdict. Have your recitation checked by a qualified teacher.';

  @override
  String get studioPrivacy =>
      'Recordings are never uploaded. “Delete all data” removes them too. In the browser they last only until reload.';

  @override
  String get proTitle => 'SIRAJ Pro';

  @override
  String get proTagline =>
      'Support SIRAJ and get extra tools for hifz and learning.';

  @override
  String get proFreeStays =>
      'Everything that is free stays free – Quran, prayer times, duas, hifz and learning.';

  @override
  String get proIncludes => 'Included in Pro';

  @override
  String get proFeatureStats =>
      'Learning statistics: answers and accuracy per area over 12 weeks';

  @override
  String get proFeatureSupport =>
      'You support further development and the scholarly review of content';

  @override
  String get proActive => 'Pro is active';

  @override
  String proRenewsOn(String date) {
    return 'Renews on $date';
  }

  @override
  String proEndsOn(String date) {
    return 'Cancelled – Pro stays active until $date';
  }

  @override
  String get proPlanMonthly => 'Monthly plan';

  @override
  String get proPlanYearly => 'Yearly plan';

  @override
  String proPlanOther(String plan) {
    return 'Plan ($plan)';
  }

  @override
  String get proTestPurchase => 'Test purchase (license tester)';

  @override
  String get proGrace =>
      'The last payment failed. Pro stays active for now – please update your payment method in Google Play.';

  @override
  String get proOnHold =>
      'Pro is on hold because the payment failed. Update your payment method in Google Play and Pro becomes active again automatically.';

  @override
  String get proPending =>
      'The payment is still pending. Pro is unlocked as soon as Google Play confirms it.';

  @override
  String get proExpired => 'Your Pro subscription has expired.';

  @override
  String get proRevoked => 'This purchase was refunded or revoked.';

  @override
  String get proChoosePlan => 'Choose a plan';

  @override
  String get proSubscribe => 'Subscribe';

  @override
  String get proRestore => 'Restore purchases';

  @override
  String get proManage => 'Manage subscription';

  @override
  String get proLoadingOffers => 'Loading offers from Google Play …';

  @override
  String get proNoOffers =>
      'The subscription is not available in Google Play yet.';

  @override
  String get proOffersError =>
      'The offers could not be loaded from Google Play.';

  @override
  String get proRetry => 'Try again';

  @override
  String proUnitShortDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: 'day',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: 'week',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: 'month',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: 'year',
    );
    return '$_temp0';
  }

  @override
  String proUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String proUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count weeks',
      one: '1 week',
    );
    return '$_temp0';
  }

  @override
  String proUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count months',
      one: '1 month',
    );
    return '$_temp0';
  }

  @override
  String proUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count years',
      one: '1 year',
    );
    return '$_temp0';
  }

  @override
  String proPricePer(String price, String period) {
    return '$price / $period';
  }

  @override
  String proFreeFor(String duration) {
    return '$duration free';
  }

  @override
  String proIntroFor(String price, String period, String duration) {
    return '$price / $period for $duration';
  }

  @override
  String proThen(String price) {
    return 'then $price';
  }

  @override
  String get proLegal =>
      'The subscription renews automatically at the price shown until you cancel. You can cancel at any time in Google Play under “Subscriptions”; Pro stays active until the end of the paid period. Prices and currency come directly from Google Play.';

  @override
  String get proSignInNeeded =>
      'Sign in so that Pro is linked to your SIRAJ account and can be restored on other devices.';

  @override
  String get proSignIn => 'Sign in';

  @override
  String get proNoBackend =>
      'This app version was built without a server. Pro is not available here; all other features work offline.';

  @override
  String get proNotConfigured => 'Pro is not set up in this app version yet.';

  @override
  String get proAndroidOnly =>
      'Pro can currently only be purchased in the Android app via Google Play. An existing subscription also applies here after signing in.';

  @override
  String get proStoreUnavailable =>
      'Google Play is not available on this device.';

  @override
  String get proPhasePurchasing => 'Opening Google Play …';

  @override
  String get proPhaseVerifying => 'Confirming the purchase with Google Play …';

  @override
  String get proPhaseSuccess => 'Thank you! SIRAJ Pro is now active.';

  @override
  String get proPhaseCanceled => 'Purchase cancelled. You were not charged.';

  @override
  String get proPhaseFailed => 'The purchase could not be completed.';

  @override
  String get proPhaseRestoring => 'Restoring purchases …';

  @override
  String get proPhaseRestored => 'Pro has been restored.';

  @override
  String get proPhaseRestoredNone => 'No active Pro subscription found.';

  @override
  String get proErrNetwork =>
      'No connection to the server. Your purchase is not lost – SIRAJ checks it again on the next start.';

  @override
  String get proErrOtherAccount =>
      'This subscription belongs to another SIRAJ account. Sign in with the account you used to subscribe.';

  @override
  String proErrCode(String code) {
    return 'Error code: $code';
  }

  @override
  String proOffline(String date) {
    return 'Offline – last confirmed on $date';
  }

  @override
  String get proStatusError => 'The Pro status could not be checked right now.';

  @override
  String get proLocked => 'This feature is part of SIRAJ Pro.';

  @override
  String get proLearnMore => 'See SIRAJ Pro';

  @override
  String get proProfileSubtitle =>
      'Hifz tools, learning statistics and support';

  @override
  String get proAccountDeleteWarning =>
      'Note: deleting the account does not cancel a running Google Play subscription. Cancel it first under “Manage subscription”.';

  @override
  String get proMenuTitle => 'Pro features';

  @override
  String get proMenuLocked => 'These features open once Pro is active.';

  @override
  String get proPreviewBuild =>
      'Preview build: Pro is unlocked here without a purchase, for viewing only. This version is not for Google Play.';

  @override
  String get statsTitle => 'Learning statistics';

  @override
  String get statsDesc =>
      'Your answers of the last 12 weeks from hifz, duas, words, challenge and exam. The data stays on this device.';

  @override
  String get statsWeekly => 'Answers per week';

  @override
  String get statsByArea => 'By area (12 weeks)';

  @override
  String get statsNoData => 'No answers in the last 12 weeks yet.';

  @override
  String statsAreaLine(int answers, int rate) {
    return '$answers answers · $rate % correct';
  }

  @override
  String statsWeekOf(String date, int answers) {
    return 'Week of $date: $answers answers';
  }

  @override
  String get statsKept => 'SIRAJ keeps the answers of the last 90 days.';

  @override
  String get newRound => 'New round';

  @override
  String pageN(int n) {
    return 'Page $n';
  }

  @override
  String get pageRight => 'Right-hand page';

  @override
  String get pageLeft => 'Left-hand page';

  @override
  String get pageMemTitle => 'Page memory';

  @override
  String get pageMemShort => 'On which mushaf page is a verse?';

  @override
  String get pageMemDesc =>
      'Huffaz remember where a verse stands in the mushaf. Practise the page number, right or left page and how a page begins – based on the 604-page Madinah mushaf.';

  @override
  String get pageMemSource => 'Verses from';

  @override
  String get pageMemOwnHifz => 'My hifz ranges';

  @override
  String get pageMemSource604 =>
      'Page layout: Madinah mushaf (604 pages) from the Tanzil metadata. In the printed mushaf odd pages are on the right.';

  @override
  String get pageMemAskPage => 'On which page is this verse?';

  @override
  String get pageMemAskSide =>
      'Is this verse on a right-hand or left-hand page?';

  @override
  String pageMemAskStart(int page) {
    return 'How does page $page begin?';
  }

  @override
  String get mutaTitle => 'Look-alike verse trainer';

  @override
  String get mutaShort => 'Tell near-identical verses apart (mutashabihat)';

  @override
  String get mutaDesc =>
      'Near-identical verses side by side with the differences marked word by word. In the drill you tell which verse is which; pairs you mix up come back on the hifz schedule.';

  @override
  String get mutaOnlyHifz => 'Only pairs from my hifz ranges';

  @override
  String mutaPairCount(int pairs, int saved) {
    return '$pairs pairs · $saved saved for review';
  }

  @override
  String get mutaWhich => 'Which verse is this?';

  @override
  String get mutaCompare => 'The differences';

  @override
  String get mutaSavedHint =>
      'Pairs you mixed up are saved and come first in the next rounds.';

  @override
  String get mutaBackToList => 'Back to the list';

  @override
  String get mutaNone =>
      'There are no near-identical verses in your hifz ranges. Turn off the filter to see all pairs.';

  @override
  String get mutaStartDrill => 'Start drill (10 questions)';

  @override
  String get mutaSource =>
      'Pairs from a word comparison of the verified Uthmani text; only words that differ are marked. The text itself is never changed.';

  @override
  String get headsetTitle => 'Headphone hifz';

  @override
  String get headsetShort =>
      'Practise without the screen – verse by verse with the headphone button';

  @override
  String get headsetDesc =>
      'For on the go: playback stops before every verse. You recite it yourself, then press play – on the headphones, the lock screen or here – and hear it to check.';

  @override
  String get headsetRange => 'Hifz range';

  @override
  String get headsetHowTitle => 'How it works';

  @override
  String get headsetHow =>
      '1. Start, then press play: you hear the verse before the range as a cue (if the range begins with verse 1, you recite straight away).\n2. Playback stops – recite the next verse.\n3. Press play and compare. Then it stops again.';

  @override
  String get headsetStart => 'Get ready';

  @override
  String get headsetYourTurn =>
      'Your turn: recite this verse, then press play.';

  @override
  String get headsetListening => 'To compare: the reciter is reading.';

  @override
  String get headsetPaused => 'Paused';

  @override
  String get headsetCheck => 'Listen';

  @override
  String get headsetShowText => 'Show text';

  @override
  String headsetRatePrev(String ref) {
    return 'How well did you know $ref?';
  }

  @override
  String get headsetAgain => 'Again';

  @override
  String get headsetKnew => 'I knew it';

  @override
  String get revAudioTitle => 'Daily revision (audio)';

  @override
  String get revAudioShort => 'Today’s due hifz verses as a playlist';

  @override
  String get revAudioDesc =>
      'SIRAJ collects the verses from your hifz plan that are due today and plays them one after another – also in the background.';

  @override
  String revAudioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due today: $count verses',
      one: 'Due today: 1 verse',
      zero: 'Nothing is due today.',
    );
    return '$_temp0';
  }

  @override
  String get revAudioStepwise => 'Quiz mode';

  @override
  String get revAudioStepwiseHint =>
      'Stop before every verse so you recite it yourself first';

  @override
  String get revAudioStart => 'Play revision';

  @override
  String get audioHifzNoRanges =>
      'First set in the hifz section what you are memorising.';

  @override
  String get audioHifzOpenHifz => 'Open hifz';

  @override
  String get audioHifzPrivacy =>
      'Audio from the chosen reciter (internet needed). Ratings only go into your hifz plan on this device.';

  @override
  String get palaceTitle => 'Memory palace';

  @override
  String get palaceShort => 'Link sections of a surah to places of your own';

  @override
  String get palaceDesc =>
      'A proven memory technique: give each section of a surah a place or picture, e.g. “verses 1–5: front door”. On the walk you recall the sections in order. The places come only from you.';

  @override
  String get palaceSurah => 'Surah';

  @override
  String get palaceAdd => 'Add station';

  @override
  String get palaceFrom => 'From verse';

  @override
  String get palaceTo => 'To verse';

  @override
  String get palacePlace => 'Place or picture';

  @override
  String get palacePlaceHint => 'e.g. front door';

  @override
  String palaceErrRange(int count) {
    return 'Please enter verses between 1 and $count (from ≤ to).';
  }

  @override
  String get palaceErrOverlap =>
      'These verses already belong to another station.';

  @override
  String get palaceErrEmpty => 'Please enter a place.';

  @override
  String get palaceEmpty => 'There are no stations for this surah yet.';

  @override
  String get palaceWalk => 'Start the walk';

  @override
  String get palaceRecall =>
      'Which verses belong to this place? Recite them, then check.';

  @override
  String get palaceReveal => 'Show verses';

  @override
  String palaceRange(int surah, int from, int to) {
    return 'Verses $surah:$from–$to';
  }

  @override
  String get palaceEndWalk => 'End the walk';

  @override
  String get weeklyTitle => 'One verse – seven days';

  @override
  String get weeklyShort => 'One verse a week, one step a day';

  @override
  String get weeklyDesc =>
      'A week with one verse: read, words, tafsir, memorise, reflect, put into practice, look back. One step opens each day.';

  @override
  String get weeklyChoose => 'Choose another verse';

  @override
  String get weeklyRefLabel => 'Surah:verse';

  @override
  String get weeklyRefInvalid => 'This verse does not exist.';

  @override
  String weeklyDayTitle(int day, String title) {
    return 'Day $day: $title';
  }

  @override
  String weeklyOpensOnDay(int day) {
    return 'Opens on day $day of the week.';
  }

  @override
  String get weeklyStep1 => 'Read';

  @override
  String get weeklyStep2 => 'Words';

  @override
  String get weeklyStep3 => 'Tafsir';

  @override
  String get weeklyStep4 => 'Memorise';

  @override
  String get weeklyStep5 => 'Reflect';

  @override
  String get weeklyStep6 => 'Put into practice';

  @override
  String get weeklyStep7 => 'Look back';

  @override
  String get weeklyHint1 =>
      'Read the verse with its translation and listen to it several times.';

  @override
  String get weeklyHint2 => 'Look at the words, their roots and forms.';

  @override
  String get weeklyHint3 =>
      'Read what the tafsir works explain about this verse.';

  @override
  String get weeklyHint4 =>
      'Memorise the verse; it then goes into your hifz plan.';

  @override
  String get weeklyHint5 =>
      'What does this verse say to you personally? Write it down in your own words.';

  @override
  String get weeklyHint6 =>
      'Set yourself one concrete thing for everyday life.';

  @override
  String get weeklyHint7 =>
      'Recite the verse from memory and read your notes of the week.';

  @override
  String get weeklyListen => 'Listen (3×)';

  @override
  String get weeklyOpenWords => 'Open words';

  @override
  String get weeklyOpenTafsir => 'Open tafsir';

  @override
  String get weeklyAddHifz => 'Add to the hifz plan';

  @override
  String get weeklyInHifz => 'Already in your hifz plan.';

  @override
  String get weeklyReflection => 'My thoughts';

  @override
  String get weeklyIntention => 'My intention';

  @override
  String get capsuleTitle => 'Ramadan time capsule';

  @override
  String get capsuleShort => 'A letter to yourself that opens next Ramadan';

  @override
  String get capsuleDesc =>
      'Write to yourself: what do you resolve, what are you grateful for? The letter is sealed and opens only when the next Ramadan begins.';

  @override
  String get capsuleWrite => 'Your letter';

  @override
  String capsuleOpensOn(String date) {
    return 'Expected to open on $date (1 Ramadan, calculated).';
  }

  @override
  String get capsuleSeal => 'Seal';

  @override
  String get capsuleSealTitle => 'Seal the letter?';

  @override
  String capsuleSealConfirm(String date) {
    return 'Until $date you can not read or change the letter, only delete it.';
  }

  @override
  String capsuleWrittenOn(String date) {
    return 'Written on $date';
  }

  @override
  String capsuleSealed(String date) {
    return 'Sealed until $date';
  }

  @override
  String get capsuleDeleteConfirm => 'Delete this letter for good?';

  @override
  String get capsuleNote =>
      'Stored only on this device, never synced. The letter is hidden but not encrypted and is part of the data export. The date is calculated (Umm al-Qura and your Hijri adjustment) and may differ from the moon sighting.';

  @override
  String get rootNetTitle => 'Root network';

  @override
  String get rootNetShort => 'Which Arabic roots occur together in the Quran';

  @override
  String get rootNetDesc =>
      'Choose a root: the network shows the roots most strongly sharing verses with it and all words of the root. Tap a root to move on.';

  @override
  String get rootNetSearch => 'Enter a root (Arabic letters)';

  @override
  String get rootNetNotFound => 'This root does not occur in the Quran.';

  @override
  String get rootNetFrequent => 'Frequent roots';

  @override
  String get rootNetBack => 'Back';

  @override
  String rootNetVerses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count verses',
      one: 'In 1 verse',
    );
    return '$_temp0';
  }

  @override
  String rootNetShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shared verses',
      one: '1 shared verse',
    );
    return '$_temp0';
  }

  @override
  String get rootNetOpenRoot => 'See verses';

  @override
  String get rootNetWords => 'Words of this root';

  @override
  String get rootNetSource =>
      'Computed from the word analysis of the Quranic Arabic Corpus (lemmas and roots). Ranking: shared verses relative to all verses of both roots. No meanings are added.';

  @override
  String get hifzMapTitle => 'Hifz map';

  @override
  String get hifzMapShort => 'All 604 mushaf pages at a glance';

  @override
  String get hifzMapDesc =>
      'Each box is one page of the Madinah mushaf, ordered by juz. The colour shows what of it is in your hifz plan and what is already consolidated. Tap a page for details.';

  @override
  String hifzMapPages(int done, int total) {
    return '$done of $total pages fully in the plan';
  }

  @override
  String hifzMapAyahs(int ayahs, int strong, String percent) {
    return '$ayahs verses in the plan ($percent % of the Quran), $strong of them consolidated';
  }

  @override
  String get hifzMapNone => 'Not in the plan';

  @override
  String get hifzMapPartly => 'Partly';

  @override
  String get hifzMapLearning => 'Whole page in the plan';

  @override
  String get hifzMapStrong => 'Whole page consolidated';

  @override
  String hifzMapPageLine(int inPlan, int total, int strong) {
    return '$inPlan of $total verses in the plan, $strong consolidated';
  }

  @override
  String get hifzMapSource =>
      'Pages from the Tanzil metadata (Madinah mushaf). “Consolidated” means: last revised correctly with a gap of at least three weeks.';

  @override
  String get plannerTitle => 'Hifz planner';

  @override
  String get plannerShort =>
      'Revisions of the next 30 days and your target date';

  @override
  String get plannerDesc =>
      'See how many revisions are coming up and plan when you will have added a surah or the whole Quran to your plan.';

  @override
  String get plannerForecast => 'Revisions';

  @override
  String plannerToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Due today: $count verses',
      one: 'Due today: 1 verse',
      zero: 'Nothing due today',
    );
    return '$_temp0';
  }

  @override
  String plannerWeek(int week, int peak) {
    return '7 days: $week revisions · at most $peak on one day';
  }

  @override
  String plannerInDays(int days) {
    return 'in $days days';
  }

  @override
  String get plannerForecastNote =>
      'As of today. Every revision moves the next date, so the numbers change as you learn.';

  @override
  String get plannerGoal => 'Goal';

  @override
  String get plannerScope => 'What do you want to memorise?';

  @override
  String get plannerWholeQuran => 'The whole Quran';

  @override
  String plannerPace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count new verses a day',
      one: '1 new verse a day',
    );
    return '$_temp0';
  }

  @override
  String plannerRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count verses not yet in the plan',
      one: '1 verse not yet in the plan',
    );
    return '$_temp0';
  }

  @override
  String plannerFinish(String date, int days) {
    return 'Done on $date (in $days days)';
  }

  @override
  String get plannerDone => 'All of it is already in your plan.';

  @override
  String plannerByMonths(int months, int perDay) {
    return 'In $months months: $perDay/day';
  }

  @override
  String get plannerNote =>
      'Plain arithmetic on your plan on this device. You add new verses in the hifz section as usual.';

  @override
  String get coverageTitle => 'Vocabulary coverage';

  @override
  String get coverageShort =>
      'How much of the Quran’s vocabulary you are learning';

  @override
  String get coverageDesc =>
      'Many words occur very often in the Quran. See which share of all content words (nouns and verbs) your learning words make up and which words help you most next.';

  @override
  String coverageLearning(String percent) {
    return 'Your learning words: $percent % of all content words in the Quran';
  }

  @override
  String coverageStrong(String percent) {
    return 'Of these consolidated: $percent %';
  }

  @override
  String coverageDeck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count words in your vocabulary',
      one: '1 word in your vocabulary',
    );
    return '$_temp0';
  }

  @override
  String get coverageMilestones => 'Milestones';

  @override
  String coverageNeeded(int count, int percent) {
    return 'The $count most frequent words make up $percent %';
  }

  @override
  String get coverageNext => 'Worth learning next';

  @override
  String coverageGain(String percent) {
    return 'Together these ten words add another $percent %.';
  }

  @override
  String coverageWordLine(int count, String root) {
    return '$count× in the Quran · root $root';
  }

  @override
  String coverageAddAll(int count) {
    return 'Add all $count to my vocabulary';
  }

  @override
  String get coverageAll => 'All content words are already in your vocabulary.';

  @override
  String coverageSource(int total, int content) {
    return 'Counted from the word analysis of the Quranic Arabic Corpus: $total words in total, $content of them content words with a root. Particles are not counted.';
  }

  @override
  String get guideTitle => 'Learn the prayer, animated';

  @override
  String get guideShort => 'Every movement with text, meaning and source';

  @override
  String guideFard(int n) {
    return 'Obligatory prayer (fard) · $n rakʿahs';
  }

  @override
  String guideRakah(int n, int total) {
    return 'Rakʿah $n of $total';
  }

  @override
  String guideStepOf(int n, int total) {
    return 'Step $n of $total';
  }

  @override
  String get guideWhatToSay => 'What is said';

  @override
  String get guideFatihaLater => 'Recite al-Fatiha.';

  @override
  String get guideShowFatiha => 'Show al-Fatiha (7 verses)';

  @override
  String get guidePlay => 'Play';

  @override
  String get guidePause => 'Pause';

  @override
  String get guidePrev => 'Previous step';

  @override
  String get guideNext => 'Next step';

  @override
  String get guideRestart => 'Start over';

  @override
  String get guideFigureNote =>
      'The figure shows the sequence from the side, facing the qibla (arrow). Where the schools differ, for example in how the hands are held, see below.';

  @override
  String get guidePoseQiyam => 'Standing (qiyām)';

  @override
  String get guidePoseTakbir => 'Opening takbīr';

  @override
  String get guidePoseFatiha => 'Recitation';

  @override
  String get guidePoseSurah => 'Further verses';

  @override
  String get guidePoseRuku => 'Bowing (rukūʿ)';

  @override
  String get guidePoseItidal => 'Rising (iʿtidāl)';

  @override
  String get guidePoseSujud => 'Prostration (sujūd)';

  @override
  String get guidePoseJalsa => 'Sitting between the prostrations';

  @override
  String get guidePoseTashahhud => 'Sitting with tashahhud';

  @override
  String get guidePoseSalawat => 'Salawat upon the Prophet ﷺ';

  @override
  String get guidePoseTaslimRight => 'Salam to the right';

  @override
  String get guidePoseTaslimLeft => 'Salam to the left';

  @override
  String get guideViewPhoto => 'Photo';

  @override
  String get guideViewDrawing => 'Drawing';

  @override
  String get guidePhotoAi =>
      'Image created with AI. It shows the posture, not a real person.';

  @override
  String get guidePhotoMissing =>
      'There is no suitable photo for this step yet, so you see the drawing.';
}
