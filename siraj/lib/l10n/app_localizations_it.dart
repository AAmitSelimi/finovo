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
      'Orienta la parte superiore del dispositivo verso nord; la Qibla è nella direzione dell’ago. La bussola live con calibrazione arriva nella fase 5.';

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
}
