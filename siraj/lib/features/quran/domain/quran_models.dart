/// Quran structural models. The verse text itself lives only in the bundled,
/// checksummed assets (assets/quran) and is never modified by the app.
class SurahInfo {
  const SurahInfo({
    required this.number,
    required this.nameArabic,
    required this.transliteration,
    required this.meaningEn,
    required this.meaningTr,
    required this.revelation,
    required this.ayahCount,
  });

  final int number;
  final String nameArabic;
  final String transliteration;
  final String meaningEn;
  final String meaningTr;
  final String revelation; // 'meccan' | 'medinan'
  final int ayahCount;

  bool get hasBismillahHeader => number != 1 && number != 9;
}

class AyahRef implements Comparable<AyahRef> {
  const AyahRef(this.surah, this.ayah);
  final int surah;
  final int ayah;

  String get key => '$surah:$ayah';

  static AyahRef? parse(String s) {
    final parts = s.split(':');
    if (parts.length != 2) return null;
    final a = int.tryParse(parts[0]);
    final b = int.tryParse(parts[1]);
    if (a == null || b == null) return null;
    return AyahRef(a, b);
  }

  @override
  int compareTo(AyahRef o) => surah != o.surah ? surah - o.surah : ayah - o.ayah;

  @override
  bool operator ==(Object other) => other is AyahRef && other.surah == surah && other.ayah == ayah;

  @override
  int get hashCode => Object.hash(surah, ayah);

  @override
  String toString() => key;
}

class QuranMeta {
  QuranMeta({
    required this.surahs,
    required this.juzStarts,
    required this.pageStarts,
    required this.sajdas,
  }) : _offsets = _prefix(surahs);

  static const totalAyahs = 6236;
  static const totalPages = 604;
  static const totalJuz = 30;

  final List<SurahInfo> surahs;
  final List<AyahRef> juzStarts;
  final List<AyahRef> pageStarts;
  final Set<AyahRef> sajdas;
  final List<int> _offsets;

  static List<int> _prefix(List<SurahInfo> s) {
    final out = <int>[0];
    for (final x in s) {
      out.add(out.last + x.ayahCount);
    }
    return out;
  }

  SurahInfo surah(int n) => surahs[n - 1];

  bool isValid(AyahRef r) =>
      r.surah >= 1 && r.surah <= 114 && r.ayah >= 1 && r.ayah <= surahs[r.surah - 1].ayahCount;

  /// 0-based position of the ayah within the whole mushaf.
  int globalIndex(AyahRef r) => _offsets[r.surah - 1] + r.ayah - 1;

  int _lastStartAtOrBefore(List<AyahRef> starts, AyahRef r) {
    final g = globalIndex(r);
    var lo = 0, hi = starts.length - 1;
    while (lo < hi) {
      final mid = (lo + hi + 1) >> 1;
      if (globalIndex(starts[mid]) <= g) {
        lo = mid;
      } else {
        hi = mid - 1;
      }
    }
    return lo + 1;
  }

  /// Mushaf page (1–604, Madani layout) containing [r].
  int pageOf(AyahRef r) => _lastStartAtOrBefore(pageStarts, r);

  /// Juz (1–30) containing [r].
  int juzOf(AyahRef r) => _lastStartAtOrBefore(juzStarts, r);

  static QuranMeta fromJson(Map<String, dynamic> j) {
    AyahRef ref(List e) => AyahRef(e[0] as int, e[1] as int);
    return QuranMeta(
      surahs: [
        for (final s in j['surahs'] as List)
          SurahInfo(
            number: s['n'] as int,
            nameArabic: s['ar'] as String,
            transliteration: s['tl'] as String,
            meaningEn: s['en'] as String,
            meaningTr: s['tr'] as String,
            revelation: s['rev'] as String,
            ayahCount: s['count'] as int,
          ),
      ],
      juzStarts: [for (final e in j['juz'] as List) ref(e as List)],
      pageStarts: [for (final e in j['pages'] as List) ref(e as List)],
      sajdas: {for (final e in j['sajdas'] as List) ref(e as List)},
    );
  }
}

/// Well-known verses used for "Ayat des Tages". Only references are stored
/// here; the text always comes from the verified asset. The list favours short,
/// self-contained verses so the full verse fits the home card without cutting it.
const ayahOfTheDayRefs = [
  AyahRef(94, 6), AyahRef(13, 28), AyahRef(2, 152), AyahRef(3, 139), AyahRef(2, 153),
  AyahRef(29, 69), AyahRef(93, 5), AyahRef(94, 5), AyahRef(55, 13), AyahRef(112, 1),
  AyahRef(20, 25), AyahRef(33, 41), AyahRef(16, 128), AyahRef(11, 115), AyahRef(51, 56),
  AyahRef(2, 45), AyahRef(2, 156), AyahRef(42, 19), AyahRef(17, 24), AyahRef(94, 8),
];

AyahRef ayahOfTheDay(DateTime day) {
  final days = DateTime.utc(day.year, day.month, day.day).millisecondsSinceEpoch ~/ 86400000;
  return ayahOfTheDayRefs[days % ayahOfTheDayRefs.length];
}

/// Languages that have a bundled translation.
const quranTranslationLanguages = ['de', 'sq', 'en', 'it', 'tr'];
