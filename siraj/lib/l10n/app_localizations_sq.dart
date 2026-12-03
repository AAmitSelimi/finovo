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
}
