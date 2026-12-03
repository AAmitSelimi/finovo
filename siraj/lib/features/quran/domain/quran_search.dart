import 'quran_models.dart';

enum SearchField { arabic, translation, transliteration }

class SearchHit {
  const SearchHit(this.ref, this.field);
  final AyahRef ref;
  final SearchField field;
}

final _arMarks = RegExp('[ؐ-ًؚ-ٰٟۖ-ۭـ]');

/// Normalises Arabic for search: removes harakat, Quranic annotation marks
/// and tatweel; unifies alif/ya/ta-marbuta forms. Search only – the
/// displayed text is never altered.
String normalizeArabic(String s) => s
    .replaceAll(_arMarks, '')
    .replaceAll(RegExp('[ٱأإآ]'), 'ا')
    .replaceAll('ى', 'ي')
    .replaceAll('ة', 'ه');

const _latinFold = {'ā': 'a', 'ī': 'i', 'ū': 'u', 'ḥ': 'h', 'ṣ': 's', 'ḍ': 'd', 'ṭ': 't', 'ẓ': 'z', 'ʿ': '', 'ʾ': '', '‘': '', '’': '', "'": '', 'ä': 'a', 'ö': 'o', 'ü': 'u', 'ß': 'ss', 'ç': 'c', 'ş': 's', 'ğ': 'g', 'ı': 'i', 'ë': 'e', 'è': 'e', 'é': 'e', 'à': 'a', 'ò': 'o', 'ù': 'u', 'ì': 'i', 'â': 'a', 'î': 'i', 'û': 'u'};

String normalizeLatin(String s) {
  final b = StringBuffer();
  for (final r in s.toLowerCase().runes) {
    final ch = String.fromCharCode(r);
    b.write(_latinFold[ch] ?? ch);
  }
  return b.toString();
}

/// Parses "2:255" / "2 255" into a valid reference.
AyahRef? parseReference(String q, QuranMeta meta) {
  final m = RegExp(r'^\s*(\d{1,3})\s*[:.\s]\s*(\d{1,3})\s*$').firstMatch(q);
  if (m == null) return null;
  final r = AyahRef(int.parse(m.group(1)!), int.parse(m.group(2)!));
  return meta.isValid(r) ? r : null;
}

/// Full-text search over Arabic, translation and transliteration.
List<SearchHit> searchQuran(
  String query, {
  required List<List<String>> arabic,
  List<List<String>>? translation,
  List<List<String>>? transliteration,
  int limit = 200,
}) {
  final q = query.trim();
  if (q.length < 3) return const [];
  final isArabic = RegExp('[؀-ۿ]').hasMatch(q);
  final hits = <SearchHit>[];
  final na = isArabic ? normalizeArabic(q) : null;
  final nl = isArabic ? null : normalizeLatin(q);
  for (var s = 0; s < arabic.length && hits.length < limit; s++) {
    for (var a = 0; a < arabic[s].length && hits.length < limit; a++) {
      final ref = AyahRef(s + 1, a + 1);
      if (isArabic) {
        if (normalizeArabic(arabic[s][a]).contains(na!)) hits.add(SearchHit(ref, SearchField.arabic));
      } else if (translation != null && normalizeLatin(translation[s][a]).contains(nl!)) {
        hits.add(SearchHit(ref, SearchField.translation));
      } else if (transliteration != null && normalizeLatin(transliteration[s][a]).contains(nl!)) {
        hits.add(SearchHit(ref, SearchField.transliteration));
      }
    }
  }
  return hits;
}
