// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Italian (`it`).
class AppLocalizationsIt extends AppLocalizations {
  AppLocalizationsIt([String locale = 'it']) : super(locale);

  @override
  String get appSlogan => 'Il tuo compagno islamico di ogni giorno.';

  @override
  String get navHome => 'Home';

  @override
  String get navQuran => 'Corano';

  @override
  String get navPrayer => 'Preghiera';

  @override
  String get navLearn => 'Impara';

  @override
  String get navProfile => 'Profilo';

  @override
  String get greeting => 'Assalamu Alaikum';

  @override
  String greetingWithName(String name) {
    return 'Assalamu Alaikum, $name';
  }

  @override
  String get greetingSubtitle => 'Che Allah benedica la tua giornata.';

  @override
  String get settings => 'Impostazioni';

  @override
  String get nextPrayer => 'Prossima preghiera';

  @override
  String inDuration(String duration) {
    return 'tra $duration';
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
  String get prayerSunrise => 'Alba';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get setLocationTitle => 'Imposta la posizione';

  @override
  String get setLocationBody =>
      'Gli orari di preghiera vengono calcolati per la tua posizione – automaticamente o scegliendo una città.';

  @override
  String get setLocationAction => 'Scegli posizione';

  @override
  String get quranProgress => 'Progresso Corano';

  @override
  String pageOfTotal(int page, int total) {
    return 'Pagina $page di $total';
  }

  @override
  String get quranNotStarted =>
      'Inizia a leggere – qui vedrai i tuoi progressi.';

  @override
  String get continueReading => 'Continua a leggere';

  @override
  String get startReading => 'Inizia a leggere';

  @override
  String get today => 'Oggi';

  @override
  String get ayahOfTheDay => 'Versetto del giorno';

  @override
  String surahRef(String name, int surah, int ayah) {
    return 'Sura $name ($surah:$ayah)';
  }

  @override
  String get shortcutTasbih => 'Contatore tasbih';

  @override
  String get shortcutQuran => 'Leggi il Corano';

  @override
  String get shortcutPrayerTimes => 'Orari preghiere';

  @override
  String get shortcutQibla => 'Qibla';

  @override
  String get errorLoading => 'Impossibile caricare i contenuti.';

  @override
  String get prayerSettingsTitle => 'Impostazioni orari';

  @override
  String get asrHanafi => 'Hanafita';

  @override
  String get asrStandard => 'Standard';

  @override
  String get change => 'Modifica';

  @override
  String get previousDay => 'Giorno precedente';

  @override
  String get nextDay => 'Giorno successivo';

  @override
  String get prayerTimesNote =>
      'Calcolati astronomicamente, disponibili offline. Orari nel fuso orario di questo dispositivo.';

  @override
  String get qiblaTitle => 'Direzione della Qibla';

  @override
  String qiblaBearing(String degrees) {
    return '$degrees° dal nord in senso orario';
  }

  @override
  String distanceToKaaba(String km) {
    return '$km km dalla Kaaba';
  }

  @override
  String get qiblaHowTo =>
      'Senza sensore bussola: punta la parte superiore del dispositivo a nord; la Qibla è nella direzione dell’ago.';

  @override
  String get currentLocation => 'Posizione attuale';

  @override
  String get locationErrorService =>
      'I servizi di localizzazione sono disattivati.';

  @override
  String get locationErrorDenied => 'Accesso alla posizione non consentito.';

  @override
  String get locationErrorDeniedForever =>
      'Accesso negato in modo permanente. Consentilo nelle impostazioni o scegli una città.';

  @override
  String get locationErrorUnavailable =>
      'Impossibile determinare la posizione.';

  @override
  String get manualCoordinates => 'Inserisci coordinate';

  @override
  String get locationName => 'Nome (facoltativo)';

  @override
  String get latitude => 'Latitudine';

  @override
  String get longitude => 'Longitudine';

  @override
  String get invalidCoordinates =>
      'Coordinate non valide (latitudine −90…90, longitudine −180…180).';

  @override
  String get cancel => 'Annulla';

  @override
  String get save => 'Salva';

  @override
  String get locationTitle => 'Posizione';

  @override
  String get locationPrivacyNote =>
      'La tua posizione è salvata solo su questo dispositivo e usata solo per orari di preghiera e Qibla.';

  @override
  String get useCurrentLocation => 'Usa posizione attuale';

  @override
  String get searchCity => 'Cerca città';

  @override
  String get noResults => 'Nessun risultato';

  @override
  String get calculationMethod => 'Metodo di calcolo';

  @override
  String get calculationMethodNote =>
      'Le moschee della tua zona possono seguire un proprio calendario. Usa le correzioni in minuti se necessario.';

  @override
  String get asrCalculation => 'Calcolo dell’Asr';

  @override
  String get asrNote =>
      'Standard (shafiita, malikita, hanbalita): ombra = 1× l’oggetto. Hanafita: ombra = 2× l’oggetto (Asr più tardi).';

  @override
  String get highLatitudeRule => 'Latitudini elevate';

  @override
  String get highLatTwilight => 'Angolo del crepuscolo (consigliato)';

  @override
  String get highLatMiddle => 'Metà della notte';

  @override
  String get highLatSeventh => 'Settimo della notte';

  @override
  String get highLatitudeNote =>
      'Nelle regioni settentrionali (es. Germania d’estate) il sole può non raggiungere l’angolo per Fajr e Isha. Questa regola definisce il calcolo alternativo.';

  @override
  String get adjustments => 'Correzione manuale';

  @override
  String get adjustmentsNote =>
      'Sposta i singoli orari fino a ±30 minuti, ad es. per allinearli alla tua moschea.';

  @override
  String get hijriAdjustment => 'Correggi data egiriana';

  @override
  String get daysShort => 'g';

  @override
  String get minutesShort => 'min';

  @override
  String get decrease => 'Diminuisci';

  @override
  String get increase => 'Aumenta';

  @override
  String get methodMwl => 'Lega Musulmana Mondiale';

  @override
  String get methodTurkey => 'Diyanet (Turchia)';

  @override
  String get methodEgypt => 'Autorità generale egiziana di rilevamento';

  @override
  String get methodKarachi => 'Università di Karachi';

  @override
  String get methodUmmAlQura => 'Umm al-Qura (La Mecca)';

  @override
  String get methodIsna => 'ISNA (Nord America)';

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
  String get surahs => 'Sure';

  @override
  String get juz => 'Juz';

  @override
  String get bookmarks => 'Segnalibri';

  @override
  String get searchSurah => 'Cerca sura (nome o numero)';

  @override
  String juzNumber(int n) {
    return 'Juz $n';
  }

  @override
  String startsAt(String surah, String ref) {
    return 'Inizia da $surah $ref';
  }

  @override
  String get noBookmarks => 'Ancora nessun segnalibro';

  @override
  String get noBookmarksBody =>
      'Durante la lettura tocca l’icona del segnalibro su un versetto.';

  @override
  String get meccan => 'meccana';

  @override
  String get medinan => 'medinese';

  @override
  String ayahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versetti',
      one: '1 versetto',
    );
    return '$_temp0';
  }

  @override
  String get readerSettings => 'Impostazioni di lettura';

  @override
  String get previousSurah => 'Sura precedente';

  @override
  String get nextSurah => 'Sura successiva';

  @override
  String get sajda => 'Prosternazione (sajda)';

  @override
  String get addBookmark => 'Aggiungi segnalibro';

  @override
  String get removeBookmark => 'Rimuovi segnalibro';

  @override
  String get arabicFontSize => 'Dimensione testo arabo';

  @override
  String get showTransliteration => 'Mostra traslitterazione';

  @override
  String get translation => 'Traduzione';

  @override
  String get translationAuto => 'Come la lingua dell’app';

  @override
  String get translationNone => 'Nessuna traduzione';

  @override
  String get targetReached => 'Obiettivo raggiunto – che Allah lo accetti.';

  @override
  String get resetCounterTitle => 'Azzerare il contatore?';

  @override
  String get resetCounterBody =>
      'La sessione corrente viene salvata nella cronologia e il contatore torna a 0.';

  @override
  String get reset => 'Azzera';

  @override
  String get target => 'Obiettivo';

  @override
  String get noTarget => 'Senza obiettivo';

  @override
  String get customTarget => 'Obiettivo personalizzato';

  @override
  String targetValue(int n) {
    return 'Obiettivo: $n';
  }

  @override
  String get tasbihTitle => 'Tasbih';

  @override
  String tasbihTapLabel(int count) {
    return 'Conta, attualmente $count';
  }

  @override
  String get vibration => 'Vibrazione';

  @override
  String get last7Days => 'Ultimi 7 giorni';

  @override
  String get sessionHistory => 'Cronologia';

  @override
  String get clear => 'Cancella';

  @override
  String get noSessions => 'Ancora nessuna sessione completata.';

  @override
  String get tasbihSourceNote =>
      'Dopo ogni preghiera 33× ciascuno Subḥāna-llāh, Al-ḥamdu li-llāh e Allāhu akbar – riportato tra l’altro in Sahih Muslim 597.';

  @override
  String get dhikrSubhanallah => 'Gloria ad Allah.';

  @override
  String get dhikrAlhamdulillah => 'La lode appartiene ad Allah.';

  @override
  String get dhikrAllahuakbar => 'Allah è il più Grande.';

  @override
  String get dhikrLailahaillallah => 'Non c’è divinità all’infuori di Allah.';

  @override
  String get dhikrAstaghfirullah => 'Chiedo perdono ad Allah.';

  @override
  String get dhikrSubhanallahWabihamdihi => 'Gloria ad Allah e a Lui la lode.';

  @override
  String get dhikrLahawla => 'Non c’è potenza né forza se non in Allah.';

  @override
  String get dhikrSalawat => 'O Allah, benedici Muhammad.';

  @override
  String get available => 'Disponibile';

  @override
  String get inPreparation => 'In preparazione';

  @override
  String get inPreparationNote =>
      'Questi moduli sono in preparazione con fonti verificate e appariranno una volta completati.';

  @override
  String phase(int n) {
    return 'Fase $n';
  }

  @override
  String get moduleWudu => 'Wudu (abluzione)';

  @override
  String get moduleLearnPrayer => 'Impara a pregare';

  @override
  String get moduleDuas => 'Duʿa e dhikr';

  @override
  String get moduleIslamBasics => 'Impara l’Islam';

  @override
  String get moduleRamadan => 'Centro Ramadan';

  @override
  String get moduleChildren => 'Modalità bambini';

  @override
  String get moduleAi => 'SIRAJ AI';

  @override
  String get themeNatural => 'Naturale';

  @override
  String get themeNight => 'Notte';

  @override
  String get themeHeritage => 'Tradizione';

  @override
  String get themeNaturalDesc =>
      'Avorio, verde salvia e terracotta – luminoso e calmo.';

  @override
  String get themeNightDesc =>
      'Blu notte, lavanda e argento – comodo per leggere di notte.';

  @override
  String get themeHeritageDesc =>
      'Sabbia, verde oliva, marrone terra e oro opaco – tradizionale.';

  @override
  String get appearance => 'Aspetto';

  @override
  String get autoTheme => 'Cambio automatico';

  @override
  String get autoThemeOff => 'Disattivato';

  @override
  String get autoThemeSystem => 'Segui il sistema';

  @override
  String get autoThemeSystemDesc =>
      'Tema Notte quando il dispositivo è in modalità scura.';

  @override
  String get autoThemePrayer => 'Secondo gli orari di preghiera';

  @override
  String get autoThemePrayerDesc => 'Tema Notte da Maghrib all’alba.';

  @override
  String get autoThemePrayerNeedsLocation =>
      'Richiede una posizione per gli orari.';

  @override
  String get autoThemeNote =>
      'Al di fuori della notte resta attiva la tema scelta.';

  @override
  String get yourName => 'Il tuo nome';

  @override
  String get yourNameHint => 'Come dobbiamo salutarti?';

  @override
  String get addYourName => 'Aggiungi il tuo nome';

  @override
  String get localProfileNote => 'Salvato solo su questo dispositivo';

  @override
  String get cloudAccountNotConnected =>
      'Account cloud e sincronizzazione: il backend Supabase non è ancora collegato (fase 8). Fino ad allora tutti i dati restano su questo dispositivo.';

  @override
  String get language => 'Lingua';

  @override
  String get systemLanguage => 'Lingua del dispositivo';

  @override
  String get notSet => 'Non impostato';

  @override
  String get customizeHome => 'Personalizza la home';

  @override
  String get privacyAndData => 'Privacy e dati';

  @override
  String get privacySubtitle => 'Esporta ed elimina i tuoi dati';

  @override
  String get sourcesTitle => 'Fonti e licenze';

  @override
  String get sourcesSubtitle => 'Provenienza di tutti i contenuti religiosi';

  @override
  String get hijriAndGregorian => 'Data egiriana e gregoriana';

  @override
  String get shortcuts => 'Scorciatoie';

  @override
  String get exportData => 'Esporta dati';

  @override
  String get exportDataDesc => 'Tutti i dati salvati in JSON (GDPR art. 20)';

  @override
  String get deleteAllData => 'Elimina tutti i dati';

  @override
  String get deleteAllDataDesc =>
      'Rimuove tutti i dati SIRAJ da questo dispositivo (GDPR art. 17)';

  @override
  String get deleteAllDataBody =>
      'Nome, posizione, impostazioni, segnalibri, progressi e cronologia tasbih verranno eliminati definitivamente.';

  @override
  String get delete => 'Elimina';

  @override
  String get dataDeleted => 'Tutti i dati sono stati eliminati.';

  @override
  String get close => 'Chiudi';

  @override
  String get copy => 'Copia';

  @override
  String get copied => 'Copiato negli appunti';

  @override
  String get privacyLocalTitle => 'I tuoi dati restano sul tuo dispositivo';

  @override
  String get privacyLocalBody =>
      'SIRAJ salva nome, impostazioni, posizione, progressi, segnalibri e statistiche tasbih solo localmente. Nessun tracciamento, nessuna pubblicità. La tua attività religiosa non viene mai mostrata pubblicamente.';

  @override
  String get sourcesIntro =>
      'SIRAJ mostra contenuti religiosi solo da fonti verificabili. Il testo coranico non viene mai generato o modificato dall’IA.';

  @override
  String get quranText => 'Testo coranico e traduzioni';

  @override
  String get transliteration => 'Traslitterazione';

  @override
  String get quranIntegrityNote =>
      'Tutti i file del Corano sono sigillati con checksum SHA-256; test automatici impediscono qualsiasi modifica.';

  @override
  String get otherSources => 'Altre fonti';

  @override
  String get prayerTimes => 'Orari di preghiera';

  @override
  String get hijriCalendar => 'Calendario egiriano';

  @override
  String get religiousDisclaimer =>
      'Le traduzioni rendono il significato e non sostituiscono il testo arabo originale. Per questioni giuridiche religiose rivolgiti a sapienti qualificati.';

  @override
  String get addFavorite => 'Aggiungi ai preferiti';

  @override
  String get removeFavorite => 'Rimuovi dai preferiti';

  @override
  String get favorites => 'Preferiti';

  @override
  String get noFavorites => 'Ancora nessun preferito';

  @override
  String get noFavoritesBody =>
      'Tocca il cuore su un’invocazione per salvarla qui.';

  @override
  String get duasTitle => 'Duʿā e dhikr';

  @override
  String duaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count invocazioni',
      one: '1 invocazione',
    );
    return '$_temp0';
  }

  @override
  String repeatCounter(int count, int total) {
    return '$count / $total';
  }

  @override
  String get resetCounter => 'Azzera contatore';

  @override
  String get meaningDraft => 'Significato (resa SIRAJ, revisione in attesa)';

  @override
  String get hadithEnglishSource =>
      'Traduzione dell’hadith (inglese, dalla fonte)';

  @override
  String hadithBookRef(int book, int hadith) {
    return 'Libro $book, hadith $hadith';
  }

  @override
  String get hadithSourceNote =>
      'Testo arabo e traduzione inglese invariati da hadith-api (pubblico dominio).';

  @override
  String get reviewPending => 'Revisione dei sapienti in attesa';

  @override
  String get reviewPendingBody =>
      'Spiegazioni, traslitterazioni e rese del significato sono del team SIRAJ e sono ancora in revisione da parte di sapienti qualificati. I testi di Corano e hadith sono invariati rispetto alle fonti.';

  @override
  String get contentFallbackNote =>
      'Questo testo non è ancora disponibile nella tua lingua.';

  @override
  String get contentLoadError => 'Impossibile caricare il contenuto';

  @override
  String get contentReviewFooter =>
      'Tutti i contenuti citano le fonti. Le spiegazioni del team SIRAJ sono segnalate fino alla revisione.';

  @override
  String get openInQuran => 'Apri nel Corano';

  @override
  String get beginnerMode => 'Modalità principiante';

  @override
  String get beginnerModeDesc =>
      'Mostra traslitterazione e significato sotto il testo arabo';

  @override
  String get steps => 'Passi';

  @override
  String stepsDone(int done, int total) {
    return '$done di $total';
  }

  @override
  String markStepDone(int n) {
    return 'Passo $n fatto';
  }

  @override
  String get madhabDifferences => 'Differenze tra le scuole';

  @override
  String get madhabNote =>
      'Tutte le opinioni elencate sono posizioni riconosciute. Segui la scuola della tua comunità o chiedi a un sapiente.';

  @override
  String get postureIllustration =>
      'Illustrazione della posizione di preghiera';

  @override
  String get sectionSalah => 'Impara a pregare';

  @override
  String get sectionBasics => 'Fondamenti dell’Islam';

  @override
  String get nawawiTitle => 'I quaranta hadith di an-Nawawi';

  @override
  String get nawawiIntro =>
      'La raccolta completa dell’imam an-Nawawi – testo arabo e traduzione inglese invariati.';

  @override
  String get prophetsTitle => 'Profeti nel Corano';

  @override
  String get prophetsIntro =>
      'I 25 profeti nominati nel Corano. Tocca un nome per leggere un versetto che lo menziona.';

  @override
  String get ramadanCenter => 'Centro Ramadan';

  @override
  String ramadanDayOf(int day, int total) {
    return 'Giorno $day di $total';
  }

  @override
  String ramadanStartsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Inizia tra $days giorni',
      one: 'Inizia tra 1 giorno',
      zero: 'Inizia stasera',
    );
    return '$_temp0';
  }

  @override
  String eidAlFitrOn(String date) {
    return 'Eid al-Fitr: $date';
  }

  @override
  String get ramadanDateNote =>
      'Calcolato con Umm al-Qura. L’inizio per avvistamento lunare può differire di un giorno – regolabile in Preghiera → Impostazioni.';

  @override
  String get ramadanNeedsLocation =>
      'Imposta la posizione per vedere gli orari di suhoor e iftar';

  @override
  String get suhoorEnds => 'Fine suhoor (Fajr)';

  @override
  String get iftar => 'Iftar (Maghrib)';

  @override
  String get suhoorShort => 'Suhoor';

  @override
  String get iftarShort => 'Iftar';

  @override
  String get fastingTracker => 'Tracker del digiuno';

  @override
  String get fastsKept => 'digiunati';

  @override
  String get fastsMissed => 'saltati';

  @override
  String get qadaOutstanding => 'da recuperare';

  @override
  String qadaMadeUp(int count) {
    return 'Recuperati: $count';
  }

  @override
  String get qadaAdd => '+1 recuperato';

  @override
  String get undo => 'Annulla';

  @override
  String get fastStatusFasted => 'Digiunato';

  @override
  String get fastStatusMissed => 'Saltato';

  @override
  String get fastStatusExcused => 'Esente (malattia, viaggio …)';

  @override
  String get quranPlan => 'Piano Corano: 30 juz';

  @override
  String quranPlanDesc(int count) {
    return 'Un juz al giorno – $count su 30 letti';
  }

  @override
  String get readNextJuz => 'Leggi il prossimo juz';

  @override
  String get dailyGoals => 'Obiettivi del giorno';

  @override
  String get addGoal => 'Aggiungi obiettivo';

  @override
  String get goalHint => 'es. pregare il Tarawih';

  @override
  String get noGoals =>
      'Crea i tuoi obiettivi quotidiani – visibili solo a te.';

  @override
  String get ramadanDuas => 'Invocazioni del Ramadan';

  @override
  String get lessonFasting => 'Il digiuno – basi';

  @override
  String get eidInfo => 'Eid e Zakat al-Fitr';

  @override
  String get privateDataNote =>
      'I dati di digiuno e obiettivi restano privati su questo dispositivo.';

  @override
  String get zakatCalculator => 'Calcolatore zakat';

  @override
  String get zakatIntro =>
      'Calcola il 2,5% sulla ricchezza che ha raggiunto il nisab per un anno lunare. I dati non vengono salvati.';

  @override
  String get zakatPrices => 'Prezzi attuali (tua valuta)';

  @override
  String get zakatGoldPrice => 'Prezzo dell’oro al grammo';

  @override
  String get zakatSilverPrice => 'Prezzo dell’argento al grammo';

  @override
  String get zakatAssets => 'Patrimonio';

  @override
  String get zakatCash => 'Contanti e saldi';

  @override
  String get zakatGoldGrams => 'Oro';

  @override
  String get zakatSilverGrams => 'Argento';

  @override
  String get zakatTrade => 'Merci';

  @override
  String get zakatReceivables => 'Crediti esigibili';

  @override
  String get zakatDebts => 'Debiti in scadenza';

  @override
  String get nisabGold => 'Nisab oro (85 g)';

  @override
  String get nisabSilver => 'Nisab argento (595 g)';

  @override
  String get nisabGoldValue => 'Nisab (oro)';

  @override
  String get nisabSilverValue => 'Nisab (argento)';

  @override
  String get zakatNetAssets => 'Patrimonio netto soggetto';

  @override
  String get zakatDue => 'Zakat (2,5%)';

  @override
  String get zakatNotDue => 'Nisab non raggiunto – nessuna zakat dovuta.';

  @override
  String get zakatEnterPrice =>
      'Inserisci il prezzo attuale del metallo scelto.';

  @override
  String get zakatDisclaimer =>
      'Strumento orientativo. Per casi particolari (aziende, pensioni, immobili) chiedi a un sapiente.';

  @override
  String get zakatLearnMore => 'Di più sulla zakat';

  @override
  String get kidsAlphabet => 'Alfabeto arabo';

  @override
  String get kidsSurahs => 'Sure brevi';

  @override
  String get kidsDuas => 'Piccole invocazioni';

  @override
  String get kidsQuiz => 'Quiz';

  @override
  String kidsLearnedOf(int done, int total) {
    return '$done di $total imparati';
  }

  @override
  String kidsBestScore(int score) {
    return 'Miglior punteggio: $score';
  }

  @override
  String kidsStars(int count) {
    return 'Hai raccolto $count stelle!';
  }

  @override
  String get kidsEnterDesc => 'Interfaccia per bambini con PIN dei genitori';

  @override
  String get kidsExit => 'Esci dalla modalità bambini';

  @override
  String get kidsLearned => 'Imparato!';

  @override
  String get kidsMarkLearned => 'Lo so!';

  @override
  String kidsStatsParents(int count, int best) {
    return 'Quiz giocati: $count · Miglior punteggio: $best';
  }

  @override
  String get letterForms => 'Forme: isolata · iniziale · mediana · finale';

  @override
  String get letterFormsLegend => 'da destra a sinistra';

  @override
  String get quizWhichLetter => 'Come si chiama questa lettera?';

  @override
  String get quizWhichProphet => 'Quale profeta è?';

  @override
  String quizAyahCount(String surah) {
    return 'Quanti versetti ha la sura $surah?';
  }

  @override
  String quizResult(int score, int total) {
    return '$score su $total corrette!';
  }

  @override
  String get quizAgain => 'Gioca ancora';

  @override
  String get next => 'Avanti';

  @override
  String get ok => 'OK';

  @override
  String get parentControls => 'Controllo genitori';

  @override
  String get parentControlsDesc =>
      'Con un PIN solo i genitori possono uscire dalla modalità bambini. Il PIN è salvato solo in forma cifrata su questo dispositivo.';

  @override
  String get parentPin => 'PIN genitori';

  @override
  String get pinHint => '4–6 cifre';

  @override
  String get newPin => 'Nuovo PIN';

  @override
  String get setPin => 'Imposta PIN';

  @override
  String get changePin => 'Cambia PIN';

  @override
  String get removePin => 'Rimuovi PIN';

  @override
  String get pinInvalid => 'Il PIN deve avere 4–6 cifre.';

  @override
  String get pinSaved => 'PIN salvato';

  @override
  String get wrongPin => 'PIN errato';

  @override
  String get resetKidsProgress => 'Azzera i progressi del bambino';

  @override
  String get aiIntro =>
      'SIRAJ AI risponde solo con passi della base di conoscenza SIRAJ (Corano, hadith, lezioni) e cita sempre la fonte. I testi di Corano e hadith sono invariati rispetto alle fonti; le spiegazioni del team SIRAJ sono segnalate fino alla revisione dei sapienti. Non genera affermazioni religiose proprie e non sostituisce una fatwa. Le tue domande non vengono salvate.';

  @override
  String get aiHint => 'Fai una domanda, es. “Come si fa il wudu?”';

  @override
  String get aiLoading => 'Caricamento base di conoscenza …';

  @override
  String get aiAsk => 'Chiedi';

  @override
  String get aiSample1 => 'Wudu';

  @override
  String get aiSample2 => 'Digiuno Ramadan';

  @override
  String get aiSample3 => 'Invocazione prima di dormire';

  @override
  String get aiNoAnswer =>
      'Non trovo un passo affidabile su questo nella base di conoscenza di SIRAJ. Non inventerò nulla – chiedi a un sapiente qualificato o riformula la domanda.';

  @override
  String get aiFoundSources => 'Passi pertinenti con le fonti:';

  @override
  String get aiDifferences =>
      'Su questo tema le scuole hanno opinioni diverse – vedi la lezione.';

  @override
  String get aiDisclaimer =>
      'Non è una fatwa. Per questioni personali consulta un sapiente.';

  @override
  String get qiblaAligned => 'Sei rivolto verso la Qibla';

  @override
  String qiblaTurn(int degrees, String direction) {
    return 'Gira di $degrees° a $direction';
  }

  @override
  String get directionLeft => 'sinistra';

  @override
  String get directionRight => 'destra';

  @override
  String get compassUnavailable =>
      'Questo dispositivo non ha un sensore bussola. La direzione è indicata come angolo da nord.';

  @override
  String get compassCalibrate =>
      'Bussola imprecisa: muovi il dispositivo a forma di otto alcune volte e stai lontano da metalli e magneti.';

  @override
  String get compassHowTo =>
      'Tieni il dispositivo in piano. Gira finché l’ago indica il segno in alto. La bussola mostra il nord magnetico; in Europa centrale la differenza è di pochi gradi.';

  @override
  String get notificationsTitle => 'Notifiche di preghiera';

  @override
  String get notificationsEnable => 'Attiva notifiche';

  @override
  String get notificationsEnableDesc =>
      'Programmate sul dispositivo per i prossimi 7 giorni – senza server.';

  @override
  String get notificationsDenied =>
      'Le notifiche non sono state consentite. Puoi abilitarle nelle impostazioni di sistema.';

  @override
  String get notificationsUnsupported =>
      'Le notifiche sono disponibili nell’app Android e iOS, non nel browser.';

  @override
  String get notificationsNote =>
      'Viene usato il suono di sistema. Il suono dell’adhan sarà aggiunto quando sarà disponibile una registrazione con licenza. Gli orari seguono le tue impostazioni di calcolo.';

  @override
  String get reminderNone => 'Solo all’orario';

  @override
  String reminderBefore(int minutes) {
    return 'Anche $minutes min prima';
  }

  @override
  String get soundOn => 'Suono attivo';

  @override
  String get soundOff => 'Silenzioso';

  @override
  String notifPrayerBody(String prayer, String place) {
    return 'È l’ora di $prayer a $place';
  }

  @override
  String notifReminderBody(String prayer, int minutes) {
    return '$prayer tra $minutes minuti';
  }

  @override
  String get playSurah => 'Riproduci recitazione';

  @override
  String get playFromHere => 'Riproduci da qui';

  @override
  String get recitation => 'Recitazione (audio)';

  @override
  String get playbackSpeed => 'Velocità';

  @override
  String get repeatAyah => 'Ripeti ogni versetto';

  @override
  String get audioSourceNote =>
      'L’audio è trasmesso da EveryAyah.com (serve internet) e continua in background.';

  @override
  String get audioError =>
      'Impossibile caricare l’audio – controlla la connessione.';

  @override
  String get play => 'Riproduci';

  @override
  String get pause => 'Pausa';

  @override
  String get stop => 'Stop';

  @override
  String get saved => 'Salvati';

  @override
  String get fullTextSearch => 'Ricerca nel testo';

  @override
  String get fullTextSearchHint => 'Parola, arabo o es. 2:255';

  @override
  String get fullTextSearchDesc =>
      'Cerca nel testo arabo (senza vocali), nella traduzione e nella traslitterazione. Almeno 3 caratteri.';

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count risultati',
      one: '1 risultato',
      zero: 'Nessun risultato',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteAyahs =>
      'Segna i versetti con il cuore per raccoglierli qui.';

  @override
  String get accountTitle => 'Account e sincronizzazione';

  @override
  String get accountNotConfigured =>
      'Questa versione dell’app non ha un backend cloud: accesso e sincronizzazione non sono disponibili e tutti i dati restano su questo dispositivo. Esportazione ed eliminazione sono in «Privacy e dati».';

  @override
  String get accountSignedOutBody =>
      'Con un account puoi sincronizzare segnalibri, preferiti, cronologia del tasbih e impostazioni tra dispositivi. Senza account SIRAJ funziona completamente offline.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get signIn => 'Accedi';

  @override
  String get signUp => 'Crea account';

  @override
  String get signOut => 'Esci';

  @override
  String get invalidEmail => 'Inserisci un indirizzo email valido';

  @override
  String get passwordTooShort => 'Almeno 8 caratteri';

  @override
  String get signUpConfirm =>
      'Quasi fatto: conferma il tuo indirizzo email tramite il link inviato, poi accedi.';

  @override
  String signedInAs(String email) {
    return 'Accesso eseguito come $email';
  }

  @override
  String get syncNow => 'Sincronizza ora';

  @override
  String syncDone(int bookmarks, int favorites, int tasbih) {
    return 'Sincronizzato: $bookmarks segnalibri, $favorites preferiti, $tasbih voci tasbih';
  }

  @override
  String actionFailed(String error) {
    return 'Non riuscito: $error';
  }

  @override
  String get syncScopeNote =>
      'Vengono sincronizzati: segnalibri, avanzamento della lettura, preferiti (āyāt e duʿā), cronologia tasbih, impostazioni di preghiera e dell’app. La posizione è arrotondata a circa 100 m. Diario del Ramadan, progressi di apprendimento e modalità bambini restano sul dispositivo.';

  @override
  String get exportCloudData => 'Esporta dati cloud';

  @override
  String get deleteAccount => 'Elimina account';

  @override
  String get deleteAccountBody =>
      'Il tuo account e tutti i dati nel cloud verranno eliminati definitivamente. I dati su questo dispositivo restano (eliminabili in «Privacy e dati»).';

  @override
  String get accountDeleted => 'Account eliminato';

  @override
  String get accountOffline => 'Solo su questo dispositivo';

  @override
  String get accountSignedOut => 'Non hai effettuato l’accesso';

  @override
  String get readingProgress => 'Avanzamento lettura';

  @override
  String get yourReadingProgress => 'Il tuo avanzamento';

  @override
  String juzOfTotal(int juz) {
    return 'Juz $juz di 30';
  }

  @override
  String get duasSubtitle => 'Invocazioni e dhikr quotidiani';

  @override
  String get islamicCalendar => 'Calendario islamico';

  @override
  String importantDays(int year) {
    return 'Giorni importanti $year AH';
  }

  @override
  String get islamicNewYear => 'Capodanno islamico (1 Muharram)';

  @override
  String get dayOfAshura => 'ʿAshura (10 Muharram)';

  @override
  String get ramadanBegins => 'Inizio del Ramadan (1 Ramadan)';

  @override
  String get eidAlFitr => 'Eid al-Fitr (1 Shawwal)';

  @override
  String get dayOfArafah => 'Giorno di ʿArafa (9 Dhu al-Hijja)';

  @override
  String get eidAlAdha => 'Eid al-Adha (10 Dhu al-Hijja)';

  @override
  String get shareAyah => 'Condividi il versetto';

  @override
  String get shareAsImage => 'Condividi come immagine';

  @override
  String get shareAsText => 'Condividi come testo';

  @override
  String get backgroundColor => 'Colore di sfondo';

  @override
  String get bgEmerald => 'Smeraldo';

  @override
  String get bgNight => 'Blu notte';

  @override
  String get bgViolet => 'Viola';

  @override
  String get bgOlive => 'Oliva';

  @override
  String get bgTerracotta => 'Terracotta';

  @override
  String get bgSand => 'Sabbia';

  @override
  String get bgCream => 'Crema';

  @override
  String get bgBlack => 'Nero';

  @override
  String get ayahTools => 'Altro su questo versetto';

  @override
  String ayahToolsTitle(String key) {
    return 'Versetto $key';
  }

  @override
  String get personalNote => 'Nota personale';

  @override
  String get notePrivateHint =>
      'Salvata solo su questo dispositivo. Mai condivisa né sincronizzata; inclusa nell’esportazione dei dati.';

  @override
  String get noteHint => 'Le tue riflessioni su questo versetto …';

  @override
  String get noteSaved => 'Salvato';

  @override
  String get myNotes => 'Le mie note';

  @override
  String get compareTranslations => 'Traduzioni';

  @override
  String get similarVerses => 'Versetti simili';

  @override
  String get similarVersesNone =>
      'Non esiste un versetto quasi identico a questo.';

  @override
  String get similarVersesNote =>
      'Trovati automaticamente nel testo verificato del Corano. Le parole diverse sono evidenziate – utile per la memorizzazione.';

  @override
  String get openVerse => 'Apri';

  @override
  String get hifzTitle => 'Hifz – memorizzazione';

  @override
  String get hifzIntro =>
      'Scegli i versetti che stai memorizzando. SIRAJ pianifica il ripasso, ripete la recitazione e ti mette alla prova – tutto sul tuo dispositivo.';

  @override
  String get hifzCardEmpty => 'Crea un piano per la tua memorizzazione';

  @override
  String get hifzEmpty => 'Aggiungi prima un passo che stai memorizzando.';

  @override
  String get hifzAdd => 'Aggiungi passo';

  @override
  String get hifzRanges => 'I miei passi';

  @override
  String get hifzSurah => 'Sura';

  @override
  String get hifzFrom => 'Dal versetto';

  @override
  String get hifzTo => 'Al versetto';

  @override
  String get hifzInvalidRange => 'Inserisci un intervallo di versetti valido.';

  @override
  String hifzDue(int count) {
    return 'Da ripassare oggi: $count versetti';
  }

  @override
  String get hifzNothingDue => 'Oggi non c’è nulla da ripassare.';

  @override
  String get hifzStartReview => 'Ripassa';

  @override
  String get hifzStartTest => 'Test';

  @override
  String hifzStrong(int strong, int total) {
    return '$strong di $total versetti consolidati';
  }

  @override
  String get hifzListen => 'Ascolta (3× per versetto)';

  @override
  String get hifzRemove => 'Rimuovi passo';

  @override
  String get hifzScheduleNote =>
      'Il ripasso segue la ripetizione dilazionata: i versetti che conosci bene tornano meno spesso, quelli deboli più spesso. Un versetto è consolidato quando supera un intervallo di tre settimane.';

  @override
  String get hifzRecallPrompt => 'Recita il versetto a memoria, poi mostralo.';

  @override
  String get hifzPrevious => 'Versetto precedente';

  @override
  String get hifzSurahStart => 'Inizio della sura';

  @override
  String get hifzReveal => 'Mostra';

  @override
  String get recallAgain => 'Di nuovo';

  @override
  String get recallHard => 'Difficile';

  @override
  String get recallGood => 'Bene';

  @override
  String get recallEasy => 'Facile';

  @override
  String hifzSessionDone(int count) {
    return 'Fatto – $count ripassi oggi.';
  }

  @override
  String get hifzQuestionNext => 'Quale versetto viene dopo?';

  @override
  String get hifzQuestionSurah => 'Da quale sura è questo versetto?';

  @override
  String get hifzQuestionWord => 'Quale parola manca?';

  @override
  String get hifzCorrect => 'Corretto!';

  @override
  String get hifzWrong => 'Non proprio – la risposta corretta è evidenziata.';

  @override
  String hifzScore(int score, int total) {
    return 'Risultato: $score su $total';
  }

  @override
  String get quizRestart => 'Nuovo test';

  @override
  String get tomorrow => 'Domani';

  @override
  String get sunset => 'tramonto';

  @override
  String get endWarningOff => 'Nessun avviso prima della fine dell’orario';

  @override
  String endWarningBefore(int minutes, String end) {
    return 'Avvisa $minutes min prima della fine ($end)';
  }

  @override
  String notifEndBody(String prayer, String time) {
    return 'L’orario di $prayer termina alle $time. Se non hai ancora pregato, è il momento.';
  }

  @override
  String get sunQiblaTitle => 'Trova la Qibla con il sole';

  @override
  String get sunQiblaDesc =>
      'Senza bussola: in questi orari il sole si trova esattamente nella direzione della Qibla nel tuo luogo, o esattamente all’opposto. Calcolato dalla posizione del sole – indipendente dalla bussola del telefono.';

  @override
  String get sunQiblaNone =>
      'Oggi e domani il sole non è abbastanza alto in direzione della Qibla nel tuo luogo.';

  @override
  String get sunQiblaFacing => 'Guarda verso il sole: quella è la Qibla.';

  @override
  String get sunQiblaShadow =>
      'Il sole è esattamente opposto: l’ombra di un bastone verticale indica la Qibla.';

  @override
  String get prayerLogTitle => 'Diario della preghiera';

  @override
  String get prayerLogDesc =>
      'Annota in privato come hai pregato – con contatore qada';

  @override
  String get prayerLogPrivacy =>
      'Solo per te: salvato solo su questo dispositivo, mai condiviso, confrontato o valutato.';

  @override
  String get prayerNotYet => 'L’orario non è ancora iniziato.';

  @override
  String get markJamaah => 'In congregazione';

  @override
  String get markOnTime => 'In orario';

  @override
  String get markLate => 'Più tardi';

  @override
  String get markMissed => 'Mancata';

  @override
  String get prayerLogOverview => 'Panoramica';

  @override
  String get last30Days => 'Ultimi 30 giorni';

  @override
  String logSummary(int prayed, int logged, int onTime) {
    return '$prayed su $logged preghiere registrate compiute, $onTime in orario';
  }

  @override
  String get logSummaryEmpty => 'Ancora nulla registrato.';

  @override
  String get qadaTitle => 'Preghiere da recuperare (qada)';

  @override
  String prayerQadaOpen(int count) {
    return 'Da recuperare: $count';
  }

  @override
  String get qadaMadeUpOne => '+1 recuperata';

  @override
  String get qadaUndo => 'Annulla';

  @override
  String get qadaEarlier => 'Preghiere mancate in precedenza';

  @override
  String get qadaEarlierDesc =>
      'Numero di preghiere che dovevi già recuperare prima di SIRAJ. Tocca una preghiera per modificarlo.';

  @override
  String get qadaNote =>
      'Le preghiere segnate come “mancata” vengono contate automaticamente. Tocca una preghiera per inserire quelle precedenti. Per la tua situazione personale chiedi a un sapiente.';

  @override
  String get calendarNote =>
      'Calcolato con il calendario Umm al-Qura. L’avvistamento locale della luna può differire di un giorno – regolabile in Preghiera → Impostazioni.';

  @override
  String get previousMonth => 'Mese precedente';

  @override
  String get nextMonth => 'Mese successivo';

  @override
  String get quranName => 'Corano';

  @override
  String get personalSection => 'Personale';

  @override
  String get edit => 'Modifica';

  @override
  String get khatmTitle => 'Piano di khatm';

  @override
  String get khatmDesc =>
      'Leggi tutto il Corano entro una data scelta. La porzione giornaliera si adatta da sola se salti un giorno.';

  @override
  String get khatmCardEmpty =>
      'Fissa un obiettivo: leggere tutto il Corano entro una data';

  @override
  String get khatmStart => 'Avvia il piano';

  @override
  String get khatmTargetDate => 'Data obiettivo';

  @override
  String get khatmAlreadyRead => 'Già letto fino a pagina (0 = dall’inizio)';

  @override
  String khatmToday(int from, int to) {
    return 'Oggi: pagine $from–$to';
  }

  @override
  String khatmPages(int count) {
    return '$count pagine';
  }

  @override
  String khatmProgress(int done, int days) {
    return '$done di 604 pagine · ancora $days giorni';
  }

  @override
  String get khatmRead => 'Leggi';

  @override
  String get khatmMarkDone => 'Fatto';

  @override
  String get khatmReadUpTo => 'Letto fino a pagina …';

  @override
  String get khatmPageField => 'Pagina (1–604)';

  @override
  String get khatmTodayDone => 'Porzione di oggi completata';

  @override
  String get khatmOverdue =>
      'La data è passata – le pagine rimanenti sono previste oggi. Puoi scegliere una nuova data.';

  @override
  String get khatmFinished => 'Khatm completato – che Allah lo accetti.';

  @override
  String get khatmStop => 'Termina il piano';

  @override
  String get khatmNewDate => 'Nuova data';

  @override
  String khatmLastRead(int page) {
    return 'Ultima nel lettore: pagina $page – usala';
  }

  @override
  String khatmPerDay(int count) {
    return '≈ $count pagine al giorno';
  }

  @override
  String get khatmUndo => 'Annulla la voce di oggi';

  @override
  String get hifzHideAlternate => 'Nascondi una parola su due';

  @override
  String get hifzHideAlternateDesc =>
      'Esercizio: ricorda le parole nascoste, poi scopri tutto il versetto.';

  @override
  String get journalTitle => 'Diario di riflessione';

  @override
  String get journalDesc =>
      'I tuoi pensieri – privati, solo su questo dispositivo.';

  @override
  String get journalNew => 'Nuova voce';

  @override
  String get journalEmpty => 'Ancora nessuna voce.';

  @override
  String get journalPrompt =>
      'Spunto: cosa ti dice oggi il versetto del giorno?';

  @override
  String get journalHint => 'A cosa pensi oggi?';

  @override
  String get journalLinkAyah => 'Collega al versetto del giorno';

  @override
  String get journalDeleteConfirm => 'Eliminare questa voce?';

  @override
  String get debtsTitle => 'Registro dei debiti';

  @override
  String get debtsDesc =>
      'Scrivi i debiti, come indica il Corano nella sura 2, versetto 282. Solo su questo dispositivo.';

  @override
  String get debtsReadAyah => 'Leggi il versetto 2:282';

  @override
  String get debtOwedToMe => 'Mi devono';

  @override
  String get debtIOwe => 'Devo io';

  @override
  String get debtAdd => 'Aggiungi voce';

  @override
  String get debtPerson => 'Persona';

  @override
  String get debtAmount => 'Importo';

  @override
  String get debtCurrency => 'Valuta';

  @override
  String get debtDate => 'Data';

  @override
  String get debtDue => 'Scadenza';

  @override
  String get debtNoDue => 'Senza scadenza';

  @override
  String get debtWitness => 'Testimone (facoltativo)';

  @override
  String get debtNote => 'Nota (facoltativa)';

  @override
  String get debtOpenLabel => 'Aperto';

  @override
  String get debtRepaid => 'Restituito';

  @override
  String get debtForgiven => 'Condonato';

  @override
  String get debtRepay => 'Registra rimborso';

  @override
  String get debtForgive => 'Condona';

  @override
  String get debtForgiveNote =>
      'Il Corano definisce migliore per te dare respiro al debitore o condonare il debito come elemosina (2:280).';

  @override
  String get debtOverdue => 'Scaduto';

  @override
  String get debtsEmpty => 'Nessuna voce aperta.';

  @override
  String debtsOpenTotal(String amount) {
    return 'Aperto: $amount';
  }

  @override
  String debtPaidOf(String paid, String total) {
    return '$paid di $total restituiti';
  }

  @override
  String get debtsClosed => 'Chiusi';

  @override
  String get debtReopen => 'Riapri';

  @override
  String get invalidAmount => 'Inserisci un importo valido.';

  @override
  String get sadaqahTitle => 'Registro della sadaqa';

  @override
  String get sadaqahDesc =>
      'Le tue donazioni – private, solo su questo dispositivo. Utili ad es. per la dichiarazione dei redditi.';

  @override
  String get sadaqahAdd => 'Aggiungi donazione';

  @override
  String get sadaqahRecipient => 'Destinatario (facoltativo)';

  @override
  String get sadaqahReceipt => 'Ricevuta disponibile';

  @override
  String sadaqahYear(int year) {
    return 'Anno $year';
  }

  @override
  String get sadaqahTotal => 'Totale';

  @override
  String get sadaqahWithReceipt => 'Di cui con ricevuta';

  @override
  String get sadaqahExport => 'Condividi l’anno come CSV';

  @override
  String get sadaqahEmpty => 'Ancora nessuna donazione quest’anno.';

  @override
  String get previousYear => 'Anno precedente';

  @override
  String get nextYear => 'Anno successivo';

  @override
  String get icsTitle => 'Orari di preghiera nel calendario';

  @override
  String get icsDesc =>
      'Crea un file di calendario (.ics) con i tuoi orari – ad es. per bloccarli nel calendario di lavoro.';

  @override
  String get icsDays => 'Periodo';

  @override
  String icsDaysValue(int count) {
    return '$count giorni';
  }

  @override
  String get icsDuration => 'Durata per preghiera';

  @override
  String icsMinutes(int count) {
    return '$count min';
  }

  @override
  String get icsNeutral => 'Titolo neutro “Occupato”';

  @override
  String get icsNeutralDesc => 'I colleghi vedono solo che sei occupato.';

  @override
  String get icsBusy => 'Occupato';

  @override
  String get icsShare => 'Condividi file calendario';

  @override
  String get icsNote =>
      'Gli orari seguono la tua posizione e il metodo di calcolo. Se cambiano, ricrea il file.';

  @override
  String get hifzSabaq => 'Sabaq (nuovo)';

  @override
  String get hifzSabqi => 'Sabqi (recente)';

  @override
  String get hifzManzil => 'Manzil (consolidato)';

  @override
  String get hifzSabaqDesc => 'Versetti nuovi non ancora ricordati';

  @override
  String get hifzSabqiDesc => 'Versetti memorizzati di recente';

  @override
  String get hifzManzilDesc => 'Versetti tenuti per tre settimane';

  @override
  String get hifzGroupsNote =>
      'I tre gruppi seguono la divisione classica delle scuole di hifz: sabaq = nuova lezione, sabqi = ripasso recente, manzil = ripasso di ciò che è consolidato. Tocca un gruppo per ripassare solo quello (da ripassare / totale).';

  @override
  String get hifzReminderTitle => 'Promemoria hifz';

  @override
  String get hifzReminderDesc =>
      'Solo nei giorni in cui ci sono versetti da ripassare';

  @override
  String get hifzReminderTime => 'Orario';

  @override
  String notifHifzBody(int count) {
    return 'Oggi hai $count versetti da ripassare.';
  }

  @override
  String get calendarExport => 'Giorni islamici nel calendario (3 anni)';

  @override
  String get duaMemoTitle => 'Imparare le duʿā a memoria';

  @override
  String get duaMemoEmpty =>
      'Tocca l’icona del tocco su una duʿā per impararla.';

  @override
  String get duaMemoHow =>
      'SIRAJ mostra il significato, tu reciti la duʿā a memoria e poi la scopri. Quelle che sai tornano meno spesso, quelle deboli più spesso.';

  @override
  String duaMemoDue(int count) {
    return 'Da ripassare oggi: $count duʿā';
  }

  @override
  String get duaMemoAdd => 'Impara a memoria';

  @override
  String get duaMemoRemove => 'Rimuovi dall’elenco';

  @override
  String get duaMemoPrompt =>
      'Recita a memoria la duʿā con questo significato, poi scoprila.';

  @override
  String get habitsTitle => 'Abitudini';

  @override
  String get habitsDesc =>
      'Buone abitudini per te – senza serie né classifiche, solo su questo dispositivo.';

  @override
  String get habitsEmpty => 'Ancora nessuna abitudine.';

  @override
  String get habitAdd => 'Aggiungi abitudine';

  @override
  String get habitName => 'Nome';

  @override
  String habitSummary(int week, int month) {
    return 'In $week degli ultimi 7 giorni · in $month degli ultimi 30 giorni';
  }

  @override
  String habitDeleteConfirm(String name) {
    return 'Eliminare “$name” e la sua cronologia?';
  }

  @override
  String get habitsNote =>
      'Volutamente senza contatori di serie: un giorno saltato non azzera nulla.';

  @override
  String get habitSugQuran => 'Leggere il Corano';

  @override
  String get habitSugMorning => 'Adhkār del mattino';

  @override
  String get habitSugEvening => 'Adhkār della sera';

  @override
  String get habitSugSadaqah => 'Dare sadaqa';

  @override
  String get previous => 'Precedente';

  @override
  String get showMore => 'Mostra altro';

  @override
  String get sourceLabel => 'Fonte';

  @override
  String get sectionQuranStudy => 'Studio del Corano';

  @override
  String get gNoun => 'Nome';

  @override
  String get gVerb => 'Verbo';

  @override
  String get gParticle => 'Particella';

  @override
  String get gProperNoun => 'Nome proprio';

  @override
  String get gAdjective => 'Aggettivo';

  @override
  String get gActiveParticiple => 'Participio attivo';

  @override
  String get gPassiveParticiple => 'Participio passivo';

  @override
  String get gVerbalNoun => 'Nome verbale (masdar)';

  @override
  String get gPronoun => 'Pronome';

  @override
  String get gDemonstrative => 'Dimostrativo';

  @override
  String get gRelative => 'Pronome relativo';

  @override
  String get gTimeAdverb => 'Avverbio di tempo';

  @override
  String get gPlaceAdverb => 'Avverbio di luogo';

  @override
  String get gInterrogative => 'Interrogativo';

  @override
  String get gPerfect => 'Perfetto (compiuto)';

  @override
  String get gImperfect => 'Imperfetto (incompiuto)';

  @override
  String get gImperative => 'Imperativo';

  @override
  String get gPassive => 'Passivo';

  @override
  String get gPerson1 => '1ª persona';

  @override
  String get gPerson2 => '2ª persona';

  @override
  String get gPerson3 => '3ª persona';

  @override
  String get gMasculine => 'maschile';

  @override
  String get gFeminine => 'femminile';

  @override
  String get gSingular => 'singolare';

  @override
  String get gDual => 'duale';

  @override
  String get gPlural => 'plurale';

  @override
  String get gNominative => 'nominativo';

  @override
  String get gAccusative => 'accusativo';

  @override
  String get gGenitive => 'genitivo';

  @override
  String get gDefinite => 'determinato (con al-)';

  @override
  String get gIndefinite => 'indeterminato';

  @override
  String get gPreposition => 'Preposizione';

  @override
  String get gConjunction => 'Congiunzione';

  @override
  String get gNegation => 'Negazione';

  @override
  String gVerbForm(String form) {
    return 'Forma $form';
  }

  @override
  String get wordStudyTitle => 'Arabo coranico';

  @override
  String get wordStudyShort => 'Parole, radici, grammatica, flashcard';

  @override
  String get wordStudyDesc =>
      'Le parole più frequenti del Corano con radice, grammatica e tutti i versetti in cui compaiono. Aggiungile alle flashcard: tornano a intervalli crescenti, come nello hifz.';

  @override
  String get wordTitle => 'Parola';

  @override
  String get wordRoot => 'Radice';

  @override
  String get wordLemma => 'Lemma';

  @override
  String get wordAll => 'Tutte';

  @override
  String get wordCards => 'Flashcard delle parole';

  @override
  String get wordQuiz => 'Quiz di parole';

  @override
  String get wordQuizFromDeck => 'Dalle tue flashcard';

  @override
  String get wordQuizFromTop => 'Dalle 300 parole più frequenti';

  @override
  String get wordDeckAdd => 'Aggiungi alle flashcard';

  @override
  String get wordDeckRemove => 'Rimuovi dalle flashcard';

  @override
  String get wordDeckEmpty =>
      'Ancora nessuna parola. Tocca l’icona della carta su una parola.';

  @override
  String get wordDeckEmptyShort => 'Ancora vuote';

  @override
  String get wordSearchHint => 'Parola araba o radice (es. صبر)';

  @override
  String get wordNoResults => 'Nessun risultato.';

  @override
  String get wordReviewPrompt =>
      'Ricordi radice e forma? Leggi il versetto, poi scopri.';

  @override
  String get wordQRoot => 'A quale radice appartiene questa parola?';

  @override
  String get wordQPos => 'Che tipo di parola è?';

  @override
  String get wordQVerse =>
      'In quale versetto compare questa parola? (traduzioni di versetti interi)';

  @override
  String get wordSourceNote =>
      'Radici, lemmi e grammatica: Quranic Arabic Corpus (corpus.quran.com, GNU GPL), senza modifiche.';

  @override
  String get wordNoMeaningNote =>
      'SIRAJ volutamente non mostra significati parola per parola: manca una fonte verificata. Il senso viene dalla traduzione verificata dell’intero versetto.';

  @override
  String wordOccurrences(int count) {
    return '$count× nel Corano';
  }

  @override
  String wordInVerses(int count) {
    return 'in $count versetti';
  }

  @override
  String rootSummary(int lemmas, int verses) {
    return '$lemmas parole · in $verses versetti';
  }

  @override
  String get ayahWordsTitle => 'Parole del versetto';

  @override
  String get ayahWordsUnaligned =>
      'Il corpus divide questo versetto in modo leggermente diverso dal testo del Mushaf; le parole sono mostrate senza abbinamento.';

  @override
  String get topicsTitle => 'Temi del Corano';

  @override
  String get topicsShort => 'Pazienza, gratitudine, famiglia …';

  @override
  String get topicsDesc =>
      'Trova versetti su un tema. Un tema è definito da parole arabe (es. pazienza = parole della radice ص ب ر); i versetti sono trovati tramite il Quranic Arabic Corpus, non scelti a mano.';

  @override
  String get topicsNotRuling =>
      'Non è una fatwa né un parere giuridico: un singolo versetto non è un verdetto. Leggi il contesto e un tafsir e chiedi a una persona qualificata.';

  @override
  String get topicsRootSearch => 'Cerca una radice';

  @override
  String get topicsRootHint => 'Lettere della radice, es. رحم';

  @override
  String topicHow(String roots, int count) {
    return 'Versetti con parole della radice $roots: $count versetti. Non ogni passo tratta il tema a fondo.';
  }

  @override
  String get topicStudyWord => 'Studia questa parola';

  @override
  String get topicPatience => 'Pazienza';

  @override
  String get topicGratitude => 'Gratitudine';

  @override
  String get topicJustice => 'Giustizia';

  @override
  String get topicForgiveness => 'Perdono';

  @override
  String get topicFear => 'Paura e tristezza';

  @override
  String get topicFamily => 'Famiglia';

  @override
  String get topicMercy => 'Misericordia';

  @override
  String get topicRepentance => 'Pentimento (tawba)';

  @override
  String get topicTrust => 'Fiducia in Allah';

  @override
  String get topicTruthfulness => 'Sincerità';

  @override
  String get topicCharity => 'Carità (sadaqa)';

  @override
  String get topicRemembrance => 'Ricordo (dhikr)';

  @override
  String get topicPrayer => 'Preghiera';

  @override
  String get tafsirTitle => 'Tafsir';

  @override
  String get tafsirCompare => 'Apri il confronto dei tafsir';

  @override
  String get tafsirChoose => 'Edizioni affiancate';

  @override
  String get tafsirNoOwnLanguage =>
      'Nessun tafsir verificato per la tua lingua; sono mostrate le lingue disponibili.';

  @override
  String get tafsirNone =>
      'Questa edizione non ha una voce per questo versetto.';

  @override
  String tafsirGrouped(String key) {
    return 'Voce comune dal versetto $key';
  }

  @override
  String get tafsirNote =>
      'I testi sono citati alla lettera e per intero, con opera e autore. SIRAJ non riassume, non valuta e non genera interpretazioni.';

  @override
  String get tafsirSourceLine =>
      'Fonte: quran.com / QUL (tarteel.ai) tramite spa5k/tafsir_api v1.2.3. Al-Mukhtasar: Tafsir Center for Quranic Studies (pubblicato liberamente su QuranEnc). Al-Jalalayn: opera classica (XV sec.).';

  @override
  String get journeysTitle => 'Percorsi nelle sure';

  @override
  String get journeysShort => 'Sezione per sezione con tafsir';

  @override
  String get journeysDesc =>
      'Impara una sura sezione per sezione: leggi, leggi alla lettera un tafsir verificato, comprendi le parole chiave, rifletti e verificati. Le sezioni seguono le pagine del Mushaf di Medina.';

  @override
  String get journeysStarted => 'Iniziati';

  @override
  String get journeysSearch => 'Cerca sura (nome o numero)';

  @override
  String journeySections(int count) {
    return '$count sezioni';
  }

  @override
  String journeySection(int n) {
    return 'Sezione $n';
  }

  @override
  String get journeySectionsTitle => 'Sezioni';

  @override
  String journeyVerses(int from, int to) {
    return 'Versetti $from–$to';
  }

  @override
  String journeyPage(int page) {
    return 'Pagina $page';
  }

  @override
  String journeyPages(int from, int to) {
    return 'Pagine $from–$to';
  }

  @override
  String journeySajda(String verses) {
    return 'Prosternazione al versetto $verses';
  }

  @override
  String get journeyMetaSource =>
      'Luogo di rivelazione, numero di versetti, pagine e prosternazioni dai metadati dell’edizione (Tanzil). Per alcune sure gli studiosi divergono sul luogo.';

  @override
  String get journeyKeywords => 'Parole chiave';

  @override
  String get journeyKeywordsNote =>
      'Calcolate dal corpus: parole frequenti qui e più rare nel resto del Corano. Nessuna interpretazione.';

  @override
  String get journeyStep1 => '1 · Leggi';

  @override
  String get journeyStep2 => '2 · Contesto dal tafsir';

  @override
  String get journeyStep3 => '3 · Rifletti (privato)';

  @override
  String get journeyStep4 => '4 · Verificati';

  @override
  String journeyTafsirFrom(String name, String author) {
    return 'Alla lettera da: $name ($author)';
  }

  @override
  String journeyTafsirOn(String key) {
    return 'Sul versetto $key';
  }

  @override
  String get reflectQ1 =>
      'Quale versetto di questa sezione ti parla di più, e perché?';

  @override
  String get reflectQ2 => 'Cosa capisci diversamente dopo il tafsir?';

  @override
  String get reflectQ3 => 'Cosa vuoi ricordare per la tua vita quotidiana?';

  @override
  String get journeyQTranslation => 'Quale versetto ha questo significato?';

  @override
  String get journeyQNext => 'Quale versetto segue?';

  @override
  String get journeyNoQuiz => 'Versetti insufficienti per un quiz.';

  @override
  String get journeyMarkDone => 'Completa la sezione';

  @override
  String get journeyMarkUndone => 'Segna come aperta';

  @override
  String get journeyReset => 'Azzera i progressi di questa sura';

  @override
  String get examTitle => 'Esame di hifz';

  @override
  String get examCardDesc =>
      'Inizi, finali, parole mancanti, ordine – per ogni sura';

  @override
  String get examDesc =>
      'Scegli una sura o un intervallo di versetti. Tutte le domande usano alla lettera il testo verificato.';

  @override
  String get examSurah => 'Sura';

  @override
  String examRange(int from, int to) {
    return 'Versetti $from–$to';
  }

  @override
  String get examKinds => 'Tipi di domanda';

  @override
  String get examCount => 'Numero di domande';

  @override
  String get examStart => 'Inizia l’esame';

  @override
  String get examChange => 'Nuovo esame';

  @override
  String get examEmpty =>
      'Impossibile creare domande. Scegli più versetti o altri tipi.';

  @override
  String get examNote =>
      'I versetti sbagliati che memorizzi nello hifz tornano oggi in ripasso.';

  @override
  String get examMistakes => 'Errori';

  @override
  String get examMistakesNote => 'Tocca un versetto per leggerlo nel Mushaf.';

  @override
  String get examUndo => 'Annulla l’ultima scelta';

  @override
  String get examQStart => 'Come inizia il versetto che finisce così?';

  @override
  String get examQEnd => 'Come finisce questo versetto?';

  @override
  String get examQOrder => 'Tocca i versetti nell’ordine giusto.';

  @override
  String get examKindNext => 'Versetto successivo';

  @override
  String get examKindSurah => 'Quale sura';

  @override
  String get examKindWord => 'Parola mancante';

  @override
  String get examKindStart => 'Inizio del versetto';

  @override
  String get examKindEnd => 'Fine del versetto';

  @override
  String get examKindOrder => 'Ordine';

  @override
  String get challengeTitle => 'Sfida quotidiana';

  @override
  String get challengeShort => '5 domande con fonti, ogni giorno';

  @override
  String get challengeDesc =>
      'Cinque domande su Corano, hadith, profeti e arabo coranico. Ogni risposta indica la fonte. Gli errori tornano nei giorni seguenti; la difficoltà si adatta.';

  @override
  String get challengeCatQuran => 'Corano';

  @override
  String get challengeCatHadith => 'Hadith';

  @override
  String get challengeCatProphets => 'Profeti';

  @override
  String get challengeCatArabic => 'Arabo';

  @override
  String challengeLevel(int level) {
    return 'Livello $level';
  }

  @override
  String get challengeQSurah => 'Da quale sura è questo versetto?';

  @override
  String challengeQCount(String surah) {
    return 'Quanti versetti ha la sura $surah?';
  }

  @override
  String challengeQRev(String surah) {
    return 'La sura $surah è meccana o medinese (classificazione comune)?';
  }

  @override
  String get challengeQProphet =>
      'Quale profeta è nominato in questo versetto?';

  @override
  String get challengeQProphetName => 'Quale profeta è?';

  @override
  String get challengeQHadith =>
      'In quale raccolta si trova questa narrazione?';

  @override
  String get challengeWrongAgain =>
      'Non proprio – questa domanda tornerà nei prossimi giorni.';

  @override
  String challengeSourceQuran(String key) {
    return 'Corano $key';
  }

  @override
  String get challengeSourceMeta =>
      'Metadati dell’edizione del Corano (Tanzil)';

  @override
  String get challengeHadithEnglish =>
      'Il testo dell’hadith è nella traduzione inglese verificata; non c’è una traduzione verificata nella tua lingua.';

  @override
  String challengeDone(int right, int total) {
    return '$right su $total corrette';
  }

  @override
  String get challengeTomorrow => 'Domani nuove domande.';

  @override
  String challengeRetryNote(int count) {
    return '$count domande in attesa di essere riproposte.';
  }

  @override
  String get challengeNoSeerah =>
      'Non ci sono ancora domande sulla Sira: manca una fonte verificata.';

  @override
  String get planTitle => 'Il mio piano di oggi';

  @override
  String get planDesc =>
      'SIRAJ raccoglie tutto ciò che è da ripassare da hifz, flashcard e duʿā. Prima il dimenticato, poi il più in ritardo – fino al tuo obiettivo. Il resto aspetta domani.';

  @override
  String get planToday => 'Oggi';

  @override
  String planReviews(int count) {
    return '$count ripassi';
  }

  @override
  String planForgotten(int count) {
    return '$count dimenticate';
  }

  @override
  String planOverdue(int count) {
    return '$count in ritardo';
  }

  @override
  String planDueToday(int count) {
    return '$count per oggi';
  }

  @override
  String planDeferred(int count) {
    return 'Altri $count ripassi sono spostati a domani.';
  }

  @override
  String get planCapacity => 'Obiettivo giornaliero (ripassi)';

  @override
  String get planChallengeOpen => 'Ancora aperta';

  @override
  String get planChallengeDone => 'Completata oggi';

  @override
  String get planAdapt => 'Adattamento ai risultati';

  @override
  String planRate(int percent) {
    return 'Negli ultimi 14 giorni il $percent % delle risposte era corretto.';
  }

  @override
  String get planNoData =>
      'Ancora poche risposte per una valutazione (almeno 10).';

  @override
  String planNewWords(int count) {
    return 'Consiglio: $count parole nuove al giorno (meno se dimentichi molto, di più se quasi tutto resta).';
  }

  @override
  String planAddWords(int count) {
    return 'Aggiungi le prossime $count parole';
  }

  @override
  String get planWeak => 'Punti deboli';

  @override
  String planWeakCards(String area, int count) {
    return '$area: $count carte spesso dimenticate';
  }

  @override
  String get planWeakHint =>
      'Le aree sotto il 70 % hanno automaticamente la priorità.';

  @override
  String get planPrivacy =>
      'Tutti i dati restano su questo dispositivo. Nessuna classifica, nessun confronto.';

  @override
  String get studioTitle => 'Studio audio';

  @override
  String get studioShort => 'Ripeti, velocità, registrazione';

  @override
  String get studioDesc =>
      'Ascolta versetti singoli o un intervallo quante volte vuoi, al tuo ritmo. Segna sezioni e registra la tua recitazione per confrontarla.';

  @override
  String get studioRepeat => 'Ogni versetto';

  @override
  String get studioCycles => 'Intero intervallo';

  @override
  String get studioSpeed => 'Velocità';

  @override
  String get studioPlay => 'Riproduci';

  @override
  String get studioStop => 'Stop';

  @override
  String get studioMark => 'Segna';

  @override
  String studioNow(String key) {
    return 'Ora: $key';
  }

  @override
  String get studioAudioError =>
      'Impossibile caricare l’audio (serve Internet).';

  @override
  String studioMoreVerses(int count) {
    return '… e altri $count versetti';
  }

  @override
  String get studioMarks => 'Sezioni segnate';

  @override
  String get studioMarksEmpty =>
      'Nessun segno. Scegli un intervallo e tocca “Segna”.';

  @override
  String get studioRecordTitle => 'La tua recitazione';

  @override
  String get studioRecordDesc =>
      'Registrati e ascoltati subito dopo il recitatore. La registrazione resta su questo dispositivo.';

  @override
  String studioRecordStart(int surah, int from, int to) {
    return 'Registra ($surah:$from–$to)';
  }

  @override
  String get studioRecordStop => 'Ferma la registrazione';

  @override
  String get studioNoPermission =>
      'Nessun accesso al microfono. Consentilo nelle impostazioni.';

  @override
  String get studioPlayOwn => 'La mia registrazione';

  @override
  String get studioCompare => 'Confronta: prima il recitatore, poi io';

  @override
  String get studioNoVerdict =>
      'SIRAJ non valuta automaticamente la recitazione né dà giudizi di tajwīd. Falla verificare da un insegnante qualificato.';

  @override
  String get studioPrivacy =>
      'Le registrazioni non vengono mai caricate. “Elimina tutti i dati” le rimuove. Nel browser durano fino al ricaricamento.';

  @override
  String get proTitle => 'SIRAJ Pro';

  @override
  String get proTagline =>
      'Sostieni SIRAJ e ottieni strumenti aggiuntivi per hifz e studio.';

  @override
  String get proFreeStays =>
      'Tutto ciò che è gratuito resta gratuito: Corano, orari di preghiera, du‘a, hifz e studio.';

  @override
  String get proIncludes => 'Incluso in Pro';

  @override
  String get proFeatureStats =>
      'Statistiche di studio: risposte e precisione per area in 12 settimane';

  @override
  String get proFeatureSupport =>
      'Sostieni lo sviluppo e la revisione scientifica dei contenuti';

  @override
  String get proActive => 'Pro è attivo';

  @override
  String proRenewsOn(String date) {
    return 'Si rinnova il $date';
  }

  @override
  String proEndsOn(String date) {
    return 'Annullato – Pro resta attivo fino al $date';
  }

  @override
  String get proPlanMonthly => 'Abbonamento mensile';

  @override
  String get proPlanYearly => 'Abbonamento annuale';

  @override
  String proPlanOther(String plan) {
    return 'Abbonamento ($plan)';
  }

  @override
  String get proTestPurchase => 'Acquisto di prova (tester di licenza)';

  @override
  String get proGrace =>
      'L’ultimo pagamento non è riuscito. Pro resta attivo per ora: aggiorna il metodo di pagamento in Google Play.';

  @override
  String get proOnHold =>
      'Pro è sospeso perché il pagamento non è riuscito. Aggiorna il metodo di pagamento in Google Play e Pro tornerà attivo automaticamente.';

  @override
  String get proPending =>
      'Il pagamento è ancora in sospeso. Pro verrà attivato non appena Google Play lo conferma.';

  @override
  String get proExpired => 'Il tuo abbonamento Pro è scaduto.';

  @override
  String get proRevoked => 'Questo acquisto è stato rimborsato o revocato.';

  @override
  String get proChoosePlan => 'Scegli un abbonamento';

  @override
  String get proSubscribe => 'Abbonati';

  @override
  String get proRestore => 'Ripristina acquisti';

  @override
  String get proManage => 'Gestisci abbonamento';

  @override
  String get proLoadingOffers => 'Caricamento delle offerte da Google Play …';

  @override
  String get proNoOffers =>
      'L’abbonamento non è ancora disponibile in Google Play.';

  @override
  String get proOffersError =>
      'Impossibile caricare le offerte da Google Play.';

  @override
  String get proRetry => 'Riprova';

  @override
  String proUnitShortDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: 'giorno',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settimane',
      one: 'settimana',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: 'mese',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni',
      one: 'anno',
    );
    return '$_temp0';
  }

  @override
  String proUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count giorni',
      one: '1 giorno',
    );
    return '$_temp0';
  }

  @override
  String proUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count settimane',
      one: '1 settimana',
    );
    return '$_temp0';
  }

  @override
  String proUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesi',
      one: '1 mese',
    );
    return '$_temp0';
  }

  @override
  String proUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count anni',
      one: '1 anno',
    );
    return '$_temp0';
  }

  @override
  String proPricePer(String price, String period) {
    return '$price / $period';
  }

  @override
  String proFreeFor(String duration) {
    return '$duration gratis';
  }

  @override
  String proIntroFor(String price, String period, String duration) {
    return '$price / $period per $duration';
  }

  @override
  String proThen(String price) {
    return 'poi $price';
  }

  @override
  String get proLegal =>
      'L’abbonamento si rinnova automaticamente al prezzo indicato finché non lo annulli. Puoi annullarlo in qualsiasi momento in Google Play alla voce “Abbonamenti”; Pro resta attivo fino alla fine del periodo pagato. Prezzi e valuta provengono direttamente da Google Play.';

  @override
  String get proSignInNeeded =>
      'Accedi perché Pro sia collegato al tuo account SIRAJ e possa essere ripristinato su altri dispositivi.';

  @override
  String get proSignIn => 'Accedi';

  @override
  String get proNoBackend =>
      'Questa versione è stata creata senza server. Pro non è disponibile qui; tutte le altre funzioni funzionano offline.';

  @override
  String get proNotConfigured =>
      'Pro non è ancora configurato in questa versione.';

  @override
  String get proAndroidOnly =>
      'Al momento Pro si può acquistare solo nell’app Android tramite Google Play. Un abbonamento esistente vale anche qui dopo l’accesso.';

  @override
  String get proStoreUnavailable =>
      'Google Play non è disponibile su questo dispositivo.';

  @override
  String get proPhasePurchasing => 'Apertura di Google Play …';

  @override
  String get proPhaseVerifying => 'Conferma dell’acquisto con Google Play …';

  @override
  String get proPhaseSuccess => 'Grazie! SIRAJ Pro ora è attivo.';

  @override
  String get proPhaseCanceled =>
      'Acquisto annullato. Non è stato addebitato nulla.';

  @override
  String get proPhaseFailed => 'Impossibile completare l’acquisto.';

  @override
  String get proPhaseRestoring => 'Ripristino degli acquisti …';

  @override
  String get proPhaseRestored => 'Pro è stato ripristinato.';

  @override
  String get proPhaseRestoredNone => 'Nessun abbonamento Pro attivo trovato.';

  @override
  String get proErrNetwork =>
      'Nessuna connessione al server. Il tuo acquisto non va perso: SIRAJ lo verifica di nuovo al prossimo avvio.';

  @override
  String get proErrOtherAccount =>
      'Questo abbonamento appartiene a un altro account SIRAJ. Accedi con l’account con cui ti sei abbonato.';

  @override
  String proErrCode(String code) {
    return 'Codice di errore: $code';
  }

  @override
  String proOffline(String date) {
    return 'Offline – ultima conferma il $date';
  }

  @override
  String get proStatusError =>
      'Impossibile verificare lo stato Pro in questo momento.';

  @override
  String get proLocked => 'Questa funzione fa parte di SIRAJ Pro.';

  @override
  String get proLearnMore => 'Scopri SIRAJ Pro';

  @override
  String get proProfileSubtitle => 'Strumenti di hifz, statistiche e sostegno';

  @override
  String get proAccountDeleteWarning =>
      'Nota: eliminare l’account non annulla un abbonamento Google Play in corso. Annullalo prima da “Gestisci abbonamento”.';

  @override
  String get proMenuTitle => 'Funzioni Pro';

  @override
  String get proMenuLocked => 'Queste funzioni si aprono quando Pro è attivo.';

  @override
  String get proPreviewBuild =>
      'Build di anteprima: Pro è sbloccato qui senza acquisto, solo per la visione. Questa versione non è per Google Play.';

  @override
  String get statsTitle => 'Statistiche di studio';

  @override
  String get statsDesc =>
      'Le tue risposte delle ultime 12 settimane da hifz, du‘a, parole, sfida ed esame. I dati restano su questo dispositivo.';

  @override
  String get statsWeekly => 'Risposte a settimana';

  @override
  String get statsByArea => 'Per area (12 settimane)';

  @override
  String get statsNoData =>
      'Ancora nessuna risposta nelle ultime 12 settimane.';

  @override
  String statsAreaLine(int answers, int rate) {
    return '$answers risposte · $rate % corrette';
  }

  @override
  String statsWeekOf(String date, int answers) {
    return 'Settimana dal $date: $answers risposte';
  }

  @override
  String get statsKept => 'SIRAJ conserva le risposte degli ultimi 90 giorni.';

  @override
  String get newRound => 'Nuovo turno';

  @override
  String pageN(int n) {
    return 'Pagina $n';
  }

  @override
  String get pageRight => 'Pagina destra';

  @override
  String get pageLeft => 'Pagina sinistra';

  @override
  String get pageMemTitle => 'Memoria delle pagine';

  @override
  String get pageMemShort => 'In quale pagina del mushaf si trova un versetto?';

  @override
  String get pageMemDesc =>
      'Gli huffaz ricordano dove si trova un versetto nel mushaf. Esercita numero di pagina, pagina destra o sinistra e inizio della pagina – secondo il mushaf di Medina di 604 pagine.';

  @override
  String get pageMemSource => 'Versetti da';

  @override
  String get pageMemOwnHifz => 'I miei tratti di hifz';

  @override
  String get pageMemSource604 =>
      'Suddivisione delle pagine: mushaf di Medina (604 pagine) dai metadati Tanzil. Nel mushaf stampato le pagine dispari sono a destra.';

  @override
  String get pageMemAskPage => 'In quale pagina si trova questo versetto?';

  @override
  String get pageMemAskSide =>
      'Questo versetto è su una pagina destra o sinistra?';

  @override
  String pageMemAskStart(int page) {
    return 'Come inizia la pagina $page?';
  }

  @override
  String get mutaTitle => 'Allenatore dei versetti simili';

  @override
  String get mutaShort => 'Distinguere versetti quasi identici (mutashabihat)';

  @override
  String get mutaDesc =>
      'Versetti quasi identici affiancati, con le differenze evidenziate parola per parola. Nell’esercizio riconosci quale versetto è quale; le coppie confuse ritornano secondo il piano di hifz.';

  @override
  String get mutaOnlyHifz => 'Solo coppie dai miei tratti di hifz';

  @override
  String mutaPairCount(int pairs, int saved) {
    return '$pairs coppie · $saved salvate da ripassare';
  }

  @override
  String get mutaWhich => 'Quale versetto è questo?';

  @override
  String get mutaCompare => 'Le differenze';

  @override
  String get mutaSavedHint =>
      'Le coppie confuse sono salvate e vengono per prime nei prossimi turni.';

  @override
  String get mutaBackToList => 'Torna all’elenco';

  @override
  String get mutaNone =>
      'Nei tuoi tratti di hifz non ci sono versetti quasi identici. Disattiva il filtro per vedere tutte le coppie.';

  @override
  String get mutaStartDrill => 'Avvia l’esercizio (10 domande)';

  @override
  String get mutaSource =>
      'Coppie da un confronto parola per parola del testo uthmani verificato; sono evidenziate solo le parole diverse. Il testo non viene mai modificato.';

  @override
  String get headsetTitle => 'Hifz con le cuffie';

  @override
  String get headsetShort =>
      'Esercitati senza schermo – versetto per versetto con il tasto delle cuffie';

  @override
  String get headsetDesc =>
      'Per quando sei in giro: la riproduzione si ferma prima di ogni versetto. Lo reciti tu, poi premi play – sulle cuffie, nella schermata di blocco o qui – e lo ascolti per verificare.';

  @override
  String get headsetRange => 'Tratto di hifz';

  @override
  String get headsetHowTitle => 'Come funziona';

  @override
  String get headsetHow =>
      '1. Avvia, poi premi play: ascolti il versetto prima del tratto come spunto (se il tratto inizia dal versetto 1, reciti subito tu).\n2. La riproduzione si ferma – recita il versetto successivo.\n3. Premi play e confronta. Poi si ferma di nuovo.';

  @override
  String get headsetStart => 'Prepara';

  @override
  String get headsetYourTurn =>
      'Tocca a te: recita questo versetto, poi premi play.';

  @override
  String get headsetListening => 'Per confronto: il recitatore sta leggendo.';

  @override
  String get headsetPaused => 'In pausa';

  @override
  String get headsetCheck => 'Ascolta';

  @override
  String get headsetShowText => 'Mostra il testo';

  @override
  String headsetRatePrev(String ref) {
    return 'Quanto bene sapevi $ref?';
  }

  @override
  String get headsetAgain => 'Di nuovo';

  @override
  String get headsetKnew => 'Lo sapevo';

  @override
  String get revAudioTitle => 'Ripasso del giorno (audio)';

  @override
  String get revAudioShort => 'I versetti di hifz di oggi come playlist';

  @override
  String get revAudioDesc =>
      'SIRAJ raccoglie dal tuo piano di hifz i versetti da ripassare oggi e li riproduce uno dopo l’altro – anche in background.';

  @override
  String revAudioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Da ripassare oggi: $count versetti',
      one: 'Da ripassare oggi: 1 versetto',
      zero: 'Oggi non c’è nulla da ripassare.',
    );
    return '$_temp0';
  }

  @override
  String get revAudioStepwise => 'Modalità verifica';

  @override
  String get revAudioStepwiseHint =>
      'Fermati prima di ogni versetto per recitarlo prima tu';

  @override
  String get revAudioStart => 'Riproduci il ripasso';

  @override
  String get audioHifzNoRanges =>
      'Indica prima nella sezione hifz cosa stai memorizzando.';

  @override
  String get audioHifzOpenHifz => 'Apri hifz';

  @override
  String get audioHifzPrivacy =>
      'Audio del recitatore scelto (serve internet). Le valutazioni vanno solo nel tuo piano di hifz su questo dispositivo.';

  @override
  String get palaceTitle => 'Palazzo della memoria';

  @override
  String get palaceShort => 'Collega le sezioni di una sura a luoghi tuoi';

  @override
  String get palaceDesc =>
      'Una tecnica di memoria collaudata: assegna a ogni sezione di una sura un luogo o un’immagine, ad es. “versetti 1–5: porta di casa”. Durante il giro richiami le sezioni in ordine. I luoghi vengono solo da te.';

  @override
  String get palaceSurah => 'Sura';

  @override
  String get palaceAdd => 'Aggiungi tappa';

  @override
  String get palaceFrom => 'Dal versetto';

  @override
  String get palaceTo => 'Al versetto';

  @override
  String get palacePlace => 'Luogo o immagine';

  @override
  String get palacePlaceHint => 'ad es. porta di casa';

  @override
  String palaceErrRange(int count) {
    return 'Inserisci versetti tra 1 e $count (da ≤ a).';
  }

  @override
  String get palaceErrOverlap =>
      'Questi versetti appartengono già a un’altra tappa.';

  @override
  String get palaceErrEmpty => 'Inserisci un luogo.';

  @override
  String get palaceEmpty => 'Non ci sono ancora tappe per questa sura.';

  @override
  String get palaceWalk => 'Inizia il giro';

  @override
  String get palaceRecall =>
      'Quali versetti appartengono a questo luogo? Recitali, poi controlla.';

  @override
  String get palaceReveal => 'Mostra i versetti';

  @override
  String palaceRange(int surah, int from, int to) {
    return 'Versetti $surah:$from–$to';
  }

  @override
  String get palaceEndWalk => 'Termina il giro';

  @override
  String get weeklyTitle => 'Un versetto – sette giorni';

  @override
  String get weeklyShort => 'Un versetto a settimana, un passo al giorno';

  @override
  String get weeklyDesc =>
      'Una settimana con un versetto: leggere, parole, tafsir, memorizzare, riflettere, mettere in pratica, ripensare. Ogni giorno si apre un passo.';

  @override
  String get weeklyChoose => 'Scegli un altro versetto';

  @override
  String get weeklyRefLabel => 'Sura:versetto';

  @override
  String get weeklyRefInvalid => 'Questo versetto non esiste.';

  @override
  String weeklyDayTitle(int day, String title) {
    return 'Giorno $day: $title';
  }

  @override
  String weeklyOpensOnDay(int day) {
    return 'Si apre il giorno $day della settimana.';
  }

  @override
  String get weeklyStep1 => 'Leggere';

  @override
  String get weeklyStep2 => 'Parole';

  @override
  String get weeklyStep3 => 'Tafsir';

  @override
  String get weeklyStep4 => 'Memorizzare';

  @override
  String get weeklyStep5 => 'Riflettere';

  @override
  String get weeklyStep6 => 'Mettere in pratica';

  @override
  String get weeklyStep7 => 'Ripensare';

  @override
  String get weeklyHint1 =>
      'Leggi il versetto con la traduzione e ascoltalo più volte.';

  @override
  String get weeklyHint2 => 'Guarda le parole, le loro radici e forme.';

  @override
  String get weeklyHint3 =>
      'Leggi cosa spiegano le opere di tafsir su questo versetto.';

  @override
  String get weeklyHint4 =>
      'Memorizza il versetto; entrerà poi nel tuo piano di hifz.';

  @override
  String get weeklyHint5 =>
      'Cosa ti dice personalmente questo versetto? Scrivilo con parole tue.';

  @override
  String get weeklyHint6 =>
      'Proponiti una cosa concreta per la vita di tutti i giorni.';

  @override
  String get weeklyHint7 =>
      'Recita il versetto a memoria e leggi i tuoi appunti della settimana.';

  @override
  String get weeklyListen => 'Ascolta (3×)';

  @override
  String get weeklyOpenWords => 'Apri le parole';

  @override
  String get weeklyOpenTafsir => 'Apri il tafsir';

  @override
  String get weeklyAddHifz => 'Aggiungi al piano di hifz';

  @override
  String get weeklyInHifz => 'È già nel tuo piano di hifz.';

  @override
  String get weeklyReflection => 'I miei pensieri';

  @override
  String get weeklyIntention => 'Il mio proposito';

  @override
  String get capsuleTitle => 'Capsula del tempo del Ramadan';

  @override
  String get capsuleShort =>
      'Una lettera a te stesso che si apre il prossimo Ramadan';

  @override
  String get capsuleDesc =>
      'Scrivi a te stesso: cosa ti proponi, di cosa sei grato? La lettera viene sigillata e si apre solo all’inizio del prossimo Ramadan.';

  @override
  String get capsuleWrite => 'La tua lettera';

  @override
  String capsuleOpensOn(String date) {
    return 'Si aprirà presumibilmente il $date (1° Ramadan, calcolato).';
  }

  @override
  String get capsuleSeal => 'Sigilla';

  @override
  String get capsuleSealTitle => 'Sigillare la lettera?';

  @override
  String capsuleSealConfirm(String date) {
    return 'Fino al $date non potrai leggere né modificare la lettera, solo eliminarla.';
  }

  @override
  String capsuleWrittenOn(String date) {
    return 'Scritta il $date';
  }

  @override
  String capsuleSealed(String date) {
    return 'Sigillata fino al $date';
  }

  @override
  String get capsuleDeleteConfirm =>
      'Eliminare definitivamente questa lettera?';

  @override
  String get capsuleNote =>
      'Salvata solo su questo dispositivo, mai sincronizzata. La lettera è nascosta ma non cifrata ed è inclusa nell’esportazione dei dati. La data è calcolata (Umm al-Qura e la tua correzione hijri) e può differire dall’avvistamento della luna.';

  @override
  String get rootNetTitle => 'Rete delle radici';

  @override
  String get rootNetShort => 'Quali radici arabe compaiono insieme nel Corano';

  @override
  String get rootNetDesc =>
      'Scegli una radice: la rete mostra le radici che condividono più versetti con essa e tutte le parole della radice. Tocca una radice per proseguire.';

  @override
  String get rootNetSearch => 'Inserisci una radice (lettere arabe)';

  @override
  String get rootNetNotFound => 'Questa radice non compare nel Corano.';

  @override
  String get rootNetFrequent => 'Radici frequenti';

  @override
  String get rootNetBack => 'Indietro';

  @override
  String rootNetVerses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'In $count versetti',
      one: 'In 1 versetto',
    );
    return '$_temp0';
  }

  @override
  String rootNetShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versetti in comune',
      one: '1 versetto in comune',
    );
    return '$_temp0';
  }

  @override
  String get rootNetOpenRoot => 'Vedi i versetti';

  @override
  String get rootNetWords => 'Parole di questa radice';

  @override
  String get rootNetSource =>
      'Calcolato dall’analisi delle parole del Quranic Arabic Corpus (lemmi e radici). Ordine: versetti in comune rispetto a tutti i versetti delle due radici. Non vengono aggiunti significati.';

  @override
  String get hifzMapTitle => 'Mappa dell’hifz';

  @override
  String get hifzMapShort => 'Tutte le 604 pagine del mushaf a colpo d’occhio';

  @override
  String get hifzMapDesc =>
      'Ogni casella è una pagina del mushaf di Medina, ordinata per juz. Il colore mostra cosa è nel tuo piano di hifz e cosa è già consolidato. Tocca una pagina per i dettagli.';

  @override
  String hifzMapPages(int done, int total) {
    return '$done di $total pagine interamente nel piano';
  }

  @override
  String hifzMapAyahs(int ayahs, int strong, String percent) {
    return '$ayahs versetti nel piano ($percent % del Corano), di cui $strong consolidati';
  }

  @override
  String get hifzMapNone => 'Non nel piano';

  @override
  String get hifzMapPartly => 'In parte';

  @override
  String get hifzMapLearning => 'Pagina intera nel piano';

  @override
  String get hifzMapStrong => 'Pagina intera consolidata';

  @override
  String hifzMapPageLine(int inPlan, int total, int strong) {
    return '$inPlan di $total versetti nel piano, $strong consolidati';
  }

  @override
  String get hifzMapSource =>
      'Pagine dai metadati Tanzil (mushaf di Medina). “Consolidato” significa: ripassato correttamente l’ultima volta con un intervallo di almeno tre settimane.';

  @override
  String get plannerTitle => 'Pianificatore di hifz';

  @override
  String get plannerShort =>
      'Ripassi dei prossimi 30 giorni e la tua data obiettivo';

  @override
  String get plannerDesc =>
      'Guarda quanti ripassi ti aspettano e pianifica quando avrai aggiunto una sura o l’intero Corano al tuo piano.';

  @override
  String get plannerForecast => 'Ripassi';

  @override
  String plannerToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Oggi: $count versetti',
      one: 'Oggi: 1 versetto',
      zero: 'Oggi niente da ripassare',
    );
    return '$_temp0';
  }

  @override
  String plannerWeek(int week, int peak) {
    return '7 giorni: $week ripassi · al massimo $peak in un giorno';
  }

  @override
  String plannerInDays(int days) {
    return 'tra $days giorni';
  }

  @override
  String get plannerForecastNote =>
      'Situazione di oggi. Ogni ripasso sposta la data successiva, quindi i numeri cambiano mentre studi.';

  @override
  String get plannerGoal => 'Obiettivo';

  @override
  String get plannerScope => 'Cosa vuoi memorizzare?';

  @override
  String get plannerWholeQuran => 'L’intero Corano';

  @override
  String plannerPace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count versetti nuovi al giorno',
      one: '1 versetto nuovo al giorno',
    );
    return '$_temp0';
  }

  @override
  String plannerRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ancora $count versetti fuori dal piano',
      one: 'Ancora 1 versetto fuori dal piano',
    );
    return '$_temp0';
  }

  @override
  String plannerFinish(String date, int days) {
    return 'Completato il $date (in $days giorni)';
  }

  @override
  String get plannerDone => 'È già tutto nel tuo piano.';

  @override
  String plannerByMonths(int months, int perDay) {
    return 'In $months mesi: $perDay/giorno';
  }

  @override
  String get plannerNote =>
      'Semplice calcolo sul tuo piano su questo dispositivo. I nuovi versetti si aggiungono come sempre nella sezione hifz.';

  @override
  String get coverageTitle => 'Copertura del vocabolario';

  @override
  String get coverageShort => 'Quanto del vocabolario coranico stai imparando';

  @override
  String get coverageDesc =>
      'Molte parole ricorrono spesso nel Corano. Vedi quale quota di tutte le parole di contenuto (nomi e verbi) coprono le tue parole e quali ti aiutano di più in seguito.';

  @override
  String coverageLearning(String percent) {
    return 'Le tue parole: $percent % di tutte le parole di contenuto del Corano';
  }

  @override
  String coverageStrong(String percent) {
    return 'Di queste consolidate: $percent %';
  }

  @override
  String coverageDeck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count parole nel tuo vocabolario',
      one: '1 parola nel tuo vocabolario',
    );
    return '$_temp0';
  }

  @override
  String get coverageMilestones => 'Traguardi';

  @override
  String coverageNeeded(int count, int percent) {
    return 'Le $count parole più frequenti fanno il $percent %';
  }

  @override
  String get coverageNext => 'Da imparare dopo';

  @override
  String coverageGain(String percent) {
    return 'Insieme queste dieci parole aggiungono un altro $percent %.';
  }

  @override
  String coverageWordLine(int count, String root) {
    return '$count× nel Corano · radice $root';
  }

  @override
  String coverageAddAll(int count) {
    return 'Aggiungi tutte le $count al vocabolario';
  }

  @override
  String get coverageAll =>
      'Tutte le parole di contenuto sono già nel tuo vocabolario.';

  @override
  String coverageSource(int total, int content) {
    return 'Contate secondo l’analisi del Quranic Arabic Corpus: $total parole in totale, di cui $content parole di contenuto con radice. Le particelle non sono contate.';
  }

  @override
  String get guideTitle => 'Impara la preghiera con l’animazione';

  @override
  String get guideShort => 'Ogni movimento con testo, significato e fonte';

  @override
  String guideFard(int n) {
    return 'Preghiera obbligatoria (fard) · $n rakʿa';
  }

  @override
  String guideRakah(int n, int total) {
    return 'Rakʿa $n di $total';
  }

  @override
  String guideStepOf(int n, int total) {
    return 'Passo $n di $total';
  }

  @override
  String get guideWhatToSay => 'Cosa si dice';

  @override
  String get guideFatihaLater => 'Recitare al-Fatiha.';

  @override
  String get guideShowFatiha => 'Mostra al-Fatiha (7 versetti)';

  @override
  String get guidePlay => 'Riproduci';

  @override
  String get guidePause => 'Pausa';

  @override
  String get guidePrev => 'Passo precedente';

  @override
  String get guideNext => 'Passo successivo';

  @override
  String get guideRestart => 'Ricomincia';

  @override
  String get guideFigureNote =>
      'La figura mostra la sequenza di lato, rivolta verso la qibla (freccia). Dove le scuole differiscono, ad esempio nella posizione delle mani, vedi sotto.';

  @override
  String get guidePoseQiyam => 'In piedi (qiyām)';

  @override
  String get guidePoseTakbir => 'Takbīr d’apertura';

  @override
  String get guidePoseFatiha => 'Recitazione';

  @override
  String get guidePoseSurah => 'Altri versetti';

  @override
  String get guidePoseRuku => 'Inchino (rukūʿ)';

  @override
  String get guidePoseItidal => 'Rialzarsi (iʿtidāl)';

  @override
  String get guidePoseSujud => 'Prosternazione (sujūd)';

  @override
  String get guidePoseJalsa => 'Seduta tra le prosternazioni';

  @override
  String get guidePoseTashahhud => 'Seduta con tashahhud';

  @override
  String get guidePoseSalawat => 'Salawat sul Profeta ﷺ';

  @override
  String get guidePoseTaslimRight => 'Saluto a destra';

  @override
  String get guidePoseTaslimLeft => 'Saluto a sinistra';

  @override
  String get guideViewPhoto => 'Foto';

  @override
  String get guideViewDrawing => 'Disegno';

  @override
  String get guidePhotoAi =>
      'Immagine creata con l’IA. Mostra la postura, non una persona reale.';

  @override
  String get guidePhotoMissing =>
      'Per questo passo non c’è ancora una foto adatta, quindi vedi il disegno.';
}
