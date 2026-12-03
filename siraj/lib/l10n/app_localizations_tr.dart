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
      'Cihazının üst kısmını kuzeye çevir; kıble iğnenin yönündedir. Kalibrasyonlu canlı pusula 5. aşamada gelecek.';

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
}
