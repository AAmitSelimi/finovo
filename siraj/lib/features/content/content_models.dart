/// Models for bundled religious content (assets/content). Primary texts are
/// verbatim from upstream sources; editorial texts carry [reviewPending].
library;

/// Picks the best editorial text for [lang]. Editorial texts exist in German
/// and English; other languages fall back to English (then German).
String? pickText(Map<String, dynamic>? m, String lang) {
  if (m == null) return null;
  return (m[lang] ?? (lang == 'de' ? null : m['en']) ?? m['de']) as String?;
}

/// True when [pickText] had to fall back to another language.
bool isFallback(Map<String, dynamic>? m, String lang) => m != null && m[lang] == null;

class HadithText {
  const HadithText({required this.key, required this.collection, required this.number, required this.book, required this.inBook, required this.ar, required this.en});
  final String key;
  final String collection;
  final String number;
  final int book;
  final int inBook;
  final String ar;
  final String en;

  factory HadithText.fromJson(String key, Map<String, dynamic> j) => HadithText(
        key: key,
        collection: j['collection'] as String,
        number: j['number'] as String,
        book: j['book'] as int,
        inBook: j['inBook'] as int,
        ar: j['ar'] as String,
        en: j['en'] as String,
      );
}

/// Display names of hadith collections.
const collectionNames = <String, Map<String, String>>{
  'bukhari': {'de': 'Sahih al-Buchari', 'en': 'Sahih al-Bukhari', 'ar': 'صحيح البخاري', 'tr': 'Sahih-i Buhari', 'sq': 'Sahih Buhari', 'it': 'Sahih al-Bukhari'},
  'muslim': {'de': 'Sahih Muslim', 'en': 'Sahih Muslim', 'ar': 'صحيح مسلم', 'tr': 'Sahih-i Müslim', 'sq': 'Sahih Muslim', 'it': 'Sahih Muslim'},
  'abudawud': {'de': 'Sunan Abi Dawud', 'en': 'Sunan Abi Dawud', 'ar': 'سنن أبي داود', 'tr': 'Sünen-i Ebu Davud', 'sq': 'Sunen Ebu Davud', 'it': 'Sunan Abi Dawud'},
  'tirmidhi': {'de': "Jami' at-Tirmidhi", 'en': "Jami' at-Tirmidhi", 'ar': 'جامع الترمذي', 'tr': 'Sünen-i Tirmizi', 'sq': 'Sunen Tirmidhi', 'it': "Jami' at-Tirmidhi"},
  'nawawi': {'de': '40 Hadithe (an-Nawawi)', 'en': "Forty Hadith (an-Nawawi)", 'ar': 'الأربعون النووية', 'tr': 'Kırk Hadis (Nevevi)', 'sq': '40 hadithet (Neveviu)', 'it': 'Quaranta hadith (an-Nawawi)'},
};

String collectionName(String c, String lang) => collectionNames[c]?[lang] ?? collectionNames[c]?['en'] ?? c;

/// e.g. "Sahih al-Bukhari 6306".
String hadithCitation(String collection, String number, String lang) => '${collectionName(collection, lang)} $number';

enum DuaKind { hadith, quran }

class DuaCategory {
  const DuaCategory(this.id, this.names);
  final String id;
  final Map<String, dynamic> names;
  String name(String lang) => pickText(names, lang) ?? id;
}

class Dua {
  const Dua({required this.id, required this.category, required this.also, required this.kind, this.ref, this.ar, this.ayahs = const [], required this.repeat, this.translit, this.de, this.reviewPending = false});
  final String id;
  final String category;
  final List<String> also;
  final DuaKind kind;
  final String? ref; // hadith key, e.g. bukhari:6306
  final String? ar; // verbatim substring of the hadith (hadith kind)
  final List<(int, int)> ayahs; // quran kind
  final int repeat;
  final String? translit; // editorial (hadith kind)
  final String? de; // editorial German meaning (hadith kind)
  final bool reviewPending;

  bool inCategory(String c) => category == c || also.contains(c);

  factory Dua.fromJson(Map<String, dynamic> j) => Dua(
        id: j['id'] as String,
        category: j['cat'] as String,
        also: [for (final a in (j['also'] as List? ?? const [])) a as String],
        kind: j['kind'] == 'quran' ? DuaKind.quran : DuaKind.hadith,
        ref: j['ref'] as String?,
        ar: j['ar'] as String?,
        ayahs: [for (final a in (j['ayahs'] as List? ?? const [])) ((a as List)[0] as int, a[1] as int)],
        repeat: (j['repeat'] as int?) ?? 1,
        translit: j['translit'] as String?,
        de: j['de'] as String?,
        reviewPending: j['review'] == 'pending',
      );
}

/// Source reference inside lessons: Quran ayah, hadith or dua.
sealed class SourceRef {
  const SourceRef();
  static SourceRef parse(String s) {
    final p = s.split(':');
    return switch (p[0]) {
      'q' => QuranRef(int.parse(p[1]), int.parse(p[2])),
      'h' => HadithRef('${p[1]}:${p[2]}'),
      _ => throw FormatException('bad ref $s'),
    };
  }
}

class QuranRef extends SourceRef {
  const QuranRef(this.surah, this.ayah);
  final int surah;
  final int ayah;
}

class HadithRef extends SourceRef {
  const HadithRef(this.key);
  final String key;
}

class LessonPart {
  const LessonPart({required this.text, required this.refs, this.dua});
  final Map<String, dynamic> text;
  final List<SourceRef> refs;
  final String? dua;

  factory LessonPart.fromJson(Map<String, dynamic> j) => LessonPart(
        // Every language present in the asset (de, en, ar, sq, it, tr).
        text: {for (final e in j.entries) if (e.key.length == 2 && e.value is String) e.key: e.value},
        refs: [for (final r in (j['refs'] as List? ?? const [])) SourceRef.parse(r as String)],
        dua: j['dua'] as String?,
      );
}

class Lesson {
  const Lesson({required this.id, required this.section, required this.icon, required this.title, required this.intro, required this.steps, required this.madhab, required this.reviewPending});
  final String id;
  final String section; // salah | basics | ramadan
  final String icon;
  final Map<String, dynamic> title;
  final LessonPart intro;
  final List<LessonPart> steps;
  final List<LessonPart> madhab;
  final bool reviewPending;

  factory Lesson.fromJson(Map<String, dynamic> j) => Lesson(
        id: j['id'] as String,
        section: j['section'] as String,
        icon: j['icon'] as String,
        title: j['title'] as Map<String, dynamic>,
        intro: LessonPart.fromJson(j['intro'] as Map<String, dynamic>),
        steps: [for (final s in j['steps'] as List) LessonPart.fromJson(s as Map<String, dynamic>)],
        madhab: [for (final s in (j['madhab'] as List? ?? const [])) LessonPart.fromJson(s as Map<String, dynamic>)],
        reviewPending: j['review'] == 'pending',
      );
}

class NawawiHadith {
  const NawawiHadith(this.n, this.ar, this.en);
  final int n;
  final String ar;
  final String en;
}

class Prophet {
  const Prophet(this.id, this.name, this.ar, this.surah, this.ayah);
  final String id;
  final String name;
  final String ar;
  final int surah;
  final int ayah;
}

class ContentLibrary {
  const ContentLibrary({required this.categories, required this.duas, required this.hadith, required this.lessons, required this.nawawi, required this.prophets});
  final List<DuaCategory> categories;
  final List<Dua> duas;
  final Map<String, HadithText> hadith;
  final List<Lesson> lessons;
  final List<NawawiHadith> nawawi;
  final List<Prophet> prophets;

  Dua? dua(String id) {
    for (final d in duas) {
      if (d.id == id) return d;
    }
    return null;
  }

  Lesson? lesson(String id) {
    for (final l in lessons) {
      if (l.id == id) return l;
    }
    return null;
  }

  List<Dua> duasIn(String category) => [for (final d in duas) if (d.inCategory(category)) d];

  static ContentLibrary fromJson({
    required Map<String, dynamic> duas,
    required Map<String, dynamic> hadith,
    required List<dynamic> lessons,
    required List<dynamic> nawawi,
    required List<dynamic> prophets,
  }) =>
      ContentLibrary(
        categories: [for (final c in duas['categories'] as List) DuaCategory(c['id'] as String, c['name'] as Map<String, dynamic>)],
        duas: [for (final d in duas['duas'] as List) Dua.fromJson(d as Map<String, dynamic>)],
        hadith: {for (final e in hadith.entries) e.key: HadithText.fromJson(e.key, e.value as Map<String, dynamic>)},
        lessons: [for (final l in lessons) Lesson.fromJson(l as Map<String, dynamic>)],
        nawawi: [for (final n in nawawi) NawawiHadith(n['n'] as int, n['ar'] as String, n['en'] as String)],
        prophets: [
          for (final p in prophets) Prophet(p['id'] as String, p['name'] as String, p['ar'] as String, (p['ayah'] as List)[0] as int, (p['ayah'] as List)[1] as int),
        ],
      );
}
