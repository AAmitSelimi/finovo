// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get appSlogan => 'رفيقك الإسلامي في حياتك اليومية.';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navQuran => 'القرآن';

  @override
  String get navPrayer => 'الصلاة';

  @override
  String get navLearn => 'تعلّم';

  @override
  String get navProfile => 'الملف';

  @override
  String get greeting => 'السلام عليكم';

  @override
  String greetingWithName(String name) {
    return 'السلام عليكم يا $name';
  }

  @override
  String get greetingSubtitle => 'بارك الله في يومك.';

  @override
  String get settings => 'الإعدادات';

  @override
  String get nextPrayer => 'الصلاة القادمة';

  @override
  String inDuration(String duration) {
    return 'بعد $duration';
  }

  @override
  String durationHm(int h, int m) {
    return '$h س $m د';
  }

  @override
  String durationM(int m) {
    return '$m د';
  }

  @override
  String get prayerFajr => 'الفجر';

  @override
  String get prayerSunrise => 'الشروق';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get setLocationTitle => 'حدّد موقعك';

  @override
  String get setLocationBody =>
      'تُحسب أوقات الصلاة حسب موقعك – تلقائيًا أو باختيار مدينة.';

  @override
  String get setLocationAction => 'اختر الموقع';

  @override
  String get quranProgress => 'تقدّم القراءة';

  @override
  String pageOfTotal(int page, int total) {
    return 'صفحة $page من $total';
  }

  @override
  String get quranNotStarted => 'ابدأ القراءة وسيظهر تقدّمك هنا.';

  @override
  String get continueReading => 'تابع القراءة';

  @override
  String get startReading => 'ابدأ القراءة';

  @override
  String get today => 'اليوم';

  @override
  String get ayahOfTheDay => 'آية اليوم';

  @override
  String surahRef(String name, int surah, int ayah) {
    return 'سورة $name ($surah:$ayah)';
  }

  @override
  String get shortcutTasbih => 'عدّاد التسبيح';

  @override
  String get shortcutQuran => 'اقرأ القرآن';

  @override
  String get shortcutPrayerTimes => 'أوقات الصلاة';

  @override
  String get shortcutQibla => 'القبلة';

  @override
  String get errorLoading => 'تعذّر تحميل المحتوى.';

  @override
  String get prayerSettingsTitle => 'إعدادات أوقات الصلاة';

  @override
  String get asrHanafi => 'حنفي';

  @override
  String get asrStandard => 'الجمهور';

  @override
  String get change => 'تغيير';

  @override
  String get previousDay => 'اليوم السابق';

  @override
  String get nextDay => 'اليوم التالي';

  @override
  String get prayerTimesNote =>
      'محسوبة فلكيًا ومتاحة دون اتصال. الأوقات حسب المنطقة الزمنية لهذا الجهاز.';

  @override
  String get qiblaTitle => 'اتجاه القبلة';

  @override
  String qiblaBearing(String degrees) {
    return '$degrees° من الشمال باتجاه عقارب الساعة';
  }

  @override
  String distanceToKaaba(String km) {
    return '$km كم إلى الكعبة';
  }

  @override
  String get qiblaHowTo =>
      'وجّه أعلى جهازك نحو الشمال؛ القبلة في اتجاه المؤشر. البوصلة الحية مع المعايرة تأتي في المرحلة 5.';

  @override
  String get currentLocation => 'الموقع الحالي';

  @override
  String get locationErrorService => 'خدمات الموقع متوقفة.';

  @override
  String get locationErrorDenied => 'لم يُسمح بالوصول إلى الموقع.';

  @override
  String get locationErrorDeniedForever =>
      'تم رفض الوصول إلى الموقع نهائيًا. اسمح به من إعدادات النظام أو اختر مدينة.';

  @override
  String get locationErrorUnavailable => 'تعذّر تحديد الموقع.';

  @override
  String get manualCoordinates => 'أدخل الإحداثيات';

  @override
  String get locationName => 'الاسم (اختياري)';

  @override
  String get latitude => 'خط العرض';

  @override
  String get longitude => 'خط الطول';

  @override
  String get invalidCoordinates =>
      'إحداثيات غير صالحة (العرض −90…90، الطول −180…180).';

  @override
  String get cancel => 'إلغاء';

  @override
  String get save => 'حفظ';

  @override
  String get locationTitle => 'الموقع';

  @override
  String get locationPrivacyNote =>
      'يُحفظ موقعك على هذا الجهاز فقط ويُستخدم لحساب أوقات الصلاة والقبلة فقط.';

  @override
  String get useCurrentLocation => 'استخدم الموقع الحالي';

  @override
  String get searchCity => 'ابحث عن مدينة';

  @override
  String get noResults => 'لا نتائج';

  @override
  String get calculationMethod => 'طريقة الحساب';

  @override
  String get calculationMethodNote =>
      'قد تعتمد المساجد في منطقتك تقويمًا خاصًا. استخدم تعديل الدقائق للمطابقة عند الحاجة.';

  @override
  String get asrCalculation => 'حساب العصر';

  @override
  String get asrNote =>
      'الجمهور (الشافعي والمالكي والحنبلي): ظل الشيء مثله. الحنفي: ظل الشيء مثلاه (عصر متأخر).';

  @override
  String get highLatitudeRule => 'خطوط العرض العليا';

  @override
  String get highLatTwilight => 'زاوية الشفق (مستحسن)';

  @override
  String get highLatMiddle => 'منتصف الليل';

  @override
  String get highLatSeventh => 'سُبع الليل';

  @override
  String get highLatitudeNote =>
      'في المناطق الشمالية (كألمانيا صيفًا) قد لا تبلغ الشمس زاوية الفجر والعشاء، فتحدّد هذه القاعدة طريقة بديلة.';

  @override
  String get adjustments => 'تعديل يدوي';

  @override
  String get adjustmentsNote =>
      'يُزيح أوقاتًا معيّنة حتى ±30 دقيقة، مثلًا لمطابقة مسجدك.';

  @override
  String get hijriAdjustment => 'تعديل التاريخ الهجري';

  @override
  String get daysShort => 'ي';

  @override
  String get minutesShort => 'د';

  @override
  String get decrease => 'إنقاص';

  @override
  String get increase => 'زيادة';

  @override
  String get methodMwl => 'رابطة العالم الإسلامي';

  @override
  String get methodTurkey => 'ديانت (تركيا)';

  @override
  String get methodEgypt => 'الهيئة المصرية العامة للمساحة';

  @override
  String get methodKarachi => 'جامعة كراتشي';

  @override
  String get methodUmmAlQura => 'أم القرى (مكة)';

  @override
  String get methodIsna => 'الجمعية الإسلامية لأمريكا الشمالية';

  @override
  String get methodMoonsighting => 'لجنة رؤية الهلال';

  @override
  String get methodDubai => 'دبي';

  @override
  String get methodKuwait => 'الكويت';

  @override
  String get methodQatar => 'قطر';

  @override
  String get methodSingapore => 'سنغافورة';

  @override
  String get surahs => 'السور';

  @override
  String get juz => 'الأجزاء';

  @override
  String get bookmarks => 'العلامات';

  @override
  String get searchSurah => 'ابحث عن سورة (اسم أو رقم)';

  @override
  String juzNumber(int n) {
    return 'الجزء $n';
  }

  @override
  String startsAt(String surah, String ref) {
    return 'يبدأ من $surah $ref';
  }

  @override
  String get noBookmarks => 'لا توجد علامات بعد';

  @override
  String get noBookmarksBody =>
      'اضغط على رمز العلامة بجانب الآية أثناء القراءة.';

  @override
  String get meccan => 'مكية';

  @override
  String get medinan => 'مدنية';

  @override
  String ayahCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آية',
      few: '$count آيات',
      two: 'آيتان',
      one: 'آية واحدة',
    );
    return '$_temp0';
  }

  @override
  String get readerSettings => 'إعدادات القراءة';

  @override
  String get previousSurah => 'السورة السابقة';

  @override
  String get nextSurah => 'السورة التالية';

  @override
  String get sajda => 'سجدة تلاوة';

  @override
  String get addBookmark => 'أضف علامة';

  @override
  String get removeBookmark => 'أزل العلامة';

  @override
  String get arabicFontSize => 'حجم الخط العربي';

  @override
  String get showTransliteration => 'إظهار النقل الحرفي';

  @override
  String get translation => 'الترجمة';

  @override
  String get translationAuto => 'حسب لغة التطبيق';

  @override
  String get translationNone => 'بدون ترجمة';

  @override
  String get targetReached => 'تم بلوغ الهدف – تقبّل الله منك.';

  @override
  String get resetCounterTitle => 'إعادة تعيين العدّاد؟';

  @override
  String get resetCounterBody =>
      'ستُحفظ الجلسة الحالية في السجل ويُعاد العدّاد إلى 0.';

  @override
  String get reset => 'إعادة تعيين';

  @override
  String get target => 'الهدف';

  @override
  String get noTarget => 'بلا هدف';

  @override
  String get customTarget => 'هدف مخصّص';

  @override
  String targetValue(int n) {
    return 'الهدف: $n';
  }

  @override
  String get tasbihTitle => 'التسبيح';

  @override
  String tasbihTapLabel(int count) {
    return 'عُدّ، العدد الحالي $count';
  }

  @override
  String get vibration => 'اهتزاز';

  @override
  String get last7Days => 'آخر 7 أيام';

  @override
  String get sessionHistory => 'السجل';

  @override
  String get clear => 'مسح';

  @override
  String get noSessions => 'لا توجد جلسات مكتملة بعد.';

  @override
  String get tasbihSourceNote =>
      'بعد كل صلاة: سبحان الله ٣٣ والحمد لله ٣٣ والله أكبر ٣٣ – رواه مسلم (597) وغيره.';

  @override
  String get dhikrSubhanallah => 'تنزيه الله عن كل نقص.';

  @override
  String get dhikrAlhamdulillah => 'الثناء كله لله.';

  @override
  String get dhikrAllahuakbar => 'الله أعظم من كل شيء.';

  @override
  String get dhikrLailahaillallah => 'لا معبود بحق إلا الله.';

  @override
  String get dhikrAstaghfirullah => 'أطلب المغفرة من الله.';

  @override
  String get dhikrSubhanallahWabihamdihi => 'أنزّه الله وأحمده.';

  @override
  String get dhikrLahawla => 'لا تحوّل ولا قدرة إلا بالله.';

  @override
  String get dhikrSalawat => 'اللهم صلِّ على محمد.';

  @override
  String get available => 'متاح';

  @override
  String get inPreparation => 'قيد الإعداد';

  @override
  String get inPreparationNote =>
      'تُعدّ هذه الوحدات من مصادر موثّقة وستظهر عند اكتمالها.';

  @override
  String phase(int n) {
    return 'المرحلة $n';
  }

  @override
  String get moduleWudu => 'الوضوء';

  @override
  String get moduleLearnPrayer => 'تعلّم الصلاة';

  @override
  String get moduleDuas => 'الأدعية والأذكار';

  @override
  String get moduleIslamBasics => 'تعلّم الإسلام';

  @override
  String get moduleRamadan => 'مركز رمضان';

  @override
  String get moduleChildren => 'وضع الأطفال';

  @override
  String get moduleAi => 'SIRAJ AI';

  @override
  String get themeNatural => 'طبيعي';

  @override
  String get themeNight => 'ليلي';

  @override
  String get themeHeritage => 'تراثي';

  @override
  String get themeNaturalDesc => 'عاجي وأخضر مريمي وتيراكوتا – فاتح وهادئ.';

  @override
  String get themeNightDesc => 'كحلي وخزامى وفضي – مريح للقراءة ليلًا.';

  @override
  String get themeHeritageDesc =>
      'رملي وزيتوني وبني ترابي وذهبي هادئ – تقليدي.';

  @override
  String get appearance => 'المظهر';

  @override
  String get autoTheme => 'التبديل التلقائي';

  @override
  String get autoThemeOff => 'إيقاف';

  @override
  String get autoThemeSystem => 'حسب النظام';

  @override
  String get autoThemeSystemDesc =>
      'التصميم الليلي عندما يكون الجهاز في الوضع الداكن.';

  @override
  String get autoThemePrayer => 'حسب أوقات الصلاة';

  @override
  String get autoThemePrayerDesc => 'التصميم الليلي من المغرب حتى الشروق.';

  @override
  String get autoThemePrayerNeedsLocation => 'يتطلّب تحديد موقع لأوقات الصلاة.';

  @override
  String get autoThemeNote =>
      'خارج فترة الليل يبقى التصميم الذي اخترته مفعّلًا.';

  @override
  String get yourName => 'اسمك';

  @override
  String get yourNameHint => 'كيف نحيّيك؟';

  @override
  String get addYourName => 'أضف اسمك';

  @override
  String get localProfileNote => 'محفوظ محليًا على هذا الجهاز';

  @override
  String get cloudAccountNotConnected =>
      'الحساب السحابي والمزامنة: خادم Supabase غير متصل بعد (المرحلة 8). تبقى كل البيانات على هذا الجهاز حتى ذلك الحين.';

  @override
  String get language => 'اللغة';

  @override
  String get systemLanguage => 'لغة الجهاز';

  @override
  String get notSet => 'غير محدّد';

  @override
  String get customizeHome => 'تخصيص الرئيسية';

  @override
  String get privacyAndData => 'الخصوصية والبيانات';

  @override
  String get privacySubtitle => 'تصدير بياناتك وحذفها';

  @override
  String get sourcesTitle => 'المصادر والتراخيص';

  @override
  String get sourcesSubtitle => 'مصدر كل المحتوى الديني';

  @override
  String get hijriAndGregorian => 'التاريخ الهجري والميلادي';

  @override
  String get shortcuts => 'اختصارات';

  @override
  String get exportData => 'تصدير البيانات';

  @override
  String get exportDataDesc => 'كل البيانات المحفوظة بصيغة JSON';

  @override
  String get deleteAllData => 'حذف كل البيانات';

  @override
  String get deleteAllDataDesc => 'يزيل كل بيانات SIRAJ من هذا الجهاز';

  @override
  String get deleteAllDataBody =>
      'سيُحذف الاسم والموقع والإعدادات والعلامات وتقدّم القراءة وسجل التسبيح نهائيًا.';

  @override
  String get delete => 'حذف';

  @override
  String get dataDeleted => 'تم حذف كل البيانات.';

  @override
  String get close => 'إغلاق';

  @override
  String get copy => 'نسخ';

  @override
  String get copied => 'تم النسخ';

  @override
  String get privacyLocalTitle => 'بياناتك تبقى على جهازك';

  @override
  String get privacyLocalBody =>
      'يحفظ SIRAJ الاسم والإعدادات والموقع وتقدّم القراءة والعلامات وإحصاءات التسبيح محليًا فقط. لا تتبّع ولا إعلانات، ولا يُعرض نشاطك الديني علنًا أبدًا.';

  @override
  String get sourcesIntro =>
      'يعرض SIRAJ المحتوى الديني من مصادر موثّقة فقط، ولا يُولَّد نص القرآن أو يُعدَّل بالذكاء الاصطناعي أبدًا.';

  @override
  String get quranText => 'نص القرآن والترجمات';

  @override
  String get transliteration => 'النقل الحرفي';

  @override
  String get quranIntegrityNote =>
      'كل ملفات القرآن مختومة ببصمات SHA-256، والاختبارات الآلية تمنع أي تعديل.';

  @override
  String get otherSources => 'مصادر أخرى';

  @override
  String get prayerTimes => 'أوقات الصلاة';

  @override
  String get hijriCalendar => 'التقويم الهجري';

  @override
  String get religiousDisclaimer =>
      'الترجمات تنقل المعنى ولا تحلّ محل النص العربي. وللأحكام الشرعية ارجع إلى أهل العلم المؤهلين.';
}
