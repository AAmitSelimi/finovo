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
      'Drejto pjesën e sipërme të pajisjes nga veriu; Kibla është në drejtim të gjilpërës. Busulla e drejtpërdrejtë me kalibrim vjen në fazën 5.';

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
}
