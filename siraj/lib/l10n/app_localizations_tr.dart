// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get appSlogan => 'Günlük hayatta İslami rehberin.';

  @override
  String get navHome => 'Ana Sayfa';

  @override
  String get navQuran => 'Kur’an';

  @override
  String get navPrayer => 'Namaz';

  @override
  String get navLearn => 'Öğren';

  @override
  String get navProfile => 'Profil';

  @override
  String get greeting => 'Esselâmü aleyküm';

  @override
  String greetingWithName(String name) {
    return 'Esselâmü aleyküm, $name';
  }

  @override
  String get greetingSubtitle => 'Allah gününü bereketli kılsın.';

  @override
  String get settings => 'Ayarlar';

  @override
  String get nextPrayer => 'Sonraki namaz';

  @override
  String inDuration(String duration) {
    return '$duration sonra';
  }

  @override
  String durationHm(int h, int m) {
    return '$h sa $m dk';
  }

  @override
  String durationM(int m) {
    return '$m dk';
  }

  @override
  String get prayerFajr => 'İmsak';

  @override
  String get prayerSunrise => 'Güneş';

  @override
  String get prayerDhuhr => 'Öğle';

  @override
  String get prayerAsr => 'İkindi';

  @override
  String get prayerMaghrib => 'Akşam';

  @override
  String get prayerIsha => 'Yatsı';

  @override
  String get setLocationTitle => 'Konumunu belirle';

  @override
  String get setLocationBody =>
      'Namaz vakitleri konumuna göre hesaplanır – otomatik veya şehir seçerek.';

  @override
  String get setLocationAction => 'Konum seç';

  @override
  String get quranProgress => 'Kur’an ilerlemesi';

  @override
  String pageOfTotal(int page, int total) {
    return 'Sayfa $page / $total';
  }

  @override
  String get quranNotStarted => 'Okumaya başla – ilerlemen burada görünecek.';

  @override
  String get continueReading => 'Okumaya devam et';

  @override
  String get startReading => 'Okumaya başla';

  @override
  String get today => 'Bugün';

  @override
  String get ayahOfTheDay => 'Günün ayeti';

  @override
  String surahRef(String name, int surah, int ayah) {
    return '$name Suresi ($surah:$ayah)';
  }

  @override
  String get shortcutTasbih => 'Tesbih sayacı';

  @override
  String get shortcutQuran => 'Kur’an oku';

  @override
  String get shortcutPrayerTimes => 'Namaz vakitleri';

  @override
  String get shortcutQibla => 'Kıble';

  @override
  String get errorLoading => 'İçerik yüklenemedi.';

  @override
  String get prayerSettingsTitle => 'Namaz vakti ayarları';

  @override
  String get asrHanafi => 'Hanefi';

  @override
  String get asrStandard => 'Standart';

  @override
  String get change => 'Değiştir';

  @override
  String get previousDay => 'Önceki gün';

  @override
  String get nextDay => 'Sonraki gün';

  @override
  String get prayerTimesNote =>
      'Astronomik olarak hesaplanır, çevrimdışı kullanılabilir. Saatler bu cihazın saat dilimindedir.';

  @override
  String get qiblaTitle => 'Kıble yönü';

  @override
  String qiblaBearing(String degrees) {
    return 'Kuzeyden saat yönünde $degrees°';
  }

  @override
  String distanceToKaaba(String km) {
    return 'Kâbe’ye $km km';
  }

  @override
  String get qiblaHowTo =>
      'Pusula sensörü yoksa: cihazının üst kısmını kuzeye çevir; kıble iğnenin gösterdiği yöndedir.';

  @override
  String get currentLocation => 'Mevcut konum';

  @override
  String get locationErrorService => 'Konum servisleri kapalı.';

  @override
  String get locationErrorDenied => 'Konum erişimine izin verilmedi.';

  @override
  String get locationErrorDeniedForever =>
      'Konum erişimi kalıcı olarak reddedildi. Sistem ayarlarından izin ver veya şehir seç.';

  @override
  String get locationErrorUnavailable => 'Konum belirlenemedi.';

  @override
  String get manualCoordinates => 'Koordinat gir';

  @override
  String get locationName => 'Ad (isteğe bağlı)';

  @override
  String get latitude => 'Enlem';

  @override
  String get longitude => 'Boylam';

  @override
  String get invalidCoordinates =>
      'Geçersiz koordinat (enlem −90…90, boylam −180…180).';

  @override
  String get cancel => 'İptal';

  @override
  String get save => 'Kaydet';

  @override
  String get locationTitle => 'Konum';

  @override
  String get locationPrivacyNote =>
      'Konumun yalnızca bu cihazda saklanır ve sadece namaz vakitleri ile kıble için kullanılır.';

  @override
  String get useCurrentLocation => 'Mevcut konumu kullan';

  @override
  String get searchCity => 'Şehir ara';

  @override
  String get noResults => 'Sonuç yok';

  @override
  String get calculationMethod => 'Hesaplama yöntemi';

  @override
  String get calculationMethodNote =>
      'Bölgendeki camiler kendi takvimlerini kullanabilir. Gerekirse dakika ayarlarıyla eşitle.';

  @override
  String get asrCalculation => 'İkindi hesabı';

  @override
  String get asrNote =>
      'Standart (Şâfiî, Mâlikî, Hanbelî): gölge = cismin 1 katı. Hanefî: gölge = cismin 2 katı (daha geç ikindi).';

  @override
  String get highLatitudeRule => 'Yüksek enlemler';

  @override
  String get highLatTwilight => 'Şafak açısı (önerilen)';

  @override
  String get highLatMiddle => 'Gecenin ortası';

  @override
  String get highLatSeventh => 'Gecenin yedide biri';

  @override
  String get highLatitudeNote =>
      'Kuzey bölgelerde (ör. yazın Almanya) güneş imsak ve yatsı açısına ulaşmayabilir. Bu kural yedek hesaplamayı belirler.';

  @override
  String get adjustments => 'Elle ayar';

  @override
  String get adjustmentsNote =>
      'Vakitleri ±30 dakikaya kadar kaydırır, ör. camine uydurmak için.';

  @override
  String get hijriAdjustment => 'Hicri tarihi ayarla';

  @override
  String get daysShort => 'g';

  @override
  String get minutesShort => 'dk';

  @override
  String get decrease => 'Azalt';

  @override
  String get increase => 'Artır';

  @override
  String get methodMwl => 'Müslüman Dünya Birliği';

  @override
  String get methodTurkey => 'Diyanet (Türkiye)';

  @override
  String get methodEgypt => 'Mısır Genel Ölçüm Kurumu';

  @override
  String get methodKarachi => 'Karaçi Üniversitesi';

  @override
  String get methodUmmAlQura => 'Ümmü’l-Kurâ (Mekke)';

  @override
  String get methodIsna => 'ISNA (Kuzey Amerika)';

  @override
  String get methodMoonsighting => 'Moonsighting Committee';

  @override
  String get methodDubai => 'Dubai';

  @override
  String get methodKuwait => 'Kuveyt';

  @override
  String get methodQatar => 'Katar';

  @override
  String get methodSingapore => 'Singapur (MUIS)';

  @override
  String get surahs => 'Sureler';

  @override
  String get juz => 'Cüz';

  @override
  String get bookmarks => 'Yer imleri';

  @override
  String get searchSurah => 'Sure ara (ad veya numara)';

  @override
  String juzNumber(int n) {
    return '$n. Cüz';
  }

  @override
  String startsAt(String surah, String ref) {
    return '$surah $ref ile başlar';
  }

  @override
  String get noBookmarks => 'Henüz yer imi yok';

  @override
  String get noBookmarksBody => 'Okurken bir ayetin yer imi simgesine dokun.';

  @override
  String get meccan => 'Mekkî';

  @override
  String get medinan => 'Medenî';

  @override
  String ayahCount(int count) {
    return '$count ayet';
  }

  @override
  String get readerSettings => 'Okuma ayarları';

  @override
  String get previousSurah => 'Önceki sure';

  @override
  String get nextSurah => 'Sonraki sure';

  @override
  String get sajda => 'Secde ayeti';

  @override
  String get addBookmark => 'Yer imi ekle';

  @override
  String get removeBookmark => 'Yer imini kaldır';

  @override
  String get arabicFontSize => 'Arapça yazı boyutu';

  @override
  String get showTransliteration => 'Okunuşu göster';

  @override
  String get translation => 'Meal';

  @override
  String get translationAuto => 'Uygulama diliyle aynı';

  @override
  String get translationNone => 'Meal yok';

  @override
  String get targetReached => 'Hedefe ulaşıldı – Allah kabul etsin.';

  @override
  String get resetCounterTitle => 'Sayaç sıfırlansın mı?';

  @override
  String get resetCounterBody =>
      'Mevcut oturum geçmişe kaydedilir ve sayaç 0’a döner.';

  @override
  String get reset => 'Sıfırla';

  @override
  String get target => 'Hedef';

  @override
  String get noTarget => 'Hedefsiz';

  @override
  String get customTarget => 'Özel hedef';

  @override
  String targetValue(int n) {
    return 'Hedef: $n';
  }

  @override
  String get tasbihTitle => 'Tesbih';

  @override
  String tasbihTapLabel(int count) {
    return 'Say, şu an $count';
  }

  @override
  String get vibration => 'Titreşim';

  @override
  String get last7Days => 'Son 7 gün';

  @override
  String get sessionHistory => 'Geçmiş';

  @override
  String get clear => 'Temizle';

  @override
  String get noSessions => 'Henüz tamamlanmış oturum yok.';

  @override
  String get tasbihSourceNote =>
      'Her namazdan sonra 33’er defa Sübhânallah, Elhamdülillah ve Allâhu ekber – Müslim 597 ve diğerlerinde rivayet edilir.';

  @override
  String get dhikrSubhanallah => 'Allah’ı tüm eksikliklerden tenzih ederim.';

  @override
  String get dhikrAlhamdulillah => 'Hamd Allah’a mahsustur.';

  @override
  String get dhikrAllahuakbar => 'Allah en büyüktür.';

  @override
  String get dhikrLailahaillallah => 'Allah’tan başka ilah yoktur.';

  @override
  String get dhikrAstaghfirullah => 'Allah’tan bağışlanma dilerim.';

  @override
  String get dhikrSubhanallahWabihamdihi => 'Allah’ı hamd ile tesbih ederim.';

  @override
  String get dhikrLahawla => 'Güç ve kuvvet ancak Allah’ındır.';

  @override
  String get dhikrSalawat => 'Allah’ım, Muhammed’e salât eyle.';

  @override
  String get available => 'Kullanılabilir';

  @override
  String get inPreparation => 'Hazırlanıyor';

  @override
  String get inPreparationNote =>
      'Bu modüller doğrulanmış kaynaklarla hazırlanıyor ve tamamlanınca görünecek.';

  @override
  String phase(int n) {
    return 'Aşama $n';
  }

  @override
  String get moduleWudu => 'Abdest';

  @override
  String get moduleLearnPrayer => 'Namaz öğren';

  @override
  String get moduleDuas => 'Dualar ve zikirler';

  @override
  String get moduleIslamBasics => 'İslam’ı öğren';

  @override
  String get moduleRamadan => 'Ramazan merkezi';

  @override
  String get moduleChildren => 'Çocuk modu';

  @override
  String get moduleAi => 'SIRAJ AI';

  @override
  String get themeNatural => 'Doğal';

  @override
  String get themeNight => 'Gece';

  @override
  String get themeHeritage => 'Miras';

  @override
  String get themeNaturalDesc =>
      'Fildişi, adaçayı yeşili ve terakota – aydınlık ve sakin.';

  @override
  String get themeNightDesc =>
      'Lacivert, lavanta ve gümüş – gece okumaya uygun.';

  @override
  String get themeHeritageDesc =>
      'Kum, zeytin yeşili, toprak kahve ve mat altın – geleneksel.';

  @override
  String get appearance => 'Görünüm';

  @override
  String get autoTheme => 'Otomatik geçiş';

  @override
  String get autoThemeOff => 'Kapalı';

  @override
  String get autoThemeSystem => 'Sisteme göre';

  @override
  String get autoThemeSystemDesc => 'Cihaz karanlık moddayken gece teması.';

  @override
  String get autoThemePrayer => 'Namaz vakitlerine göre';

  @override
  String get autoThemePrayerDesc =>
      'Akşamdan güneş doğuşuna kadar gece teması.';

  @override
  String get autoThemePrayerNeedsLocation =>
      'Namaz vakitleri için konum gerekir.';

  @override
  String get autoThemeNote => 'Gece dışında seçtiğin tema etkin kalır.';

  @override
  String get yourName => 'Adın';

  @override
  String get yourNameHint => 'Seni nasıl selamlayalım?';

  @override
  String get addYourName => 'Adını ekle';

  @override
  String get localProfileNote => 'Bu cihazda yerel olarak saklanır';

  @override
  String get cloudAccountNotConnected =>
      'Bulut hesabı ve eşitleme: Supabase altyapısı henüz bağlı değil (aşama 8). O zamana kadar tüm veriler bu cihazda kalır.';

  @override
  String get language => 'Dil';

  @override
  String get systemLanguage => 'Cihaz dili';

  @override
  String get notSet => 'Belirlenmedi';

  @override
  String get customizeHome => 'Ana sayfayı özelleştir';

  @override
  String get privacyAndData => 'Gizlilik ve veriler';

  @override
  String get privacySubtitle => 'Verilerini dışa aktar ve sil';

  @override
  String get sourcesTitle => 'Kaynaklar ve lisanslar';

  @override
  String get sourcesSubtitle => 'Tüm dini içeriğin kaynağı';

  @override
  String get hijriAndGregorian => 'Hicri ve miladi tarih';

  @override
  String get shortcuts => 'Kısayollar';

  @override
  String get exportData => 'Verileri dışa aktar';

  @override
  String get exportDataDesc => 'Tüm kayıtlı veriler JSON olarak (GDPR md. 20)';

  @override
  String get deleteAllData => 'Tüm verileri sil';

  @override
  String get deleteAllDataDesc =>
      'Tüm SIRAJ verilerini bu cihazdan kaldırır (GDPR md. 17)';

  @override
  String get deleteAllDataBody =>
      'Ad, konum, ayarlar, yer imleri, okuma ilerlemesi ve tesbih geçmişi kalıcı olarak silinecek.';

  @override
  String get delete => 'Sil';

  @override
  String get dataDeleted => 'Tüm veriler silindi.';

  @override
  String get close => 'Kapat';

  @override
  String get copy => 'Kopyala';

  @override
  String get copied => 'Panoya kopyalandı';

  @override
  String get privacyLocalTitle => 'Verilerin cihazında kalır';

  @override
  String get privacyLocalBody =>
      'SIRAJ ad, ayarlar, konum, okuma ilerlemesi, yer imleri ve tesbih istatistiklerini yalnızca yerel olarak saklar. İzleme ve reklam yoktur. Dini etkinliğin asla herkese açık gösterilmez.';

  @override
  String get sourcesIntro =>
      'SIRAJ dini içeriği yalnızca izlenebilir kaynaklardan gösterir. Kur’an metni asla yapay zekâ ile üretilmez veya değiştirilmez.';

  @override
  String get quranText => 'Kur’an metni ve mealler';

  @override
  String get transliteration => 'Okunuş';

  @override
  String get quranIntegrityNote =>
      'Tüm Kur’an dosyaları SHA-256 ile mühürlüdür; otomatik testler her türlü değişikliği engeller.';

  @override
  String get otherSources => 'Diğer kaynaklar';

  @override
  String get prayerTimes => 'Namaz vakitleri';

  @override
  String get hijriCalendar => 'Hicri takvim';

  @override
  String get religiousDisclaimer =>
      'Mealler anlamı aktarır, Arapça aslının yerini tutmaz. Dini hükümler için yetkin âlimlere danış.';

  @override
  String get addFavorite => 'Favorilere ekle';

  @override
  String get removeFavorite => 'Favorilerden çıkar';

  @override
  String get favorites => 'Favoriler';

  @override
  String get noFavorites => 'Henüz favori yok';

  @override
  String get noFavoritesBody => 'Buraya kaydetmek için duadaki kalbe dokun.';

  @override
  String get duasTitle => 'Dualar & Zikir';

  @override
  String duaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dua',
      one: '1 dua',
    );
    return '$_temp0';
  }

  @override
  String repeatCounter(int count, int total) {
    return '$count / $total';
  }

  @override
  String get resetCounter => 'Sayacı sıfırla';

  @override
  String get meaningDraft => 'Anlamı (SIRAJ aktarımı, inceleme bekliyor)';

  @override
  String get hadithEnglishSource => 'Hadis tercümesi (İngilizce, kaynaktan)';

  @override
  String hadithBookRef(int book, int hadith) {
    return 'Kitap $book, hadis $hadith';
  }

  @override
  String get hadithSourceNote =>
      'Arapça metin ve İngilizce tercüme hadith-api’den değiştirilmeden alınmıştır (kamu malı).';

  @override
  String get reviewPending => 'Âlim incelemesi bekliyor';

  @override
  String get reviewPendingBody =>
      'Açıklamalar, okunuşlar ve anlam aktarımları SIRAJ ekibine aittir ve yetkin âlimler tarafından hâlâ incelenmektedir. Kur’an ve hadis metinleri kaynaklardan değiştirilmeden alınmıştır.';

  @override
  String get contentFallbackNote => 'Bu metin henüz dilinde mevcut değil.';

  @override
  String get contentLoadError => 'İçerik yüklenemedi';

  @override
  String get contentReviewFooter =>
      'Tüm öğrenme içerikleri kaynaklarını belirtir. SIRAJ ekibinin açıklamaları incelemeye kadar işaretlidir.';

  @override
  String get openInQuran => 'Kur’an’da aç';

  @override
  String get beginnerMode => 'Başlangıç modu';

  @override
  String get beginnerModeDesc =>
      'Arapça metnin altında okunuş ve anlamı gösterir';

  @override
  String get steps => 'Adımlar';

  @override
  String stepsDone(int done, int total) {
    return '$done / $total';
  }

  @override
  String markStepDone(int n) {
    return '$n. adım tamam';
  }

  @override
  String get madhabDifferences => 'Mezhep farklılıkları';

  @override
  String get madhabNote =>
      'Belirtilen tüm görüşler kabul görmüş görüşlerdir. Cemaatinin mezhebini takip et veya bir âlime danış.';

  @override
  String get postureIllustration => 'Namaz duruşu çizimi';

  @override
  String get sectionSalah => 'Namaz öğren';

  @override
  String get sectionBasics => 'İslam’ın temelleri';

  @override
  String get nawawiTitle => 'Nevevi’nin Kırk Hadisi';

  @override
  String get nawawiIntro =>
      'İmam Nevevi’nin tam derlemesi – Arapça metin ve İngilizce tercüme değiştirilmeden.';

  @override
  String get prophetsTitle => 'Kur’an’daki peygamberler';

  @override
  String get prophetsIntro =>
      'Kur’an’da adı geçen 25 peygamber. Adının geçtiği bir ayeti okumak için ada dokun.';

  @override
  String get ramadanCenter => 'Ramazan merkezi';

  @override
  String ramadanDayOf(int day, int total) {
    return '$total günün $day. günü';
  }

  @override
  String ramadanStartsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün sonra başlıyor',
      one: '1 gün sonra başlıyor',
      zero: 'Bu akşam başlıyor',
    );
    return '$_temp0';
  }

  @override
  String eidAlFitrOn(String date) {
    return 'Ramazan Bayramı: $date';
  }

  @override
  String get ramadanDateNote =>
      'Ümmü’l-Kura’ya göre hesaplanır. Hilal gözlemine göre başlangıç bir gün farklı olabilir – Namaz → Ayarlar’dan ayarlanabilir.';

  @override
  String get ramadanNeedsLocation =>
      'Sahur ve iftar vakitleri için konumunu belirle';

  @override
  String get suhoorEnds => 'Sahur biter (İmsak)';

  @override
  String get iftar => 'İftar (Akşam)';

  @override
  String get suhoorShort => 'Sahur';

  @override
  String get iftarShort => 'İftar';

  @override
  String get fastingTracker => 'Oruç takibi';

  @override
  String get fastsKept => 'tutulan';

  @override
  String get fastsMissed => 'kaçırılan';

  @override
  String get qadaOutstanding => 'kaza edilecek';

  @override
  String qadaMadeUp(int count) {
    return 'Kaza edilen: $count';
  }

  @override
  String get qadaAdd => '+1 kaza';

  @override
  String get undo => 'Geri al';

  @override
  String get fastStatusFasted => 'Tuttum';

  @override
  String get fastStatusMissed => 'Kaçırdım';

  @override
  String get fastStatusExcused => 'Mazeretli (hastalık, yolculuk …)';

  @override
  String get quranPlan => 'Hatim planı: 30 cüz';

  @override
  String quranPlanDesc(int count) {
    return 'Günde bir cüz – 30’dan $count okundu';
  }

  @override
  String get readNextJuz => 'Sonraki cüzü oku';

  @override
  String get dailyGoals => 'Günlük hedefler';

  @override
  String get addGoal => 'Hedef ekle';

  @override
  String get goalHint => 'örn. teravih kılmak';

  @override
  String get noGoals =>
      'Her gün için kendi hedeflerini oluştur – yalnızca sen görürsün.';

  @override
  String get ramadanDuas => 'Ramazan duaları';

  @override
  String get lessonFasting => 'Oruç – temel bilgiler';

  @override
  String get eidInfo => 'Bayram & fitre';

  @override
  String get privateDataNote =>
      'Oruç ve hedef verilerin bu cihazda gizli kalır.';

  @override
  String get zakatCalculator => 'Zekât hesaplayıcı';

  @override
  String get zakatIntro =>
      'Bir kamerî yıl boyunca nisaba ulaşan servetin %2,5’ini hesaplar. Girdiler kaydedilmez.';

  @override
  String get zakatPrices => 'Güncel fiyatlar (para birimin)';

  @override
  String get zakatGoldPrice => 'Altının gram fiyatı';

  @override
  String get zakatSilverPrice => 'Gümüşün gram fiyatı';

  @override
  String get zakatAssets => 'Varlıklar';

  @override
  String get zakatCash => 'Nakit & bakiyeler';

  @override
  String get zakatGoldGrams => 'Altın';

  @override
  String get zakatSilverGrams => 'Gümüş';

  @override
  String get zakatTrade => 'Ticaret malları';

  @override
  String get zakatReceivables => 'Tahsili kesin alacaklar';

  @override
  String get zakatDebts => 'Vadesi gelmiş borçlar';

  @override
  String get nisabGold => 'Altın nisabı (85 g)';

  @override
  String get nisabSilver => 'Gümüş nisabı (595 g)';

  @override
  String get nisabGoldValue => 'Nisab (altın)';

  @override
  String get nisabSilverValue => 'Nisab (gümüş)';

  @override
  String get zakatNetAssets => 'Net zekâta tabi servet';

  @override
  String get zakatDue => 'Zekât (%2,5)';

  @override
  String get zakatNotDue => 'Nisaba ulaşılmadı – zekât gerekmez.';

  @override
  String get zakatEnterPrice => 'Seçilen metalin güncel fiyatını gir.';

  @override
  String get zakatDisclaimer =>
      'Yol gösterici bir araçtır. Özel durumlar için bir âlime danış.';

  @override
  String get zakatLearnMore => 'Zekât hakkında daha fazla';

  @override
  String get kidsAlphabet => 'Arap alfabesi';

  @override
  String get kidsSurahs => 'Kısa sureler';

  @override
  String get kidsDuas => 'Küçük dualar';

  @override
  String get kidsQuiz => 'Bilgi yarışması';

  @override
  String kidsLearnedOf(int done, int total) {
    return '$total içinden $done öğrenildi';
  }

  @override
  String kidsBestScore(int score) {
    return 'En iyi skor: $score';
  }

  @override
  String kidsStars(int count) {
    return '$count yıldız topladın!';
  }

  @override
  String get kidsEnterDesc => 'Ebeveyn PIN’li çocuk dostu arayüz';

  @override
  String get kidsExit => 'Çocuk modundan çık';

  @override
  String get kidsLearned => 'Öğrendim!';

  @override
  String get kidsMarkLearned => 'Biliyorum!';

  @override
  String kidsStatsParents(int count, int best) {
    return 'Oynanan: $count · En iyi: $best';
  }

  @override
  String get letterForms => 'Şekiller: tek · baş · orta · son';

  @override
  String get letterFormsLegend => 'sağdan sola';

  @override
  String get quizWhichLetter => 'Bu harfin adı ne?';

  @override
  String get quizWhichProphet => 'Bu hangi peygamber?';

  @override
  String quizAyahCount(String surah) {
    return '$surah suresi kaç ayettir?';
  }

  @override
  String quizResult(int score, int total) {
    return '$total sorudan $score doğru!';
  }

  @override
  String get quizAgain => 'Tekrar oyna';

  @override
  String get next => 'İleri';

  @override
  String get ok => 'Tamam';

  @override
  String get parentControls => 'Ebeveyn denetimi';

  @override
  String get parentControlsDesc =>
      'PIN ile çocuk modundan yalnızca ebeveynler çıkabilir. PIN yalnızca şifrelenmiş olarak bu cihazda saklanır.';

  @override
  String get parentPin => 'Ebeveyn PIN’i';

  @override
  String get pinHint => '4–6 rakam';

  @override
  String get newPin => 'Yeni PIN';

  @override
  String get setPin => 'PIN belirle';

  @override
  String get changePin => 'PIN değiştir';

  @override
  String get removePin => 'PIN kaldır';

  @override
  String get pinInvalid => 'PIN 4–6 rakamdan oluşmalı.';

  @override
  String get pinSaved => 'PIN kaydedildi';

  @override
  String get wrongPin => 'Yanlış PIN';

  @override
  String get resetKidsProgress => 'Çocuğun ilerlemesini sıfırla';

  @override
  String get aiIntro =>
      'SIRAJ AI yalnızca SIRAJ bilgi tabanındaki (Kur’an, hadis, dersler) pasajlarla cevap verir ve her zaman kaynağı belirtir. Kur’an ve hadis metinleri kaynaklarından değiştirilmeden alınmıştır; SIRAJ ekibinin açıklamaları âlim incelemesine kadar işaretlidir. Kendi dinî hükümlerini üretmez ve fetva yerine geçmez. Soruların kaydedilmez.';

  @override
  String get aiHint => 'Bir soru sor, örn. “Abdest nasıl alınır?”';

  @override
  String get aiLoading => 'Bilgi tabanı yükleniyor …';

  @override
  String get aiAsk => 'Sor';

  @override
  String get aiSample1 => 'Abdest';

  @override
  String get aiSample2 => 'Ramazan orucu';

  @override
  String get aiSample3 => 'Uyumadan önce dua';

  @override
  String get aiNoAnswer =>
      'SIRAJ bilgi tabanında bununla ilgili güvenilir bir pasaj bulamadım. Bir şey uydurmayacağım – yetkin bir âlime danış veya soruyu farklı sor.';

  @override
  String get aiFoundSources => 'Kaynaklarıyla birlikte ilgili pasajlar:';

  @override
  String get aiDifferences =>
      'Bu konuda mezheplerin farklı görüşleri var – derse bak.';

  @override
  String get aiDisclaimer =>
      'Fetva değildir. Kişisel sorular için bir âlime danış.';

  @override
  String get qiblaAligned => 'Kıbleye dönüksün';

  @override
  String qiblaTurn(int degrees, String direction) {
    return '$degrees° $direction dön';
  }

  @override
  String get directionLeft => 'sola';

  @override
  String get directionRight => 'sağa';

  @override
  String get compassUnavailable =>
      'Bu cihazda pusula sensörü yok. Yön, kuzeyden açı olarak gösterilir.';

  @override
  String get compassCalibrate =>
      'Pusula hassas değil: cihazını birkaç kez sekiz çizerek hareket ettir, metal ve mıknatıslardan uzak dur.';

  @override
  String get compassHowTo =>
      'Cihazı düz tut. İğne üstteki işareti gösterene kadar dön. Pusula manyetik kuzeyi gösterir; Orta Avrupa’da fark yalnızca birkaç derecedir.';

  @override
  String get notificationsTitle => 'Namaz bildirimleri';

  @override
  String get notificationsEnable => 'Bildirimleri aç';

  @override
  String get notificationsEnableDesc =>
      'Sunucu olmadan cihazda önümüzdeki 7 gün için planlanır.';

  @override
  String get notificationsDenied =>
      'Bildirimlere izin verilmedi. Sistem ayarlarından açabilirsin.';

  @override
  String get notificationsUnsupported =>
      'Namaz bildirimleri tarayıcıda değil, Android ve iOS uygulamasında kullanılabilir.';

  @override
  String get notificationsNote =>
      'Sistem sesi kullanılır. Lisanslı bir kayıt olduğunda ezan sesi eklenecek. Vakitler hesaplama ayarlarına göredir.';

  @override
  String get reminderNone => 'Yalnızca vaktinde';

  @override
  String reminderBefore(int minutes) {
    return 'Ayrıca $minutes dk önce';
  }

  @override
  String get soundOn => 'Ses açık';

  @override
  String get soundOff => 'Sessiz';

  @override
  String notifPrayerBody(String prayer, String place) {
    return '$place için $prayer vakti';
  }

  @override
  String notifReminderBody(String prayer, int minutes) {
    return '$prayer vaktine $minutes dakika';
  }

  @override
  String get playSurah => 'Tilaveti oynat';

  @override
  String get playFromHere => 'Buradan oynat';

  @override
  String get recitation => 'Tilavet (ses)';

  @override
  String get playbackSpeed => 'Hız';

  @override
  String get repeatAyah => 'Her ayeti tekrarla';

  @override
  String get audioSourceNote =>
      'Ses EveryAyah.com’dan aktarılır (internet gerekir) ve arka planda devam eder.';

  @override
  String get audioError => 'Ses yüklenemedi – internet bağlantını kontrol et.';

  @override
  String get play => 'Oynat';

  @override
  String get pause => 'Duraklat';

  @override
  String get stop => 'Durdur';

  @override
  String get saved => 'Kaydedilenler';

  @override
  String get fullTextSearch => 'Metinde ara';

  @override
  String get fullTextSearchHint => 'Kelime, Arapça veya örn. 2:255';

  @override
  String get fullTextSearchDesc =>
      'Arapça metinde (harekesiz), mealde ve okunuşta arar. En az 3 karakter.';

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count sonuç',
      one: '1 sonuç',
      zero: 'Sonuç yok',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteAyahs =>
      'Ayetleri burada toplamak için kalple işaretle.';

  @override
  String get accountTitle => 'Hesap & eşitleme';

  @override
  String get accountNotConfigured =>
      'Uygulamanın bu sürümü bulut altyapısı olmadan derlendi; bu nedenle giriş ve eşitleme kullanılamaz, tüm veriler bu cihazda kalır. Dışa aktarma ve silme “Gizlilik & veriler” bölümündedir.';

  @override
  String get accountSignedOutBody =>
      'Bir hesapla yer imlerini, favorileri, tesbih geçmişini ve ayarları cihazlar arasında eşitleyebilirsin. Hesap olmadan SIRAJ tamamen çevrimdışı çalışır.';

  @override
  String get email => 'E-posta';

  @override
  String get password => 'Şifre';

  @override
  String get signIn => 'Giriş yap';

  @override
  String get signUp => 'Hesap oluştur';

  @override
  String get signOut => 'Çıkış yap';

  @override
  String get invalidEmail => 'Lütfen geçerli bir e-posta adresi gir';

  @override
  String get passwordTooShort => 'En az 8 karakter';

  @override
  String get signUpConfirm =>
      'Neredeyse bitti: Lütfen gönderilen bağlantıyla e-posta adresini onayla, sonra giriş yap.';

  @override
  String signedInAs(String email) {
    return '$email olarak giriş yapıldı';
  }

  @override
  String get syncNow => 'Şimdi eşitle';

  @override
  String syncDone(int bookmarks, int favorites, int tasbih) {
    return 'Eşitlendi: $bookmarks yer imi, $favorites favori, $tasbih tesbih kaydı';
  }

  @override
  String actionFailed(String error) {
    return 'Başarısız: $error';
  }

  @override
  String get syncScopeNote =>
      'Eşitlenenler: yer imleri, okuma ilerlemesi, favoriler (ayetler & dualar), tesbih geçmişi, namaz ve uygulama ayarları. Konum yaklaşık 100 m’ye yuvarlanır. Ramazan günlüğü, öğrenme ilerlemesi ve çocuk modu cihazda kalır.';

  @override
  String get exportCloudData => 'Bulut verilerini dışa aktar';

  @override
  String get deleteAccount => 'Hesabı sil';

  @override
  String get deleteAccountBody =>
      'Hesabın ve bulutta saklanan tüm veriler kalıcı olarak silinecek. Bu cihazdaki veriler kalır (“Gizlilik & veriler” bölümünden silinebilir).';

  @override
  String get accountDeleted => 'Hesap silindi';

  @override
  String get accountOffline => 'Yalnızca bu cihazda';

  @override
  String get accountSignedOut => 'Giriş yapılmadı';

  @override
  String get readingProgress => 'Okuma ilerlemesi';

  @override
  String get yourReadingProgress => 'Okuma ilerlemen';

  @override
  String juzOfTotal(int juz) {
    return '$juz. cüz / 30';
  }

  @override
  String get duasSubtitle => 'Günlük dualar ve zikirler';

  @override
  String get islamicCalendar => 'Hicri takvim';

  @override
  String importantDays(int year) {
    return 'Önemli günler $year';
  }

  @override
  String get islamicNewYear => 'Hicri yılbaşı (1 Muharrem)';

  @override
  String get dayOfAshura => 'Aşure (10 Muharrem)';

  @override
  String get ramadanBegins => 'Ramazan’ın başlangıcı (1 Ramazan)';

  @override
  String get eidAlFitr => 'Ramazan Bayramı (1 Şevval)';

  @override
  String get dayOfArafah => 'Arefe günü (9 Zilhicce)';

  @override
  String get eidAlAdha => 'Kurban Bayramı (10 Zilhicce)';

  @override
  String get shareAyah => 'Ayeti paylaş';

  @override
  String get shareAsImage => 'Görsel olarak paylaş';

  @override
  String get shareAsText => 'Metin olarak paylaş';

  @override
  String get backgroundColor => 'Arka plan rengi';

  @override
  String get bgEmerald => 'Zümrüt';

  @override
  String get bgNight => 'Gece mavisi';

  @override
  String get bgViolet => 'Mor';

  @override
  String get bgOlive => 'Zeytin';

  @override
  String get bgTerracotta => 'Kiremit';

  @override
  String get bgSand => 'Kum';

  @override
  String get bgCream => 'Krem';

  @override
  String get bgBlack => 'Siyah';

  @override
  String get ayahTools => 'Bu ayet hakkında daha fazla';

  @override
  String ayahToolsTitle(String key) {
    return 'Ayet $key';
  }

  @override
  String get personalNote => 'Kişisel not';

  @override
  String get notePrivateHint =>
      'Yalnızca bu cihazda saklanır. Asla paylaşılmaz veya eşitlenmez; veri dışa aktarımına dahildir.';

  @override
  String get noteHint => 'Bu ayet hakkındaki düşüncelerin …';

  @override
  String get noteSaved => 'Kaydedildi';

  @override
  String get myNotes => 'Notlarım';

  @override
  String get compareTranslations => 'Mealler';

  @override
  String get similarVerses => 'Benzer ayetler';

  @override
  String get similarVersesNone => 'Bu ayete neredeyse aynı olan bir ayet yok.';

  @override
  String get similarVersesNote =>
      'Doğrulanmış Kur’an metninden otomatik bulunur. Farklı kelimeler işaretlidir – ezber için faydalı.';

  @override
  String get openVerse => 'Aç';

  @override
  String get hifzTitle => 'Hıfz – ezber';

  @override
  String get hifzIntro =>
      'Ezberlediğin ayetleri seç. SIRAJ tekrarları planlar, tilaveti döngüde çalar ve seni test eder – hepsi cihazında.';

  @override
  String get hifzCardEmpty => 'Ezberin için bir plan oluştur';

  @override
  String get hifzEmpty => 'Önce ezberlediğin bir bölüm ekle.';

  @override
  String get hifzAdd => 'Bölüm ekle';

  @override
  String get hifzRanges => 'Bölümlerim';

  @override
  String get hifzSurah => 'Sure';

  @override
  String get hifzFrom => 'Ayetten';

  @override
  String get hifzTo => 'Ayete kadar';

  @override
  String get hifzInvalidRange => 'Lütfen geçerli bir ayet aralığı girin.';

  @override
  String hifzDue(int count) {
    return 'Bugün tekrar: $count ayet';
  }

  @override
  String get hifzNothingDue => 'Bugün tekrar edilecek bir şey yok.';

  @override
  String get hifzStartReview => 'Tekrar et';

  @override
  String get hifzStartTest => 'Test';

  @override
  String hifzStrong(int strong, int total) {
    return '$total ayetten $strong tanesi pekişti';
  }

  @override
  String get hifzListen => 'Dinle (her ayet 3 kez)';

  @override
  String get hifzRemove => 'Bölümü kaldır';

  @override
  String get hifzScheduleNote =>
      'Tekrarlar aralıklı tekrar ilkesine göre yapılır: iyi bildiğin ayetler daha seyrek, zayıf olanlar daha sık gelir. Bir ayet üç haftalık arayı atlattığında pekişmiş sayılır.';

  @override
  String get hifzRecallPrompt => 'Ayeti ezberden oku, sonra göster.';

  @override
  String get hifzPrevious => 'Önceki ayet';

  @override
  String get hifzSurahStart => 'Surenin başı';

  @override
  String get hifzReveal => 'Göster';

  @override
  String get recallAgain => 'Tekrar';

  @override
  String get recallHard => 'Zor';

  @override
  String get recallGood => 'İyi';

  @override
  String get recallEasy => 'Kolay';

  @override
  String hifzSessionDone(int count) {
    return 'Tamam – bugün $count tekrar.';
  }

  @override
  String get hifzQuestionNext => 'Sonraki ayet hangisi?';

  @override
  String get hifzQuestionSurah => 'Bu ayet hangi sureden?';

  @override
  String get hifzQuestionWord => 'Hangi kelime eksik?';

  @override
  String get hifzCorrect => 'Doğru!';

  @override
  String get hifzWrong => 'Tam değil – doğru cevap işaretlendi.';

  @override
  String hifzScore(int score, int total) {
    return 'Sonuç: $total soruda $score';
  }

  @override
  String get quizRestart => 'Yeni test';

  @override
  String get tomorrow => 'Yarın';

  @override
  String get sunset => 'gün batımı';

  @override
  String get endWarningOff => 'Vakit çıkmadan uyarı yok';

  @override
  String endWarningBefore(int minutes, String end) {
    return 'Vakit çıkmadan $minutes dk önce uyar ($end)';
  }

  @override
  String notifEndBody(String prayer, String time) {
    return '$prayer vakti $time’de çıkıyor. Henüz kılmadıysan şimdi tam zamanı.';
  }

  @override
  String get sunQiblaTitle => 'Güneşle kıbleyi bul';

  @override
  String get sunQiblaDesc =>
      'Pusula gerekmez: Bu saatlerde güneş bulunduğun yerde tam kıble yönünde ya da tam karşısındadır. Güneşin konumundan hesaplanır – telefon pusulasından bağımsızdır.';

  @override
  String get sunQiblaNone =>
      'Bugün ve yarın güneş bulunduğun yerde kıble yönünde yeterince yüksek değil.';

  @override
  String get sunQiblaFacing => 'Güneşe dön – kıble orasıdır.';

  @override
  String get sunQiblaShadow =>
      'Güneş tam karşıda: Dik duran bir çubuğun gölgesi kıbleyi gösterir.';

  @override
  String get prayerLogTitle => 'Namaz günlüğü';

  @override
  String get prayerLogDesc => 'Namazlarını gizlice kaydet – kaza sayacıyla';

  @override
  String get prayerLogPrivacy =>
      'Sadece senin için: yalnızca bu cihazda saklanır; asla paylaşılmaz, karşılaştırılmaz veya puanlanmaz.';

  @override
  String get prayerNotYet => 'Vakit henüz girmedi.';

  @override
  String get markJamaah => 'Cemaatle';

  @override
  String get markOnTime => 'Vaktinde';

  @override
  String get markLate => 'Geç';

  @override
  String get markMissed => 'Kaçırıldı';

  @override
  String get prayerLogOverview => 'Genel bakış';

  @override
  String get last30Days => 'Son 30 gün';

  @override
  String logSummary(int prayed, int logged, int onTime) {
    return 'Kaydedilen $logged namazdan $prayed tanesi kılındı, $onTime tanesi vaktinde';
  }

  @override
  String get logSummaryEmpty => 'Henüz kayıt yok.';

  @override
  String get qadaTitle => 'Kaza namazları';

  @override
  String prayerQadaOpen(int count) {
    return 'Kalan: $count';
  }

  @override
  String get qadaMadeUpOne => '+1 kaza';

  @override
  String get qadaUndo => 'Geri al';

  @override
  String get qadaEarlier => 'Önceki kaza borcu';

  @override
  String get qadaEarlierDesc =>
      'SIRAJ’dan önce kaza etmen gereken namaz sayısı. Değiştirmek için bir namaza dokun.';

  @override
  String get qadaNote =>
      '“Kaçırıldı” olarak işaretlenen namazlar otomatik sayılır. Önceki kazaları girmek için bir namaza dokun. Kişisel durumun için bir âlime danış.';

  @override
  String get calendarNote =>
      'Ümmü’l-Kurâ takvimine göre hesaplanır. Yerel hilal gözlemine göre bir gün fark olabilir – Namaz → Ayarlar’dan ayarlanabilir.';

  @override
  String get previousMonth => 'Önceki ay';

  @override
  String get nextMonth => 'Sonraki ay';

  @override
  String get quranName => 'Kur’an';

  @override
  String get personalSection => 'Kişisel';

  @override
  String get edit => 'Düzenle';

  @override
  String get khatmTitle => 'Hatim planı';

  @override
  String get khatmDesc =>
      'Kur’an’ın tamamını seçtiğin tarihe kadar oku. Bir gün atlarsan günlük bölüm kendiliğinden ayarlanır.';

  @override
  String get khatmCardEmpty =>
      'Hedef koy: Kur’an’ın tamamını bir tarihe kadar oku';

  @override
  String get khatmStart => 'Planı başlat';

  @override
  String get khatmTargetDate => 'Hedef tarih';

  @override
  String get khatmAlreadyRead => 'Şu sayfaya kadar okundu (0 = baştan)';

  @override
  String khatmToday(int from, int to) {
    return 'Bugün: sayfa $from–$to';
  }

  @override
  String khatmPages(int count) {
    return '$count sayfa';
  }

  @override
  String khatmProgress(int done, int days) {
    return '604 sayfadan $done · $days gün kaldı';
  }

  @override
  String get khatmRead => 'Oku';

  @override
  String get khatmMarkDone => 'Okudum';

  @override
  String get khatmReadUpTo => 'Şu sayfaya kadar okudum …';

  @override
  String get khatmPageField => 'Sayfa (1–604)';

  @override
  String get khatmTodayDone => 'Bugünkü bölüm tamam';

  @override
  String get khatmOverdue =>
      'Hedef tarih geçti – kalan sayfalar bugüne düşüyor. Yeni bir tarih seçebilirsin.';

  @override
  String get khatmFinished => 'Hatim tamamlandı – Allah kabul etsin.';

  @override
  String get khatmStop => 'Planı bitir';

  @override
  String get khatmNewDate => 'Yeni tarih';

  @override
  String khatmLastRead(int page) {
    return 'Okuyucuda son: sayfa $page – bunu kullan';
  }

  @override
  String khatmPerDay(int count) {
    return 'Günde ≈ $count sayfa';
  }

  @override
  String get khatmUndo => 'Bugünkü kaydı geri al';

  @override
  String get hifzHideAlternate => 'Her ikinci kelimeyi gizle';

  @override
  String get hifzHideAlternateDesc =>
      'Alıştırma: gizli kelimeleri hatırla, sonra ayetin tamamını aç.';

  @override
  String get journalTitle => 'Tefekkür günlüğü';

  @override
  String get journalDesc => 'Düşüncelerin – özel, yalnızca bu cihazda.';

  @override
  String get journalNew => 'Yeni kayıt';

  @override
  String get journalEmpty => 'Henüz kayıt yok.';

  @override
  String get journalPrompt => 'İlham: Günün ayeti bugün sana ne söylüyor?';

  @override
  String get journalHint => 'Bugün aklında ne var?';

  @override
  String get journalLinkAyah => 'Günün ayetiyle ilişkilendir';

  @override
  String get journalDeleteConfirm => 'Bu kayıt silinsin mi?';

  @override
  String get debtsTitle => 'Borç defteri';

  @override
  String get debtsDesc =>
      'Borçları, Kur’an’ın 2. sure 282. ayette emrettiği gibi yaz. Yalnızca bu cihazda.';

  @override
  String get debtsReadAyah => '2:282 ayetini oku';

  @override
  String get debtOwedToMe => 'Bana borçlu olunan';

  @override
  String get debtIOwe => 'Benim borcum';

  @override
  String get debtAdd => 'Kayıt ekle';

  @override
  String get debtPerson => 'Kişi';

  @override
  String get debtAmount => 'Tutar';

  @override
  String get debtCurrency => 'Para birimi';

  @override
  String get debtDate => 'Tarih';

  @override
  String get debtDue => 'Vade';

  @override
  String get debtNoDue => 'Vadesiz';

  @override
  String get debtWitness => 'Şahit (isteğe bağlı)';

  @override
  String get debtNote => 'Not (isteğe bağlı)';

  @override
  String get debtOpenLabel => 'Açık';

  @override
  String get debtRepaid => 'Ödendi';

  @override
  String get debtForgiven => 'Helal edildi';

  @override
  String get debtRepay => 'Ödeme kaydet';

  @override
  String get debtForgive => 'Helal et';

  @override
  String get debtForgiveNote =>
      'Kur’an, borçluya süre tanımayı veya borcu sadaka olarak bağışlamayı senin için daha hayırlı sayar (2:280).';

  @override
  String get debtOverdue => 'Vadesi geçti';

  @override
  String get debtsEmpty => 'Açık kayıt yok.';

  @override
  String debtsOpenTotal(String amount) {
    return 'Açık: $amount';
  }

  @override
  String debtPaidOf(String paid, String total) {
    return '$total tutarın $paid kadarı ödendi';
  }

  @override
  String get debtsClosed => 'Kapananlar';

  @override
  String get debtReopen => 'Yeniden aç';

  @override
  String get invalidAmount => 'Lütfen geçerli bir tutar gir.';

  @override
  String get sadaqahTitle => 'Sadaka defteri';

  @override
  String get sadaqahDesc =>
      'Bağışların – özel, yalnızca bu cihazda. Örneğin vergi beyannamesi için faydalı.';

  @override
  String get sadaqahAdd => 'Bağış ekle';

  @override
  String get sadaqahRecipient => 'Alıcı (isteğe bağlı)';

  @override
  String get sadaqahReceipt => 'Bağış makbuzu var';

  @override
  String sadaqahYear(int year) {
    return '$year yılı';
  }

  @override
  String get sadaqahTotal => 'Toplam';

  @override
  String get sadaqahWithReceipt => 'Makbuzlu olanlar';

  @override
  String get sadaqahExport => 'Yılı CSV olarak paylaş';

  @override
  String get sadaqahEmpty => 'Bu yıl henüz bağış yok.';

  @override
  String get previousYear => 'Önceki yıl';

  @override
  String get nextYear => 'Sonraki yıl';

  @override
  String get icsTitle => 'Namaz vakitlerini takvime ekle';

  @override
  String get icsDesc =>
      'Namaz vakitlerinle bir takvim dosyası (.ics) oluşturur – örneğin iş takviminde ayırmak için.';

  @override
  String get icsDays => 'Süre';

  @override
  String icsDaysValue(int count) {
    return '$count gün';
  }

  @override
  String get icsDuration => 'Namaz başına süre';

  @override
  String icsMinutes(int count) {
    return '$count dk';
  }

  @override
  String get icsNeutral => 'Nötr başlık “Meşgul”';

  @override
  String get icsNeutralDesc => 'Meslektaşların yalnızca meşgul olduğunu görür.';

  @override
  String get icsBusy => 'Meşgul';

  @override
  String get icsShare => 'Takvim dosyasını paylaş';

  @override
  String get icsNote =>
      'Vakitler konumuna ve hesaplama yöntemine göre. Bunlar değişirse dosyayı yeniden oluştur.';

  @override
  String get hifzSabaq => 'Sebak (yeni)';

  @override
  String get hifzSabqi => 'Sebkî (yakın)';

  @override
  String get hifzManzil => 'Menzil (pekişmiş)';

  @override
  String get hifzSabaqDesc => 'Henüz ezberlenmemiş yeni ayetler';

  @override
  String get hifzSabqiDesc => 'Yakında ezberlenen ayetler';

  @override
  String get hifzManzilDesc => 'Üç hafta dayanan ayetler';

  @override
  String get hifzGroupsNote =>
      'Üç grup, hafızlık okullarının klasik ayrımını izler: sebak = yeni ders, sebkî = yakın tekrar, menzil = pekişenin tekrarı. Yalnızca o grubu tekrarlamak için bir gruba dokun (vadesi gelen / toplam).';

  @override
  String get hifzReminderTitle => 'Hafızlık hatırlatıcısı';

  @override
  String get hifzReminderDesc => 'Yalnızca tekrar edilecek ayet olan günlerde';

  @override
  String get hifzReminderTime => 'Saat';

  @override
  String notifHifzBody(int count) {
    return 'Bugün tekrar edilecek $count ayet var.';
  }

  @override
  String get calendarExport => 'İslami günleri takvime ekle (3 yıl)';

  @override
  String get duaMemoTitle => 'Duaları ezberle';

  @override
  String get duaMemoEmpty => 'Ezberlemek için bir duadaki kep simgesine dokun.';

  @override
  String get duaMemoHow =>
      'SIRAJ anlamını gösterir, sen duayı ezberden okursun ve sonra açarsın. Bildiğin dualar daha seyrek, zayıf olanlar daha sık gelir.';

  @override
  String duaMemoDue(int count) {
    return 'Bugün: $count dua';
  }

  @override
  String get duaMemoAdd => 'Ezberle';

  @override
  String get duaMemoRemove => 'Ezber listesinden çıkar';

  @override
  String get duaMemoPrompt => 'Bu anlamdaki duayı ezberden oku, sonra aç.';

  @override
  String get habitsTitle => 'Alışkanlıklar';

  @override
  String get habitsDesc =>
      'Kendin için güzel alışkanlıklar – seri yok, sıralama yok, yalnızca bu cihazda.';

  @override
  String get habitsEmpty => 'Henüz alışkanlık yok.';

  @override
  String get habitAdd => 'Alışkanlık ekle';

  @override
  String get habitName => 'Ad';

  @override
  String habitSummary(int week, int month) {
    return 'Son 7 günün $week gününde · son 30 günün $month gününde';
  }

  @override
  String habitDeleteConfirm(String name) {
    return '“$name” geçmişiyle birlikte silinsin mi?';
  }

  @override
  String get habitsNote =>
      'Bilerek seri sayacı yok: kaçırılan bir gün hiçbir şeyi sıfırlamaz.';

  @override
  String get habitSugQuran => 'Kur’an oku';

  @override
  String get habitSugMorning => 'Sabah zikirleri';

  @override
  String get habitSugEvening => 'Akşam zikirleri';

  @override
  String get habitSugSadaqah => 'Sadaka ver';

  @override
  String get previous => 'Önceki';

  @override
  String get showMore => 'Daha fazla göster';

  @override
  String get sourceLabel => 'Kaynak';

  @override
  String get sectionQuranStudy => 'Kur’an çalışması';

  @override
  String get gNoun => 'İsim';

  @override
  String get gVerb => 'Fiil';

  @override
  String get gParticle => 'Edat';

  @override
  String get gProperNoun => 'Özel isim';

  @override
  String get gAdjective => 'Sıfat';

  @override
  String get gActiveParticiple => 'İsm-i fâil';

  @override
  String get gPassiveParticiple => 'İsm-i mef‘ûl';

  @override
  String get gVerbalNoun => 'Mastar';

  @override
  String get gPronoun => 'Zamir';

  @override
  String get gDemonstrative => 'İşaret ismi';

  @override
  String get gRelative => 'İsm-i mevsûl';

  @override
  String get gTimeAdverb => 'Zaman zarfı';

  @override
  String get gPlaceAdverb => 'Mekân zarfı';

  @override
  String get gInterrogative => 'Soru ismi';

  @override
  String get gPerfect => 'Mâzi (geçmiş)';

  @override
  String get gImperfect => 'Muzâri';

  @override
  String get gImperative => 'Emir';

  @override
  String get gPassive => 'Edilgen';

  @override
  String get gPerson1 => '1. şahıs';

  @override
  String get gPerson2 => '2. şahıs';

  @override
  String get gPerson3 => '3. şahıs';

  @override
  String get gMasculine => 'eril';

  @override
  String get gFeminine => 'dişil';

  @override
  String get gSingular => 'tekil';

  @override
  String get gDual => 'tesniye';

  @override
  String get gPlural => 'çoğul';

  @override
  String get gNominative => 'merfû';

  @override
  String get gAccusative => 'mansûb';

  @override
  String get gGenitive => 'mecrûr';

  @override
  String get gDefinite => 'belirli (el- ile)';

  @override
  String get gIndefinite => 'belirsiz';

  @override
  String get gPreposition => 'Harf-i cer';

  @override
  String get gConjunction => 'Bağlaç';

  @override
  String get gNegation => 'Olumsuzluk';

  @override
  String gVerbForm(String form) {
    return '$form. bab';
  }

  @override
  String get wordStudyTitle => 'Kur’an Arapçası';

  @override
  String get wordStudyShort => 'Kelimeler, kökler, dilbilgisi, kartlar';

  @override
  String get wordStudyDesc =>
      'Kur’an’da en sık geçen kelimeler; kökü, dilbilgisi ve geçtiği tüm ayetlerle. Kartlarına ekle – hıfz gibi artan aralıklarla tekrar edilir.';

  @override
  String get wordTitle => 'Kelime';

  @override
  String get wordRoot => 'Kök';

  @override
  String get wordLemma => 'Sözlük biçimi';

  @override
  String get wordAll => 'Tümü';

  @override
  String get wordCards => 'Kelime kartları';

  @override
  String get wordQuiz => 'Kelime testi';

  @override
  String get wordQuizFromDeck => 'Kartlarından';

  @override
  String get wordQuizFromTop => 'En sık 300 kelimeden';

  @override
  String get wordDeckAdd => 'Kartlara ekle';

  @override
  String get wordDeckRemove => 'Kartlardan çıkar';

  @override
  String get wordDeckEmpty =>
      'Henüz kelime yok. Bir kelimedeki kart simgesine dokun.';

  @override
  String get wordDeckEmptyShort => 'Henüz boş';

  @override
  String get wordSearchHint => 'Arapça kelime veya kök (ör. صبر)';

  @override
  String get wordNoResults => 'Sonuç yok.';

  @override
  String get wordReviewPrompt =>
      'Kökü ve biçimi hatırlıyor musun? Ayeti oku, sonra göster.';

  @override
  String get wordQRoot => 'Bu kelime hangi köke aittir?';

  @override
  String get wordQPos => 'Bu kelimenin türü nedir?';

  @override
  String get wordQVerse =>
      'Bu kelime hangi ayette geçiyor? (ayetlerin tam meali)';

  @override
  String get wordSourceNote =>
      'Kökler, sözlük biçimleri ve dilbilgisi: Quranic Arabic Corpus (corpus.quran.com, GNU GPL), değiştirilmeden.';

  @override
  String get wordNoMeaningNote =>
      'SIRAJ bilerek kelime kelime anlam göstermez: doğrulanmış bir kaynak yok. Anlam, ayetin doğrulanmış tam mealinden anlaşılır.';

  @override
  String wordOccurrences(int count) {
    return 'Kur’an’da $count kez';
  }

  @override
  String wordInVerses(int count) {
    return '$count ayette';
  }

  @override
  String rootSummary(int lemmas, int verses) {
    return '$lemmas kelime · $verses ayette';
  }

  @override
  String get ayahWordsTitle => 'Ayetin kelimeleri';

  @override
  String get ayahWordsUnaligned =>
      'Derlem bu ayeti Mushaf metninden biraz farklı bölüyor; kelimeler eşleştirilmeden gösterilir.';

  @override
  String get topicsTitle => 'Kur’an konu bulucu';

  @override
  String get topicsShort => 'Sabır, şükür, aile …';

  @override
  String get topicsDesc =>
      'Bir konuyla ilgili ayetleri bul. Konu Arapça kelimelerle tanımlanır (ör. sabır = ص ب ر kökünün kelimeleri); ayetler elle değil, Quranic Arabic Corpus ile bulunur.';

  @override
  String get topicsNotRuling =>
      'Fetva veya hüküm değildir: tek bir ayet hüküm değildir. Bağlamı ve bir tefsiri oku, uygulama için ehline sor.';

  @override
  String get topicsRootSearch => 'Kendi kökünü ara';

  @override
  String get topicsRootHint => 'Kök harfleri, ör. رحم';

  @override
  String topicHow(String roots, int count) {
    return '$roots kökünden kelimeler içeren ayetler: $count ayet. Her yer konuyu ayrıntılı ele almaz.';
  }

  @override
  String get topicStudyWord => 'Bu kelimeyi çalış';

  @override
  String get topicPatience => 'Sabır';

  @override
  String get topicGratitude => 'Şükür';

  @override
  String get topicJustice => 'Adalet';

  @override
  String get topicForgiveness => 'Bağışlanma';

  @override
  String get topicFear => 'Korku ve hüzün';

  @override
  String get topicFamily => 'Aile';

  @override
  String get topicMercy => 'Rahmet';

  @override
  String get topicRepentance => 'Tövbe';

  @override
  String get topicTrust => 'Tevekkül';

  @override
  String get topicTruthfulness => 'Doğruluk';

  @override
  String get topicCharity => 'Sadaka';

  @override
  String get topicRemembrance => 'Zikir';

  @override
  String get topicPrayer => 'Namaz';

  @override
  String get tafsirTitle => 'Tefsir';

  @override
  String get tafsirCompare => 'Tefsir karşılaştırmasını aç';

  @override
  String get tafsirChoose => 'Yan yana baskılar';

  @override
  String get tafsirNoOwnLanguage =>
      'Dilin için doğrulanmış tefsir yok; mevcut diller gösterilir.';

  @override
  String get tafsirNone => 'Bu baskıda bu ayet için kayıt yok.';

  @override
  String tafsirGrouped(String key) {
    return '$key ayetinden başlayan ortak kayıt';
  }

  @override
  String get tafsirNote =>
      'Metinler eser ve yazarıyla birlikte aynen ve tam aktarılır. SIRAJ özetlemez, değerlendirmez, yorum üretmez.';

  @override
  String get tafsirSourceLine =>
      'Kaynak: quran.com / QUL (tarteel.ai), spa5k/tafsir_api v1.2.3 üzerinden. Muhtasar: Tafsir Center for Quranic Studies (QuranEnc’te ücretsiz yayımlanır). Celâleyn: klasik eser (15. yy).';

  @override
  String get journeysTitle => 'Sure yolculukları';

  @override
  String get journeysShort => 'Bölüm bölüm tefsirle';

  @override
  String get journeysDesc =>
      'Bir sureyi bölüm bölüm öğren: oku, doğrulanmış bir tefsiri aynen oku, anahtar kelimeleri anla, düşün ve kendini sına. Bölümler Medine Mushafı sayfalarını izler.';

  @override
  String get journeysStarted => 'Başlananlar';

  @override
  String get journeysSearch => 'Sure ara (ad veya numara)';

  @override
  String journeySections(int count) {
    return '$count bölüm';
  }

  @override
  String journeySection(int n) {
    return 'Bölüm $n';
  }

  @override
  String get journeySectionsTitle => 'Bölümler';

  @override
  String journeyVerses(int from, int to) {
    return 'Ayet $from–$to';
  }

  @override
  String journeyPage(int page) {
    return 'Sayfa $page';
  }

  @override
  String journeyPages(int from, int to) {
    return 'Sayfa $from–$to';
  }

  @override
  String journeySajda(String verses) {
    return '$verses. ayette secde';
  }

  @override
  String get journeyMetaSource =>
      'İniş yeri, ayet sayısı, sayfalar ve secdeler baskı verilerinden (Tanzil). Bazı surelerin iniş yeri konusunda âlimler farklı görüşlerdedir.';

  @override
  String get journeyKeywords => 'Anahtar kelimeler';

  @override
  String get journeyKeywordsNote =>
      'Derlemden hesaplanır: burada sık, Kur’an’ın geri kalanında daha seyrek geçen kelimeler. Yorum değildir.';

  @override
  String get journeyStep1 => '1 · Oku';

  @override
  String get journeyStep2 => '2 · Tefsirden bağlam';

  @override
  String get journeyStep3 => '3 · Tefekkür (özel)';

  @override
  String get journeyStep4 => '4 · Kendini sına';

  @override
  String journeyTafsirFrom(String name, String author) {
    return 'Aynen: $name ($author)';
  }

  @override
  String journeyTafsirOn(String key) {
    return '$key ayeti';
  }

  @override
  String get reflectQ1 =>
      'Bu bölümde seni en çok etkileyen ayet hangisi ve neden?';

  @override
  String get reflectQ2 => 'Tefsirden sonra neyi farklı anlıyorsun?';

  @override
  String get reflectQ3 =>
      'Günlük hayatın için bundan neyi akılda tutmak istersin?';

  @override
  String get journeyQTranslation => 'Hangi ayet bu anlama sahiptir?';

  @override
  String get journeyQNext => 'Sonraki ayet hangisi?';

  @override
  String get journeyNoQuiz => 'Bu bölümde test için yeterli ayet yok.';

  @override
  String get journeyMarkDone => 'Bölümü tamamla';

  @override
  String get journeyMarkUndone => 'Açık olarak işaretle';

  @override
  String get journeyReset => 'Bu surenin ilerlemesini sıfırla';

  @override
  String get examTitle => 'Hıfz sınavı';

  @override
  String get examCardDesc =>
      'Ayet başları, sonları, eksik kelimeler, sıra – her sure için';

  @override
  String get examDesc =>
      'Bir sure veya ayet aralığı seç. Tüm sorular doğrulanmış Kur’an metnini aynen kullanır.';

  @override
  String get examSurah => 'Sure';

  @override
  String examRange(int from, int to) {
    return 'Ayet $from–$to';
  }

  @override
  String get examKinds => 'Soru türleri';

  @override
  String get examCount => 'Soru sayısı';

  @override
  String get examStart => 'Sınavı başlat';

  @override
  String get examChange => 'Yeni sınav';

  @override
  String get examEmpty =>
      'Bu seçim için soru oluşturulamıyor. Daha fazla ayet veya başka türler seç.';

  @override
  String get examNote =>
      'Yanlış cevaplanan ve hıfzında olan ayetler bugün tekrara gelir.';

  @override
  String get examMistakes => 'Hatalar';

  @override
  String get examMistakesNote => 'Mushafta okumak için bir ayete dokun.';

  @override
  String get examUndo => 'Son seçimi geri al';

  @override
  String get examQStart => 'Böyle biten ayet nasıl başlar?';

  @override
  String get examQEnd => 'Bu ayet nasıl biter?';

  @override
  String get examQOrder => 'Ayetlere doğru sırayla dokun.';

  @override
  String get examKindNext => 'Sonraki ayet';

  @override
  String get examKindSurah => 'Hangi sure';

  @override
  String get examKindWord => 'Eksik kelime';

  @override
  String get examKindStart => 'Ayet başı';

  @override
  String get examKindEnd => 'Ayet sonu';

  @override
  String get examKindOrder => 'Sıra';

  @override
  String get challengeTitle => 'Günlük meydan okuma';

  @override
  String get challengeShort => 'Her gün kaynaklı 5 soru';

  @override
  String get challengeDesc =>
      'Kur’an, hadis, peygamberler ve Kur’an Arapçası üzerine beş soru. Her cevap kaynağını belirtir. Yanlışlar sonraki günlerde tekrar gelir; zorluk uyarlanır.';

  @override
  String get challengeCatQuran => 'Kur’an';

  @override
  String get challengeCatHadith => 'Hadis';

  @override
  String get challengeCatProphets => 'Peygamberler';

  @override
  String get challengeCatArabic => 'Arapça';

  @override
  String challengeLevel(int level) {
    return 'Seviye $level';
  }

  @override
  String get challengeQSurah => 'Bu ayet hangi sureden?';

  @override
  String challengeQCount(String surah) {
    return '$surah suresi kaç ayettir?';
  }

  @override
  String challengeQRev(String surah) {
    return '$surah suresi Mekke’de mi Medine’de mi indi (yaygın sınıflandırma)?';
  }

  @override
  String get challengeQProphet => 'Bu ayette hangi peygamber anılıyor?';

  @override
  String get challengeQProphetName => 'Bu hangi peygamber?';

  @override
  String get challengeQHadith => 'Bu rivayet hangi eserde?';

  @override
  String get challengeWrongAgain =>
      'Tam değil – bu soru önümüzdeki günlerde tekrar gelir.';

  @override
  String challengeSourceQuran(String key) {
    return 'Kur’an $key';
  }

  @override
  String get challengeSourceMeta => 'Kur’an baskı verileri (Tanzil)';

  @override
  String get challengeHadithEnglish =>
      'Hadis metni doğrulanmış İngilizce çevirisiyle gösterilir; dilinde doğrulanmış çeviri yok.';

  @override
  String challengeDone(int right, int total) {
    return '$total sorudan $right doğru';
  }

  @override
  String get challengeTomorrow => 'Yarın yeni sorular.';

  @override
  String challengeRetryNote(int count) {
    return '$count soru tekrar sorulmayı bekliyor.';
  }

  @override
  String get challengeNoSeerah =>
      'Henüz siyer sorusu yok: doğrulanmış kaynak bulunmuyor.';

  @override
  String get planTitle => 'Bugünkü planım';

  @override
  String get planDesc =>
      'SIRAJ hıfz, kelime kartları ve dualardan zamanı gelenleri toplar. Önce unutulanlar, sonra en çok gecikenler – günlük hedefine kadar. Gerisi yarına kalır.';

  @override
  String get planToday => 'Bugün';

  @override
  String planReviews(int count) {
    return '$count tekrar';
  }

  @override
  String planForgotten(int count) {
    return '$count unutulan';
  }

  @override
  String planOverdue(int count) {
    return '$count gecikmiş';
  }

  @override
  String planDueToday(int count) {
    return '$count bugün';
  }

  @override
  String planDeferred(int count) {
    return '$count tekrar daha yarına kaldı (günlük hedef).';
  }

  @override
  String get planCapacity => 'Günlük hedef (tekrar)';

  @override
  String get planChallengeOpen => 'Henüz açık';

  @override
  String get planChallengeDone => 'Bugün tamamlandı';

  @override
  String get planAdapt => 'Sonuçlarına uyum';

  @override
  String planRate(int percent) {
    return 'Son 14 günde cevaplarının %$percent kadarı doğruydu.';
  }

  @override
  String get planNoData =>
      'Değerlendirme için henüz yeterli cevap yok (en az 10).';

  @override
  String planNewWords(int count) {
    return 'Öneri: günde $count yeni kelime (çok unutulursa daha az, neredeyse hepsi akılda kalırsa daha fazla).';
  }

  @override
  String planAddWords(int count) {
    return 'Sıradaki $count sık kelimeyi ekle';
  }

  @override
  String get planWeak => 'Zayıf alanlar';

  @override
  String planWeakCards(String area, int count) {
    return '$area: sık unutulan $count kart';
  }

  @override
  String get planWeakHint =>
      '%70’in altındaki alanlar otomatik olarak öncelik alır.';

  @override
  String get planPrivacy =>
      'Tüm çalışma verileri bu cihazda kalır. Sıralama ve karşılaştırma yok.';

  @override
  String get studioTitle => 'Ses çalışma stüdyosu';

  @override
  String get studioShort => 'Tekrar, hız, kendi kaydın';

  @override
  String get studioDesc =>
      'Tek ayetleri veya bir aralığı istediğin kadar, kendi hızında dinle. Bölümleri işaretle ve karşılaştırmak için kendi kıraatini kaydet.';

  @override
  String get studioRepeat => 'Her ayet';

  @override
  String get studioCycles => 'Tüm aralık';

  @override
  String get studioSpeed => 'Hız';

  @override
  String get studioPlay => 'Oynat';

  @override
  String get studioStop => 'Durdur';

  @override
  String get studioMark => 'İşaretle';

  @override
  String studioNow(String key) {
    return 'Şimdi: $key';
  }

  @override
  String get studioAudioError => 'Ses yüklenemedi (internet gerekli).';

  @override
  String studioMoreVerses(int count) {
    return '… ve $count ayet daha';
  }

  @override
  String get studioMarks => 'İşaretli bölümler';

  @override
  String get studioMarksEmpty =>
      'Henüz işaret yok. Bir aralık seç ve “İşaretle”ye dokun.';

  @override
  String get studioRecordTitle => 'Kendi kıraatin';

  @override
  String get studioRecordDesc =>
      'Kendini kaydet ve kâriden hemen sonra dinle. Kayıt bu cihazda kalır.';

  @override
  String studioRecordStart(int surah, int from, int to) {
    return 'Kaydet ($surah:$from–$to)';
  }

  @override
  String get studioRecordStop => 'Kaydı bitir';

  @override
  String get studioNoPermission =>
      'Mikrofon izni yok. Cihaz ayarlarından izin ver.';

  @override
  String get studioPlayOwn => 'Kaydım';

  @override
  String get studioCompare => 'Karşılaştır: önce kâri, sonra ben';

  @override
  String get studioNoVerdict =>
      'SIRAJ kıraatini otomatik değerlendirmez ve tecvid hükmü vermez. Kıraatini ehil bir hocaya dinlet.';

  @override
  String get studioPrivacy =>
      'Kayıtlar asla yüklenmez. “Tüm verileri sil” onları da kaldırır. Tarayıcıda yalnızca yenilemeye kadar kalır.';

  @override
  String get proTitle => 'SIRAJ Pro';

  @override
  String get proTagline =>
      'SIRAJ’ı destekle, hıfz ve öğrenme için ek araçlar al.';

  @override
  String get proFreeStays =>
      'Ücretsiz olan her şey ücretsiz kalır: Kur’an, namaz vakitleri, dualar, hıfz ve öğrenme.';

  @override
  String get proIncludes => 'Pro’ya dahil';

  @override
  String get proFeatureStats =>
      'Öğrenme istatistiği: 12 hafta boyunca alan başına cevaplar ve doğruluk';

  @override
  String get proFeatureSupport =>
      'Uygulamanın gelişimini ve içeriklerin ilmî incelemesini desteklersin';

  @override
  String get proActive => 'Pro etkin';

  @override
  String proRenewsOn(String date) {
    return '$date tarihinde yenilenir';
  }

  @override
  String proEndsOn(String date) {
    return 'İptal edildi – Pro $date tarihine kadar etkin';
  }

  @override
  String get proPlanMonthly => 'Aylık abonelik';

  @override
  String get proPlanYearly => 'Yıllık abonelik';

  @override
  String proPlanOther(String plan) {
    return 'Abonelik ($plan)';
  }

  @override
  String get proTestPurchase => 'Test satın alımı (lisans test kullanıcısı)';

  @override
  String get proGrace =>
      'Son ödeme başarısız oldu. Pro şimdilik etkin – lütfen Google Play’de ödeme yöntemini güncelle.';

  @override
  String get proOnHold =>
      'Ödeme başarısız olduğu için Pro beklemede. Google Play’de ödeme yöntemini güncelle, Pro otomatik olarak yeniden etkinleşir.';

  @override
  String get proPending =>
      'Ödeme hâlâ beklemede. Google Play ödemeyi onayladığında Pro açılır.';

  @override
  String get proExpired => 'Pro aboneliğinin süresi doldu.';

  @override
  String get proRevoked => 'Bu satın alma iade edildi veya iptal edildi.';

  @override
  String get proChoosePlan => 'Abonelik seç';

  @override
  String get proSubscribe => 'Abone ol';

  @override
  String get proRestore => 'Satın alımları geri yükle';

  @override
  String get proManage => 'Aboneliği yönet';

  @override
  String get proLoadingOffers => 'Teklifler Google Play’den yükleniyor …';

  @override
  String get proNoOffers => 'Abonelik henüz Google Play’de mevcut değil.';

  @override
  String get proOffersError => 'Teklifler Google Play’den yüklenemedi.';

  @override
  String get proRetry => 'Tekrar dene';

  @override
  String proUnitShortDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün',
      one: 'gün',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hafta',
      one: 'hafta',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ay',
      one: 'ay',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count yıl',
      one: 'yıl',
    );
    return '$_temp0';
  }

  @override
  String proUnitDay(int count) {
    return '$count gün';
  }

  @override
  String proUnitWeek(int count) {
    return '$count hafta';
  }

  @override
  String proUnitMonth(int count) {
    return '$count ay';
  }

  @override
  String proUnitYear(int count) {
    return '$count yıl';
  }

  @override
  String proPricePer(String price, String period) {
    return '$price / $period';
  }

  @override
  String proFreeFor(String duration) {
    return '$duration ücretsiz';
  }

  @override
  String proIntroFor(String price, String period, String duration) {
    return '$duration boyunca $price / $period';
  }

  @override
  String proThen(String price) {
    return 'sonra $price';
  }

  @override
  String get proLegal =>
      'Abonelik, iptal edene kadar gösterilen fiyattan otomatik olarak yenilenir. İstediğin zaman Google Play’de “Abonelikler” bölümünden iptal edebilirsin; Pro ödenen dönemin sonuna kadar etkin kalır. Fiyatlar ve para birimi doğrudan Google Play’den gelir.';

  @override
  String get proSignInNeeded =>
      'Pro’nun SIRAJ hesabına bağlanması ve diğer cihazlarda geri yüklenebilmesi için giriş yap.';

  @override
  String get proSignIn => 'Giriş yap';

  @override
  String get proNoBackend =>
      'Bu sürüm sunucusuz derlendi. Pro burada kullanılamaz; diğer tüm özellikler çevrimdışı çalışır.';

  @override
  String get proNotConfigured => 'Pro bu sürümde henüz yapılandırılmadı.';

  @override
  String get proAndroidOnly =>
      'Pro şu anda yalnızca Android uygulamasında Google Play üzerinden alınabilir. Mevcut abonelik giriş yaptıktan sonra burada da geçerlidir.';

  @override
  String get proStoreUnavailable => 'Google Play bu cihazda kullanılamıyor.';

  @override
  String get proPhasePurchasing => 'Google Play açılıyor …';

  @override
  String get proPhaseVerifying => 'Satın alma Google Play ile doğrulanıyor …';

  @override
  String get proPhaseSuccess => 'Teşekkürler! SIRAJ Pro artık etkin.';

  @override
  String get proPhaseCanceled => 'Satın alma iptal edildi. Ücret alınmadı.';

  @override
  String get proPhaseFailed => 'Satın alma tamamlanamadı.';

  @override
  String get proPhaseRestoring => 'Satın alımlar geri yükleniyor …';

  @override
  String get proPhaseRestored => 'Pro geri yüklendi.';

  @override
  String get proPhaseRestoredNone => 'Etkin Pro aboneliği bulunamadı.';

  @override
  String get proErrNetwork =>
      'Sunucuya bağlantı yok. Satın alman kaybolmaz – SIRAJ bir sonraki açılışta tekrar kontrol eder.';

  @override
  String get proErrOtherAccount =>
      'Bu abonelik başka bir SIRAJ hesabına ait. Abone olduğun hesapla giriş yap.';

  @override
  String proErrCode(String code) {
    return 'Hata kodu: $code';
  }

  @override
  String proOffline(String date) {
    return 'Çevrimdışı – son onay $date';
  }

  @override
  String get proStatusError => 'Pro durumu şu anda kontrol edilemedi.';

  @override
  String get proLocked => 'Bu özellik SIRAJ Pro’ya dahildir.';

  @override
  String get proLearnMore => 'SIRAJ Pro’yu incele';

  @override
  String get proProfileSubtitle =>
      'Hıfz araçları, öğrenme istatistiği ve destek';

  @override
  String get proAccountDeleteWarning =>
      'Not: Hesabı silmek devam eden Google Play aboneliğini iptal etmez. Önce “Aboneliği yönet” bölümünden iptal et.';

  @override
  String get proMenuTitle => 'Pro özellikleri';

  @override
  String get proMenuLocked => 'Bu özellikler Pro etkin olduğunda açılır.';

  @override
  String get proPreviewBuild =>
      'Önizleme sürümü: Pro burada satın almadan, yalnızca görüntülemek için açık. Bu sürüm Google Play için değildir.';

  @override
  String get statsTitle => 'Öğrenme istatistiği';

  @override
  String get statsDesc =>
      'Son 12 haftadaki hıfz, dua, kelime, meydan okuma ve sınav cevapların. Veriler bu cihazda kalır.';

  @override
  String get statsWeekly => 'Haftalık cevaplar';

  @override
  String get statsByArea => 'Alana göre (12 hafta)';

  @override
  String get statsNoData => 'Son 12 haftada henüz cevap yok.';

  @override
  String statsAreaLine(int answers, int rate) {
    return '$answers cevap · %$rate doğru';
  }

  @override
  String statsWeekOf(String date, int answers) {
    return '$date haftası: $answers cevap';
  }

  @override
  String get statsKept => 'SIRAJ son 90 günün cevaplarını saklar.';

  @override
  String get newRound => 'Yeni tur';

  @override
  String pageN(int n) {
    return 'Sayfa $n';
  }

  @override
  String get pageRight => 'Sağ sayfa';

  @override
  String get pageLeft => 'Sol sayfa';

  @override
  String get pageMemTitle => 'Sayfa hafızası';

  @override
  String get pageMemShort => 'Bir ayet Mushaf’ın hangi sayfasında?';

  @override
  String get pageMemDesc =>
      'Hafızlar bir ayetin Mushaf’ta nerede olduğunu hatırlar. Sayfa numarasını, sağ ya da sol sayfayı ve sayfanın başlangıcını çalış – 604 sayfalık Medine Mushafı’na göre.';

  @override
  String get pageMemSource => 'Ayetler';

  @override
  String get pageMemOwnHifz => 'Hıfz bölümlerim';

  @override
  String get pageMemSource604 =>
      'Sayfa düzeni: Tanzil verilerine göre Medine Mushafı (604 sayfa). Basılı Mushaf’ta tek sayfalar sağdadır.';

  @override
  String get pageMemAskPage => 'Bu ayet hangi sayfada?';

  @override
  String get pageMemAskSide => 'Bu ayet sağ sayfada mı, sol sayfada mı?';

  @override
  String pageMemAskStart(int page) {
    return '$page. sayfa nasıl başlar?';
  }

  @override
  String get mutaTitle => 'Benzer ayet antrenörü';

  @override
  String get mutaShort => 'Neredeyse aynı ayetleri ayırt et (müteşabihat)';

  @override
  String get mutaDesc =>
      'Neredeyse aynı ayetler yan yana, farklar kelime kelime işaretli. Alıştırmada hangi ayetin hangisi olduğunu bulursun; karıştırdığın çiftler hıfz planına göre tekrar gelir.';

  @override
  String get mutaOnlyHifz => 'Yalnızca hıfz bölümlerimdeki çiftler';

  @override
  String mutaPairCount(int pairs, int saved) {
    return '$pairs çift · $saved tekrar için kayıtlı';
  }

  @override
  String get mutaWhich => 'Bu hangi ayet?';

  @override
  String get mutaCompare => 'Farklar';

  @override
  String get mutaSavedHint =>
      'Karıştırdığın çiftler kaydedildi ve sonraki turlarda önce gelir.';

  @override
  String get mutaBackToList => 'Listeye dön';

  @override
  String get mutaNone =>
      'Hıfz bölümlerinde neredeyse aynı ayet yok. Tüm çiftleri görmek için filtreyi kapat.';

  @override
  String get mutaStartDrill => 'Alıştırmayı başlat (10 soru)';

  @override
  String get mutaSource =>
      'Çiftler doğrulanmış Osmanî metnin kelime karşılaştırmasından; yalnızca farklı kelimeler işaretlenir. Metnin kendisi asla değiştirilmez.';

  @override
  String get headsetTitle => 'Kulaklıkla hıfz';

  @override
  String get headsetShort => 'Ekransız çalış – kulaklık tuşuyla ayet ayet';

  @override
  String get headsetDesc =>
      'Yolda: Her ayetten önce çalma durur. Ayeti kendin okursun, sonra oynat’a basarsın – kulaklıkta, kilit ekranında ya da burada – ve kontrol için dinlersin.';

  @override
  String get headsetRange => 'Hıfz bölümü';

  @override
  String get headsetHowTitle => 'Nasıl çalışır';

  @override
  String get headsetHow =>
      '1. Başlat, sonra oynat’a bas: Bölümden önceki ayeti giriş olarak duyarsın (bölüm 1. ayetle başlıyorsa hemen kendin okursun).\n2. Çalma durur – sonraki ayeti oku.\n3. Oynat’a bas ve karşılaştır. Sonra yine durur.';

  @override
  String get headsetStart => 'Hazırla';

  @override
  String get headsetYourTurn => 'Sıra sende: bu ayeti oku, sonra oynat’a bas.';

  @override
  String get headsetListening => 'Karşılaştırma için: kâri okuyor.';

  @override
  String get headsetPaused => 'Duraklatıldı';

  @override
  String get headsetCheck => 'Dinle';

  @override
  String get headsetShowText => 'Metni göster';

  @override
  String headsetRatePrev(String ref) {
    return '$ref ne kadar iyi biliyordun?';
  }

  @override
  String get headsetAgain => 'Tekrar';

  @override
  String get headsetKnew => 'Biliyordum';

  @override
  String get revAudioTitle => 'Günlük tekrar (ses)';

  @override
  String get revAudioShort =>
      'Bugün tekrarlanacak hıfz ayetleri dinleme listesi olarak';

  @override
  String get revAudioDesc =>
      'SIRAJ hıfz planından bugün tekrarlanacak ayetleri toplar ve arka arkaya çalar – arka planda da.';

  @override
  String revAudioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bugün: $count ayet',
      one: 'Bugün: 1 ayet',
      zero: 'Bugün tekrarlanacak bir şey yok.',
    );
    return '$_temp0';
  }

  @override
  String get revAudioStepwise => 'Sorma modu';

  @override
  String get revAudioStepwiseHint =>
      'Önce kendin okuman için her ayetten önce dur';

  @override
  String get revAudioStart => 'Tekrarı çal';

  @override
  String get audioHifzNoRanges =>
      'Önce hıfz bölümünde neyi ezberlediğini belirle.';

  @override
  String get audioHifzOpenHifz => 'Hıfzı aç';

  @override
  String get audioHifzPrivacy =>
      'Ses seçilen kâriden (internet gerekir). Değerlendirmeler yalnızca bu cihazdaki hıfz planına gider.';

  @override
  String get palaceTitle => 'Hafıza sarayı';

  @override
  String get palaceShort => 'Surenin bölümlerini kendi yerlerinle bağla';

  @override
  String get palaceDesc =>
      'Denenmiş bir ezber tekniği: Surenin her bölümüne bir yer ya da resim ver, örneğin “1–5. ayetler: ön kapı”. Gezintide bölümleri sırayla hatırlarsın. Yerler yalnızca senden gelir.';

  @override
  String get palaceSurah => 'Sure';

  @override
  String get palaceAdd => 'Durak ekle';

  @override
  String get palaceFrom => 'Ayetten';

  @override
  String get palaceTo => 'Ayete';

  @override
  String get palacePlace => 'Yer ya da resim';

  @override
  String get palacePlaceHint => 'ör. ön kapı';

  @override
  String palaceErrRange(int count) {
    return 'Lütfen 1 ile $count arasında ayet gir (başlangıç ≤ bitiş).';
  }

  @override
  String get palaceErrOverlap => 'Bu ayetler zaten başka bir durağa ait.';

  @override
  String get palaceErrEmpty => 'Lütfen bir yer gir.';

  @override
  String get palaceEmpty => 'Bu sure için henüz durak yok.';

  @override
  String get palaceWalk => 'Gezintiyi başlat';

  @override
  String get palaceRecall =>
      'Bu yere hangi ayetler ait? Oku, sonra kontrol et.';

  @override
  String get palaceReveal => 'Ayetleri göster';

  @override
  String palaceRange(int surah, int from, int to) {
    return '$surah:$from–$to ayetleri';
  }

  @override
  String get palaceEndWalk => 'Gezintiyi bitir';

  @override
  String get weeklyTitle => 'Bir ayet – yedi gün';

  @override
  String get weeklyShort => 'Haftada bir ayet, günde bir adım';

  @override
  String get weeklyDesc =>
      'Bir ayetle bir hafta: oku, kelimeler, tefsir, ezberle, düşün, hayata geçir, geriye bak. Her gün bir adım açılır.';

  @override
  String get weeklyChoose => 'Başka ayet seç';

  @override
  String get weeklyRefLabel => 'Sure:ayet';

  @override
  String get weeklyRefInvalid => 'Böyle bir ayet yok.';

  @override
  String weeklyDayTitle(int day, String title) {
    return '$day. gün: $title';
  }

  @override
  String weeklyOpensOnDay(int day) {
    return 'Haftanın $day. günü açılır.';
  }

  @override
  String get weeklyStep1 => 'Oku';

  @override
  String get weeklyStep2 => 'Kelimeler';

  @override
  String get weeklyStep3 => 'Tefsir';

  @override
  String get weeklyStep4 => 'Ezber';

  @override
  String get weeklyStep5 => 'Düşün';

  @override
  String get weeklyStep6 => 'Uygula';

  @override
  String get weeklyStep7 => 'Geriye bak';

  @override
  String get weeklyHint1 => 'Ayeti mealiyle oku ve birkaç kez dinle.';

  @override
  String get weeklyHint2 => 'Kelimelere, köklerine ve biçimlerine bak.';

  @override
  String get weeklyHint3 =>
      'Tefsir eserlerinin bu ayet hakkında açıkladıklarını oku.';

  @override
  String get weeklyHint4 => 'Ayeti ezberle; ardından hıfz planına girer.';

  @override
  String get weeklyHint5 =>
      'Bu ayet sana kişisel olarak ne söylüyor? Kendi sözlerinle yaz.';

  @override
  String get weeklyHint6 => 'Günlük hayat için somut bir şey belirle.';

  @override
  String get weeklyHint7 => 'Ayeti ezberden oku ve haftanın notlarını oku.';

  @override
  String get weeklyListen => 'Dinle (3×)';

  @override
  String get weeklyOpenWords => 'Kelimeleri aç';

  @override
  String get weeklyOpenTafsir => 'Tefsiri aç';

  @override
  String get weeklyAddHifz => 'Hıfz planına ekle';

  @override
  String get weeklyInHifz => 'Zaten hıfz planında.';

  @override
  String get weeklyReflection => 'Düşüncelerim';

  @override
  String get weeklyIntention => 'Niyetim';

  @override
  String get capsuleTitle => 'Ramazan zaman kapsülü';

  @override
  String get capsuleShort => 'Gelecek Ramazan açılan kendine bir mektup';

  @override
  String get capsuleDesc =>
      'Kendine yaz: Neye niyet ediyorsun, neye şükrediyorsun? Mektup mühürlenir ve ancak gelecek Ramazan başladığında açılır.';

  @override
  String get capsuleWrite => 'Mektubun';

  @override
  String capsuleOpensOn(String date) {
    return 'Tahminen $date tarihinde açılır (1 Ramazan, hesaplanmış).';
  }

  @override
  String get capsuleSeal => 'Mühürle';

  @override
  String get capsuleSealTitle => 'Mektup mühürlensin mi?';

  @override
  String capsuleSealConfirm(String date) {
    return '$date tarihine kadar mektubu okuyamaz ve değiştiremezsin, yalnızca silebilirsin.';
  }

  @override
  String capsuleWrittenOn(String date) {
    return '$date tarihinde yazıldı';
  }

  @override
  String capsuleSealed(String date) {
    return '$date tarihine kadar mühürlü';
  }

  @override
  String get capsuleDeleteConfirm => 'Bu mektup kalıcı olarak silinsin mi?';

  @override
  String get capsuleNote =>
      'Yalnızca bu cihazda saklanır, eşitlenmez. Mektup gizlidir ama şifreli değildir ve veri dışa aktarımına dahildir. Tarih hesaplanmıştır (Ümmü’l-Kurâ ve Hicrî düzeltmen) ve hilal gözleminden farklı olabilir.';

  @override
  String get rootNetTitle => 'Kök ağı';

  @override
  String get rootNetShort => 'Kur’an’da hangi Arapça kökler birlikte geçer';

  @override
  String get rootNetDesc =>
      'Bir kök seç: Ağ, onunla en çok aynı ayetlerde geçen kökleri ve bu kökün tüm kelimelerini gösterir. Devam etmek için bir köke dokun.';

  @override
  String get rootNetSearch => 'Kök gir (Arapça harfler)';

  @override
  String get rootNetNotFound => 'Bu kök Kur’an’da geçmiyor.';

  @override
  String get rootNetFrequent => 'Sık geçen kökler';

  @override
  String get rootNetBack => 'Geri';

  @override
  String rootNetVerses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ayette',
      one: '1 ayette',
    );
    return '$_temp0';
  }

  @override
  String rootNetShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ortak ayet',
      one: '1 ortak ayet',
    );
    return '$_temp0';
  }

  @override
  String get rootNetOpenRoot => 'Ayetleri gör';

  @override
  String get rootNetWords => 'Bu kökün kelimeleri';

  @override
  String get rootNetSource =>
      'Quranic Arabic Corpus’un kelime analizinden (lemma ve kökler) hesaplanmıştır. Sıralama: ortak ayetlerin iki kökün tüm ayetlerine oranı. Anlam eklenmez.';

  @override
  String get hifzMapTitle => 'Hıfz haritası';

  @override
  String get hifzMapShort => '604 Mushaf sayfası bir bakışta';

  @override
  String get hifzMapDesc =>
      'Her kutu, cüzlere göre sıralanmış Medine Mushafı’nın bir sayfasıdır. Renk, hıfz planındaki ve pekişmiş kısmı gösterir. Ayrıntı için bir sayfaya dokun.';

  @override
  String hifzMapPages(int done, int total) {
    return '$total sayfanın $done tanesi tamamen planda';
  }

  @override
  String hifzMapAyahs(int ayahs, int strong, String percent) {
    return 'Planda $ayahs ayet (Kur’an’ın %$percent’i), $strong tanesi pekişmiş';
  }

  @override
  String get hifzMapNone => 'Planda değil';

  @override
  String get hifzMapPartly => 'Kısmen';

  @override
  String get hifzMapLearning => 'Sayfanın tamamı planda';

  @override
  String get hifzMapStrong => 'Sayfanın tamamı pekişmiş';

  @override
  String hifzMapPageLine(int inPlan, int total, int strong) {
    return '$total ayetin $inPlan tanesi planda, $strong pekişmiş';
  }

  @override
  String get hifzMapSource =>
      'Sayfalar Tanzil verilerinden (Medine Mushafı). “Pekişmiş”: en son en az üç hafta arayla doğru tekrar edilmiş demektir.';

  @override
  String get plannerTitle => 'Hıfz planlayıcı';

  @override
  String get plannerShort => 'Önümüzdeki 30 günün tekrarları ve hedef tarihin';

  @override
  String get plannerDesc =>
      'Seni kaç tekrar beklediğini gör ve bir sureyi ya da tüm Kur’an’ı planına ne zaman ekleyeceğini planla.';

  @override
  String get plannerForecast => 'Tekrarlar';

  @override
  String plannerToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bugün: $count ayet',
      one: 'Bugün: 1 ayet',
      zero: 'Bugün bir şey yok',
    );
    return '$_temp0';
  }

  @override
  String plannerWeek(int week, int peak) {
    return '7 gün: $week tekrar · bir günde en fazla $peak';
  }

  @override
  String plannerInDays(int days) {
    return '$days gün sonra';
  }

  @override
  String get plannerForecastNote =>
      'Bugünkü duruma göre. Her tekrar sonraki tarihi değiştirir, sayılar öğrendikçe değişir.';

  @override
  String get plannerGoal => 'Hedef';

  @override
  String get plannerScope => 'Neyi ezberlemek istiyorsun?';

  @override
  String get plannerWholeQuran => 'Tüm Kur’an';

  @override
  String plannerPace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Günde $count yeni ayet',
      one: 'Günde 1 yeni ayet',
    );
    return '$_temp0';
  }

  @override
  String plannerRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Planda olmayan $count ayet',
      one: 'Planda olmayan 1 ayet',
    );
    return '$_temp0';
  }

  @override
  String plannerFinish(String date, int days) {
    return '$date tarihinde biter ($days gün)';
  }

  @override
  String get plannerDone => 'Hepsi zaten planında.';

  @override
  String plannerByMonths(int months, int perDay) {
    return '$months ayda: günde $perDay';
  }

  @override
  String get plannerNote =>
      'Bu cihazdaki planınla yapılan basit bir hesap. Yeni ayetleri her zamanki gibi hıfz bölümünde eklersin.';

  @override
  String get coverageTitle => 'Kelime kapsamı';

  @override
  String get coverageShort =>
      'Kur’an kelime hazinesinin ne kadarını öğreniyorsun';

  @override
  String get coverageDesc =>
      'Kur’an’da birçok kelime çok sık geçer. Öğrendiğin kelimelerin tüm içerik kelimeleri (isim ve fiiller) içindeki payını ve sırada en çok işine yarayacak kelimeleri gör.';

  @override
  String coverageLearning(String percent) {
    return 'Öğrendiğin kelimeler: Kur’an’daki tüm içerik kelimelerinin %$percent’i';
  }

  @override
  String coverageStrong(String percent) {
    return 'Bunların pekişmiş olanı: %$percent';
  }

  @override
  String coverageDeck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kelime hazinende $count kelime',
      one: 'Kelime hazinende 1 kelime',
    );
    return '$_temp0';
  }

  @override
  String get coverageMilestones => 'Kilometre taşları';

  @override
  String coverageNeeded(int count, int percent) {
    return 'En sık $count kelime %$percent’ini oluşturur';
  }

  @override
  String get coverageNext => 'Sırada öğrenmeye değer';

  @override
  String coverageGain(String percent) {
    return 'Bu on kelime birlikte %$percent daha ekler.';
  }

  @override
  String coverageWordLine(int count, String root) {
    return 'Kur’an’da $count kez · kök $root';
  }

  @override
  String coverageAddAll(int count) {
    return '$count kelimenin hepsini ekle';
  }

  @override
  String get coverageAll => 'Tüm içerik kelimeleri zaten kelime hazinende.';

  @override
  String coverageSource(int total, int content) {
    return 'Quranic Arabic Corpus kelime analizine göre sayıldı: toplam $total kelime, bunların $content tanesi köklü içerik kelimesi. Edatlar sayılmaz.';
  }

  @override
  String get guideTitle => 'Namazı animasyonla öğren';

  @override
  String get guideShort => 'Her hareket metni, anlamı ve kaynağıyla';

  @override
  String guideFard(int n) {
    return 'Farz namaz · $n rekât';
  }

  @override
  String guideRakah(int n, int total) {
    return 'Rekât $n / $total';
  }

  @override
  String guideStepOf(int n, int total) {
    return 'Adım $n / $total';
  }

  @override
  String get guideWhatToSay => 'Ne söylenir';

  @override
  String get guideFatihaLater => 'Fâtiha’yı oku.';

  @override
  String get guideShowFatiha => 'Fâtiha’yı göster (7 ayet)';

  @override
  String get guidePlay => 'Oynat';

  @override
  String get guidePause => 'Duraklat';

  @override
  String get guidePrev => 'Önceki adım';

  @override
  String get guideNext => 'Sonraki adım';

  @override
  String get guideRestart => 'Baştan başla';

  @override
  String get guideFigureNote =>
      'Figür sırayı yandan, kıbleye (ok) dönük gösterir. Mezheplerin ayrıldığı yerler, örneğin ellerin tutuluşu, aşağıda yazılıdır.';

  @override
  String get guidePoseQiyam => 'Kıyam';

  @override
  String get guidePoseTakbir => 'İftitah tekbiri';

  @override
  String get guidePoseFatiha => 'Kıraat';

  @override
  String get guidePoseSurah => 'Zammı sure';

  @override
  String get guidePoseRuku => 'Rükû';

  @override
  String get guidePoseItidal => 'Kavme';

  @override
  String get guidePoseSujud => 'Secde';

  @override
  String get guidePoseJalsa => 'İki secde arası oturuş';

  @override
  String get guidePoseTashahhud => 'Teşehhüd';

  @override
  String get guidePoseSalawat => 'Salli-Bârik';

  @override
  String get guidePoseTaslimRight => 'Sağa selam';

  @override
  String get guidePoseTaslimLeft => 'Sola selam';

  @override
  String get guideViewPhoto => 'Fotoğraf';

  @override
  String get guideViewDrawing => 'Çizim';

  @override
  String get guidePhotoAi =>
      'Yapay zekâ ile oluşturulmuş görsel. Duruşu gösterir, gerçek bir kişi değildir.';

  @override
  String get guidePhotoMissing =>
      'Bu adım için henüz uygun bir fotoğraf yok, bu yüzden çizimi görüyorsun.';
}
