// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Albanian (`sq`).
class AppLocalizationsSq extends AppLocalizations {
  AppLocalizationsSq([String locale = 'sq']) : super(locale);

  @override
  String get appSlogan => 'Shoqëruesi yt islam në përditshmëri.';

  @override
  String get navHome => 'Kreu';

  @override
  String get navQuran => 'Kurani';

  @override
  String get navPrayer => 'Namazi';

  @override
  String get navLearn => 'Mëso';

  @override
  String get navProfile => 'Profili';

  @override
  String get greeting => 'Esselamu alejkum';

  @override
  String greetingWithName(String name) {
    return 'Esselamu alejkum, $name';
  }

  @override
  String get greetingSubtitle => 'Allahu e bekoftë ditën tënde.';

  @override
  String get settings => 'Cilësimet';

  @override
  String get nextPrayer => 'Namazi i radhës';

  @override
  String inDuration(String duration) {
    return 'për $duration';
  }

  @override
  String durationHm(int h, int m) {
    return '$h orë $m min';
  }

  @override
  String durationM(int m) {
    return '$m min';
  }

  @override
  String get prayerFajr => 'Sabahu';

  @override
  String get prayerSunrise => 'Lindja e diellit';

  @override
  String get prayerDhuhr => 'Dreka';

  @override
  String get prayerAsr => 'Ikindia';

  @override
  String get prayerMaghrib => 'Akshami';

  @override
  String get prayerIsha => 'Jacia';

  @override
  String get setLocationTitle => 'Cakto vendndodhjen';

  @override
  String get setLocationBody =>
      'Kohët e namazit llogariten për vendndodhjen tënde – automatikisht ose duke zgjedhur qytetin.';

  @override
  String get setLocationAction => 'Zgjidh vendndodhjen';

  @override
  String get quranProgress => 'Përparimi në Kuran';

  @override
  String pageOfTotal(int page, int total) {
    return 'Faqja $page nga $total';
  }

  @override
  String get quranNotStarted =>
      'Fillo leximin – përparimi yt do të shfaqet këtu.';

  @override
  String get continueReading => 'Vazhdo leximin';

  @override
  String get startReading => 'Fillo leximin';

  @override
  String get today => 'Sot';

  @override
  String get ayahOfTheDay => 'Ajeti i ditës';

  @override
  String surahRef(String name, int surah, int ayah) {
    return 'Sureja $name ($surah:$ayah)';
  }

  @override
  String get shortcutTasbih => 'Numëruesi i tesbihut';

  @override
  String get shortcutQuran => 'Lexo Kuranin';

  @override
  String get shortcutPrayerTimes => 'Kohët e namazit';

  @override
  String get shortcutQibla => 'Kibla';

  @override
  String get errorLoading => 'Përmbajtja nuk u ngarkua.';

  @override
  String get prayerSettingsTitle => 'Cilësimet e kohëve të namazit';

  @override
  String get asrHanafi => 'Hanefi';

  @override
  String get asrStandard => 'Standard';

  @override
  String get change => 'Ndrysho';

  @override
  String get previousDay => 'Dita e mëparshme';

  @override
  String get nextDay => 'Dita tjetër';

  @override
  String get prayerTimesNote =>
      'Llogaritur astronomikisht, në dispozicion pa internet. Kohët janë në zonën kohore të këtij pajisjeje.';

  @override
  String get qiblaTitle => 'Drejtimi i Kiblës';

  @override
  String qiblaBearing(String degrees) {
    return '$degrees° nga veriu në drejtim të akrepave të orës';
  }

  @override
  String distanceToKaaba(String km) {
    return '$km km deri te Qabja';
  }

  @override
  String get qiblaHowTo =>
      'Pa sensor busulle: drejto pjesën e sipërme të pajisjes nga veriu; Kibla është në drejtim të shigjetës.';

  @override
  String get currentLocation => 'Vendndodhja aktuale';

  @override
  String get locationErrorService =>
      'Shërbimet e vendndodhjes janë të çaktivizuara.';

  @override
  String get locationErrorDenied => 'Qasja në vendndodhje nuk u lejua.';

  @override
  String get locationErrorDeniedForever =>
      'Qasja u refuzua përgjithmonë. Lejoje te cilësimet e sistemit ose zgjidh një qytet.';

  @override
  String get locationErrorUnavailable => 'Vendndodhja nuk u përcaktua.';

  @override
  String get manualCoordinates => 'Fut koordinatat';

  @override
  String get locationName => 'Emri (opsional)';

  @override
  String get latitude => 'Gjerësia gjeografike';

  @override
  String get longitude => 'Gjatësia gjeografike';

  @override
  String get invalidCoordinates =>
      'Koordinata të pavlefshme (gjerësia −90…90, gjatësia −180…180).';

  @override
  String get cancel => 'Anulo';

  @override
  String get save => 'Ruaj';

  @override
  String get locationTitle => 'Vendndodhja';

  @override
  String get locationPrivacyNote =>
      'Vendndodhja jote ruhet vetëm në këtë pajisje dhe përdoret vetëm për kohët e namazit dhe Kiblën.';

  @override
  String get useCurrentLocation => 'Përdor vendndodhjen aktuale';

  @override
  String get searchCity => 'Kërko qytetin';

  @override
  String get noResults => 'Asnjë rezultat';

  @override
  String get calculationMethod => 'Metoda e llogaritjes';

  @override
  String get calculationMethodNote =>
      'Xhamitë në zonën tënde mund të ndjekin takvimin e tyre. Përdor rregullimet në minuta për t’u përputhur.';

  @override
  String get asrCalculation => 'Llogaritja e ikindisë';

  @override
  String get asrNote =>
      'Standard (Shafi, Maliki, Hanbeli): hija = 1× sendi. Hanefi: hija = 2× sendi (ikindi më vonë).';

  @override
  String get highLatitudeRule => 'Gjerësitë e larta';

  @override
  String get highLatTwilight => 'Këndi i muzgut (rekomandohet)';

  @override
  String get highLatMiddle => 'Mesi i natës';

  @override
  String get highLatSeventh => 'Një e shtata e natës';

  @override
  String get highLatitudeNote =>
      'Në veri (p.sh. Gjermani në verë) dielli mund të mos arrijë këndin për sabahun dhe jacinë. Ky rregull përcakton llogaritjen alternative.';

  @override
  String get adjustments => 'Rregullim manual';

  @override
  String get adjustmentsNote =>
      'Zhvendos kohët deri në ±30 minuta, p.sh. për t’u përputhur me xhaminë tënde.';

  @override
  String get hijriAdjustment => 'Rregullo datën hixhri';

  @override
  String get daysShort => 'd';

  @override
  String get minutesShort => 'min';

  @override
  String get decrease => 'Zvogëlo';

  @override
  String get increase => 'Rrit';

  @override
  String get methodMwl => 'Lidhja Botërore Myslimane';

  @override
  String get methodTurkey => 'Diyaneti (Turqi)';

  @override
  String get methodEgypt => 'Autoriteti egjiptian i matjeve';

  @override
  String get methodKarachi => 'Universiteti i Karaçit';

  @override
  String get methodUmmAlQura => 'Umm el-Kura (Mekë)';

  @override
  String get methodIsna => 'ISNA (Amerika e Veriut)';

  @override
  String get methodMoonsighting => 'Moonsighting Committee';

  @override
  String get methodDubai => 'Dubai';

  @override
  String get methodKuwait => 'Kuvajt';

  @override
  String get methodQatar => 'Katar';

  @override
  String get methodSingapore => 'Singapor (MUIS)';

  @override
  String get surahs => 'Suret';

  @override
  String get juz => 'Xhuz';

  @override
  String get bookmarks => 'Faqerojtësit';

  @override
  String get searchSurah => 'Kërko suren (emri ose numri)';

  @override
  String juzNumber(int n) {
    return 'Xhuzi $n';
  }

  @override
  String startsAt(String surah, String ref) {
    return 'Fillon te $surah $ref';
  }

  @override
  String get noBookmarks => 'Ende asnjë faqerojtës';

  @override
  String get noBookmarksBody =>
      'Gjatë leximit prek ikonën e faqerojtësit te një ajet.';

  @override
  String get meccan => 'mekase';

  @override
  String get medinan => 'medinase';

  @override
  String ayahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ajete',
      one: '1 ajet',
    );
    return '$_temp0';
  }

  @override
  String get readerSettings => 'Cilësimet e leximit';

  @override
  String get previousSurah => 'Sureja e mëparshme';

  @override
  String get nextSurah => 'Sureja tjetër';

  @override
  String get sajda => 'Sexhde';

  @override
  String get addBookmark => 'Shto faqerojtës';

  @override
  String get removeBookmark => 'Hiq faqerojtësin';

  @override
  String get arabicFontSize => 'Madhësia e shkrimit arab';

  @override
  String get showTransliteration => 'Shfaq transliterimin';

  @override
  String get translation => 'Përkthimi';

  @override
  String get translationAuto => 'Si gjuha e aplikacionit';

  @override
  String get translationNone => 'Pa përkthim';

  @override
  String get targetReached => 'Qëllimi u arrit – Allahu e pranoftë.';

  @override
  String get resetCounterTitle => 'Të rivendoset numëruesi?';

  @override
  String get resetCounterBody =>
      'Seanca aktuale ruhet në histori dhe numëruesi kthehet në 0.';

  @override
  String get reset => 'Rivendos';

  @override
  String get target => 'Qëllimi';

  @override
  String get noTarget => 'Pa qëllim';

  @override
  String get customTarget => 'Qëllim i personalizuar';

  @override
  String targetValue(int n) {
    return 'Qëllimi: $n';
  }

  @override
  String get tasbihTitle => 'Tesbih';

  @override
  String tasbihTapLabel(int count) {
    return 'Numëro, aktualisht $count';
  }

  @override
  String get vibration => 'Dridhje';

  @override
  String get last7Days => '7 ditët e fundit';

  @override
  String get sessionHistory => 'Historia';

  @override
  String get clear => 'Pastro';

  @override
  String get noSessions => 'Ende asnjë seancë e përfunduar.';

  @override
  String get tasbihSourceNote =>
      'Pas çdo namazi nga 33× Subhanallah, Elhamdulilah dhe Allahu ekber – transmetuar ndër të tjera në Sahih Muslim 597.';

  @override
  String get dhikrSubhanallah => 'I lartësuar është Allahu.';

  @override
  String get dhikrAlhamdulillah => 'Falënderimi i takon Allahut.';

  @override
  String get dhikrAllahuakbar => 'Allahu është më i Madhi.';

  @override
  String get dhikrLailahaillallah => 'Nuk ka zot tjetër përveç Allahut.';

  @override
  String get dhikrAstaghfirullah => 'Kërkoj falje nga Allahu.';

  @override
  String get dhikrSubhanallahWabihamdihi =>
      'I lartësuar është Allahu dhe falënderimi i takon Atij.';

  @override
  String get dhikrLahawla => 'Nuk ka fuqi e as forcë përveçse me Allahun.';

  @override
  String get dhikrSalawat => 'O Allah, bekoje Muhamedin.';

  @override
  String get available => 'Në dispozicion';

  @override
  String get inPreparation => 'Në përgatitje';

  @override
  String get inPreparationNote =>
      'Këto module po ndërtohen me burime të verifikuara dhe do të shfaqen kur të jenë gati.';

  @override
  String phase(int n) {
    return 'Faza $n';
  }

  @override
  String get moduleWudu => 'Abdesti';

  @override
  String get moduleLearnPrayer => 'Mëso të falesh';

  @override
  String get moduleDuas => 'Duatë dhe dhikri';

  @override
  String get moduleIslamBasics => 'Mëso Islamin';

  @override
  String get moduleRamadan => 'Qendra e Ramazanit';

  @override
  String get moduleChildren => 'Modaliteti për fëmijë';

  @override
  String get moduleAi => 'SIRAJ AI';

  @override
  String get themeNatural => 'Natyral';

  @override
  String get themeNight => 'Nata';

  @override
  String get themeHeritage => 'Trashëgimi';

  @override
  String get themeNaturalDesc =>
      'Fildish, jeshile sherebele dhe terrakota – i çelët dhe i qetë.';

  @override
  String get themeNightDesc =>
      'Blu e errët, lavandë dhe argjend – i rehatshëm për lexim natën.';

  @override
  String get themeHeritageDesc =>
      'Rërë, ulliri, kafe dheu dhe ar i zbehtë – tradicional.';

  @override
  String get appearance => 'Pamja';

  @override
  String get autoTheme => 'Ndërrimi automatik';

  @override
  String get autoThemeOff => 'Joaktiv';

  @override
  String get autoThemeSystem => 'Sipas sistemit';

  @override
  String get autoThemeSystemDesc =>
      'Pamja e natës kur pajisja është në modalitet të errët.';

  @override
  String get autoThemePrayer => 'Sipas kohëve të namazit';

  @override
  String get autoThemePrayerDesc =>
      'Pamja e natës nga akshami deri në lindjen e diellit.';

  @override
  String get autoThemePrayerNeedsLocation =>
      'Kërkon një vendndodhje për kohët e namazit.';

  @override
  String get autoThemeNote =>
      'Jashtë kohës së natës mbetet aktive pamja që ke zgjedhur.';

  @override
  String get yourName => 'Emri yt';

  @override
  String get yourNameHint => 'Si të të përshëndesim?';

  @override
  String get addYourName => 'Shto emrin';

  @override
  String get localProfileNote => 'Ruajtur lokalisht në këtë pajisje';

  @override
  String get cloudAccountNotConnected =>
      'Llogaria në cloud dhe sinkronizimi: backend-i Supabase ende nuk është lidhur (faza 8). Deri atëherë të gjitha të dhënat mbeten në këtë pajisje.';

  @override
  String get language => 'Gjuha';

  @override
  String get systemLanguage => 'Gjuha e pajisjes';

  @override
  String get notSet => 'E pacaktuar';

  @override
  String get customizeHome => 'Përshtat kreun';

  @override
  String get privacyAndData => 'Privatësia dhe të dhënat';

  @override
  String get privacySubtitle => 'Eksporto dhe fshi të dhënat';

  @override
  String get sourcesTitle => 'Burimet dhe licencat';

  @override
  String get sourcesSubtitle => 'Prejardhja e gjithë përmbajtjes fetare';

  @override
  String get hijriAndGregorian => 'Data hixhri dhe gregoriane';

  @override
  String get shortcuts => 'Shkurtore';

  @override
  String get exportData => 'Eksporto të dhënat';

  @override
  String get exportDataDesc => 'Të gjitha të dhënat si JSON (GDPR neni 20)';

  @override
  String get deleteAllData => 'Fshi të gjitha të dhënat';

  @override
  String get deleteAllDataDesc =>
      'Heq të gjitha të dhënat e SIRAJ nga kjo pajisje (GDPR neni 17)';

  @override
  String get deleteAllDataBody =>
      'Emri, vendndodhja, cilësimet, faqerojtësit, përparimi dhe historia e tesbihut do të fshihen përgjithmonë.';

  @override
  String get delete => 'Fshi';

  @override
  String get dataDeleted => 'Të gjitha të dhënat u fshinë.';

  @override
  String get close => 'Mbyll';

  @override
  String get copy => 'Kopjo';

  @override
  String get copied => 'U kopjua';

  @override
  String get privacyLocalTitle => 'Të dhënat e tua mbeten në pajisjen tënde';

  @override
  String get privacyLocalBody =>
      'SIRAJ i ruan emrin, cilësimet, vendndodhjen, përparimin, faqerojtësit dhe statistikat e tesbihut vetëm lokalisht. Nuk ka gjurmim as reklama. Aktiviteti yt fetar nuk shfaqet kurrë publikisht.';

  @override
  String get sourcesIntro =>
      'SIRAJ shfaq përmbajtje fetare vetëm nga burime të gjurmueshme. Teksti i Kuranit nuk krijohet e as ndryshohet kurrë nga AI.';

  @override
  String get quranText => 'Teksti i Kuranit dhe përkthimet';

  @override
  String get transliteration => 'Transliterimi';

  @override
  String get quranIntegrityNote =>
      'Të gjithë skedarët e Kuranit janë të vulosur me SHA-256; testet automatike parandalojnë çdo ndryshim.';

  @override
  String get otherSources => 'Burime të tjera';

  @override
  String get prayerTimes => 'Kohët e namazit';

  @override
  String get hijriCalendar => 'Kalendari hixhri';

  @override
  String get religiousDisclaimer =>
      'Përkthimet përcjellin kuptimin dhe nuk zëvendësojnë tekstin origjinal arab. Për çështje dispozitash fetare drejtohu te dijetarët e kualifikuar.';

  @override
  String get addFavorite => 'Shto te të preferuarat';

  @override
  String get removeFavorite => 'Hiq nga të preferuarat';

  @override
  String get favorites => 'Të preferuarat';

  @override
  String get noFavorites => 'Ende pa të preferuara';

  @override
  String get noFavoritesBody => 'Prek zemrën te një lutje për ta ruajtur këtu.';

  @override
  String get duasTitle => 'Lutjet & dhikri';

  @override
  String duaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lutje',
      one: '1 lutje',
    );
    return '$_temp0';
  }

  @override
  String repeatCounter(int count, int total) {
    return '$count / $total';
  }

  @override
  String get resetCounter => 'Rivendos numëruesin';

  @override
  String get meaningDraft =>
      'Kuptimi (përshtatje e SIRAJ, në pritje të shqyrtimit)';

  @override
  String get hadithEnglishSource =>
      'Përkthimi i hadithit (anglisht, nga burimi)';

  @override
  String hadithBookRef(int book, int hadith) {
    return 'Libri $book, hadithi $hadith';
  }

  @override
  String get hadithSourceNote =>
      'Teksti arab dhe përkthimi anglisht të pandryshuara nga hadith-api (domen publik).';

  @override
  String get reviewPending => 'Në pritje të shqyrtimit nga dijetarët';

  @override
  String get reviewPendingBody =>
      'Shpjegimet, transliterimet dhe përshtatjet e kuptimit janë nga ekipi SIRAJ dhe po shqyrtohen ende nga dijetarë të kualifikuar. Tekstet e Kuranit dhe të hadithit janë të pandryshuara nga burimet.';

  @override
  String get contentFallbackNote => 'Ky tekst nuk është ende në gjuhën tënde.';

  @override
  String get contentLoadError => 'Përmbajtja nuk u ngarkua';

  @override
  String get contentReviewFooter =>
      'E gjithë përmbajtja mësimore citon burimet. Shpjegimet e ekipit SIRAJ shënohen deri në shqyrtim.';

  @override
  String get openInQuran => 'Hape në Kuran';

  @override
  String get beginnerMode => 'Mënyra për fillestarë';

  @override
  String get beginnerModeDesc =>
      'Shfaq transliterimin dhe kuptimin nën tekstin arab';

  @override
  String get steps => 'Hapat';

  @override
  String stepsDone(int done, int total) {
    return '$done nga $total';
  }

  @override
  String markStepDone(int n) {
    return 'Hapi $n u krye';
  }

  @override
  String get madhabDifferences => 'Dallimet mes medhhebeve';

  @override
  String get madhabNote =>
      'Të gjitha mendimet e përmendura janë qëndrime të pranuara. Ndiq medhhebin e bashkësisë tënde ose pyet një dijetar.';

  @override
  String get postureIllustration => 'Ilustrim i qëndrimit në namaz';

  @override
  String get sectionSalah => 'Mëso të falesh';

  @override
  String get sectionBasics => 'Bazat e Islamit';

  @override
  String get nawawiTitle => '40 hadithet e Neveviut';

  @override
  String get nawawiIntro =>
      'Përmbledhja e plotë e imam Neveviut – teksti arab dhe përkthimi anglisht të pandryshuara.';

  @override
  String get prophetsTitle => 'Pejgamberët në Kuran';

  @override
  String get prophetsIntro =>
      '25 pejgamberët e përmendur me emër në Kuran. Prek një emër për të lexuar një ajet që e përmend.';

  @override
  String get ramadanCenter => 'Qendra e Ramazanit';

  @override
  String ramadanDayOf(int day, int total) {
    return 'Dita $day nga $total';
  }

  @override
  String ramadanStartsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Fillon pas $days ditësh',
      one: 'Fillon pas 1 dite',
      zero: 'Fillon sonte',
    );
    return '$_temp0';
  }

  @override
  String eidAlFitrOn(String date) {
    return 'Fitër Bajrami: $date';
  }

  @override
  String get ramadanDateNote =>
      'Llogaritur sipas Umm al-Qura. Fillimi sipas shikimit të hënës mund të ndryshojë një ditë – rregullohet te Namazi → Cilësimet.';

  @override
  String get ramadanNeedsLocation =>
      'Cakto vendndodhjen për të parë kohët e syfyrit dhe iftarit';

  @override
  String get suhoorEnds => 'Syfyri mbaron (Sabahu)';

  @override
  String get iftar => 'Iftari (Akshami)';

  @override
  String get suhoorShort => 'Syfyri';

  @override
  String get iftarShort => 'Iftari';

  @override
  String get fastingTracker => 'Ndjekësi i agjërimit';

  @override
  String get fastsKept => 'agjëruar';

  @override
  String get fastsMissed => 'lënë';

  @override
  String get qadaOutstanding => 'për t’u kompensuar';

  @override
  String qadaMadeUp(int count) {
    return 'Kompensuar: $count';
  }

  @override
  String get qadaAdd => '+1 kompensuar';

  @override
  String get undo => 'Zhbëj';

  @override
  String get fastStatusFasted => 'Agjërova';

  @override
  String get fastStatusMissed => 'E lashë';

  @override
  String get fastStatusExcused => 'I përjashtuar (sëmundje, udhëtim …)';

  @override
  String get quranPlan => 'Plani i Kuranit: 30 xhuze';

  @override
  String quranPlanDesc(int count) {
    return 'Një xhuz në ditë – $count nga 30 të lexuara';
  }

  @override
  String get readNextJuz => 'Lexo xhuzin e radhës';

  @override
  String get dailyGoals => 'Qëllimet ditore';

  @override
  String get addGoal => 'Shto qëllim';

  @override
  String get goalHint => 'p.sh. falja e teravisë';

  @override
  String get noGoals =>
      'Krijo qëllimet e tua ditore – të dukshme vetëm për ty.';

  @override
  String get ramadanDuas => 'Lutje në Ramazan';

  @override
  String get lessonFasting => 'Agjërimi – bazat';

  @override
  String get eidInfo => 'Bajrami & zekati i fitrit';

  @override
  String get privateDataNote =>
      'Të dhënat e agjërimit dhe qëllimeve mbeten private në këtë pajisje.';

  @override
  String get zakatCalculator => 'Llogaritësi i zekatit';

  @override
  String get zakatIntro =>
      'Llogarit 2,5% të pasurisë që ka arritur nisabin për një vit hënor. Të dhënat nuk ruhen.';

  @override
  String get zakatPrices => 'Çmimet aktuale (monedha jote)';

  @override
  String get zakatGoldPrice => 'Çmimi i arit për gram';

  @override
  String get zakatSilverPrice => 'Çmimi i argjendit për gram';

  @override
  String get zakatAssets => 'Pasuria';

  @override
  String get zakatCash => 'Para në dorë & llogari';

  @override
  String get zakatGoldGrams => 'Ari';

  @override
  String get zakatSilverGrams => 'Argjendi';

  @override
  String get zakatTrade => 'Mallra tregtare';

  @override
  String get zakatReceivables => 'Borxhe të sigurta për t’u marrë';

  @override
  String get zakatDebts => 'Borxhe për t’u paguar';

  @override
  String get nisabGold => 'Nisabi i arit (85 g)';

  @override
  String get nisabSilver => 'Nisabi i argjendit (595 g)';

  @override
  String get nisabGoldValue => 'Nisabi (ar)';

  @override
  String get nisabSilverValue => 'Nisabi (argjend)';

  @override
  String get zakatNetAssets => 'Pasuria neto e zekatueshme';

  @override
  String get zakatDue => 'Zekati (2,5%)';

  @override
  String get zakatNotDue => 'Nisabi nuk është arritur – nuk ka zekat.';

  @override
  String get zakatEnterPrice => 'Fut çmimin aktual të metalit të zgjedhur.';

  @override
  String get zakatDisclaimer =>
      'Mjet orientues. Për raste të veçanta (biznese, pensione, prona) pyet një dijetar.';

  @override
  String get zakatLearnMore => 'Më shumë për zekatin';

  @override
  String get kidsAlphabet => 'Alfabeti arab';

  @override
  String get kidsSurahs => 'Sure të shkurtra';

  @override
  String get kidsDuas => 'Lutje të vogla';

  @override
  String get kidsQuiz => 'Kuiz';

  @override
  String kidsLearnedOf(int done, int total) {
    return '$done nga $total të mësuara';
  }

  @override
  String kidsBestScore(int score) {
    return 'Rezultati më i mirë: $score';
  }

  @override
  String kidsStars(int count) {
    return 'Ke mbledhur $count yje!';
  }

  @override
  String get kidsEnterDesc => 'Ndërfaqe për fëmijë me PIN prindëror';

  @override
  String get kidsExit => 'Dil nga mënyra për fëmijë';

  @override
  String get kidsLearned => 'E mësova!';

  @override
  String get kidsMarkLearned => 'E di!';

  @override
  String kidsStatsParents(int count, int best) {
    return 'Kuize të luajtura: $count · Më i miri: $best';
  }

  @override
  String get letterForms => 'Format: veçmas · fillim · mes · fund';

  @override
  String get letterFormsLegend => 'nga e djathta në të majtë';

  @override
  String get quizWhichLetter => 'Si quhet kjo shkronjë?';

  @override
  String get quizWhichProphet => 'Cili pejgamber është ky?';

  @override
  String quizAyahCount(String surah) {
    return 'Sa ajete ka sureja $surah?';
  }

  @override
  String quizResult(int score, int total) {
    return '$score nga $total të sakta!';
  }

  @override
  String get quizAgain => 'Luaj përsëri';

  @override
  String get next => 'Vazhdo';

  @override
  String get ok => 'OK';

  @override
  String get parentControls => 'Kontrolli prindëror';

  @override
  String get parentControlsDesc =>
      'Me PIN vetëm prindërit mund të dalin nga mënyra për fëmijë. PIN-i ruhet vetëm i koduar në këtë pajisje.';

  @override
  String get parentPin => 'PIN prindëror';

  @override
  String get pinHint => '4–6 shifra';

  @override
  String get newPin => 'PIN i ri';

  @override
  String get setPin => 'Vendos PIN';

  @override
  String get changePin => 'Ndrysho PIN-in';

  @override
  String get removePin => 'Hiq PIN-in';

  @override
  String get pinInvalid => 'PIN-i duhet të ketë 4–6 shifra.';

  @override
  String get pinSaved => 'PIN-i u ruajt';

  @override
  String get wrongPin => 'PIN i gabuar';

  @override
  String get resetKidsProgress => 'Rivendos përparimin e fëmijës';

  @override
  String get aiIntro =>
      'SIRAJ AI përgjigjet vetëm me pjesë nga baza e njohurive të SIRAJ (Kuran, hadith, mësime) dhe gjithmonë citon burimin. Tekstet e Kuranit dhe të hadithit janë të pandryshuara nga burimet; shpjegimet e ekipit SIRAJ shënohen deri në shqyrtimin nga dijetarët. Nuk krijon deklarata fetare të veta dhe nuk zëvendëson fetvanë. Pyetjet e tua nuk ruhen.';

  @override
  String get aiHint => 'Bëj një pyetje, p.sh. “Si merret abdesti?”';

  @override
  String get aiLoading => 'Po ngarkohet baza e njohurive …';

  @override
  String get aiAsk => 'Pyet';

  @override
  String get aiSample1 => 'Abdesti';

  @override
  String get aiSample2 => 'Agjërimi i Ramazanit';

  @override
  String get aiSample3 => 'Lutja para gjumit';

  @override
  String get aiNoAnswer =>
      'Nuk gjej një pjesë të besueshme për këtë në bazën e njohurive të SIRAJ. Nuk do të shpik asgjë – pyet një dijetar ose riformuloje pyetjen.';

  @override
  String get aiFoundSources => 'Pjesë përkatëse me burimet e tyre:';

  @override
  String get aiDifferences =>
      'Për këtë temë ka mendime të ndryshme të medhhebeve – shih mësimin.';

  @override
  String get aiDisclaimer =>
      'Nuk është fetva. Për pyetje personale drejtohu te një dijetar.';

  @override
  String get qiblaAligned => 'Je i drejtuar nga Kibla';

  @override
  String qiblaTurn(int degrees, String direction) {
    return 'Kthehu $degrees° $direction';
  }

  @override
  String get directionLeft => 'majtas';

  @override
  String get directionRight => 'djathtas';

  @override
  String get compassUnavailable =>
      'Kjo pajisje nuk ka sensor busulle. Drejtimi shfaqet si kënd nga veriu.';

  @override
  String get compassCalibrate =>
      'Busulla e pasaktë: lëvize pajisjen disa herë në formë tetësheje dhe largoju metaleve dhe magneteve.';

  @override
  String get compassHowTo =>
      'Mbaje pajisjen të sheshtë. Kthehu derisa shigjeta të tregojë shenjën lart. Busulla tregon veriun magnetik; ndryshimi në Evropën qendrore është vetëm pak gradë.';

  @override
  String get notificationsTitle => 'Njoftimet e namazit';

  @override
  String get notificationsEnable => 'Aktivizo njoftimet';

  @override
  String get notificationsEnableDesc =>
      'Planifikohen në pajisje për 7 ditët e ardhshme – pa server.';

  @override
  String get notificationsDenied =>
      'Njoftimet nuk u lejuan. Mund t’i aktivizosh te cilësimet e sistemit.';

  @override
  String get notificationsUnsupported =>
      'Njoftimet janë të disponueshme në aplikacionin Android dhe iOS, jo në shfletues.';

  @override
  String get notificationsNote =>
      'Përdoret tingulli i sistemit. Tingulli i ezanit do të shtohet kur të ketë një regjistrim të licencuar. Kohët ndjekin cilësimet e llogaritjes.';

  @override
  String get reminderNone => 'Vetëm në kohën e namazit';

  @override
  String reminderBefore(int minutes) {
    return 'Edhe $minutes min më parë';
  }

  @override
  String get soundOn => 'Tingulli aktiv';

  @override
  String get soundOff => 'Pa zë';

  @override
  String notifPrayerBody(String prayer, String place) {
    return 'Koha për $prayer në $place';
  }

  @override
  String notifReminderBody(String prayer, int minutes) {
    return '$prayer pas $minutes minutash';
  }

  @override
  String get playSurah => 'Luaj recitimin';

  @override
  String get playFromHere => 'Luaj nga këtu';

  @override
  String get recitation => 'Recitimi (audio)';

  @override
  String get playbackSpeed => 'Shpejtësia';

  @override
  String get repeatAyah => 'Përsërit çdo ajet';

  @override
  String get audioSourceNote =>
      'Audio transmetohet nga EveryAyah.com (kërkon internet) dhe vazhdon në sfond.';

  @override
  String get audioError => 'Audio nuk u ngarkua – kontrollo internetin.';

  @override
  String get play => 'Luaj';

  @override
  String get pause => 'Pauzë';

  @override
  String get stop => 'Ndalo';

  @override
  String get saved => 'Të ruajtura';

  @override
  String get fullTextSearch => 'Kërkim në tekst';

  @override
  String get fullTextSearchHint => 'Fjalë, arabisht ose p.sh. 2:255';

  @override
  String get fullTextSearchDesc =>
      'Kërkon në tekstin arab (pa zanore), përkthim dhe transliterim. Të paktën 3 shkronja.';

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count rezultate',
      one: '1 rezultat',
      zero: 'Asnjë rezultat',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteAyahs => 'Shëno ajetet me zemër për t’i mbledhur këtu.';

  @override
  String get accountTitle => 'Llogaria & sinkronizimi';

  @override
  String get accountNotConfigured =>
      'Ky version i aplikacionit është ndërtuar pa backend cloud, prandaj hyrja dhe sinkronizimi nuk janë të disponueshme – të gjitha të dhënat mbeten në këtë pajisje. Eksporti dhe fshirja janë te „Privatësia & të dhënat“.';

  @override
  String get accountSignedOutBody =>
      'Me një llogari mund të sinkronizosh shënuesit, të preferuarat, historikun e tesbihut dhe cilësimet mes pajisjeve. Pa llogari SIRAJ punon plotësisht offline.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Fjalëkalimi';

  @override
  String get signIn => 'Hyr';

  @override
  String get signUp => 'Krijo llogari';

  @override
  String get signOut => 'Dil';

  @override
  String get invalidEmail => 'Shkruaj një adresë email të vlefshme';

  @override
  String get passwordTooShort => 'Të paktën 8 karaktere';

  @override
  String get signUpConfirm =>
      'Pothuajse gati: konfirmo adresën email përmes lidhjes që të dërguam, pastaj hyr.';

  @override
  String signedInAs(String email) {
    return 'I identifikuar si $email';
  }

  @override
  String get syncNow => 'Sinkronizo tani';

  @override
  String syncDone(int bookmarks, int favorites, int tasbih) {
    return 'U sinkronizua: $bookmarks shënues, $favorites të preferuara, $tasbih regjistrime tesbihu';
  }

  @override
  String actionFailed(String error) {
    return 'Dështoi: $error';
  }

  @override
  String get syncScopeNote =>
      'Sinkronizohen: shënuesit, progresi i leximit, të preferuarat (ajete & lutje), historiku i tesbihut, cilësimet e namazit dhe të aplikacionit. Vendndodhja rrumbullakohet në rreth 100 m. Ditari i Ramazanit, progresi i mësimit dhe modaliteti për fëmijë mbeten në pajisje.';

  @override
  String get exportCloudData => 'Eksporto të dhënat e cloud';

  @override
  String get deleteAccount => 'Fshi llogarinë';

  @override
  String get deleteAccountBody =>
      'Llogaria jote dhe të gjitha të dhënat në cloud do të fshihen përgjithmonë. Të dhënat në këtë pajisje mbeten (mund t’i fshish te „Privatësia & të dhënat“).';

  @override
  String get accountDeleted => 'Llogaria u fshi';

  @override
  String get accountOffline => 'Vetëm në këtë pajisje';

  @override
  String get accountSignedOut => 'Jo i identifikuar';

  @override
  String get readingProgress => 'Progresi i leximit';

  @override
  String get yourReadingProgress => 'Progresi yt i leximit';

  @override
  String juzOfTotal(int juz) {
    return 'Xhuzi $juz nga 30';
  }

  @override
  String get duasSubtitle => 'Lutje dhe dhikr të përditshëm';

  @override
  String get islamicCalendar => 'Kalendari islam';

  @override
  String importantDays(int year) {
    return 'Ditë të rëndësishme $year H';
  }

  @override
  String get islamicNewYear => 'Viti i Ri Islam (1 Muharrem)';

  @override
  String get dayOfAshura => 'Ashura (10 Muharrem)';

  @override
  String get ramadanBegins => 'Fillimi i Ramazanit (1 Ramazan)';

  @override
  String get eidAlFitr => 'Fitër Bajrami (1 Sheval)';

  @override
  String get dayOfArafah => 'Dita e Arafatit (9 Dhul Hixhe)';

  @override
  String get eidAlAdha => 'Kurban Bajrami (10 Dhul Hixhe)';

  @override
  String get shareAyah => 'Ndaj ajetin';

  @override
  String get shareAsImage => 'Ndaj si foto';

  @override
  String get shareAsText => 'Ndaj si tekst';

  @override
  String get backgroundColor => 'Ngjyra e sfondit';

  @override
  String get bgEmerald => 'Smerald';

  @override
  String get bgNight => 'Blu nate';

  @override
  String get bgViolet => 'Vjollcë';

  @override
  String get bgOlive => 'Ulli';

  @override
  String get bgTerracotta => 'Terrakota';

  @override
  String get bgSand => 'Rërë';

  @override
  String get bgCream => 'Krem';

  @override
  String get bgBlack => 'E zezë';

  @override
  String get ayahTools => 'Më shumë për këtë ajet';

  @override
  String ayahToolsTitle(String key) {
    return 'Ajeti $key';
  }

  @override
  String get personalNote => 'Shënim personal';

  @override
  String get notePrivateHint =>
      'Ruhet vetëm në këtë pajisje. Nuk ndahet e as sinkronizohet kurrë; përfshihet në eksportin e të dhënave.';

  @override
  String get noteHint => 'Mendimet e tua për këtë ajet …';

  @override
  String get noteSaved => 'U ruajt';

  @override
  String get myNotes => 'Shënimet e mia';

  @override
  String get compareTranslations => 'Përkthimet';

  @override
  String get similarVerses => 'Ajete të ngjashme';

  @override
  String get similarVersesNone => 'Nuk ka ajet pothuajse të njëjtë me këtë.';

  @override
  String get similarVersesNote =>
      'Gjetur automatikisht në tekstin e verifikuar të Kuranit. Fjalët që ndryshojnë janë shënuar – e dobishme për hifz.';

  @override
  String get openVerse => 'Hap';

  @override
  String get hifzTitle => 'Hifz – mësimi përmendsh';

  @override
  String get hifzIntro =>
      'Zgjidh ajetet që po i mëson përmendsh. SIRAJ planifikon përsëritjet, e përsërit recitimin dhe të teston – gjithçka në pajisjen tënde.';

  @override
  String get hifzCardEmpty => 'Krijo një plan për mësimin përmendsh';

  @override
  String get hifzEmpty => 'Shto fillimisht një pjesë që po e mëson përmendsh.';

  @override
  String get hifzAdd => 'Shto pjesë';

  @override
  String get hifzRanges => 'Pjesët e mia';

  @override
  String get hifzSurah => 'Sureja';

  @override
  String get hifzFrom => 'Nga ajeti';

  @override
  String get hifzTo => 'Deri te ajeti';

  @override
  String get hifzInvalidRange =>
      'Ju lutem vendosni një varg të vlefshëm ajetesh.';

  @override
  String hifzDue(int count) {
    return 'Për sot: $count ajete';
  }

  @override
  String get hifzNothingDue => 'Sot nuk ka përsëritje.';

  @override
  String get hifzStartReview => 'Përsërit';

  @override
  String get hifzStartTest => 'Test';

  @override
  String hifzStrong(int strong, int total) {
    return '$strong nga $total ajete të përforcuara';
  }

  @override
  String get hifzListen => 'Dëgjo (3× për ajet)';

  @override
  String get hifzRemove => 'Hiq pjesën';

  @override
  String get hifzScheduleNote =>
      'Përsëritja ndjek parimin e përsëritjes së shpërndarë: ajetet që i di mirë vijnë më rrallë, të dobëtat më shpesh. Një ajet konsiderohet i përforcuar kur i reziston një pauze tre-javore.';

  @override
  String get hifzRecallPrompt => 'Recitoje ajetin përmendsh, pastaj zbuloje.';

  @override
  String get hifzPrevious => 'Ajeti i mëparshëm';

  @override
  String get hifzSurahStart => 'Fillimi i sures';

  @override
  String get hifzReveal => 'Zbulo';

  @override
  String get recallAgain => 'Përsëri';

  @override
  String get recallHard => 'E vështirë';

  @override
  String get recallGood => 'Mirë';

  @override
  String get recallEasy => 'Lehtë';

  @override
  String hifzSessionDone(int count) {
    return 'U krye – $count përsëritje sot.';
  }

  @override
  String get hifzQuestionNext => 'Cili ajet vjen më pas?';

  @override
  String get hifzQuestionSurah => 'Nga cila sure është ky ajet?';

  @override
  String get hifzQuestionWord => 'Cila fjalë mungon?';

  @override
  String get hifzCorrect => 'Saktë!';

  @override
  String get hifzWrong => 'Jo plotësisht – përgjigjja e saktë është shënuar.';

  @override
  String hifzScore(int score, int total) {
    return 'Rezultati: $score nga $total';
  }

  @override
  String get quizRestart => 'Test i ri';

  @override
  String get tomorrow => 'Nesër';

  @override
  String get sunset => 'perëndimi i diellit';

  @override
  String get endWarningOff => 'Pa paralajmërim para mbarimit të kohës';

  @override
  String endWarningBefore(int minutes, String end) {
    return 'Paralajmëro $minutes min para mbarimit ($end)';
  }

  @override
  String notifEndBody(String prayer, String time) {
    return 'Koha e $prayer mbaron në $time. Nëse nuk je falur ende, tani është momenti.';
  }

  @override
  String get sunQiblaTitle => 'Gjej Kiblen me diellin';

  @override
  String get sunQiblaDesc =>
      'Pa busull: në këto kohë dielli në vendin tënd është saktësisht në drejtim të Kibles ose saktësisht përballë. Llogaritur nga pozicioni i diellit – pavarësisht busullës së telefonit.';

  @override
  String get sunQiblaNone =>
      'Sot dhe nesër dielli nuk është mjaft lart në drejtim të Kibles në vendin tënd.';

  @override
  String get sunQiblaFacing => 'Kthehu nga dielli – ajo është Kibla.';

  @override
  String get sunQiblaShadow =>
      'Dielli është saktësisht përballë: hija e një shkopi vertikal tregon Kiblen.';

  @override
  String get prayerLogTitle => 'Ditari i namazit';

  @override
  String get prayerLogDesc => 'Shëno privatisht si je falur – me numërues kaza';

  @override
  String get prayerLogPrivacy =>
      'Vetëm për ty: ruhet vetëm në këtë pajisje, nuk ndahet, krahasohet apo vlerësohet kurrë.';

  @override
  String get prayerNotYet => 'Koha nuk ka filluar ende.';

  @override
  String get markJamaah => 'Me xhemat';

  @override
  String get markOnTime => 'Në kohë';

  @override
  String get markLate => 'Më vonë';

  @override
  String get markMissed => 'E humbur';

  @override
  String get prayerLogOverview => 'Përmbledhje';

  @override
  String get last30Days => '30 ditët e fundit';

  @override
  String logSummary(int prayed, int logged, int onTime) {
    return '$prayed nga $logged namaze të shënuara të falura, $onTime prej tyre në kohë';
  }

  @override
  String get logSummaryEmpty => 'Ende asgjë e shënuar.';

  @override
  String get qadaTitle => 'Namazet për t’u kompensuar (kaza)';

  @override
  String prayerQadaOpen(int count) {
    return 'Të mbetura: $count';
  }

  @override
  String get qadaMadeUpOne => '+1 kompensuar';

  @override
  String get qadaUndo => 'Zhbëj';

  @override
  String get qadaEarlier => 'Namaze të humbura më herët';

  @override
  String get qadaEarlierDesc =>
      'Numri i namazeve që duhej t’i kompensoje para SIRAJ. Prek një namaz për ta ndryshuar.';

  @override
  String get qadaNote =>
      'Namazet e shënuara “e humbur” numërohen automatikisht. Prek një namaz për të shënuar ato më të hershme. Për situatën tënde personale pyet një dijetar.';

  @override
  String get calendarNote =>
      'Llogaritur sipas kalendarit Umm al-Qura. Sipas shikimit vendor të hënës mund të ndryshojë një ditë – e rregullueshme te Namazi → Cilësimet.';

  @override
  String get previousMonth => 'Muaji i kaluar';

  @override
  String get nextMonth => 'Muaji tjetër';

  @override
  String get quranName => 'Kurani';

  @override
  String get personalSection => 'Personale';

  @override
  String get edit => 'Ndrysho';

  @override
  String get khatmTitle => 'Plani i hatmes';

  @override
  String get khatmDesc =>
      'Lexo gjithë Kuranin deri në një datë që zgjedh. Pjesa ditore përshtatet vetë kur humb një ditë.';

  @override
  String get khatmCardEmpty =>
      'Vendos një qëllim: lexo gjithë Kuranin deri në një datë';

  @override
  String get khatmStart => 'Fillo planin';

  @override
  String get khatmTargetDate => 'Data e synuar';

  @override
  String get khatmAlreadyRead => 'Lexuar deri në faqen (0 = nga fillimi)';

  @override
  String khatmToday(int from, int to) {
    return 'Sot: faqet $from–$to';
  }

  @override
  String khatmPages(int count) {
    return '$count faqe';
  }

  @override
  String khatmProgress(int done, int days) {
    return '$done nga 604 faqe · edhe $days ditë';
  }

  @override
  String get khatmRead => 'Lexo';

  @override
  String get khatmMarkDone => 'U krye';

  @override
  String get khatmReadUpTo => 'Lexuar deri në faqen …';

  @override
  String get khatmPageField => 'Faqja (1–604)';

  @override
  String get khatmTodayDone => 'Pjesa e sotme u krye';

  @override
  String get khatmOverdue =>
      'Data ka kaluar – faqet e mbetura janë për sot. Mund të zgjedhësh një datë të re.';

  @override
  String get khatmFinished => 'Hatmja u përfundua – Allahu e pranoftë.';

  @override
  String get khatmStop => 'Mbyll planin';

  @override
  String get khatmNewDate => 'Datë e re';

  @override
  String khatmLastRead(int page) {
    return 'E fundit në lexues: faqja $page – përdore';
  }

  @override
  String khatmPerDay(int count) {
    return '≈ $count faqe në ditë';
  }

  @override
  String get khatmUndo => 'Zhbëj shënimin e sotëm';

  @override
  String get hifzHideAlternate => 'Fshih çdo fjalë të dytë';

  @override
  String get hifzHideAlternateDesc =>
      'Ushtrim: kujto fjalët e fshehura, pastaj zbulo gjithë ajetin.';

  @override
  String get journalTitle => 'Ditari i reflektimit';

  @override
  String get journalDesc => 'Mendimet e tua – private, vetëm në këtë pajisje.';

  @override
  String get journalNew => 'Shënim i ri';

  @override
  String get journalEmpty => 'Ende pa shënime.';

  @override
  String get journalPrompt => 'Nxitje: çfarë të thotë ajeti i ditës sot?';

  @override
  String get journalHint => 'Çfarë të preokupon sot?';

  @override
  String get journalLinkAyah => 'Lidhe me ajetin e ditës';

  @override
  String get journalDeleteConfirm => 'Ta fshij këtë shënim?';

  @override
  String get debtsTitle => 'Libri i borxheve';

  @override
  String get debtsDesc =>
      'Shkruaji borxhet, siç urdhëron Kurani në sure 2, ajeti 282. Vetëm në këtë pajisje.';

  @override
  String get debtsReadAyah => 'Lexo ajetin 2:282';

  @override
  String get debtOwedToMe => 'Më detyrohen';

  @override
  String get debtIOwe => 'Unë detyrohem';

  @override
  String get debtAdd => 'Shto shënim';

  @override
  String get debtPerson => 'Personi';

  @override
  String get debtAmount => 'Shuma';

  @override
  String get debtCurrency => 'Monedha';

  @override
  String get debtDate => 'Data';

  @override
  String get debtDue => 'Afati';

  @override
  String get debtNoDue => 'Pa afat';

  @override
  String get debtWitness => 'Dëshmitari (opsional)';

  @override
  String get debtNote => 'Shënim (opsional)';

  @override
  String get debtOpenLabel => 'E hapur';

  @override
  String get debtRepaid => 'E shlyer';

  @override
  String get debtForgiven => 'E falur';

  @override
  String get debtRepay => 'Shëno shlyerje';

  @override
  String get debtForgive => 'Fali';

  @override
  String get debtForgiveNote =>
      'Kurani e quan më të mirë për ty lehtësimin e borxhliut ose faljen e borxhit si sadaka (2:280).';

  @override
  String get debtOverdue => 'I vonuar';

  @override
  String get debtsEmpty => 'Asnjë shënim i hapur.';

  @override
  String debtsOpenTotal(String amount) {
    return 'E hapur: $amount';
  }

  @override
  String debtPaidOf(String paid, String total) {
    return '$paid nga $total të shlyera';
  }

  @override
  String get debtsClosed => 'Të mbyllura';

  @override
  String get debtReopen => 'Rihape';

  @override
  String get invalidAmount => 'Shkruaj një shumë të vlefshme.';

  @override
  String get sadaqahTitle => 'Libri i sadakave';

  @override
  String get sadaqahDesc =>
      'Dhurimet e tua – private, vetëm në këtë pajisje. Të dobishme p.sh. për deklaratën tatimore.';

  @override
  String get sadaqahAdd => 'Shto dhurim';

  @override
  String get sadaqahRecipient => 'Marrësi (opsional)';

  @override
  String get sadaqahReceipt => 'Ka dëftesë dhurimi';

  @override
  String sadaqahYear(int year) {
    return 'Viti $year';
  }

  @override
  String get sadaqahTotal => 'Gjithsej';

  @override
  String get sadaqahWithReceipt => 'Prej tyre me dëftesë';

  @override
  String get sadaqahExport => 'Ndaj vitin si CSV';

  @override
  String get sadaqahEmpty => 'Ende pa dhurime këtë vit.';

  @override
  String get previousYear => 'Viti i kaluar';

  @override
  String get nextYear => 'Viti tjetër';

  @override
  String get icsTitle => 'Kohët e namazit në kalendar';

  @override
  String get icsDesc =>
      'Krijon një skedar kalendari (.ics) me kohët e namazit – p.sh. për t’i bllokuar në kalendarin e punës.';

  @override
  String get icsDays => 'Periudha';

  @override
  String icsDaysValue(int count) {
    return '$count ditë';
  }

  @override
  String get icsDuration => 'Kohëzgjatja për namaz';

  @override
  String icsMinutes(int count) {
    return '$count min';
  }

  @override
  String get icsNeutral => 'Titull neutral “I zënë”';

  @override
  String get icsNeutralDesc => 'Kolegët shohin vetëm që je i zënë.';

  @override
  String get icsBusy => 'I zënë';

  @override
  String get icsShare => 'Ndaj skedarin e kalendarit';

  @override
  String get icsNote =>
      'Kohët ndjekin vendin dhe metodën tënde. Nëse ndryshojnë, krijoje skedarin sërish.';

  @override
  String get hifzSabaq => 'Sabak (i ri)';

  @override
  String get hifzSabqi => 'Sabki (i afërt)';

  @override
  String get hifzManzil => 'Menzil (i ngulitur)';

  @override
  String get hifzSabaqDesc => 'Ajete të reja ende të pambajtura';

  @override
  String get hifzSabqiDesc => 'Ajete të mësuara së fundmi';

  @override
  String get hifzManzilDesc => 'Ajete që mbajtën tri javë';

  @override
  String get hifzGroupsNote =>
      'Tri grupet ndjekin ndarjen klasike të shkollave të hifzit: sabak = mësim i ri, sabki = përsëritje e afërt, menzil = përsëritje e asaj që është ngulitur. Prek një grup për ta përsëritur vetëm atë (në radhë / gjithsej).';

  @override
  String get hifzReminderTitle => 'Kujtues për hifz';

  @override
  String get hifzReminderDesc => 'Vetëm në ditët kur ka ajete për përsëritje';

  @override
  String get hifzReminderTime => 'Ora';

  @override
  String notifHifzBody(int count) {
    return 'Sot ke $count ajete për përsëritje.';
  }

  @override
  String get calendarExport => 'Ditët islame në kalendar (3 vjet)';

  @override
  String get duaMemoTitle => 'Mëso lutjet përmendsh';

  @override
  String get duaMemoEmpty =>
      'Prek ikonën e kapelës te një lutje për ta mësuar.';

  @override
  String get duaMemoHow =>
      'SIRAJ të tregon kuptimin, ti e thua lutjen përmendsh dhe pastaj e zbulon. Lutjet që i di vijnë më rrallë, të dobëtat më shpesh.';

  @override
  String duaMemoDue(int count) {
    return 'Sot në radhë: $count lutje';
  }

  @override
  String get duaMemoAdd => 'Mësoje përmendsh';

  @override
  String get duaMemoRemove => 'Hiqe nga lista e mësimit';

  @override
  String get duaMemoPrompt =>
      'Thuaje përmendsh lutjen me këtë kuptim, pastaj zbuloje.';

  @override
  String get habitsTitle => 'Zakonet';

  @override
  String get habitsDesc =>
      'Zakone të mira për veten – pa seri, pa renditje, vetëm në këtë pajisje.';

  @override
  String get habitsEmpty => 'Ende pa zakone.';

  @override
  String get habitAdd => 'Shto zakon';

  @override
  String get habitName => 'Emri';

  @override
  String habitSummary(int week, int month) {
    return 'Në $week nga 7 ditët e fundit · në $month nga 30 ditët e fundit';
  }

  @override
  String habitDeleteConfirm(String name) {
    return 'Ta fshij “$name” bashkë me historikun?';
  }

  @override
  String get habitsNote =>
      'Qëllimisht pa numërues serish: një ditë e humbur nuk rivendos asgjë.';

  @override
  String get habitSugQuran => 'Lexo Kuran';

  @override
  String get habitSugMorning => 'Dhikri i mëngjesit';

  @override
  String get habitSugEvening => 'Dhikri i mbrëmjes';

  @override
  String get habitSugSadaqah => 'Jep sadaka';

  @override
  String get previous => 'Mëparshmi';

  @override
  String get showMore => 'Shfaq më shumë';

  @override
  String get sourceLabel => 'Burimi';

  @override
  String get sectionQuranStudy => 'Studimi i Kuranit';

  @override
  String get gNoun => 'Emër';

  @override
  String get gVerb => 'Folje';

  @override
  String get gParticle => 'Pjesëz';

  @override
  String get gProperNoun => 'Emër i përveçëm';

  @override
  String get gAdjective => 'Mbiemër';

  @override
  String get gActiveParticiple => 'Pjesore veprore';

  @override
  String get gPassiveParticiple => 'Pjesore pësore';

  @override
  String get gVerbalNoun => 'Emër foljor (masdar)';

  @override
  String get gPronoun => 'Përemër';

  @override
  String get gDemonstrative => 'Dëftor';

  @override
  String get gRelative => 'Përemër lidhor';

  @override
  String get gTimeAdverb => 'Ndajfolje kohe';

  @override
  String get gPlaceAdverb => 'Ndajfolje vendi';

  @override
  String get gInterrogative => 'Pyetës';

  @override
  String get gPerfect => 'E kryer';

  @override
  String get gImperfect => 'E pakryer';

  @override
  String get gImperative => 'Urdhërore';

  @override
  String get gPassive => 'Pësore';

  @override
  String get gPerson1 => 'Veta 1';

  @override
  String get gPerson2 => 'Veta 2';

  @override
  String get gPerson3 => 'Veta 3';

  @override
  String get gMasculine => 'mashkullore';

  @override
  String get gFeminine => 'femërore';

  @override
  String get gSingular => 'njëjës';

  @override
  String get gDual => 'dyjës';

  @override
  String get gPlural => 'shumës';

  @override
  String get gNominative => 'emërore';

  @override
  String get gAccusative => 'kallëzore';

  @override
  String get gGenitive => 'gjinore';

  @override
  String get gDefinite => 'i shquar (me al-)';

  @override
  String get gIndefinite => 'i pashquar';

  @override
  String get gPreposition => 'Parafjalë';

  @override
  String get gConjunction => 'Lidhëz';

  @override
  String get gNegation => 'Mohim';

  @override
  String gVerbForm(String form) {
    return 'Forma $form';
  }

  @override
  String get wordStudyTitle => 'Arabishtja e Kuranit';

  @override
  String get wordStudyShort => 'Fjalë, rrënjë, gramatikë, kartela';

  @override
  String get wordStudyDesc =>
      'Fjalët më të shpeshta të Kuranit me rrënjë, gramatikë dhe çdo ajet ku shfaqen. Shtoji në kartela – përsëriten me intervale në rritje, si te hifzi.';

  @override
  String get wordTitle => 'Fjala';

  @override
  String get wordRoot => 'Rrënja';

  @override
  String get wordLemma => 'Forma bazë';

  @override
  String get wordAll => 'Të gjitha';

  @override
  String get wordCards => 'Kartelat e fjalëve';

  @override
  String get wordQuiz => 'Kuiz fjalësh';

  @override
  String get wordQuizFromDeck => 'Nga kartelat e tua';

  @override
  String get wordQuizFromTop => 'Nga 300 fjalët më të shpeshta';

  @override
  String get wordDeckAdd => 'Shto te kartelat';

  @override
  String get wordDeckRemove => 'Hiq nga kartelat';

  @override
  String get wordDeckEmpty =>
      'Ende asnjë fjalë. Prek ikonën e kartelës te një fjalë.';

  @override
  String get wordDeckEmptyShort => 'Ende bosh';

  @override
  String get wordSearchHint => 'Fjalë arabe ose rrënjë (p.sh. صبر)';

  @override
  String get wordNoResults => 'Nuk u gjet asgjë.';

  @override
  String get wordReviewPrompt =>
      'A e mban mend rrënjën dhe formën? Lexo ajetin, pastaj zbulo.';

  @override
  String get wordQRoot => 'Cilës rrënjë i përket kjo fjalë?';

  @override
  String get wordQPos => 'Çfarë lloj fjale është?';

  @override
  String get wordQVerse =>
      'Në cilin ajet shfaqet kjo fjalë? (përkthime të ajeteve të plota)';

  @override
  String get wordSourceNote =>
      'Rrënjët, format bazë dhe gramatika: Quranic Arabic Corpus (corpus.quran.com, GNU GPL), pa ndryshime.';

  @override
  String get wordNoMeaningNote =>
      'SIRAJ me qëllim nuk tregon kuptime fjalë për fjalë: nuk ka burim të verifikuar. Kuptimi del nga përkthimi i verifikuar i gjithë ajetit.';

  @override
  String wordOccurrences(int count) {
    return '$count× në Kuran';
  }

  @override
  String wordInVerses(int count) {
    return 'në $count ajete';
  }

  @override
  String rootSummary(int lemmas, int verses) {
    return '$lemmas fjalë · në $verses ajete';
  }

  @override
  String get ayahWordsTitle => 'Fjalët e ajetit';

  @override
  String get ayahWordsUnaligned =>
      'Korpusi e ndan këtë ajet pak ndryshe nga teksti i Mus’hafit, prandaj fjalët shfaqen pa përputhje.';

  @override
  String get topicsTitle => 'Temat e Kuranit';

  @override
  String get topicsShort => 'Durimi, mirënjohja, familja …';

  @override
  String get topicsDesc =>
      'Gjej ajete për një temë. Tema përcaktohet nga fjalë arabe (p.sh. durimi = fjalët e rrënjës ص ب ر); ajetet gjenden përmes Quranic Arabic Corpus, jo me dorë.';

  @override
  String get topicsNotRuling =>
      'Nuk është fetva as vendim: një ajet i vetëm nuk është gjykim. Lexo kontekstin dhe një tefsir, dhe pyet një person të kualifikuar.';

  @override
  String get topicsRootSearch => 'Kërko rrënjën tënde';

  @override
  String get topicsRootHint => 'Shkronjat e rrënjës, p.sh. رحم';

  @override
  String topicHow(String roots, int count) {
    return 'Ajete me fjalë të rrënjës $roots: $count ajete. Jo çdo vend e trajton temën gjerësisht.';
  }

  @override
  String get topicStudyWord => 'Mëso këtë fjalë';

  @override
  String get topicPatience => 'Durimi';

  @override
  String get topicGratitude => 'Mirënjohja';

  @override
  String get topicJustice => 'Drejtësia';

  @override
  String get topicForgiveness => 'Falja';

  @override
  String get topicFear => 'Frika dhe pikëllimi';

  @override
  String get topicFamily => 'Familja';

  @override
  String get topicMercy => 'Mëshira';

  @override
  String get topicRepentance => 'Pendimi (teube)';

  @override
  String get topicTrust => 'Mbështetja te Allahu';

  @override
  String get topicTruthfulness => 'Sinqeriteti';

  @override
  String get topicCharity => 'Sadakaja';

  @override
  String get topicRemembrance => 'Përmendja (dhikr)';

  @override
  String get topicPrayer => 'Namazi';

  @override
  String get tafsirTitle => 'Tefsir';

  @override
  String get tafsirCompare => 'Hap krahasimin e tefsireve';

  @override
  String get tafsirChoose => 'Botime krah për krah';

  @override
  String get tafsirNoOwnLanguage =>
      'Për gjuhën tënde nuk ka tefsir të verifikuar; shfaqen gjuhët e disponueshme.';

  @override
  String get tafsirNone => 'Ky botim nuk ka shënim për këtë ajet.';

  @override
  String tafsirGrouped(String key) {
    return 'Shënim i përbashkët nga ajeti $key';
  }

  @override
  String get tafsirNote =>
      'Tekstet citohen fjalë për fjalë dhe plotësisht, me vepër dhe autor. SIRAJ nuk përmbledh, nuk vlerëson dhe nuk krijon interpretim.';

  @override
  String get tafsirSourceLine =>
      'Burimi: quran.com / QUL (tarteel.ai) përmes spa5k/tafsir_api v1.2.3. Al-Muhtesar: Tafsir Center for Quranic Studies (botuar lirisht përmes QuranEnc). Al-Xhelalejn: vepër klasike (shek. 15).';

  @override
  String get journeysTitle => 'Udhëtime me suret';

  @override
  String get journeysShort => 'Pjesë pas pjese me tefsir';

  @override
  String get journeysDesc =>
      'Mëso një sure pjesë pas pjese: lexo, lexo fjalë për fjalë një tefsir të verifikuar, kupto fjalët kyçe, mendo dhe provo veten. Pjesët ndjekin faqet e Mus’hafit të Medines.';

  @override
  String get journeysStarted => 'Të filluara';

  @override
  String get journeysSearch => 'Kërko sure (emër ose numër)';

  @override
  String journeySections(int count) {
    return '$count pjesë';
  }

  @override
  String journeySection(int n) {
    return 'Pjesa $n';
  }

  @override
  String get journeySectionsTitle => 'Pjesët';

  @override
  String journeyVerses(int from, int to) {
    return 'Ajetet $from–$to';
  }

  @override
  String journeyPage(int page) {
    return 'Faqja $page';
  }

  @override
  String journeyPages(int from, int to) {
    return 'Faqet $from–$to';
  }

  @override
  String journeySajda(String verses) {
    return 'Sexhde te ajeti $verses';
  }

  @override
  String get journeyMetaSource =>
      'Vendi i shpalljes, numri i ajeteve, faqet dhe sexhdet nga metadata e botimit (Tanzil). Për disa sure dijetarët kanë mendime të ndryshme.';

  @override
  String get journeyKeywords => 'Fjalë kyçe';

  @override
  String get journeyKeywordsNote =>
      'Llogaritur nga korpusi: fjalë të shpeshta këtu dhe më të rralla në pjesën tjetër të Kuranit. Pa interpretim.';

  @override
  String get journeyStep1 => '1 · Lexo';

  @override
  String get journeyStep2 => '2 · Konteksti nga tefsiri';

  @override
  String get journeyStep3 => '3 · Mendo (privat)';

  @override
  String get journeyStep4 => '4 · Provo veten';

  @override
  String journeyTafsirFrom(String name, String author) {
    return 'Fjalë për fjalë nga: $name ($author)';
  }

  @override
  String journeyTafsirOn(String key) {
    return 'Për ajetin $key';
  }

  @override
  String get reflectQ1 => 'Cili ajet i kësaj pjese të flet më shumë – dhe pse?';

  @override
  String get reflectQ2 => 'Çfarë kupton ndryshe pas tefsirit?';

  @override
  String get reflectQ3 => 'Çfarë dëshiron të mbash për jetën e përditshme?';

  @override
  String get journeyQTranslation => 'Cili ajet e ka këtë kuptim?';

  @override
  String get journeyQNext => 'Cili ajet vjen më pas?';

  @override
  String get journeyNoQuiz => 'Nuk ka mjaftueshëm ajete për kuiz.';

  @override
  String get journeyMarkDone => 'Përfundo pjesën';

  @override
  String get journeyMarkUndone => 'Shëno si të hapur';

  @override
  String get journeyReset => 'Rivendos progresin e kësaj sureje';

  @override
  String get examTitle => 'Provimi i hifzit';

  @override
  String get examCardDesc =>
      'Fillimet, mbarimet, fjalët që mungojnë, renditja – për çdo sure';

  @override
  String get examDesc =>
      'Zgjidh një sure ose një varg ajetesh. Të gjitha pyetjet përdorin tekstin e verifikuar fjalë për fjalë.';

  @override
  String get examSurah => 'Sureja';

  @override
  String examRange(int from, int to) {
    return 'Ajetet $from–$to';
  }

  @override
  String get examKinds => 'Llojet e pyetjeve';

  @override
  String get examCount => 'Numri i pyetjeve';

  @override
  String get examStart => 'Fillo provimin';

  @override
  String get examChange => 'Provim i ri';

  @override
  String get examEmpty =>
      'Nuk mund të krijohen pyetje. Zgjidh më shumë ajete ose lloje të tjera.';

  @override
  String get examNote =>
      'Ajetet e gabuara që i mëson në hifz kthehen për përsëritje sot.';

  @override
  String get examMistakes => 'Gabimet';

  @override
  String get examMistakesNote => 'Prek një ajet për ta lexuar në Mus’haf.';

  @override
  String get examUndo => 'Anulo zgjedhjen e fundit';

  @override
  String get examQStart => 'Si fillon ajeti që mbaron kështu?';

  @override
  String get examQEnd => 'Si mbaron ky ajet?';

  @override
  String get examQOrder => 'Prek ajetet në rendin e duhur.';

  @override
  String get examKindNext => 'Ajeti tjetër';

  @override
  String get examKindSurah => 'Cila sure';

  @override
  String get examKindWord => 'Fjala që mungon';

  @override
  String get examKindStart => 'Fillimi i ajetit';

  @override
  String get examKindEnd => 'Mbarimi i ajetit';

  @override
  String get examKindOrder => 'Renditja';

  @override
  String get challengeTitle => 'Sfida ditore';

  @override
  String get challengeShort => '5 pyetje me burime, çdo ditë';

  @override
  String get challengeDesc =>
      'Pesë pyetje për Kuranin, hadithin, pejgamberët dhe arabishten e Kuranit. Çdo përgjigje ka burimin. Gabimet kthehen ditët e ardhshme; vështirësia përshtatet.';

  @override
  String get challengeCatQuran => 'Kurani';

  @override
  String get challengeCatHadith => 'Hadithi';

  @override
  String get challengeCatProphets => 'Pejgamberët';

  @override
  String get challengeCatArabic => 'Arabisht';

  @override
  String challengeLevel(int level) {
    return 'Niveli $level';
  }

  @override
  String get challengeQSurah => 'Nga cila sure është ky ajet?';

  @override
  String challengeQCount(String surah) {
    return 'Sa ajete ka sureja $surah?';
  }

  @override
  String challengeQRev(String surah) {
    return 'A u shpall sureja $surah në Mekë apo në Medinë (ndarja e zakonshme)?';
  }

  @override
  String get challengeQProphet => 'Cili pejgamber përmendet në këtë ajet?';

  @override
  String get challengeQProphetName => 'Cili pejgamber është ky?';

  @override
  String get challengeQHadith => 'Në cilin përmbledhje është ky transmetim?';

  @override
  String get challengeWrongAgain =>
      'Jo saktë – kjo pyetje kthehet ditët e ardhshme.';

  @override
  String challengeSourceQuran(String key) {
    return 'Kurani $key';
  }

  @override
  String get challengeSourceMeta => 'Metadata e botimit të Kuranit (Tanzil)';

  @override
  String get challengeHadithEnglish =>
      'Teksti i hadithit është në përkthimin e verifikuar anglisht; nuk ka përkthim të verifikuar në gjuhën tënde.';

  @override
  String challengeDone(int right, int total) {
    return '$right nga $total të sakta';
  }

  @override
  String get challengeTomorrow => 'Nesër pyetje të reja.';

  @override
  String challengeRetryNote(int count) {
    return '$count pyetje presin përsëritjen.';
  }

  @override
  String get challengeNoSeerah =>
      'Ende nuk ka pyetje për Siren: nuk ka burim të verifikuar.';

  @override
  String get planTitle => 'Plani im sot';

  @override
  String get planDesc =>
      'SIRAJ mbledh gjithçka në radhë nga hifzi, kartelat e fjalëve dhe lutjet. Së pari të harruarat, pastaj më të vonuarat – deri te objektivi ditor.';

  @override
  String get planToday => 'Sot';

  @override
  String planReviews(int count) {
    return '$count përsëritje';
  }

  @override
  String planForgotten(int count) {
    return '$count të harruara';
  }

  @override
  String planOverdue(int count) {
    return '$count të vonuara';
  }

  @override
  String planDueToday(int count) {
    return '$count për sot';
  }

  @override
  String planDeferred(int count) {
    return '$count përsëritje të tjera shtyhen për nesër.';
  }

  @override
  String get planCapacity => 'Objektivi ditor (përsëritje)';

  @override
  String get planChallengeOpen => 'Ende e hapur';

  @override
  String get planChallengeDone => 'Kryer sot';

  @override
  String get planAdapt => 'Përshtatja me rezultatet';

  @override
  String planRate(int percent) {
    return 'Në 14 ditët e fundit, $percent % e përgjigjeve ishin të sakta.';
  }

  @override
  String get planNoData => 'Ende pak përgjigje për vlerësim (të paktën 10).';

  @override
  String planNewWords(int count) {
    return 'Rekomandim: $count fjalë të reja në ditë (më pak kur harron shumë, më shumë kur gjithçka mbahet).';
  }

  @override
  String planAddWords(int count) {
    return 'Shto $count fjalët e radhës';
  }

  @override
  String get planWeak => 'Pikat e dobëta';

  @override
  String planWeakCards(String area, int count) {
    return '$area: $count karta të harruara shpesh';
  }

  @override
  String get planWeakHint => 'Fushat nën 70 % marrin përparësi automatikisht.';

  @override
  String get planPrivacy =>
      'Të gjitha të dhënat mbeten në këtë pajisje. Pa renditje, pa krahasim.';

  @override
  String get studioTitle => 'Studio audio';

  @override
  String get studioShort => 'Përsërit, shpejtësi, regjistrim';

  @override
  String get studioDesc =>
      'Dëgjo ajete të veçanta ose një varg sa herë të duash, me ritmin tënd. Shëno pjesë dhe regjistro recitimin tënd për krahasim.';

  @override
  String get studioRepeat => 'Çdo ajet';

  @override
  String get studioCycles => 'I gjithë vargu';

  @override
  String get studioSpeed => 'Shpejtësia';

  @override
  String get studioPlay => 'Luaj';

  @override
  String get studioStop => 'Ndalo';

  @override
  String get studioMark => 'Shëno';

  @override
  String studioNow(String key) {
    return 'Tani: $key';
  }

  @override
  String get studioAudioError => 'Audio nuk u ngarkua (nevojitet internet).';

  @override
  String studioMoreVerses(int count) {
    return '… dhe $count ajete të tjera';
  }

  @override
  String get studioMarks => 'Pjesët e shënuara';

  @override
  String get studioMarksEmpty =>
      'Ende asnjë shënim. Zgjidh një varg dhe prek “Shëno”.';

  @override
  String get studioRecordTitle => 'Recitimi yt';

  @override
  String get studioRecordDesc =>
      'Regjistro veten dhe dëgjoje menjëherë pas recituesit. Regjistrimi mbetet në këtë pajisje.';

  @override
  String studioRecordStart(int surah, int from, int to) {
    return 'Regjistro ($surah:$from–$to)';
  }

  @override
  String get studioRecordStop => 'Ndalo regjistrimin';

  @override
  String get studioNoPermission =>
      'Nuk ka qasje te mikrofoni. Lejoje te cilësimet.';

  @override
  String get studioPlayOwn => 'Regjistrimi im';

  @override
  String get studioCompare => 'Krahaso: recituesi, pastaj unë';

  @override
  String get studioNoVerdict =>
      'SIRAJ nuk e vlerëson automatikisht recitimin dhe nuk jep gjykim për texhvidin. Kontrolloje me një mësues të kualifikuar.';

  @override
  String get studioPrivacy =>
      'Regjistrimet nuk ngarkohen kurrë. “Fshi të gjitha të dhënat” i heq edhe ato. Në shfletues zgjasin deri në rifreskim.';

  @override
  String get proTitle => 'SIRAJ Pro';

  @override
  String get proTagline =>
      'Mbështet SIRAJ dhe merr mjete shtesë për hifz dhe mësim.';

  @override
  String get proFreeStays =>
      'Gjithçka falas mbetet falas – Kurani, kohët e namazit, lutjet, hifzi dhe mësimi.';

  @override
  String get proIncludes => 'Përfshihet në Pro';

  @override
  String get proFeatureStats =>
      'Statistika e mësimit: përgjigjet dhe saktësia sipas fushës për 12 javë';

  @override
  String get proFeatureSupport =>
      'Mbështet zhvillimin e mëtejshëm dhe shqyrtimin shkencor të përmbajtjes';

  @override
  String get proActive => 'Pro është aktiv';

  @override
  String proRenewsOn(String date) {
    return 'Rinovohet më $date';
  }

  @override
  String proEndsOn(String date) {
    return 'Anuluar – Pro mbetet aktiv deri më $date';
  }

  @override
  String get proPlanMonthly => 'Abonim mujor';

  @override
  String get proPlanYearly => 'Abonim vjetor';

  @override
  String proPlanOther(String plan) {
    return 'Abonim ($plan)';
  }

  @override
  String get proTestPurchase => 'Blerje provë (testues licence)';

  @override
  String get proGrace =>
      'Pagesa e fundit dështoi. Pro mbetet aktiv për momentin – përditëso mënyrën e pagesës në Google Play.';

  @override
  String get proOnHold =>
      'Pro është pezulluar sepse pagesa dështoi. Përditëso mënyrën e pagesës në Google Play dhe Pro aktivizohet sërish automatikisht.';

  @override
  String get proPending =>
      'Pagesa është ende në pritje. Pro zhbllokohet sapo Google Play ta konfirmojë.';

  @override
  String get proExpired => 'Abonimi yt Pro ka skaduar.';

  @override
  String get proRevoked => 'Kjo blerje u rimbursua ose u revokua.';

  @override
  String get proChoosePlan => 'Zgjidh abonimin';

  @override
  String get proSubscribe => 'Abonohu';

  @override
  String get proRestore => 'Rikthe blerjet';

  @override
  String get proManage => 'Menaxho abonimin';

  @override
  String get proLoadingOffers => 'Po ngarkohen ofertat nga Google Play …';

  @override
  String get proNoOffers =>
      'Abonimi ende nuk është i disponueshëm në Google Play.';

  @override
  String get proOffersError =>
      'Ofertat nuk mund të ngarkoheshin nga Google Play.';

  @override
  String get proRetry => 'Provo përsëri';

  @override
  String proUnitShortDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ditë',
      one: 'ditë',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count javë',
      one: 'javë',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muaj',
      one: 'muaj',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vite',
      one: 'vit',
    );
    return '$_temp0';
  }

  @override
  String proUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ditë',
      one: '1 ditë',
    );
    return '$_temp0';
  }

  @override
  String proUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count javë',
      one: '1 javë',
    );
    return '$_temp0';
  }

  @override
  String proUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count muaj',
      one: '1 muaj',
    );
    return '$_temp0';
  }

  @override
  String proUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count vite',
      one: '1 vit',
    );
    return '$_temp0';
  }

  @override
  String proPricePer(String price, String period) {
    return '$price / $period';
  }

  @override
  String proFreeFor(String duration) {
    return '$duration falas';
  }

  @override
  String proIntroFor(String price, String period, String duration) {
    return '$price / $period për $duration';
  }

  @override
  String proThen(String price) {
    return 'pastaj $price';
  }

  @override
  String get proLegal =>
      'Abonimi rinovohet automatikisht me çmimin e treguar derisa ta anulosh. Mund ta anulosh kurdo në Google Play te “Abonimet”; Pro mbetet aktiv deri në fund të periudhës së paguar. Çmimet dhe monedha vijnë drejtpërdrejt nga Google Play.';

  @override
  String get proSignInNeeded =>
      'Hyr që Pro të lidhet me llogarinë tënde SIRAJ dhe të rikthehet në pajisje të tjera.';

  @override
  String get proSignIn => 'Hyr';

  @override
  String get proNoBackend =>
      'Ky version u ndërtua pa server. Pro nuk është i disponueshëm këtu; të gjitha funksionet e tjera punojnë pa internet.';

  @override
  String get proNotConfigured =>
      'Pro ende nuk është konfiguruar në këtë version.';

  @override
  String get proAndroidOnly =>
      'Pro aktualisht mund të blihet vetëm në aplikacionin Android përmes Google Play. Një abonim ekzistues vlen edhe këtu pas hyrjes.';

  @override
  String get proStoreUnavailable =>
      'Google Play nuk është i disponueshëm në këtë pajisje.';

  @override
  String get proPhasePurchasing => 'Po hapet Google Play …';

  @override
  String get proPhaseVerifying => 'Blerja po konfirmohet me Google Play …';

  @override
  String get proPhaseSuccess => 'Faleminderit! SIRAJ Pro tani është aktiv.';

  @override
  String get proPhaseCanceled => 'Blerja u anulua. Nuk u tarifua asgjë.';

  @override
  String get proPhaseFailed => 'Blerja nuk mund të përfundohej.';

  @override
  String get proPhaseRestoring => 'Po rikthehen blerjet …';

  @override
  String get proPhaseRestored => 'Pro u rikthye.';

  @override
  String get proPhaseRestoredNone => 'Nuk u gjet asnjë abonim aktiv Pro.';

  @override
  String get proErrNetwork =>
      'Nuk ka lidhje me serverin. Blerja jote nuk humbet – SIRAJ e kontrollon sërish në nisjen e ardhshme.';

  @override
  String get proErrOtherAccount =>
      'Ky abonim i përket një llogarie tjetër SIRAJ. Hyr me llogarinë me të cilën u abonove.';

  @override
  String proErrCode(String code) {
    return 'Kodi i gabimit: $code';
  }

  @override
  String proOffline(String date) {
    return 'Pa internet – konfirmuar së fundi më $date';
  }

  @override
  String get proStatusError => 'Statusi Pro nuk mund të kontrollohej tani.';

  @override
  String get proLocked => 'Ky funksion është pjesë e SIRAJ Pro.';

  @override
  String get proLearnMore => 'Shiko SIRAJ Pro';

  @override
  String get proProfileSubtitle =>
      'Mjete hifzi, statistika e mësimit dhe mbështetje';

  @override
  String get proAccountDeleteWarning =>
      'Shënim: fshirja e llogarisë nuk e anulon abonimin aktiv në Google Play. Anuloje më parë te “Menaxho abonimin”.';

  @override
  String get proMenuTitle => 'Funksionet Pro';

  @override
  String get proMenuLocked => 'Këto funksione hapen sapo Pro të jetë aktiv.';

  @override
  String get proPreviewBuild =>
      'Version paraparje: Pro është zhbllokuar këtu pa blerje, vetëm për ta parë. Ky version nuk është për Google Play.';

  @override
  String get statsTitle => 'Statistika e mësimit';

  @override
  String get statsDesc =>
      'Përgjigjet e tua të 12 javëve të fundit nga hifzi, lutjet, fjalët, sfida dhe provimi. Të dhënat mbeten në këtë pajisje.';

  @override
  String get statsWeekly => 'Përgjigje në javë';

  @override
  String get statsByArea => 'Sipas fushës (12 javë)';

  @override
  String get statsNoData => 'Ende asnjë përgjigje në 12 javët e fundit.';

  @override
  String statsAreaLine(int answers, int rate) {
    return '$answers përgjigje · $rate % të sakta';
  }

  @override
  String statsWeekOf(String date, int answers) {
    return 'Java nga $date: $answers përgjigje';
  }

  @override
  String get statsKept => 'SIRAJ ruan përgjigjet e 90 ditëve të fundit.';

  @override
  String get newRound => 'Raund i ri';

  @override
  String pageN(int n) {
    return 'Faqja $n';
  }

  @override
  String get pageRight => 'Faqja e djathtë';

  @override
  String get pageLeft => 'Faqja e majtë';

  @override
  String get pageMemTitle => 'Kujtesa e faqeve';

  @override
  String get pageMemShort => 'Në cilën faqe të Mushafit është ajeti?';

  @override
  String get pageMemDesc =>
      'Hafëzët e mbajnë mend ku qëndron ajeti në Mushaf. Ushtro numrin e faqes, faqen e djathtë a të majtë dhe fillimin e faqes – sipas Mushafit të Medinës me 604 faqe.';

  @override
  String get pageMemSource => 'Ajetet nga';

  @override
  String get pageMemOwnHifz => 'Pjesët e mia të hifzit';

  @override
  String get pageMemSource604 =>
      'Ndarja e faqeve: Mushafi i Medinës (604 faqe) sipas metadatave të Tanzil. Në Mushafin e shtypur faqet tek janë djathtas.';

  @override
  String get pageMemAskPage => 'Në cilën faqe është ky ajet?';

  @override
  String get pageMemAskSide =>
      'A është ky ajet në një faqe të djathtë apo të majtë?';

  @override
  String pageMemAskStart(int page) {
    return 'Si fillon faqja $page?';
  }

  @override
  String get mutaTitle => 'Trajneri i ajeteve të ngjashme';

  @override
  String get mutaShort => 'Dallo ajetet pothuajse të njëjta (mutashabihat)';

  @override
  String get mutaDesc =>
      'Ajete pothuajse të njëjta krah për krah, me dallimet të shënuara fjalë për fjalë. Në ushtrim dallon cili ajet është cili; çiftet që i ngatërron rikthehen sipas planit të hifzit.';

  @override
  String get mutaOnlyHifz => 'Vetëm çifte nga pjesët e mia të hifzit';

  @override
  String mutaPairCount(int pairs, int saved) {
    return '$pairs çifte · $saved të ruajtura për përsëritje';
  }

  @override
  String get mutaWhich => 'Cili ajet është ky?';

  @override
  String get mutaCompare => 'Dallimet';

  @override
  String get mutaSavedHint =>
      'Çiftet që i ngatërrove janë ruajtur dhe vijnë të parat në raundet e ardhshme.';

  @override
  String get mutaBackToList => 'Te lista';

  @override
  String get mutaNone =>
      'Në pjesët e tua të hifzit nuk ka ajete pothuajse të njëjta. Fik filtrin për t’i parë të gjitha çiftet.';

  @override
  String get mutaStartDrill => 'Fillo ushtrimin (10 pyetje)';

  @override
  String get mutaSource =>
      'Çiftet nga krahasimi i fjalëve të tekstit të verifikuar Uthmani; shënohen vetëm fjalët që ndryshojnë. Teksti nuk ndryshohet kurrë.';

  @override
  String get headsetTitle => 'Hifz me kufje';

  @override
  String get headsetShort =>
      'Ushtro pa ekran – ajet pas ajeti me butonin e kufjeve';

  @override
  String get headsetDesc =>
      'Për rrugë: para çdo ajeti luajtja ndalet. E recitoni vetë, pastaj shtyp Luaj – te kufjet, në ekranin e kyçur ose këtu – dhe e dëgjon për kontroll.';

  @override
  String get headsetRange => 'Pjesa e hifzit';

  @override
  String get headsetHowTitle => 'Si funksionon';

  @override
  String get headsetHow =>
      '1. Fillo, pastaj shtyp Luaj: dëgjon ajetin para pjesës si hyrje (nëse pjesa fillon me ajetin 1, recitoni menjëherë).\n2. Luajtja ndalet – recito ajetin tjetër.\n3. Shtyp Luaj dhe krahaso. Pastaj ndalet sërish.';

  @override
  String get headsetStart => 'Përgatit';

  @override
  String get headsetYourTurn =>
      'Radha jote: recito këtë ajet, pastaj shtyp Luaj.';

  @override
  String get headsetListening => 'Për krahasim: lexuesi po lexon.';

  @override
  String get headsetPaused => 'Në pauzë';

  @override
  String get headsetCheck => 'Dëgjo';

  @override
  String get headsetShowText => 'Shfaq tekstin';

  @override
  String headsetRatePrev(String ref) {
    return 'Sa mirë e dije $ref?';
  }

  @override
  String get headsetAgain => 'Edhe një herë';

  @override
  String get headsetKnew => 'E dija';

  @override
  String get revAudioTitle => 'Përsëritja e ditës (audio)';

  @override
  String get revAudioShort => 'Ajetet e hifzit që duhen sot si listë dëgjimi';

  @override
  String get revAudioDesc =>
      'SIRAJ mbledh nga plani yt i hifzit ajetet që duhen përsëritur sot dhe i luan njëri pas tjetrit – edhe në sfond.';

  @override
  String revAudioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sot: $count ajete',
      one: 'Sot: 1 ajet',
      zero: 'Sot nuk ka asgjë për përsëritje.',
    );
    return '$_temp0';
  }

  @override
  String get revAudioStepwise => 'Modaliteti i pyetjes';

  @override
  String get revAudioStepwiseHint =>
      'Ndal para çdo ajeti që ta recitosh vetë më parë';

  @override
  String get revAudioStart => 'Luaj përsëritjen';

  @override
  String get audioHifzNoRanges =>
      'Përcakto fillimisht te seksioni i hifzit çfarë po mëson përmendsh.';

  @override
  String get audioHifzOpenHifz => 'Hap hifzin';

  @override
  String get audioHifzPrivacy =>
      'Audio nga lexuesi i zgjedhur (nevojitet internet). Vlerësimet shkojnë vetëm në planin tënd të hifzit në këtë pajisje.';

  @override
  String get palaceTitle => 'Pallati i kujtesës';

  @override
  String get palaceShort => 'Lidh pjesët e sures me vende të tuat';

  @override
  String get palaceDesc =>
      'Një teknikë e provuar kujtese: jepi çdo pjese të sures një vend ose figurë, p.sh. “ajetet 1–5: dera e shtëpisë”. Gjatë shëtitjes i kujton pjesët me radhë. Vendet vijnë vetëm nga ti.';

  @override
  String get palaceSurah => 'Sureja';

  @override
  String get palaceAdd => 'Shto stacion';

  @override
  String get palaceFrom => 'Nga ajeti';

  @override
  String get palaceTo => 'Deri te ajeti';

  @override
  String get palacePlace => 'Vendi ose figura';

  @override
  String get palacePlaceHint => 'p.sh. dera e shtëpisë';

  @override
  String palaceErrRange(int count) {
    return 'Shkruaj ajete nga 1 deri në $count (nga ≤ deri).';
  }

  @override
  String get palaceErrOverlap =>
      'Këto ajete i përkasin tashmë një stacioni tjetër.';

  @override
  String get palaceErrEmpty => 'Shkruaj një vend.';

  @override
  String get palaceEmpty => 'Ende nuk ka stacione për këtë sure.';

  @override
  String get palaceWalk => 'Fillo shëtitjen';

  @override
  String get palaceRecall =>
      'Cilat ajete i përkasin këtij vendi? Recitoji, pastaj kontrollo.';

  @override
  String get palaceReveal => 'Shfaq ajetet';

  @override
  String palaceRange(int surah, int from, int to) {
    return 'Ajetet $surah:$from–$to';
  }

  @override
  String get palaceEndWalk => 'Përfundo shëtitjen';

  @override
  String get weeklyTitle => 'Një ajet – shtatë ditë';

  @override
  String get weeklyShort => 'Një ajet në javë, një hap në ditë';

  @override
  String get weeklyDesc =>
      'Një javë me një ajet: lexo, fjalët, tefsiri, mëso përmendsh, mendo, zbato në jetë, rishiko. Çdo ditë hapet një hap.';

  @override
  String get weeklyChoose => 'Zgjidh një ajet tjetër';

  @override
  String get weeklyRefLabel => 'Sureja:ajeti';

  @override
  String get weeklyRefInvalid => 'Ky ajet nuk ekziston.';

  @override
  String weeklyDayTitle(int day, String title) {
    return 'Dita $day: $title';
  }

  @override
  String weeklyOpensOnDay(int day) {
    return 'Hapet në ditën $day të javës.';
  }

  @override
  String get weeklyStep1 => 'Lexo';

  @override
  String get weeklyStep2 => 'Fjalët';

  @override
  String get weeklyStep3 => 'Tefsiri';

  @override
  String get weeklyStep4 => 'Përmendsh';

  @override
  String get weeklyStep5 => 'Mendo';

  @override
  String get weeklyStep6 => 'Zbato';

  @override
  String get weeklyStep7 => 'Rishiko';

  @override
  String get weeklyHint1 => 'Lexo ajetin me përkthimin dhe dëgjoje disa herë.';

  @override
  String get weeklyHint2 => 'Shiko fjalët, rrënjët dhe format e tyre.';

  @override
  String get weeklyHint3 =>
      'Lexo çfarë shpjegojnë veprat e tefsirit për këtë ajet.';

  @override
  String get weeklyHint4 =>
      'Mësoje ajetin përmendsh; pastaj hyn në planin tënd të hifzit.';

  @override
  String get weeklyHint5 =>
      'Çfarë të thotë ty personalisht ky ajet? Shkruaje me fjalët e tua.';

  @override
  String get weeklyHint6 =>
      'Vendos për vete një gjë konkrete për përditshmërinë.';

  @override
  String get weeklyHint7 =>
      'Recito ajetin përmendsh dhe lexo shënimet e javës.';

  @override
  String get weeklyListen => 'Dëgjo (3×)';

  @override
  String get weeklyOpenWords => 'Hap fjalët';

  @override
  String get weeklyOpenTafsir => 'Hap tefsirin';

  @override
  String get weeklyAddHifz => 'Shto në planin e hifzit';

  @override
  String get weeklyInHifz => 'Është tashmë në planin tënd të hifzit.';

  @override
  String get weeklyReflection => 'Mendimet e mia';

  @override
  String get weeklyIntention => 'Qëllimi im';

  @override
  String get capsuleTitle => 'Kapsula kohore e Ramazanit';

  @override
  String get capsuleShort =>
      'Një letër për veten që hapet Ramazanin e ardhshëm';

  @override
  String get capsuleDesc =>
      'Shkruaji vetes: çfarë synon, për çfarë je mirënjohës? Letra vuloset dhe hapet vetëm kur fillon Ramazani i ardhshëm.';

  @override
  String get capsuleWrite => 'Letra jote';

  @override
  String capsuleOpensOn(String date) {
    return 'Pritet të hapet më $date (1 Ramazan, i llogaritur).';
  }

  @override
  String get capsuleSeal => 'Vulos';

  @override
  String get capsuleSealTitle => 'Ta vulosësh letrën?';

  @override
  String capsuleSealConfirm(String date) {
    return 'Deri më $date nuk mund ta lexosh as ta ndryshosh letrën, vetëm ta fshish.';
  }

  @override
  String capsuleWrittenOn(String date) {
    return 'Shkruar më $date';
  }

  @override
  String capsuleSealed(String date) {
    return 'E vulosur deri më $date';
  }

  @override
  String get capsuleDeleteConfirm => 'Ta fshish këtë letër përgjithmonë?';

  @override
  String get capsuleNote =>
      'Ruhet vetëm në këtë pajisje, nuk sinkronizohet. Letra është e fshehur, por jo e enkriptuar, dhe përfshihet në eksportin e të dhënave. Data është e llogaritur (Umm el-Kura dhe korrigjimi yt hixhri) dhe mund të ndryshojë nga shikimi i hënës.';

  @override
  String get rootNetTitle => 'Rrjeti i rrënjëve';

  @override
  String get rootNetShort => 'Cilat rrënjë arabe shfaqen bashkë në Kuran';

  @override
  String get rootNetDesc =>
      'Zgjidh një rrënjë: rrjeti tregon rrënjët që ndajnë më shumë ajete me të dhe të gjitha fjalët e saj. Prek një rrënjë për të vazhduar.';

  @override
  String get rootNetSearch => 'Shkruaj një rrënjë (shkronja arabe)';

  @override
  String get rootNetNotFound => 'Kjo rrënjë nuk gjendet në Kuran.';

  @override
  String get rootNetFrequent => 'Rrënjë të shpeshta';

  @override
  String get rootNetBack => 'Prapa';

  @override
  String rootNetVerses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Në $count ajete',
      one: 'Në 1 ajet',
    );
    return '$_temp0';
  }

  @override
  String rootNetShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ajete të përbashkëta',
      one: '1 ajet i përbashkët',
    );
    return '$_temp0';
  }

  @override
  String get rootNetOpenRoot => 'Shiko ajetet';

  @override
  String get rootNetWords => 'Fjalët e kësaj rrënje';

  @override
  String get rootNetSource =>
      'Llogaritur nga analiza e fjalëve të Quranic Arabic Corpus (lema dhe rrënjë). Renditja: ajetet e përbashkëta në raport me të gjitha ajetet e të dyja rrënjëve. Nuk shtohen kuptime.';

  @override
  String get hifzMapTitle => 'Harta e hifzit';

  @override
  String get hifzMapShort => 'Të 604 faqet e Mushafit me një shikim';

  @override
  String get hifzMapDesc =>
      'Çdo katror është një faqe e Mushafit të Medinës, e renditur sipas xhuzit. Ngjyra tregon çfarë prej saj është në planin tënd të hifzit dhe çfarë është ngulitur. Prek një faqe për hollësi.';

  @override
  String hifzMapPages(int done, int total) {
    return '$done nga $total faqe plotësisht në plan';
  }

  @override
  String hifzMapAyahs(int ayahs, int strong, String percent) {
    return '$ayahs ajete në plan ($percent % e Kuranit), prej tyre $strong të ngulitura';
  }

  @override
  String get hifzMapNone => 'Jo në plan';

  @override
  String get hifzMapPartly => 'Pjesërisht';

  @override
  String get hifzMapLearning => 'E gjithë faqja në plan';

  @override
  String get hifzMapStrong => 'E gjithë faqja e ngulitur';

  @override
  String hifzMapPageLine(int inPlan, int total, int strong) {
    return '$inPlan nga $total ajete në plan, $strong të ngulitura';
  }

  @override
  String get hifzMapSource =>
      'Faqet sipas metadatave të Tanzil (Mushafi i Medinës). “E ngulitur” do të thotë: përsëritur saktë së fundi me një interval prej të paktën tri javësh.';

  @override
  String get plannerTitle => 'Planifikuesi i hifzit';

  @override
  String get plannerShort =>
      'Përsëritjet e 30 ditëve të ardhshme dhe data e synimit';

  @override
  String get plannerDesc =>
      'Shih sa përsëritje të presin dhe planifiko kur do ta kesh shtuar një sure ose gjithë Kuranin në planin tënd.';

  @override
  String get plannerForecast => 'Përsëritjet';

  @override
  String plannerToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sot: $count ajete',
      one: 'Sot: 1 ajet',
      zero: 'Sot nuk ka asgjë',
    );
    return '$_temp0';
  }

  @override
  String plannerWeek(int week, int peak) {
    return '7 ditë: $week përsëritje · më së shumti $peak në një ditë';
  }

  @override
  String plannerInDays(int days) {
    return 'pas $days ditësh';
  }

  @override
  String get plannerForecastNote =>
      'Sipas gjendjes së sotme. Çdo përsëritje e zhvendos datën e radhës, prandaj numrat ndryshojnë me mësimin tënd.';

  @override
  String get plannerGoal => 'Synimi';

  @override
  String get plannerScope => 'Çfarë dëshiron të mësosh përmendsh?';

  @override
  String get plannerWholeQuran => 'Gjithë Kuranin';

  @override
  String plannerPace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ajete të reja në ditë',
      one: '1 ajet i ri në ditë',
    );
    return '$_temp0';
  }

  @override
  String plannerRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Edhe $count ajete jo në plan',
      one: 'Edhe 1 ajet jo në plan',
    );
    return '$_temp0';
  }

  @override
  String plannerFinish(String date, int days) {
    return 'Gati më $date (për $days ditë)';
  }

  @override
  String get plannerDone => 'E gjitha është tashmë në planin tënd.';

  @override
  String plannerByMonths(int months, int perDay) {
    return 'Për $months muaj: $perDay/ditë';
  }

  @override
  String get plannerNote =>
      'Thjesht llogaritje me planin tënd në këtë pajisje. Ajetet e reja i shton si zakonisht te seksioni i hifzit.';

  @override
  String get coverageTitle => 'Mbulimi i fjalorit';

  @override
  String get coverageShort => 'Sa nga fjalori i Kuranit po mëson';

  @override
  String get coverageDesc =>
      'Shumë fjalë përsëriten shpesh në Kuran. Shih çfarë pjese të të gjitha fjalëve të përmbajtjes (emra dhe folje) zënë fjalët që po mëson dhe cilat fjalë të ndihmojnë më shumë më pas.';

  @override
  String coverageLearning(String percent) {
    return 'Fjalët e tua: $percent % e të gjitha fjalëve të përmbajtjes në Kuran';
  }

  @override
  String coverageStrong(String percent) {
    return 'Prej tyre të ngulitura: $percent %';
  }

  @override
  String coverageDeck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count fjalë në fjalorin tënd',
      one: '1 fjalë në fjalorin tënd',
    );
    return '$_temp0';
  }

  @override
  String get coverageMilestones => 'Pikat kryesore';

  @override
  String coverageNeeded(int count, int percent) {
    return '$count fjalët më të shpeshta përbëjnë $percent %';
  }

  @override
  String get coverageNext => 'Ia vlen të mësohen më pas';

  @override
  String coverageGain(String percent) {
    return 'Këto dhjetë fjalë së bashku shtojnë edhe $percent %.';
  }

  @override
  String coverageWordLine(int count, String root) {
    return '$count× në Kuran · rrënja $root';
  }

  @override
  String coverageAddAll(int count) {
    return 'Shtoji të $count në fjalor';
  }

  @override
  String get coverageAll =>
      'Të gjitha fjalët e përmbajtjes janë tashmë në fjalorin tënd.';

  @override
  String coverageSource(int total, int content) {
    return 'Numëruar sipas analizës së fjalëve të Quranic Arabic Corpus: $total fjalë gjithsej, prej tyre $content fjalë përmbajtjeje me rrënjë. Pjesëzat nuk numërohen.';
  }

  @override
  String get guideTitle => 'Mëso namazin me animacion';

  @override
  String get guideShort => 'Çdo lëvizje me tekst, kuptim dhe burim';

  @override
  String guideFard(int n) {
    return 'Namazi farz · $n rekate';
  }

  @override
  String guideRakah(int n, int total) {
    return 'Rekati $n nga $total';
  }

  @override
  String guideStepOf(int n, int total) {
    return 'Hapi $n nga $total';
  }

  @override
  String get guideWhatToSay => 'Çka thuhet';

  @override
  String get guideFatihaLater => 'Lexo suren el-Fatiha.';

  @override
  String get guideShowFatiha => 'Shfaq el-Fatihan (7 ajete)';

  @override
  String get guidePlay => 'Luaj';

  @override
  String get guidePause => 'Pauzë';

  @override
  String get guidePrev => 'Hapi i mëparshëm';

  @override
  String get guideNext => 'Hapi tjetër';

  @override
  String get guideRestart => 'Nga fillimi';

  @override
  String get guideFigureNote =>
      'Figura e tregon radhën nga anash, e kthyer nga kibla (shigjeta). Ku dallojnë medh’hebet, p.sh. te mbajtja e duarve, shih më poshtë.';

  @override
  String get guidePoseQiyam => 'Qëndrimi në këmbë (kijam)';

  @override
  String get guidePoseTakbir => 'Tekbiri hyrës';

  @override
  String get guidePoseFatiha => 'Leximi';

  @override
  String get guidePoseSurah => 'Ajete të tjera';

  @override
  String get guidePoseRuku => 'Përkulja (ruku)';

  @override
  String get guidePoseItidal => 'Drejtimi (itidal)';

  @override
  String get guidePoseSujud => 'Sexhdja';

  @override
  String get guidePoseJalsa => 'Ulja mes dy sexhdeve';

  @override
  String get guidePoseTashahhud => 'Ulja me teshehud';

  @override
  String get guidePoseSalawat => 'Salavati për Pejgamberin ﷺ';

  @override
  String get guidePoseTaslimRight => 'Selami djathtas';

  @override
  String get guidePoseTaslimLeft => 'Selami majtas';

  @override
  String get guideViewPhoto => 'Foto';

  @override
  String get guideViewDrawing => 'Vizatim';

  @override
  String get guidePhotoAi =>
      'Imazh i krijuar me IA. Tregon qëndrimin, jo një person të vërtetë.';

  @override
  String get guidePhotoMissing =>
      'Për këtë hap ende nuk ka foto të përshtatshme, prandaj sheh vizatimin.';
}
