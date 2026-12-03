/// The 28 letters of the Arabic alphabet (abjad order used in teaching).
class ArabicLetter {
  const ArabicLetter(this.char, this.nameAr, this.name, {this.joins = true});
  final String char;
  final String nameAr;
  final String name;

  /// False for letters that never connect to the following letter.
  final bool joins;

  static const tatweel = 'ـ';
  String get initial => joins ? '$char$tatweel' : char;
  String get medial => joins ? '$tatweel$char$tatweel' : '$tatweel$char';
  String get finalForm => '$tatweel$char';
}

const arabicAlphabet = [
  ArabicLetter('ا', 'ألف', 'Alif', joins: false),
  ArabicLetter('ب', 'باء', 'Bāʾ'),
  ArabicLetter('ت', 'تاء', 'Tāʾ'),
  ArabicLetter('ث', 'ثاء', 'Thāʾ'),
  ArabicLetter('ج', 'جيم', 'Jīm'),
  ArabicLetter('ح', 'حاء', 'Ḥāʾ'),
  ArabicLetter('خ', 'خاء', 'Khāʾ'),
  ArabicLetter('د', 'دال', 'Dāl', joins: false),
  ArabicLetter('ذ', 'ذال', 'Dhāl', joins: false),
  ArabicLetter('ر', 'راء', 'Rāʾ', joins: false),
  ArabicLetter('ز', 'زاي', 'Zāy', joins: false),
  ArabicLetter('س', 'سين', 'Sīn'),
  ArabicLetter('ش', 'شين', 'Shīn'),
  ArabicLetter('ص', 'صاد', 'Ṣād'),
  ArabicLetter('ض', 'ضاد', 'Ḍād'),
  ArabicLetter('ط', 'طاء', 'Ṭāʾ'),
  ArabicLetter('ظ', 'ظاء', 'Ẓāʾ'),
  ArabicLetter('ع', 'عين', 'ʿAyn'),
  ArabicLetter('غ', 'غين', 'Ghayn'),
  ArabicLetter('ف', 'فاء', 'Fāʾ'),
  ArabicLetter('ق', 'قاف', 'Qāf'),
  ArabicLetter('ك', 'كاف', 'Kāf'),
  ArabicLetter('ل', 'لام', 'Lām'),
  ArabicLetter('م', 'ميم', 'Mīm'),
  ArabicLetter('ن', 'نون', 'Nūn'),
  ArabicLetter('ه', 'هاء', 'Hāʾ'),
  ArabicLetter('و', 'واو', 'Wāw', joins: false),
  ArabicLetter('ي', 'ياء', 'Yāʾ'),
];

/// Short surahs commonly learned first.
const kidsSurahs = [1, 112, 113, 114, 108, 103, 110, 111, 109, 107, 106, 105];

/// Basic duas for children (ids from assets/content/duas.json).
const kidsDuas = ['before_eating', 'after_eating', 'before_sleep', 'wake_up', 'leaving_home', 'entering_toilet', 'leaving_toilet', 'sneezing', 'q_20_114', 'q_17_24'];
