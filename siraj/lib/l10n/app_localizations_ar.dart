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
      'بدون مستشعر بوصلة: وجّه أعلى جهازك نحو الشمال؛ القبلة في اتجاه المؤشر.';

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

  @override
  String get addFavorite => 'أضف إلى المفضلة';

  @override
  String get removeFavorite => 'إزالة من المفضلة';

  @override
  String get favorites => 'المفضلة';

  @override
  String get noFavorites => 'لا توجد مفضلة بعد';

  @override
  String get noFavoritesBody => 'اضغط على القلب في الدعاء لحفظه هنا.';

  @override
  String get duasTitle => 'الأدعية والأذكار';

  @override
  String duaCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أدعية',
      one: 'دعاء واحد',
    );
    return '$_temp0';
  }

  @override
  String repeatCounter(int count, int total) {
    return '$count / $total';
  }

  @override
  String get resetCounter => 'إعادة العدّاد';

  @override
  String get meaningDraft => 'المعنى (صياغة SIRAJ، بانتظار المراجعة)';

  @override
  String get hadithEnglishSource => 'ترجمة الحديث (بالإنجليزية من المصدر)';

  @override
  String hadithBookRef(int book, int hadith) {
    return 'الكتاب $book، الحديث $hadith';
  }

  @override
  String get hadithSourceNote =>
      'النص العربي والترجمة الإنجليزية دون تغيير من hadith-api (ملكية عامة).';

  @override
  String get reviewPending => 'بانتظار مراجعة أهل العلم';

  @override
  String get reviewPendingBody =>
      'الشروح والنقل الحرفي وصياغات المعنى من فريق SIRAJ وما زالت قيد المراجعة من أهل العلم. أما نصوص القرآن والحديث فهي دون تغيير من مصادرها.';

  @override
  String get contentFallbackNote => 'هذا النص غير متوفر بلغتك بعد.';

  @override
  String get contentLoadError => 'تعذّر تحميل المحتوى';

  @override
  String get contentReviewFooter =>
      'كل المحتوى التعليمي يذكر مصادره، وشروح فريق SIRAJ معلَّمة حتى تتم مراجعتها.';

  @override
  String get openInQuran => 'افتح في المصحف';

  @override
  String get beginnerMode => 'وضع المبتدئين';

  @override
  String get beginnerModeDesc => 'يعرض النطق والمعنى تحت النص العربي';

  @override
  String get steps => 'الخطوات';

  @override
  String stepsDone(int done, int total) {
    return '$done من $total';
  }

  @override
  String markStepDone(int n) {
    return 'الخطوة $n تمت';
  }

  @override
  String get madhabDifferences => 'اختلاف المذاهب';

  @override
  String get madhabNote =>
      'كل الآراء المذكورة معتبرة. اتّبع مذهب جماعتك أو اسأل أهل العلم.';

  @override
  String get postureIllustration => 'رسم توضيحي لهيئة الصلاة';

  @override
  String get sectionSalah => 'تعلّم الصلاة';

  @override
  String get sectionBasics => 'أسس الإسلام';

  @override
  String get nawawiTitle => 'الأربعون النووية';

  @override
  String get nawawiIntro =>
      'المجموعة الكاملة للإمام النووي – النص العربي والترجمة الإنجليزية دون تغيير.';

  @override
  String get prophetsTitle => 'الأنبياء في القرآن';

  @override
  String get prophetsIntro =>
      'الأنبياء الخمسة والعشرون المذكورون بأسمائهم في القرآن. اضغط على الاسم لقراءة آية تذكره.';

  @override
  String get ramadanCenter => 'مركز رمضان';

  @override
  String ramadanDayOf(int day, int total) {
    return 'اليوم $day من $total';
  }

  @override
  String ramadanStartsIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'يبدأ بعد $days يومًا',
      one: 'يبدأ بعد يوم',
      zero: 'يبدأ الليلة',
    );
    return '$_temp0';
  }

  @override
  String eidAlFitrOn(String date) {
    return 'عيد الفطر: $date';
  }

  @override
  String get ramadanDateNote =>
      'محسوب وفق تقويم أم القرى، وقد يختلف البدء بالرؤية يومًا – قابل للتعديل من الإعدادات.';

  @override
  String get ramadanNeedsLocation => 'حدّد موقعك لرؤية أوقات السحور والإفطار';

  @override
  String get suhoorEnds => 'ينتهي السحور (الفجر)';

  @override
  String get iftar => 'الإفطار (المغرب)';

  @override
  String get suhoorShort => 'السحور';

  @override
  String get iftarShort => 'الإفطار';

  @override
  String get fastingTracker => 'متابعة الصيام';

  @override
  String get fastsKept => 'صُمت';

  @override
  String get fastsMissed => 'فائت';

  @override
  String get qadaOutstanding => 'للقضاء';

  @override
  String qadaMadeUp(int count) {
    return 'تم قضاؤه: $count';
  }

  @override
  String get qadaAdd => '+1 قضاء';

  @override
  String get undo => 'تراجع';

  @override
  String get fastStatusFasted => 'صُمت';

  @override
  String get fastStatusMissed => 'فاتني';

  @override
  String get fastStatusExcused => 'معذور (مرض، سفر …)';

  @override
  String get quranPlan => 'خطة الختمة: ٣٠ جزءًا';

  @override
  String quranPlanDesc(int count) {
    return 'جزء كل يوم – قرأت $count من ٣٠';
  }

  @override
  String get readNextJuz => 'اقرأ الجزء التالي';

  @override
  String get dailyGoals => 'أهداف اليوم';

  @override
  String get addGoal => 'إضافة هدف';

  @override
  String get goalHint => 'مثلًا: صلاة التراويح';

  @override
  String get noGoals => 'أنشئ أهدافك اليومية – لا يراها غيرك.';

  @override
  String get ramadanDuas => 'أدعية رمضان';

  @override
  String get lessonFasting => 'أساسيات الصيام';

  @override
  String get eidInfo => 'العيد وزكاة الفطر';

  @override
  String get privateDataNote =>
      'بيانات صيامك وأهدافك تبقى خاصة على هذا الجهاز.';

  @override
  String get zakatCalculator => 'حاسبة الزكاة';

  @override
  String get zakatIntro =>
      'يحسب ٢٫٥٪ من المال الزكوي الذي بلغ النصاب وحال عليه الحول. لا تُحفظ المدخلات.';

  @override
  String get zakatPrices => 'الأسعار الحالية (بعملتك)';

  @override
  String get zakatGoldPrice => 'سعر غرام الذهب';

  @override
  String get zakatSilverPrice => 'سعر غرام الفضة';

  @override
  String get zakatAssets => 'الأموال';

  @override
  String get zakatCash => 'النقد والأرصدة';

  @override
  String get zakatGoldGrams => 'الذهب';

  @override
  String get zakatSilverGrams => 'الفضة';

  @override
  String get zakatTrade => 'عروض التجارة';

  @override
  String get zakatReceivables => 'الديون المرجوّة';

  @override
  String get zakatDebts => 'الديون المستحقة';

  @override
  String get nisabGold => 'نصاب الذهب (٨٥ غ)';

  @override
  String get nisabSilver => 'نصاب الفضة (٥٩٥ غ)';

  @override
  String get nisabGoldValue => 'النصاب (ذهب)';

  @override
  String get nisabSilverValue => 'النصاب (فضة)';

  @override
  String get zakatNetAssets => 'صافي المال الزكوي';

  @override
  String get zakatDue => 'الزكاة (٢٫٥٪)';

  @override
  String get zakatNotDue => 'لم يبلغ النصاب – لا زكاة واجبة.';

  @override
  String get zakatEnterPrice => 'أدخل السعر الحالي للمعدن المختار.';

  @override
  String get zakatDisclaimer =>
      'أداة للاسترشاد فقط. للحالات الخاصة اسأل أهل العلم.';

  @override
  String get zakatLearnMore => 'المزيد عن الزكاة';

  @override
  String get kidsAlphabet => 'الحروف العربية';

  @override
  String get kidsSurahs => 'سور قصيرة';

  @override
  String get kidsDuas => 'أدعية صغيرة';

  @override
  String get kidsQuiz => 'مسابقة';

  @override
  String kidsLearnedOf(int done, int total) {
    return 'تعلّمت $done من $total';
  }

  @override
  String kidsBestScore(int score) {
    return 'أفضل نتيجة: $score';
  }

  @override
  String kidsStars(int count) {
    return 'جمعت $count نجمة!';
  }

  @override
  String get kidsEnterDesc => 'واجهة مناسبة للأطفال مع رمز للوالدين';

  @override
  String get kidsExit => 'الخروج من وضع الأطفال';

  @override
  String get kidsLearned => 'تعلّمتها!';

  @override
  String get kidsMarkLearned => 'أتقنتها!';

  @override
  String kidsStatsParents(int count, int best) {
    return 'المسابقات: $count · أفضل نتيجة: $best';
  }

  @override
  String get letterForms => 'الأشكال: منفصل · أول · وسط · آخر';

  @override
  String get letterFormsLegend => 'من اليمين إلى اليسار';

  @override
  String get quizWhichLetter => 'ما اسم هذا الحرف؟';

  @override
  String get quizWhichProphet => 'من هذا النبي؟';

  @override
  String quizAyahCount(String surah) {
    return 'كم آية في سورة $surah؟';
  }

  @override
  String quizResult(int score, int total) {
    return '$score من $total صحيحة!';
  }

  @override
  String get quizAgain => 'العب مرة أخرى';

  @override
  String get next => 'التالي';

  @override
  String get ok => 'موافق';

  @override
  String get parentControls => 'إعدادات الوالدين';

  @override
  String get parentControlsDesc =>
      'مع الرمز لا يخرج من وضع الأطفال إلا الوالدان. يُحفظ الرمز مشفّرًا على هذا الجهاز فقط.';

  @override
  String get parentPin => 'رمز الوالدين';

  @override
  String get pinHint => '٤–٦ أرقام';

  @override
  String get newPin => 'رمز جديد';

  @override
  String get setPin => 'تعيين رمز';

  @override
  String get changePin => 'تغيير الرمز';

  @override
  String get removePin => 'إزالة الرمز';

  @override
  String get pinInvalid => 'يجب أن يتكوّن الرمز من ٤–٦ أرقام.';

  @override
  String get pinSaved => 'تم حفظ الرمز';

  @override
  String get wrongPin => 'رمز خاطئ';

  @override
  String get resetKidsProgress => 'إعادة تقدّم الطفل';

  @override
  String get aiIntro =>
      'يجيب SIRAJ الذكي فقط بنصوص من قاعدة معرفة SIRAJ (القرآن، الحديث، الدروس) مع ذكر المصدر دائمًا. نصوص القرآن والحديث دون تغيير من مصادرها، وشروح فريق SIRAJ معلَّمة حتى تراجع من أهل العلم. لا يُنشئ أحكامًا دينية ولا يغني عن الفتوى. لا تُحفظ أسئلتك.';

  @override
  String get aiHint => 'اطرح سؤالًا، مثل: كيف أتوضأ؟';

  @override
  String get aiLoading => 'جارٍ تحميل قاعدة المعرفة …';

  @override
  String get aiAsk => 'اسأل';

  @override
  String get aiSample1 => 'الوضوء';

  @override
  String get aiSample2 => 'صيام رمضان';

  @override
  String get aiSample3 => 'دعاء النوم';

  @override
  String get aiNoAnswer =>
      'لا أجد نصًا موثوقًا عن هذا في قاعدة معرفة SIRAJ، ولن أختلق شيئًا – اسأل أهل العلم أو أعد صياغة السؤال.';

  @override
  String get aiFoundSources => 'نصوص مطابقة مع مصادرها:';

  @override
  String get aiDifferences => 'في هذه المسألة اختلاف بين المذاهب – انظر الدرس.';

  @override
  String get aiDisclaimer => 'ليست فتوى. للمسائل الشخصية اسأل أهل العلم.';

  @override
  String get qiblaAligned => 'أنت متجه إلى القبلة';

  @override
  String qiblaTurn(int degrees, String direction) {
    return 'استدر $degrees° إلى $direction';
  }

  @override
  String get directionLeft => 'اليسار';

  @override
  String get directionRight => 'اليمين';

  @override
  String get compassUnavailable =>
      'لا يتوفر مستشعر بوصلة على هذا الجهاز، ويُعرض الاتجاه كزاوية من الشمال.';

  @override
  String get compassCalibrate =>
      'البوصلة غير دقيقة: حرّك جهازك على شكل رقم ٨ عدة مرات وابتعد عن المعادن والمغناطيس.';

  @override
  String get compassHowTo =>
      'أمسك الجهاز بشكل مستوٍ واستدر حتى يشير المؤشر إلى العلامة في الأعلى. تُظهر البوصلة الشمال المغناطيسي والفرق في أوروبا الوسطى بضع درجات فقط.';

  @override
  String get notificationsTitle => 'تنبيهات الصلاة';

  @override
  String get notificationsEnable => 'تفعيل التنبيهات';

  @override
  String get notificationsEnableDesc =>
      'تُجدول على الجهاز للأيام السبعة القادمة دون خادم.';

  @override
  String get notificationsDenied =>
      'لم يُسمح بالتنبيهات. يمكنك تفعيلها من إعدادات النظام.';

  @override
  String get notificationsUnsupported =>
      'تنبيهات الصلاة متاحة في تطبيق أندرويد وiOS وليس في المتصفح.';

  @override
  String get notificationsNote =>
      'يُستخدم صوت النظام، وسيُضاف صوت الأذان عند توفر تسجيل مرخّص. الأوقات وفق إعدادات الحساب لديك.';

  @override
  String get reminderNone => 'عند وقت الصلاة فقط';

  @override
  String reminderBefore(int minutes) {
    return 'وقبلها بـ $minutes دقيقة';
  }

  @override
  String get soundOn => 'الصوت مفعّل';

  @override
  String get soundOff => 'صامت';

  @override
  String notifPrayerBody(String prayer, String place) {
    return 'حان وقت $prayer في $place';
  }

  @override
  String notifReminderBody(String prayer, int minutes) {
    return '$prayer بعد $minutes دقيقة';
  }

  @override
  String get playSurah => 'تشغيل التلاوة';

  @override
  String get playFromHere => 'تشغيل من هنا';

  @override
  String get recitation => 'التلاوة (صوت)';

  @override
  String get playbackSpeed => 'السرعة';

  @override
  String get repeatAyah => 'تكرار كل آية';

  @override
  String get audioSourceNote =>
      'يُبث الصوت من EveryAyah.com (يتطلب إنترنت) ويستمر في الخلفية.';

  @override
  String get audioError => 'تعذّر تحميل الصوت – تحقق من الاتصال.';

  @override
  String get play => 'تشغيل';

  @override
  String get pause => 'إيقاف مؤقت';

  @override
  String get stop => 'إيقاف';

  @override
  String get saved => 'المحفوظات';

  @override
  String get fullTextSearch => 'بحث في النص';

  @override
  String get fullTextSearchHint => 'كلمة بالعربية أو مثل 2:255';

  @override
  String get fullTextSearchDesc =>
      'يبحث في النص العربي (دون التشكيل) والترجمة والنقل الحرفي. ٣ أحرف على الأقل.';

  @override
  String searchResults(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count نتيجة',
      one: 'نتيجة واحدة',
      zero: 'لا نتائج',
    );
    return '$_temp0';
  }

  @override
  String get noFavoriteAyahs => 'علّم الآيات بالقلب لجمعها هنا.';

  @override
  String get accountTitle => 'الحساب والمزامنة';

  @override
  String get accountNotConfigured =>
      'هذه النسخة من التطبيق بُنيت دون خادم سحابي، لذلك لا يتوفر تسجيل الدخول ولا المزامنة، وتبقى كل البيانات على هذا الجهاز. التصدير والحذف في «الخصوصية والبيانات».';

  @override
  String get accountSignedOutBody =>
      'بالحساب يمكنك مزامنة العلامات والمفضلة وسجل التسبيح والإعدادات بين الأجهزة. وبدونه يعمل SIRAJ دون اتصال بالكامل.';

  @override
  String get email => 'البريد الإلكتروني';

  @override
  String get password => 'كلمة المرور';

  @override
  String get signIn => 'تسجيل الدخول';

  @override
  String get signUp => 'إنشاء حساب';

  @override
  String get signOut => 'تسجيل الخروج';

  @override
  String get invalidEmail => 'يرجى إدخال بريد إلكتروني صالح';

  @override
  String get passwordTooShort => '8 أحرف على الأقل';

  @override
  String get signUpConfirm =>
      'اقتربت: يرجى تأكيد بريدك عبر الرابط المرسل ثم تسجيل الدخول.';

  @override
  String signedInAs(String email) {
    return 'مسجَّل الدخول باسم $email';
  }

  @override
  String get syncNow => 'زامن الآن';

  @override
  String syncDone(int bookmarks, int favorites, int tasbih) {
    return 'تمت المزامنة: $bookmarks علامة، $favorites مفضلة، $tasbih سجل تسبيح';
  }

  @override
  String actionFailed(String error) {
    return 'فشل: $error';
  }

  @override
  String get syncScopeNote =>
      'تتم مزامنة: العلامات، وتقدّم القراءة، والمفضلة (آيات وأدعية)، وسجل التسبيح، وإعدادات الصلاة والتطبيق. يُقرَّب الموقع إلى نحو 100 م. يبقى سجل رمضان وتقدّم التعلم ووضع الأطفال على الجهاز.';

  @override
  String get exportCloudData => 'تصدير بيانات السحابة';

  @override
  String get deleteAccount => 'حذف الحساب';

  @override
  String get deleteAccountBody =>
      'سيُحذف حسابك وكل البيانات المخزنة في السحابة نهائيًا. تبقى البيانات على هذا الجهاز (ويمكن حذفها من «الخصوصية والبيانات»).';

  @override
  String get accountDeleted => 'تم حذف الحساب';

  @override
  String get accountOffline => 'على هذا الجهاز فقط';

  @override
  String get accountSignedOut => 'غير مسجَّل الدخول';

  @override
  String get readingProgress => 'تقدّم القراءة';

  @override
  String get yourReadingProgress => 'تقدّمك في القراءة';

  @override
  String juzOfTotal(int juz) {
    return 'الجزء $juz من 30';
  }

  @override
  String get duasSubtitle => 'أدعية وأذكار يومية';

  @override
  String get islamicCalendar => 'التقويم الهجري';

  @override
  String importantDays(int year) {
    return 'أيام مهمة $year هـ';
  }

  @override
  String get islamicNewYear => 'رأس السنة الهجرية (1 محرم)';

  @override
  String get dayOfAshura => 'عاشوراء (10 محرم)';

  @override
  String get ramadanBegins => 'بداية رمضان (1 رمضان)';

  @override
  String get eidAlFitr => 'عيد الفطر (1 شوال)';

  @override
  String get dayOfArafah => 'يوم عرفة (9 ذو الحجة)';

  @override
  String get eidAlAdha => 'عيد الأضحى (10 ذو الحجة)';

  @override
  String get shareAyah => 'مشاركة الآية';

  @override
  String get shareAsImage => 'مشاركة كصورة';

  @override
  String get shareAsText => 'مشاركة كنص';

  @override
  String get backgroundColor => 'لون الخلفية';

  @override
  String get bgEmerald => 'زمردي';

  @override
  String get bgNight => 'أزرق ليلي';

  @override
  String get bgViolet => 'بنفسجي';

  @override
  String get bgOlive => 'زيتوني';

  @override
  String get bgTerracotta => 'طيني';

  @override
  String get bgSand => 'رملي';

  @override
  String get bgCream => 'كريمي';

  @override
  String get bgBlack => 'أسود';

  @override
  String get ayahTools => 'المزيد عن هذه الآية';

  @override
  String ayahToolsTitle(String key) {
    return 'الآية $key';
  }

  @override
  String get personalNote => 'ملاحظة شخصية';

  @override
  String get notePrivateHint =>
      'تُحفظ على هذا الجهاز فقط، ولا تُشارَك أو تُزامَن أبدًا؛ وتُضمَّن في تصدير بياناتك.';

  @override
  String get noteHint => 'تأملاتك في هذه الآية …';

  @override
  String get noteSaved => 'تم الحفظ';

  @override
  String get myNotes => 'ملاحظاتي';

  @override
  String get compareTranslations => 'الترجمات';

  @override
  String get similarVerses => 'آيات متشابهة';

  @override
  String get similarVersesNone => 'لا توجد آية شبه مطابقة لهذه الآية.';

  @override
  String get similarVersesNote =>
      'مستخرجة آليًا من نص القرآن الموثَّق، والكلمات المختلفة مُعلَّمة – مفيد للحفظ.';

  @override
  String get openVerse => 'فتح';

  @override
  String get hifzTitle => 'الحفظ';

  @override
  String get hifzIntro =>
      'اختر الآيات التي تحفظها، ويُنظِّم سراج المراجعة ويكرر التلاوة ويختبرك – كل ذلك على جهازك.';

  @override
  String get hifzCardEmpty => 'أنشئ خطة لحفظك';

  @override
  String get hifzEmpty => 'أضف أولًا مقطعًا تحفظه.';

  @override
  String get hifzAdd => 'إضافة مقطع';

  @override
  String get hifzRanges => 'مقاطعي';

  @override
  String get hifzSurah => 'السورة';

  @override
  String get hifzFrom => 'من الآية';

  @override
  String get hifzTo => 'إلى الآية';

  @override
  String get hifzInvalidRange => 'يرجى إدخال نطاق آيات صحيح.';

  @override
  String hifzDue(int count) {
    return 'مستحق اليوم: $count آيات';
  }

  @override
  String get hifzNothingDue => 'لا توجد مراجعة مستحقة اليوم.';

  @override
  String get hifzStartReview => 'مراجعة';

  @override
  String get hifzStartTest => 'اختبار';

  @override
  String hifzStrong(int strong, int total) {
    return '$strong من $total آيات مثبتة';
  }

  @override
  String get hifzListen => 'استماع (3 مرات لكل آية)';

  @override
  String get hifzRemove => 'حذف المقطع';

  @override
  String get hifzScheduleNote =>
      'تتبع المراجعة مبدأ التكرار المتباعد: الآيات المتقنة تعود أقل، والضعيفة أكثر. تُعدّ الآية مثبتة إذا صمدت ثلاثة أسابيع بين المراجعتين.';

  @override
  String get hifzRecallPrompt => 'اقرأ الآية من حفظك ثم اكشفها.';

  @override
  String get hifzPrevious => 'الآية السابقة';

  @override
  String get hifzSurahStart => 'بداية السورة';

  @override
  String get hifzReveal => 'إظهار';

  @override
  String get recallAgain => 'مجددًا';

  @override
  String get recallHard => 'صعب';

  @override
  String get recallGood => 'جيد';

  @override
  String get recallEasy => 'سهل';

  @override
  String hifzSessionDone(int count) {
    return 'أحسنت – $count مراجعات اليوم.';
  }

  @override
  String get hifzQuestionNext => 'ما الآية التالية؟';

  @override
  String get hifzQuestionSurah => 'من أي سورة هذه الآية؟';

  @override
  String get hifzQuestionWord => 'ما الكلمة الناقصة؟';

  @override
  String get hifzCorrect => 'صحيح!';

  @override
  String get hifzWrong => 'ليس تمامًا – الإجابة الصحيحة مُعلَّمة.';

  @override
  String hifzScore(int score, int total) {
    return 'النتيجة: $score من $total';
  }

  @override
  String get quizRestart => 'اختبار جديد';

  @override
  String get tomorrow => 'غدًا';

  @override
  String get sunset => 'غروب الشمس';

  @override
  String get endWarningOff => 'لا تنبيه قبل خروج الوقت';

  @override
  String endWarningBefore(int minutes, String end) {
    return 'تنبيه قبل خروج الوقت بـ $minutes دقيقة ($end)';
  }

  @override
  String notifEndBody(String prayer, String time) {
    return 'ينتهي وقت $prayer الساعة $time. إن لم تصلِّ بعد فهذه فرصتك.';
  }

  @override
  String get sunQiblaTitle => 'تحديد القبلة بالشمس';

  @override
  String get sunQiblaDesc =>
      'بلا بوصلة: في هذه الأوقات تكون الشمس في موقعك باتجاه القبلة تمامًا أو عكسها تمامًا. محسوبة من موقع الشمس – مستقلة عن بوصلة الهاتف.';

  @override
  String get sunQiblaNone =>
      'اليوم وغدًا لا تكون الشمس مرتفعة بما يكفي باتجاه القبلة في موقعك.';

  @override
  String get sunQiblaFacing => 'استقبل الشمس – فهي جهة القبلة.';

  @override
  String get sunQiblaShadow =>
      'الشمس في عكس القبلة تمامًا: ظل العصا القائمة يشير إلى القبلة.';

  @override
  String get prayerLogTitle => 'سجل الصلاة';

  @override
  String get prayerLogDesc => 'سجّل صلاتك بخصوصية – مع عدّاد القضاء';

  @override
  String get prayerLogPrivacy =>
      'لك وحدك: يُحفظ على هذا الجهاز فقط، ولا يُشارَك أو يُقارَن أو يُقيَّم أبدًا.';

  @override
  String get prayerNotYet => 'لم يدخل الوقت بعد.';

  @override
  String get markJamaah => 'جماعة';

  @override
  String get markOnTime => 'في وقتها';

  @override
  String get markLate => 'متأخرًا';

  @override
  String get markMissed => 'فائتة';

  @override
  String get prayerLogOverview => 'نظرة عامة';

  @override
  String get last30Days => 'آخر 30 يومًا';

  @override
  String logSummary(int prayed, int logged, int onTime) {
    return 'أُدّيت $prayed من $logged صلوات مسجلة، منها $onTime في وقتها';
  }

  @override
  String get logSummaryEmpty => 'لم يُسجَّل شيء بعد.';

  @override
  String get qadaTitle => 'صلوات القضاء';

  @override
  String prayerQadaOpen(int count) {
    return 'متبقٍ: $count';
  }

  @override
  String get qadaMadeUpOne => '+1 قضاء';

  @override
  String get qadaUndo => 'تراجع';

  @override
  String get qadaEarlier => 'صلوات فائتة سابقة';

  @override
  String get qadaEarlierDesc =>
      'عدد الصلوات التي كان عليك قضاؤها قبل سراج. اضغط على صلاة لتغيير العدد.';

  @override
  String get qadaNote =>
      'تُحتسب الصلوات المسجلة «فائتة» تلقائيًا. اضغط على صلاة لإدخال الفوائت السابقة. اسأل عالمًا عن حالتك الخاصة.';

  @override
  String get calendarNote =>
      'محسوب وفق تقويم أم القرى، وقد يختلف يومًا بحسب رؤية الهلال المحلية – قابل للتعديل في الصلاة ← الإعدادات.';

  @override
  String get previousMonth => 'الشهر السابق';

  @override
  String get nextMonth => 'الشهر التالي';

  @override
  String get quranName => 'القرآن';

  @override
  String get personalSection => 'شخصي';

  @override
  String get edit => 'تعديل';

  @override
  String get khatmTitle => 'خطة الختمة';

  @override
  String get khatmDesc =>
      'اقرأ القرآن كاملًا حتى تاريخ تختاره. يتكيف الورد اليومي تلقائيًا إذا فاتك يوم.';

  @override
  String get khatmCardEmpty => 'ضع هدفًا: اقرأ القرآن كاملًا حتى تاريخ معين';

  @override
  String get khatmStart => 'ابدأ الخطة';

  @override
  String get khatmTargetDate => 'تاريخ الختم';

  @override
  String get khatmAlreadyRead => 'قرأت حتى الصفحة (0 = من البداية)';

  @override
  String khatmToday(int from, int to) {
    return 'اليوم: الصفحات $from–$to';
  }

  @override
  String khatmPages(int count) {
    return '$count صفحات';
  }

  @override
  String khatmProgress(int done, int days) {
    return '$done من 604 صفحة · بقي $days يومًا';
  }

  @override
  String get khatmRead => 'اقرأ';

  @override
  String get khatmMarkDone => 'تمّ';

  @override
  String get khatmReadUpTo => 'قرأت حتى الصفحة …';

  @override
  String get khatmPageField => 'الصفحة (1–604)';

  @override
  String get khatmTodayDone => 'أتممت ورد اليوم';

  @override
  String get khatmOverdue =>
      'انقضى تاريخ الختم – الصفحات المتبقية مقررة اليوم. يمكنك اختيار تاريخ جديد.';

  @override
  String get khatmFinished => 'تمت الختمة – تقبّل الله منك.';

  @override
  String get khatmStop => 'إنهاء الخطة';

  @override
  String get khatmNewDate => 'تاريخ جديد';

  @override
  String khatmLastRead(int page) {
    return 'آخر موضع في القارئ: الصفحة $page – اعتمدها';
  }

  @override
  String khatmPerDay(int count) {
    return '≈ $count صفحات يوميًا';
  }

  @override
  String get khatmUndo => 'التراجع عن إدخال اليوم';

  @override
  String get hifzHideAlternate => 'إخفاء كل كلمة ثانية';

  @override
  String get hifzHideAlternateDesc =>
      'تمرين: استحضر الكلمات المخفية ثم اكشف الآية كاملة.';

  @override
  String get journalTitle => 'دفتر التأمل';

  @override
  String get journalDesc => 'خواطرك – خاصة، على هذا الجهاز فقط.';

  @override
  String get journalNew => 'تدوينة جديدة';

  @override
  String get journalEmpty => 'لا توجد تدوينات بعد.';

  @override
  String get journalPrompt => 'تأمل: ماذا تقول لك آية اليوم؟';

  @override
  String get journalHint => 'ما الذي يشغلك اليوم؟';

  @override
  String get journalLinkAyah => 'اربطها بآية اليوم';

  @override
  String get journalDeleteConfirm => 'حذف هذه التدوينة؟';

  @override
  String get debtsTitle => 'سجل الديون';

  @override
  String get debtsDesc =>
      'اكتب الديون كما أمر القرآن في سورة البقرة، الآية 282. على هذا الجهاز فقط.';

  @override
  String get debtsReadAyah => 'اقرأ الآية 2:282';

  @override
  String get debtOwedToMe => 'ديون لي';

  @override
  String get debtIOwe => 'ديون عليّ';

  @override
  String get debtAdd => 'إضافة قيد';

  @override
  String get debtPerson => 'الشخص';

  @override
  String get debtAmount => 'المبلغ';

  @override
  String get debtCurrency => 'العملة';

  @override
  String get debtDate => 'التاريخ';

  @override
  String get debtDue => 'تاريخ الاستحقاق';

  @override
  String get debtNoDue => 'بدون أجل';

  @override
  String get debtWitness => 'الشاهد (اختياري)';

  @override
  String get debtNote => 'ملاحظة (اختيارية)';

  @override
  String get debtOpenLabel => 'قائم';

  @override
  String get debtRepaid => 'مُسدَّد';

  @override
  String get debtForgiven => 'مُسامَح به';

  @override
  String get debtRepay => 'تسجيل سداد';

  @override
  String get debtForgive => 'مسامحة';

  @override
  String get debtForgiveNote =>
      'وصف القرآن إنظار المعسر أو التصدّق بالدين بأنه خير لك (2:280).';

  @override
  String get debtOverdue => 'متأخر';

  @override
  String get debtsEmpty => 'لا توجد قيود قائمة.';

  @override
  String debtsOpenTotal(String amount) {
    return 'القائم: $amount';
  }

  @override
  String debtPaidOf(String paid, String total) {
    return 'سُدِّد $paid من $total';
  }

  @override
  String get debtsClosed => 'مُغلقة';

  @override
  String get debtReopen => 'إعادة فتح';

  @override
  String get invalidAmount => 'يرجى إدخال مبلغ صحيح.';

  @override
  String get sadaqahTitle => 'سجل الصدقات';

  @override
  String get sadaqahDesc =>
      'تبرعاتك – خاصة، على هذا الجهاز فقط. مفيدة مثلًا للإقرار الضريبي.';

  @override
  String get sadaqahAdd => 'تسجيل صدقة';

  @override
  String get sadaqahRecipient => 'الجهة المستفيدة (اختياري)';

  @override
  String get sadaqahReceipt => 'يوجد إيصال تبرع';

  @override
  String sadaqahYear(int year) {
    return 'سنة $year';
  }

  @override
  String get sadaqahTotal => 'المجموع';

  @override
  String get sadaqahWithReceipt => 'منها بإيصال';

  @override
  String get sadaqahExport => 'مشاركة السنة كملف CSV';

  @override
  String get sadaqahEmpty => 'لا توجد تبرعات هذه السنة بعد.';

  @override
  String get previousYear => 'السنة السابقة';

  @override
  String get nextYear => 'السنة التالية';

  @override
  String get icsTitle => 'أوقات الصلاة إلى التقويم';

  @override
  String get icsDesc =>
      'ينشئ ملف تقويم (.ics) بأوقات صلاتك – مثلًا لحجزها في تقويم العمل.';

  @override
  String get icsDays => 'المدة';

  @override
  String icsDaysValue(int count) {
    return '$count يومًا';
  }

  @override
  String get icsDuration => 'مدة كل صلاة';

  @override
  String icsMinutes(int count) {
    return '$count دقيقة';
  }

  @override
  String get icsNeutral => 'عنوان محايد «مشغول»';

  @override
  String get icsNeutralDesc => 'يرى الزملاء فقط أنك مشغول.';

  @override
  String get icsBusy => 'مشغول';

  @override
  String get icsShare => 'مشاركة ملف التقويم';

  @override
  String get icsNote =>
      'تتبع الأوقات موقعك وطريقة الحساب. إذا تغيرت فأنشئ الملف من جديد.';

  @override
  String get hifzSabaq => 'السبق (جديد)';

  @override
  String get hifzSabqi => 'السبقي (قريب)';

  @override
  String get hifzManzil => 'المنزل (راسخ)';

  @override
  String get hifzSabaqDesc => 'آيات جديدة لم تُستذكر بعد';

  @override
  String get hifzSabqiDesc => 'آيات حُفظت مؤخرًا';

  @override
  String get hifzManzilDesc => 'آيات ثبتت ثلاثة أسابيع';

  @override
  String get hifzGroupsNote =>
      'تتبع المجموعات الثلاث التقسيم المعروف في حلقات التحفيظ: السبق = الدرس الجديد، السبقي = المراجعة القريبة، المنزل = مراجعة المحفوظ الراسخ. اضغط على مجموعة لمراجعتها وحدها (المستحق / الكل).';

  @override
  String get hifzReminderTitle => 'تذكير الحفظ';

  @override
  String get hifzReminderDesc => 'فقط في الأيام التي تستحق فيها آيات المراجعة';

  @override
  String get hifzReminderTime => 'الوقت';

  @override
  String notifHifzBody(int count) {
    return 'لديك اليوم $count آيات للمراجعة.';
  }

  @override
  String get calendarExport => 'الأيام الإسلامية إلى التقويم (3 سنوات)';

  @override
  String get duaMemoTitle => 'حفظ الأدعية';

  @override
  String get duaMemoEmpty => 'اضغط على أيقونة القبعة في الدعاء لحفظه.';

  @override
  String get duaMemoHow =>
      'يعرض سراج المعنى، فتقرأ الدعاء من حفظك ثم تكشفه. الأدعية المحفوظة تعود أقل، والضعيفة أكثر.';

  @override
  String duaMemoDue(int count) {
    return 'المستحق اليوم: $count أدعية';
  }

  @override
  String get duaMemoAdd => 'احفظه';

  @override
  String get duaMemoRemove => 'إزالة من قائمة الحفظ';

  @override
  String get duaMemoPrompt => 'اقرأ الدعاء بهذا المعنى من حفظك ثم اكشفه.';

  @override
  String get habitsTitle => 'العادات';

  @override
  String get habitsDesc =>
      'عادات حسنة لنفسك – بلا سلاسل ولا ترتيب، على هذا الجهاز فقط.';

  @override
  String get habitsEmpty => 'لا توجد عادات بعد.';

  @override
  String get habitAdd => 'إضافة عادة';

  @override
  String get habitName => 'الاسم';

  @override
  String habitSummary(int week, int month) {
    return 'في $week من آخر 7 أيام · في $month من آخر 30 يومًا';
  }

  @override
  String habitDeleteConfirm(String name) {
    return 'حذف «$name» مع سجله؟';
  }

  @override
  String get habitsNote =>
      'بلا عدّاد سلاسل عن قصد: اليوم الفائت لا يُصفّر شيئًا.';

  @override
  String get habitSugQuran => 'قراءة القرآن';

  @override
  String get habitSugMorning => 'أذكار الصباح';

  @override
  String get habitSugEvening => 'أذكار المساء';

  @override
  String get habitSugSadaqah => 'إخراج صدقة';
}
