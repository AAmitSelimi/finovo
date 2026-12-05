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

  @override
  String get previous => 'السابق';

  @override
  String get showMore => 'عرض المزيد';

  @override
  String get sourceLabel => 'المصدر';

  @override
  String get sectionQuranStudy => 'دراسة القرآن';

  @override
  String get gNoun => 'اسم';

  @override
  String get gVerb => 'فعل';

  @override
  String get gParticle => 'حرف';

  @override
  String get gProperNoun => 'علم';

  @override
  String get gAdjective => 'صفة';

  @override
  String get gActiveParticiple => 'اسم فاعل';

  @override
  String get gPassiveParticiple => 'اسم مفعول';

  @override
  String get gVerbalNoun => 'مصدر';

  @override
  String get gPronoun => 'ضمير';

  @override
  String get gDemonstrative => 'اسم إشارة';

  @override
  String get gRelative => 'اسم موصول';

  @override
  String get gTimeAdverb => 'ظرف زمان';

  @override
  String get gPlaceAdverb => 'ظرف مكان';

  @override
  String get gInterrogative => 'اسم استفهام';

  @override
  String get gPerfect => 'ماضٍ';

  @override
  String get gImperfect => 'مضارع';

  @override
  String get gImperative => 'أمر';

  @override
  String get gPassive => 'مبني للمجهول';

  @override
  String get gPerson1 => 'متكلم';

  @override
  String get gPerson2 => 'مخاطب';

  @override
  String get gPerson3 => 'غائب';

  @override
  String get gMasculine => 'مذكر';

  @override
  String get gFeminine => 'مؤنث';

  @override
  String get gSingular => 'مفرد';

  @override
  String get gDual => 'مثنى';

  @override
  String get gPlural => 'جمع';

  @override
  String get gNominative => 'مرفوع';

  @override
  String get gAccusative => 'منصوب';

  @override
  String get gGenitive => 'مجرور';

  @override
  String get gDefinite => 'معرّف بأل';

  @override
  String get gIndefinite => 'نكرة';

  @override
  String get gPreposition => 'حرف جر';

  @override
  String get gConjunction => 'حرف عطف';

  @override
  String get gNegation => 'حرف نفي';

  @override
  String gVerbForm(String form) {
    return 'الوزن $form';
  }

  @override
  String get wordStudyTitle => 'عربية القرآن';

  @override
  String get wordStudyShort => 'كلمات وجذور وإعراب وبطاقات';

  @override
  String get wordStudyDesc =>
      'أكثر كلمات القرآن ورودًا مع الجذر والإعراب وكل الآيات التي وردت فيها. أضف الكلمات إلى بطاقاتك لتُراجعها على فترات متزايدة كالحفظ.';

  @override
  String get wordTitle => 'كلمة';

  @override
  String get wordRoot => 'الجذر';

  @override
  String get wordLemma => 'الأصل (اللمة)';

  @override
  String get wordAll => 'الكل';

  @override
  String get wordCards => 'بطاقات الكلمات';

  @override
  String get wordQuiz => 'اختبار الكلمات';

  @override
  String get wordQuizFromDeck => 'من بطاقاتك';

  @override
  String get wordQuizFromTop => 'من أكثر 300 كلمة';

  @override
  String get wordDeckAdd => 'أضف إلى البطاقات';

  @override
  String get wordDeckRemove => 'احذف من البطاقات';

  @override
  String get wordDeckEmpty => 'لا توجد كلمات بعد. اضغط رمز البطاقة عند كلمة.';

  @override
  String get wordDeckEmptyShort => 'فارغة بعد';

  @override
  String get wordSearchHint => 'كلمة عربية أو جذر (مثل صبر)';

  @override
  String get wordNoResults => 'لا نتائج.';

  @override
  String get wordReviewPrompt => 'هل تتذكر الجذر والصيغة؟ اقرأ الآية ثم اكشف.';

  @override
  String get wordQRoot => 'إلى أي جذر تنتمي هذه الكلمة؟';

  @override
  String get wordQPos => 'ما نوع هذه الكلمة؟';

  @override
  String get wordQVerse => 'في أي آية وردت هذه الكلمة؟ (ترجمات الآيات كاملة)';

  @override
  String get wordSourceNote =>
      'الجذور والأصول والإعراب: المدونة اللغوية للقرآن (corpus.quran.com، رخصة GNU GPL) دون تعديل.';

  @override
  String get wordNoMeaningNote =>
      'لا يعرض سراج معاني الكلمات منفردة عمدًا لعدم توفر مصدر موثق لكل اللغات؛ يُفهم المعنى من ترجمة الآية كاملة.';

  @override
  String wordOccurrences(int count) {
    return '$count مرة في القرآن';
  }

  @override
  String wordInVerses(int count) {
    return 'في $count آية';
  }

  @override
  String rootSummary(int lemmas, int verses) {
    return '$lemmas كلمات · في $verses آية';
  }

  @override
  String get ayahWordsTitle => 'كلمات الآية';

  @override
  String get ayahWordsUnaligned =>
      'تقسيم المدونة لهذه الآية يختلف قليلًا عن نص المصحف، لذا تُعرض الكلمات دون مطابقة.';

  @override
  String get topicsTitle => 'موضوعات القرآن';

  @override
  String get topicsShort => 'الصبر، الشكر، الأسرة …';

  @override
  String get topicsDesc =>
      'ابحث عن آيات في موضوع. يُعرَّف الموضوع بكلمات عربية (مثل الصبر = كلمات جذر ص ب ر)، وتُستخرج الآيات من المدونة اللغوية لا باختيار يدوي.';

  @override
  String get topicsNotRuling =>
      'ليست فتوى ولا حكمًا شرعيًا: الآية وحدها ليست حكمًا. اقرأ السياق والتفسير واسأل أهل العلم.';

  @override
  String get topicsRootSearch => 'ابحث عن جذر';

  @override
  String get topicsRootHint => 'حروف الجذر، مثل رحم';

  @override
  String topicHow(String roots, int count) {
    return 'آيات فيها كلمات من الجذر $roots: $count آية. ليست كل آية تتناول الموضوع بتفصيل.';
  }

  @override
  String get topicStudyWord => 'ادرس هذه الكلمة';

  @override
  String get topicPatience => 'الصبر';

  @override
  String get topicGratitude => 'الشكر';

  @override
  String get topicJustice => 'العدل';

  @override
  String get topicForgiveness => 'المغفرة والعفو';

  @override
  String get topicFear => 'الخوف والحزن';

  @override
  String get topicFamily => 'الأسرة';

  @override
  String get topicMercy => 'الرحمة';

  @override
  String get topicRepentance => 'التوبة';

  @override
  String get topicTrust => 'التوكل';

  @override
  String get topicTruthfulness => 'الصدق';

  @override
  String get topicCharity => 'الصدقة';

  @override
  String get topicRemembrance => 'الذكر';

  @override
  String get topicPrayer => 'الصلاة';

  @override
  String get tafsirTitle => 'التفسير';

  @override
  String get tafsirCompare => 'افتح مقارنة التفاسير';

  @override
  String get tafsirChoose => 'تفاسير جنبًا إلى جنب';

  @override
  String get tafsirNoOwnLanguage =>
      'لا يوجد تفسير موثق بلغتك؛ تُعرض اللغات المتاحة.';

  @override
  String get tafsirNone => 'لا يوجد في هذا التفسير تعليق على هذه الآية.';

  @override
  String tafsirGrouped(String key) {
    return 'تعليق مشترك يبدأ من الآية $key';
  }

  @override
  String get tafsirNote =>
      'النصوص منقولة حرفيًا وكاملة مع اسم الكتاب والمؤلف. لا يلخص سراج ولا يُقيّم ولا يُنشئ تفسيرًا.';

  @override
  String get tafsirSourceLine =>
      'المصدر: quran.com / QUL عبر spa5k/tafsir_api v1.2.3. المختصر: مركز تفسير للدراسات القرآنية (منشور مجانًا عبر QuranEnc). الجلالين: كتاب تراثي (القرن التاسع الهجري).';

  @override
  String get journeysTitle => 'رحلات مع السور';

  @override
  String get journeysShort => 'مقطعًا مقطعًا مع التفسير';

  @override
  String get journeysDesc =>
      'تعلّم سورة مقطعًا مقطعًا: اقرأ، ثم اقرأ تفسيرًا موثقًا بنصه، وافهم الكلمات المفتاحية، وتدبر واختبر نفسك. المقاطع تتبع صفحات مصحف المدينة.';

  @override
  String get journeysStarted => 'بدأت';

  @override
  String get journeysSearch => 'ابحث عن سورة (اسم أو رقم)';

  @override
  String journeySections(int count) {
    return '$count مقاطع';
  }

  @override
  String journeySection(int n) {
    return 'المقطع $n';
  }

  @override
  String get journeySectionsTitle => 'المقاطع';

  @override
  String journeyVerses(int from, int to) {
    return 'الآيات $from–$to';
  }

  @override
  String journeyPage(int page) {
    return 'صفحة $page';
  }

  @override
  String journeyPages(int from, int to) {
    return 'الصفحات $from–$to';
  }

  @override
  String journeySajda(String verses) {
    return 'سجدة تلاوة عند الآية $verses';
  }

  @override
  String get journeyMetaSource =>
      'مكان النزول وعدد الآيات والصفحات والسجدات من بيانات المصحف (تنزيل). في بعض السور خلاف بين العلماء في مكان النزول.';

  @override
  String get journeyKeywords => 'كلمات مفتاحية';

  @override
  String get journeyKeywordsNote =>
      'محسوبة من المدونة: كلمات تتكرر هنا وتقل في بقية القرآن، دون تفسير.';

  @override
  String get journeyStep1 => '١ · اقرأ';

  @override
  String get journeyStep2 => '٢ · السياق من التفسير';

  @override
  String get journeyStep3 => '٣ · تدبر (خاص)';

  @override
  String get journeyStep4 => '٤ · اختبر نفسك';

  @override
  String journeyTafsirFrom(String name, String author) {
    return 'منقول حرفيًا من: $name ($author)';
  }

  @override
  String journeyTafsirOn(String key) {
    return 'على الآية $key';
  }

  @override
  String get reflectQ1 => 'أي آية في هذا المقطع أثرت فيك أكثر، ولماذا؟';

  @override
  String get reflectQ2 => 'ما الذي فهمته بشكل مختلف بعد التفسير؟';

  @override
  String get reflectQ3 => 'ماذا تريد أن تحفظ منه لحياتك اليومية؟';

  @override
  String get journeyQTranslation => 'أي آية لها هذا المعنى؟';

  @override
  String get journeyQNext => 'ما الآية التالية؟';

  @override
  String get journeyNoQuiz => 'لا توجد آيات كافية لاختبار في هذا المقطع.';

  @override
  String get journeyMarkDone => 'إتمام المقطع';

  @override
  String get journeyMarkUndone => 'تعليم كغير مكتمل';

  @override
  String get journeyReset => 'إعادة ضبط تقدم هذه السورة';

  @override
  String get examTitle => 'اختبار الحفظ';

  @override
  String get examCardDesc =>
      'بدايات الآيات ونهاياتها والكلمات الناقصة والترتيب لأي سورة';

  @override
  String get examDesc =>
      'اختر سورة أو نطاق آيات. كل الأسئلة تستخدم النص القرآني الموثق حرفيًا.';

  @override
  String get examSurah => 'السورة';

  @override
  String examRange(int from, int to) {
    return 'الآيات $from–$to';
  }

  @override
  String get examKinds => 'أنواع الأسئلة';

  @override
  String get examCount => 'عدد الأسئلة';

  @override
  String get examStart => 'ابدأ الاختبار';

  @override
  String get examChange => 'اختبار جديد';

  @override
  String get examEmpty =>
      'لا يمكن تكوين أسئلة لهذا الاختيار. اختر آيات أكثر أو أنواعًا أخرى.';

  @override
  String get examNote =>
      'الآيات التي أخطأت فيها وهي ضمن حفظك تعود للمراجعة اليوم.';

  @override
  String get examMistakes => 'الأخطاء';

  @override
  String get examMistakesNote => 'اضغط على آية لقراءتها في المصحف.';

  @override
  String get examUndo => 'تراجع عن آخر اختيار';

  @override
  String get examQStart => 'كيف تبدأ الآية التي تنتهي هكذا؟';

  @override
  String get examQEnd => 'كيف تنتهي هذه الآية؟';

  @override
  String get examQOrder => 'اضغط الآيات بالترتيب الصحيح.';

  @override
  String get examKindNext => 'الآية التالية';

  @override
  String get examKindSurah => 'أي سورة';

  @override
  String get examKindWord => 'الكلمة الناقصة';

  @override
  String get examKindStart => 'بداية الآية';

  @override
  String get examKindEnd => 'نهاية الآية';

  @override
  String get examKindOrder => 'الترتيب';

  @override
  String get challengeTitle => 'التحدي اليومي';

  @override
  String get challengeShort => '5 أسئلة بمصادرها كل يوم';

  @override
  String get challengeDesc =>
      'خمسة أسئلة في القرآن والحديث والأنبياء وعربية القرآن، ولكل إجابة مصدرها. الأخطاء تعود في الأيام التالية، والصعوبة تتكيف.';

  @override
  String get challengeCatQuran => 'القرآن';

  @override
  String get challengeCatHadith => 'الحديث';

  @override
  String get challengeCatProphets => 'الأنبياء';

  @override
  String get challengeCatArabic => 'العربية';

  @override
  String challengeLevel(int level) {
    return 'المستوى $level';
  }

  @override
  String get challengeQSurah => 'من أي سورة هذه الآية؟';

  @override
  String challengeQCount(String surah) {
    return 'كم عدد آيات سورة $surah؟';
  }

  @override
  String challengeQRev(String surah) {
    return 'هل سورة $surah مكية أم مدنية (التصنيف الشائع)؟';
  }

  @override
  String get challengeQProphet => 'أي نبي ذُكر في هذه الآية؟';

  @override
  String get challengeQProphetName => 'من هذا النبي؟';

  @override
  String get challengeQHadith => 'في أي كتاب هذه الرواية؟';

  @override
  String get challengeWrongAgain =>
      'ليست صحيحة – سيعود هذا السؤال في الأيام القادمة.';

  @override
  String challengeSourceQuran(String key) {
    return 'القرآن $key';
  }

  @override
  String get challengeSourceMeta => 'بيانات المصحف (تنزيل)';

  @override
  String get challengeHadithEnglish => 'نص الحديث بالترجمة الإنجليزية الموثقة.';

  @override
  String challengeDone(int right, int total) {
    return '$right من $total صحيحة';
  }

  @override
  String get challengeTomorrow => 'أسئلة جديدة غدًا.';

  @override
  String challengeRetryNote(int count) {
    return '$count أسئلة تنتظر الإعادة.';
  }

  @override
  String get challengeNoSeerah =>
      'لا توجد أسئلة في السيرة بعد لعدم توفر مصدر موثق.';

  @override
  String get planTitle => 'خطتي اليوم';

  @override
  String get planDesc =>
      'يجمع سراج كل المستحق من الحفظ وبطاقات الكلمات والأدعية: المنسي أولًا ثم الأكثر تأخرًا، حتى هدفك اليومي، والباقي للغد.';

  @override
  String get planToday => 'اليوم';

  @override
  String planReviews(int count) {
    return '$count مراجعات';
  }

  @override
  String planForgotten(int count) {
    return '$count منسية';
  }

  @override
  String planOverdue(int count) {
    return '$count متأخرة';
  }

  @override
  String planDueToday(int count) {
    return '$count مستحقة اليوم';
  }

  @override
  String planDeferred(int count) {
    return 'تم تأجيل $count مراجعة إلى الغد (الهدف اليومي).';
  }

  @override
  String get planCapacity => 'الهدف اليومي (مراجعات)';

  @override
  String get planChallengeOpen => 'لم يكتمل بعد';

  @override
  String get planChallengeDone => 'أُنجز اليوم';

  @override
  String get planAdapt => 'التكيف مع نتائجك';

  @override
  String planRate(int percent) {
    return 'في آخر 14 يومًا كانت $percent٪ من إجاباتك صحيحة.';
  }

  @override
  String get planNoData => 'لا توجد إجابات كافية للتقييم بعد (10 على الأقل).';

  @override
  String planNewWords(int count) {
    return 'التوصية: $count كلمات جديدة يوميًا (أقل عند كثرة النسيان، وأكثر عند الإتقان).';
  }

  @override
  String planAddWords(int count) {
    return 'أضف $count كلمات شائعة تالية';
  }

  @override
  String get planWeak => 'نقاط الضعف';

  @override
  String planWeakCards(String area, int count) {
    return '$area: $count بطاقات تُنسى كثيرًا';
  }

  @override
  String get planWeakHint =>
      'المجالات دون 70٪ تأخذ الأولوية تلقائيًا لأن المنسي يأتي أولًا.';

  @override
  String get planPrivacy =>
      'كل بيانات التعلم تبقى على هذا الجهاز. لا ترتيب ولا مقارنة بالآخرين.';

  @override
  String get studioTitle => 'استوديو التلاوة';

  @override
  String get studioShort => 'تكرار وسرعة وتسجيل صوتك';

  @override
  String get studioDesc =>
      'استمع إلى آية أو نطاق بقدر ما تشاء وبسرعتك، وعلّم مقاطع للتمرين وسجّل تلاوتك للمقارنة.';

  @override
  String get studioRepeat => 'كل آية';

  @override
  String get studioCycles => 'النطاق كله';

  @override
  String get studioSpeed => 'السرعة';

  @override
  String get studioPlay => 'تشغيل';

  @override
  String get studioStop => 'إيقاف';

  @override
  String get studioMark => 'علّم';

  @override
  String studioNow(String key) {
    return 'الآن: $key';
  }

  @override
  String get studioAudioError => 'تعذر تحميل الصوت (يلزم اتصال بالإنترنت).';

  @override
  String studioMoreVerses(int count) {
    return '… و$count آيات أخرى';
  }

  @override
  String get studioMarks => 'المقاطع المعلّمة';

  @override
  String get studioMarksEmpty =>
      'لا توجد علامات بعد. اختر نطاقًا واضغط «علّم».';

  @override
  String get studioRecordTitle => 'تلاوتك';

  @override
  String get studioRecordDesc =>
      'سجّل تلاوتك واستمع إليها بعد القارئ مباشرة. يبقى التسجيل على هذا الجهاز.';

  @override
  String studioRecordStart(int surah, int from, int to) {
    return 'سجّل ($surah:$from–$to)';
  }

  @override
  String get studioRecordStop => 'إنهاء التسجيل';

  @override
  String get studioNoPermission =>
      'لا يوجد إذن للميكروفون. اسمح به من إعدادات الجهاز.';

  @override
  String get studioPlayOwn => 'تسجيلي';

  @override
  String get studioCompare => 'قارن: القارئ ثم أنا';

  @override
  String get studioNoVerdict =>
      'لا يقيّم سراج تلاوتك آليًا ولا يحكم على التجويد. اعرض تلاوتك على معلم مؤهل.';

  @override
  String get studioPrivacy =>
      'لا تُرفع التسجيلات أبدًا، ويحذفها «حذف كل البيانات» أيضًا. في المتصفح تبقى حتى إعادة التحميل فقط.';

  @override
  String get proTitle => 'سراج برو';

  @override
  String get proTagline => 'ادعم سراج واحصل على أدوات إضافية للحفظ والتعلّم.';

  @override
  String get proFreeStays =>
      'كل ما هو مجاني يبقى مجانيًا: القرآن ومواقيت الصلاة والأدعية والحفظ والتعلّم.';

  @override
  String get proIncludes => 'ما يتضمنه برو';

  @override
  String get proFeatureStats =>
      'إحصاءات التعلّم: الإجابات ونسبة الصواب لكل مجال خلال 12 أسبوعًا';

  @override
  String get proFeatureSupport =>
      'تدعم تطوير التطبيق والمراجعة العلمية للمحتوى';

  @override
  String get proActive => 'برو مفعّل';

  @override
  String proRenewsOn(String date) {
    return 'يتجدد في $date';
  }

  @override
  String proEndsOn(String date) {
    return 'أُلغي – يبقى برو مفعّلًا حتى $date';
  }

  @override
  String get proPlanMonthly => 'اشتراك شهري';

  @override
  String get proPlanYearly => 'اشتراك سنوي';

  @override
  String proPlanOther(String plan) {
    return 'اشتراك ($plan)';
  }

  @override
  String get proTestPurchase => 'شراء تجريبي (مختبِر ترخيص)';

  @override
  String get proGrace =>
      'فشلت آخر عملية دفع. يبقى برو مفعّلًا مؤقتًا، يرجى تحديث طريقة الدفع في Google Play.';

  @override
  String get proOnHold =>
      'برو معلّق بسبب فشل الدفع. حدّث طريقة الدفع في Google Play وسيُعاد تفعيل برو تلقائيًا.';

  @override
  String get proPending =>
      'الدفع ما زال معلّقًا. سيُفعَّل برو بمجرد أن يؤكد Google Play الدفع.';

  @override
  String get proExpired => 'انتهى اشتراك برو الخاص بك.';

  @override
  String get proRevoked => 'تم استرداد هذا الشراء أو إلغاؤه.';

  @override
  String get proChoosePlan => 'اختر اشتراكًا';

  @override
  String get proSubscribe => 'اشترك';

  @override
  String get proRestore => 'استعادة المشتريات';

  @override
  String get proManage => 'إدارة الاشتراك';

  @override
  String get proLoadingOffers => 'جارٍ تحميل العروض من Google Play …';

  @override
  String get proNoOffers => 'الاشتراك غير متاح بعد في Google Play.';

  @override
  String get proOffersError => 'تعذّر تحميل العروض من Google Play.';

  @override
  String get proRetry => 'أعد المحاولة';

  @override
  String proUnitShortDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسابيع',
      one: 'أسبوع',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أشهر',
      one: 'شهر',
    );
    return '$_temp0';
  }

  @override
  String proUnitShortYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنوات',
      one: 'سنة',
    );
    return '$_temp0';
  }

  @override
  String proUnitDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count يوم',
      one: 'يوم واحد',
    );
    return '$_temp0';
  }

  @override
  String proUnitWeek(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أسابيع',
      one: 'أسبوع واحد',
    );
    return '$_temp0';
  }

  @override
  String proUnitMonth(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أشهر',
      one: 'شهر واحد',
    );
    return '$_temp0';
  }

  @override
  String proUnitYear(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count سنوات',
      one: 'سنة واحدة',
    );
    return '$_temp0';
  }

  @override
  String proPricePer(String price, String period) {
    return '$price / $period';
  }

  @override
  String proFreeFor(String duration) {
    return '$duration مجانًا';
  }

  @override
  String proIntroFor(String price, String period, String duration) {
    return '$price / $period لمدة $duration';
  }

  @override
  String proThen(String price) {
    return 'ثم $price';
  }

  @override
  String get proLegal =>
      'يتجدد الاشتراك تلقائيًا بالسعر المعروض حتى تلغيه. يمكنك الإلغاء في أي وقت من Google Play ضمن «الاشتراكات»، ويبقى برو مفعّلًا حتى نهاية الفترة المدفوعة. الأسعار والعملة مأخوذة مباشرة من Google Play.';

  @override
  String get proSignInNeeded =>
      'سجّل الدخول ليرتبط برو بحساب سراج الخاص بك ويمكن استعادته على أجهزة أخرى.';

  @override
  String get proSignIn => 'تسجيل الدخول';

  @override
  String get proNoBackend =>
      'بُني هذا الإصدار دون خادم. برو غير متاح هنا، وكل الميزات الأخرى تعمل دون اتصال.';

  @override
  String get proNotConfigured => 'لم يتم إعداد برو في هذا الإصدار بعد.';

  @override
  String get proAndroidOnly =>
      'يمكن حاليًا الاشتراك في برو فقط من تطبيق أندرويد عبر Google Play. ويسري الاشتراك القائم هنا أيضًا بعد تسجيل الدخول.';

  @override
  String get proStoreUnavailable => 'Google Play غير متاح على هذا الجهاز.';

  @override
  String get proPhasePurchasing => 'جارٍ فتح Google Play …';

  @override
  String get proPhaseVerifying => 'جارٍ تأكيد الشراء لدى Google Play …';

  @override
  String get proPhaseSuccess => 'شكرًا لك! سراج برو مفعّل الآن.';

  @override
  String get proPhaseCanceled => 'أُلغي الشراء. لم يتم خصم أي مبلغ.';

  @override
  String get proPhaseFailed => 'تعذّر إتمام الشراء.';

  @override
  String get proPhaseRestoring => 'جارٍ استعادة المشتريات …';

  @override
  String get proPhaseRestored => 'تمت استعادة برو.';

  @override
  String get proPhaseRestoredNone => 'لم يُعثر على اشتراك برو فعّال.';

  @override
  String get proErrNetwork =>
      'لا يوجد اتصال بالخادم. لن يضيع شراؤك، وسيتحقق سراج منه عند التشغيل التالي.';

  @override
  String get proErrOtherAccount =>
      'هذا الاشتراك يخص حساب سراج آخر. سجّل الدخول بالحساب الذي اشتركت به.';

  @override
  String proErrCode(String code) {
    return 'رمز الخطأ: $code';
  }

  @override
  String proOffline(String date) {
    return 'دون اتصال – آخر تأكيد في $date';
  }

  @override
  String get proStatusError => 'تعذّر التحقق من حالة برو الآن.';

  @override
  String get proLocked => 'هذه الميزة جزء من سراج برو.';

  @override
  String get proLearnMore => 'اطّلع على سراج برو';

  @override
  String get proProfileSubtitle => 'أدوات الحفظ وإحصاءات التعلّم والدعم';

  @override
  String get proAccountDeleteWarning =>
      'تنبيه: حذف الحساب لا يلغي اشتراك Google Play الجاري. ألغِه أولًا من «إدارة الاشتراك».';

  @override
  String get proMenuTitle => 'ميزات برو';

  @override
  String get proMenuLocked => 'تُفتح هذه الميزات عند تفعيل برو.';

  @override
  String get proPreviewBuild =>
      'نسخة معاينة: برو مفعّل هنا دون شراء للعرض فقط. هذه النسخة ليست لـ Google Play.';

  @override
  String get statsTitle => 'إحصاءات التعلّم';

  @override
  String get statsDesc =>
      'إجاباتك في آخر 12 أسبوعًا من الحفظ والأدعية والكلمات والتحدي والاختبار. تبقى البيانات على هذا الجهاز.';

  @override
  String get statsWeekly => 'الإجابات في كل أسبوع';

  @override
  String get statsByArea => 'حسب المجال (12 أسبوعًا)';

  @override
  String get statsNoData => 'لا توجد إجابات في آخر 12 أسبوعًا بعد.';

  @override
  String statsAreaLine(int answers, int rate) {
    return '$answers إجابة · $rate٪ صحيحة';
  }

  @override
  String statsWeekOf(String date, int answers) {
    return 'أسبوع $date: $answers إجابة';
  }

  @override
  String get statsKept => 'يحفظ سراج إجابات آخر 90 يومًا.';

  @override
  String get newRound => 'جولة جديدة';

  @override
  String pageN(int n) {
    return 'صفحة $n';
  }

  @override
  String get pageRight => 'الصفحة اليمنى';

  @override
  String get pageLeft => 'الصفحة اليسرى';

  @override
  String get pageMemTitle => 'ذاكرة الصفحات';

  @override
  String get pageMemShort => 'في أي صفحة من المصحف تقع الآية؟';

  @override
  String get pageMemDesc =>
      'يتذكّر الحفّاظ موضع الآية في المصحف. تدرّب على رقم الصفحة، والصفحة اليمنى أو اليسرى، وبداية الصفحة – وفق مصحف المدينة ذي 604 صفحات.';

  @override
  String get pageMemSource => 'الآيات من';

  @override
  String get pageMemOwnHifz => 'مقاطع حفظي';

  @override
  String get pageMemSource604 =>
      'تقسيم الصفحات: مصحف المدينة (604 صفحات) وفق بيانات تنزيل. في المصحف المطبوع تكون الصفحات الفردية على اليمين.';

  @override
  String get pageMemAskPage => 'في أي صفحة تقع هذه الآية؟';

  @override
  String get pageMemAskSide => 'هل تقع هذه الآية في صفحة يمنى أم يسرى؟';

  @override
  String pageMemAskStart(int page) {
    return 'بماذا تبدأ الصفحة $page؟';
  }

  @override
  String get mutaTitle => 'مدرّب المتشابهات';

  @override
  String get mutaShort => 'التمييز بين الآيات المتشابهة';

  @override
  String get mutaDesc =>
      'آيات متشابهة جنبًا إلى جنب مع تمييز الفروق كلمةً كلمة. في التمرين تميّز أي آية هي؛ والأزواج التي تخلط بينها تعود وفق جدول الحفظ.';

  @override
  String get mutaOnlyHifz => 'الأزواج من مقاطع حفظي فقط';

  @override
  String mutaPairCount(int pairs, int saved) {
    return '$pairs زوجًا · $saved محفوظة للمراجعة';
  }

  @override
  String get mutaWhich => 'أي آية هذه؟';

  @override
  String get mutaCompare => 'الفروق';

  @override
  String get mutaSavedHint =>
      'الأزواج التي خلطت بينها محفوظة وتأتي أولًا في الجولات القادمة.';

  @override
  String get mutaBackToList => 'العودة إلى القائمة';

  @override
  String get mutaNone =>
      'لا توجد آيات متشابهة في مقاطع حفظك. أوقف التصفية لرؤية كل الأزواج.';

  @override
  String get mutaStartDrill => 'ابدأ التمرين (10 أسئلة)';

  @override
  String get mutaSource =>
      'الأزواج من مقارنة كلمات النص العثماني الموثّق؛ تُميَّز الكلمات المختلفة فقط. لا يُغيَّر النص أبدًا.';

  @override
  String get headsetTitle => 'الحفظ بالسماعة';

  @override
  String get headsetShort => 'تدرّب دون شاشة – آيةً آية بزر السماعة';

  @override
  String get headsetDesc =>
      'للتنقّل: يتوقف التشغيل قبل كل آية. تتلوها بنفسك ثم تضغط تشغيل – في السماعة أو شاشة القفل أو هنا – فتسمعها للتحقق.';

  @override
  String get headsetRange => 'مقطع الحفظ';

  @override
  String get headsetHowTitle => 'طريقة الاستخدام';

  @override
  String get headsetHow =>
      '1. ابدأ ثم اضغط تشغيل: تسمع الآية التي قبل المقطع مدخلًا (إن بدأ المقطع بالآية 1 فاتلُ مباشرة).\n2. يتوقف التشغيل – اتلُ الآية التالية.\n3. اضغط تشغيل وقارن. ثم يتوقف من جديد.';

  @override
  String get headsetStart => 'تجهيز';

  @override
  String get headsetYourTurn => 'دورك: اتلُ هذه الآية ثم اضغط تشغيل.';

  @override
  String get headsetListening => 'للمقارنة: القارئ يتلو.';

  @override
  String get headsetPaused => 'متوقف مؤقتًا';

  @override
  String get headsetCheck => 'استمع';

  @override
  String get headsetShowText => 'إظهار النص';

  @override
  String headsetRatePrev(String ref) {
    return 'ما مدى إتقانك لـ $ref؟';
  }

  @override
  String get headsetAgain => 'مرة أخرى';

  @override
  String get headsetKnew => 'أتقنتها';

  @override
  String get revAudioTitle => 'مراجعة اليوم (صوت)';

  @override
  String get revAudioShort => 'آيات الحفظ المستحقة اليوم كقائمة استماع';

  @override
  String get revAudioDesc =>
      'يجمع سراج من خطة حفظك الآيات المستحقة للمراجعة اليوم ويشغّلها تباعًا – حتى في الخلفية.';

  @override
  String revAudioCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'المستحق اليوم: $count آيات',
      one: 'المستحق اليوم: آية واحدة',
      zero: 'لا شيء مستحق اليوم.',
    );
    return '$_temp0';
  }

  @override
  String get revAudioStepwise => 'وضع التسميع';

  @override
  String get revAudioStepwiseHint => 'التوقف قبل كل آية لتتلوها بنفسك أولًا';

  @override
  String get revAudioStart => 'تشغيل المراجعة';

  @override
  String get audioHifzNoRanges => 'حدّد أولًا في قسم الحفظ ما تحفظه.';

  @override
  String get audioHifzOpenHifz => 'فتح الحفظ';

  @override
  String get audioHifzPrivacy =>
      'الصوت من القارئ المختار (يتطلب الإنترنت). التقييمات تدخل في خطة حفظك على هذا الجهاز فقط.';

  @override
  String get palaceTitle => 'قصر الذاكرة';

  @override
  String get palaceShort => 'اربط مقاطع السورة بأماكن من اختيارك';

  @override
  String get palaceDesc =>
      'تقنية حفظ مجرَّبة: اجعل لكل مقطع من السورة مكانًا أو صورة، مثل «الآيات 1–5: باب البيت». في الجولة تستحضر المقاطع بالترتيب. الأماكن من اختيارك وحدك.';

  @override
  String get palaceSurah => 'السورة';

  @override
  String get palaceAdd => 'إضافة محطة';

  @override
  String get palaceFrom => 'من الآية';

  @override
  String get palaceTo => 'إلى الآية';

  @override
  String get palacePlace => 'المكان أو الصورة';

  @override
  String get palacePlaceHint => 'مثل: باب البيت';

  @override
  String palaceErrRange(int count) {
    return 'أدخل آيات بين 1 و$count (من ≤ إلى).';
  }

  @override
  String get palaceErrOverlap => 'هذه الآيات تابعة لمحطة أخرى.';

  @override
  String get palaceErrEmpty => 'أدخل مكانًا.';

  @override
  String get palaceEmpty => 'لا توجد محطات لهذه السورة بعد.';

  @override
  String get palaceWalk => 'ابدأ الجولة';

  @override
  String get palaceRecall =>
      'ما الآيات التي تنتمي إلى هذا المكان؟ اتلُها ثم تحقّق.';

  @override
  String get palaceReveal => 'أظهر الآيات';

  @override
  String palaceRange(int surah, int from, int to) {
    return 'الآيات $surah:$from–$to';
  }

  @override
  String get palaceEndWalk => 'إنهاء الجولة';

  @override
  String get weeklyTitle => 'آية واحدة – سبعة أيام';

  @override
  String get weeklyShort => 'آية كل أسبوع وخطوة كل يوم';

  @override
  String get weeklyDesc =>
      'أسبوع مع آية واحدة: القراءة، الكلمات، التفسير، الحفظ، التدبّر، التطبيق، المراجعة. تُفتح خطوة كل يوم.';

  @override
  String get weeklyChoose => 'اختر آية أخرى';

  @override
  String get weeklyRefLabel => 'السورة:الآية';

  @override
  String get weeklyRefInvalid => 'هذه الآية غير موجودة.';

  @override
  String weeklyDayTitle(int day, String title) {
    return 'اليوم $day: $title';
  }

  @override
  String weeklyOpensOnDay(int day) {
    return 'تُفتح في اليوم $day من الأسبوع.';
  }

  @override
  String get weeklyStep1 => 'القراءة';

  @override
  String get weeklyStep2 => 'الكلمات';

  @override
  String get weeklyStep3 => 'التفسير';

  @override
  String get weeklyStep4 => 'الحفظ';

  @override
  String get weeklyStep5 => 'التدبّر';

  @override
  String get weeklyStep6 => 'التطبيق';

  @override
  String get weeklyStep7 => 'المراجعة';

  @override
  String get weeklyHint1 => 'اقرأ الآية مع الترجمة واستمع إليها مرات.';

  @override
  String get weeklyHint2 => 'تأمّل الكلمات وجذورها وصيغها.';

  @override
  String get weeklyHint3 => 'اقرأ ما تشرحه كتب التفسير عن هذه الآية.';

  @override
  String get weeklyHint4 => 'احفظ الآية؛ ستدخل بعدها في خطة حفظك.';

  @override
  String get weeklyHint5 => 'ماذا تقول لك هذه الآية شخصيًا؟ اكتب ذلك بكلماتك.';

  @override
  String get weeklyHint6 => 'حدّد لنفسك أمرًا عمليًا واحدًا في حياتك اليومية.';

  @override
  String get weeklyHint7 => 'اتلُ الآية من حفظك واقرأ ملاحظات الأسبوع.';

  @override
  String get weeklyListen => 'استمع (3×)';

  @override
  String get weeklyOpenWords => 'فتح الكلمات';

  @override
  String get weeklyOpenTafsir => 'فتح التفسير';

  @override
  String get weeklyAddHifz => 'أضف إلى خطة الحفظ';

  @override
  String get weeklyInHifz => 'موجودة في خطة حفظك.';

  @override
  String get weeklyReflection => 'خواطري';

  @override
  String get weeklyIntention => 'نيّتي';

  @override
  String get capsuleTitle => 'كبسولة رمضان الزمنية';

  @override
  String get capsuleShort => 'رسالة إلى نفسك تُفتح في رمضان القادم';

  @override
  String get capsuleDesc =>
      'اكتب لنفسك: ماذا تنوي، وعلى ماذا أنت شاكر؟ تُختم الرسالة ولا تُفتح إلا مع بداية رمضان القادم.';

  @override
  String get capsuleWrite => 'رسالتك';

  @override
  String capsuleOpensOn(String date) {
    return 'يُتوقع أن تُفتح في $date (1 رمضان، محسوب).';
  }

  @override
  String get capsuleSeal => 'اختم';

  @override
  String get capsuleSealTitle => 'ختم الرسالة؟';

  @override
  String capsuleSealConfirm(String date) {
    return 'حتى $date لا يمكنك قراءة الرسالة أو تعديلها، بل حذفها فقط.';
  }

  @override
  String capsuleWrittenOn(String date) {
    return 'كُتبت في $date';
  }

  @override
  String capsuleSealed(String date) {
    return 'مختومة حتى $date';
  }

  @override
  String get capsuleDeleteConfirm => 'حذف هذه الرسالة نهائيًا؟';

  @override
  String get capsuleNote =>
      'محفوظة على هذا الجهاز فقط ولا تُزامَن. الرسالة مخفية لكنها غير مشفّرة، وهي ضمن تصدير البيانات. التاريخ محسوب (أم القرى وتعديلك الهجري) وقد يختلف عن رؤية الهلال.';

  @override
  String get rootNetTitle => 'شبكة الجذور';

  @override
  String get rootNetShort => 'أي الجذور العربية ترد معًا في القرآن';

  @override
  String get rootNetDesc =>
      'اختر جذرًا: تُظهر الشبكة الجذور الأكثر اشتراكًا معه في الآيات نفسها وكل كلمات هذا الجذر. اضغط على جذر للانتقال إليه.';

  @override
  String get rootNetSearch => 'أدخل جذرًا (حروف عربية)';

  @override
  String get rootNetNotFound => 'هذا الجذر غير وارد في القرآن.';

  @override
  String get rootNetFrequent => 'جذور شائعة';

  @override
  String get rootNetBack => 'رجوع';

  @override
  String rootNetVerses(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في $count آية',
      one: 'في آية واحدة',
    );
    return '$_temp0';
  }

  @override
  String rootNetShared(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آيات مشتركة',
      one: 'آية مشتركة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get rootNetOpenRoot => 'عرض الآيات';

  @override
  String get rootNetWords => 'كلمات هذا الجذر';

  @override
  String get rootNetSource =>
      'محسوبة من التحليل الصرفي لمدوّنة القرآن العربية (المداخل والجذور). الترتيب: الآيات المشتركة نسبةً إلى كل آيات الجذرين. لا تُضاف معانٍ.';

  @override
  String get hifzMapTitle => 'خريطة الحفظ';

  @override
  String get hifzMapShort => 'صفحات المصحف الـ604 في لمحة';

  @override
  String get hifzMapDesc =>
      'كل مربع صفحة من مصحف المدينة مرتبة حسب الأجزاء. يوضح اللون ما في خطة حفظك منها وما ثبت. اضغط على صفحة للتفاصيل.';

  @override
  String hifzMapPages(int done, int total) {
    return '$done من $total صفحة كاملة في الخطة';
  }

  @override
  String hifzMapAyahs(int ayahs, int strong, String percent) {
    return '$ayahs آية في الخطة ($percent٪ من القرآن)، منها $strong مثبتة';
  }

  @override
  String get hifzMapNone => 'ليست في الخطة';

  @override
  String get hifzMapPartly => 'جزئيًا';

  @override
  String get hifzMapLearning => 'الصفحة كلها في الخطة';

  @override
  String get hifzMapStrong => 'الصفحة كلها مثبتة';

  @override
  String hifzMapPageLine(int inPlan, int total, int strong) {
    return '$inPlan من $total آيات في الخطة، $strong مثبتة';
  }

  @override
  String get hifzMapSource =>
      'الصفحات وفق بيانات تنزيل (مصحف المدينة). «مثبتة» تعني: رُوجعت آخر مرة بنجاح بفاصل ثلاثة أسابيع على الأقل.';

  @override
  String get plannerTitle => 'مخطِّط الحفظ';

  @override
  String get plannerShort => 'مراجعات الثلاثين يومًا القادمة وتاريخ هدفك';

  @override
  String get plannerDesc =>
      'اعرف كم مراجعة تنتظرك، وخطّط متى تضيف سورة أو القرآن كله إلى خطتك.';

  @override
  String get plannerForecast => 'المراجعات';

  @override
  String plannerToday(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'المستحق اليوم: $count آيات',
      one: 'المستحق اليوم: آية واحدة',
      zero: 'لا شيء مستحق اليوم',
    );
    return '$_temp0';
  }

  @override
  String plannerWeek(int week, int peak) {
    return '7 أيام: $week مراجعة · بحد أقصى $peak في يوم واحد';
  }

  @override
  String plannerInDays(int days) {
    return 'بعد $days يومًا';
  }

  @override
  String get plannerForecastNote =>
      'حسب اليوم. كل مراجعة تغيّر الموعد التالي، فتتغير الأرقام مع تعلّمك.';

  @override
  String get plannerGoal => 'الهدف';

  @override
  String get plannerScope => 'ماذا تريد أن تحفظ؟';

  @override
  String get plannerWholeQuran => 'القرآن كله';

  @override
  String plannerPace(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آيات جديدة يوميًا',
      one: 'آية جديدة واحدة يوميًا',
    );
    return '$_temp0';
  }

  @override
  String plannerRemaining(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count آيات ليست في الخطة بعد',
      one: 'آية واحدة ليست في الخطة بعد',
    );
    return '$_temp0';
  }

  @override
  String plannerFinish(String date, int days) {
    return 'تنتهي في $date (خلال $days يومًا)';
  }

  @override
  String get plannerDone => 'كل ذلك موجود في خطتك.';

  @override
  String plannerByMonths(int months, int perDay) {
    return 'خلال $months أشهر: $perDay يوميًا';
  }

  @override
  String get plannerNote =>
      'حساب بسيط على خطتك في هذا الجهاز. تضيف الآيات الجديدة في قسم الحفظ كالمعتاد.';

  @override
  String get coverageTitle => 'تغطية المفردات';

  @override
  String get coverageShort => 'كم من مفردات القرآن تتعلّم';

  @override
  String get coverageDesc =>
      'كثير من الكلمات تتكرر كثيرًا في القرآن. اعرف نسبة كلماتك المتعلَّمة من كل كلمات المحتوى (الأسماء والأفعال)، وأي الكلمات تفيدك أكثر بعد ذلك.';

  @override
  String coverageLearning(String percent) {
    return 'كلماتك المتعلَّمة: $percent٪ من كل كلمات المحتوى في القرآن';
  }

  @override
  String coverageStrong(String percent) {
    return 'منها مثبتة: $percent٪';
  }

  @override
  String coverageDeck(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count كلمة في مفرداتك',
      one: 'كلمة واحدة في مفرداتك',
    );
    return '$_temp0';
  }

  @override
  String get coverageMilestones => 'محطات';

  @override
  String coverageNeeded(int count, int percent) {
    return 'أكثر $count كلمة تكرارًا تشكّل $percent٪';
  }

  @override
  String get coverageNext => 'الأجدر بالتعلّم تاليًا';

  @override
  String coverageGain(String percent) {
    return 'هذه الكلمات العشر تضيف معًا $percent٪.';
  }

  @override
  String coverageWordLine(int count, String root) {
    return '$count مرة في القرآن · الجذر $root';
  }

  @override
  String coverageAddAll(int count) {
    return 'أضف الـ$count كلها إلى مفرداتي';
  }

  @override
  String get coverageAll => 'كل كلمات المحتوى موجودة في مفرداتك.';

  @override
  String coverageSource(int total, int content) {
    return 'محسوبة من التحليل الصرفي لمدوّنة القرآن العربية: $total كلمة إجمالًا، منها $content كلمة محتوى ذات جذر. لا تُحتسب الحروف.';
  }

  @override
  String get guideTitle => 'تعلّم الصلاة بالرسوم المتحركة';

  @override
  String get guideShort => 'كل حركة مع النص والمعنى والمصدر';

  @override
  String guideFard(int n) {
    return 'الفريضة · $n ركعات';
  }

  @override
  String guideRakah(int n, int total) {
    return 'الركعة $n من $total';
  }

  @override
  String guideStepOf(int n, int total) {
    return 'الخطوة $n من $total';
  }

  @override
  String get guideWhatToSay => 'ما يُقال';

  @override
  String get guideFatihaLater => 'قراءة الفاتحة.';

  @override
  String get guideShowFatiha => 'عرض الفاتحة (7 آيات)';

  @override
  String get guidePlay => 'تشغيل';

  @override
  String get guidePause => 'إيقاف مؤقت';

  @override
  String get guidePrev => 'الخطوة السابقة';

  @override
  String get guideNext => 'الخطوة التالية';

  @override
  String get guideRestart => 'من البداية';

  @override
  String get guideFigureNote =>
      'يُظهر الشكل ترتيب الصلاة من الجانب متجهًا إلى القبلة (السهم). ما اختلفت فيه المذاهب، كوضع اليدين، مذكور في الأسفل.';

  @override
  String get guidePoseQiyam => 'القيام';

  @override
  String get guidePoseTakbir => 'تكبيرة الإحرام';

  @override
  String get guidePoseFatiha => 'القراءة';

  @override
  String get guidePoseSurah => 'قراءة ما تيسّر';

  @override
  String get guidePoseRuku => 'الركوع';

  @override
  String get guidePoseItidal => 'الاعتدال';

  @override
  String get guidePoseSujud => 'السجود';

  @override
  String get guidePoseJalsa => 'الجلسة بين السجدتين';

  @override
  String get guidePoseTashahhud => 'التشهد';

  @override
  String get guidePoseSalawat => 'الصلاة على النبي ﷺ';

  @override
  String get guidePoseTaslimRight => 'التسليم عن اليمين';

  @override
  String get guidePoseTaslimLeft => 'التسليم عن اليسار';

  @override
  String get guideViewPhoto => 'صورة';

  @override
  String get guideViewDrawing => 'رسم';

  @override
  String get guidePhotoAi =>
      'صورة مُنشأة بالذكاء الاصطناعي، تُظهر الهيئة وليست لشخص حقيقي.';

  @override
  String get guidePhotoMissing =>
      'لا توجد صورة مناسبة لهذه الخطوة بعد، لذلك يظهر الرسم.';
}
