import 'dart:math';

import '../content/content_models.dart';

/// What a search hit points to. SIRAJ AI only ever returns these verbatim
/// documents with their citations – it never generates religious text.
enum DocKind { lesson, dua, hadith, nawawi, ayah }

class KnowledgeDoc {
  const KnowledgeDoc({required this.kind, required this.id, required this.title, required this.text, this.lessonId, this.surah, this.ayah});
  final DocKind kind;
  final String id;
  final String title;
  final String text;
  final String? lessonId;
  final int? surah;
  final int? ayah;
}

class Hit {
  const Hit(this.doc, this.score);
  final KnowledgeDoc doc;
  final double score;
}

class Answer {
  const Answer({required this.query, required this.knowledge, required this.ayahs, required this.differences});
  final String query;
  final List<Hit> knowledge; // lessons, duas, hadith
  final List<Hit> ayahs;
  final List<String> differences; // madhab notes of matched lessons

  bool get isEmpty => knowledge.isEmpty && ayahs.isEmpty;
}

final _diacritics = RegExp(r'[̀-ًͯ-ْٰʿʾʼ]');
const _fold = {'ä': 'a', 'ö': 'o', 'ü': 'u', 'ß': 'ss', 'ā': 'a', 'ī': 'i', 'ū': 'u', 'ḥ': 'h', 'ṣ': 's', 'ḍ': 'd', 'ṭ': 't', 'ẓ': 'z', 'ç': 'c', 'ş': 's', 'ğ': 'g', 'ı': 'i', 'ë': 'e', 'è': 'e', 'é': 'e', 'à': 'a', 'ò': 'o', 'ù': 'u', 'ì': 'i'};

/// Very small stop-word lists so questions like "Was ist Wudu?" focus on "wudu".
const _stop = {
  'der', 'die', 'das', 'und', 'oder', 'ist', 'sind', 'was', 'wie', 'wer', 'wo', 'wann', 'warum', 'ein', 'eine', 'einen', 'zu', 'im', 'in', 'am', 'an', 'auf', 'mit', 'von', 'fur', 'ich', 'du', 'man', 'es', 'den', 'dem', 'des', 'nicht', 'soll', 'muss', 'kann', 'darf', 'bei', 'nach', 'vor', 'uber', 'mein', 'meine', 'mache', 'machen', 'macht', 'tun', 'tue', 'gibt', 'viel', 'viele', 'richtig', 'genau', 'bitte', 'erklar', 'erklare',
  'the', 'a', 'and', 'or', 'is', 'are', 'what', 'how', 'who', 'when', 'why', 'to', 'of', 'on', 'for', 'with', 'do', 'does', 'i', 'you', 'my', 'can', 'should', 'be', 'it', 'this', 'that', 'make', 'much', 'many', 'please', 'explain', 'correctly',
  'nasil', 'bir', 've', 'mi', 'nedir', 'cfare', 'si', 'eshte', 'dhe', 'che', 'cosa', 'come', 'il', 'la', 'di',
};

List<String> tokenize(String s) {
  var x = s.toLowerCase().replaceAll(_diacritics, '');
  final b = StringBuffer();
  for (final r in x.runes) {
    final ch = String.fromCharCode(r);
    b.write(_fold[ch] ?? ch);
  }
  x = b.toString().replaceAll(RegExp(r'[^a-z0-9؀-ۿ]+'), ' ');
  return [for (final w in x.split(' ')) if (w.length > 1 && !_stop.contains(w)) w];
}

class KnowledgeIndex {
  KnowledgeIndex(this.docs) {
    for (final (i, d) in docs.indexed) {
      final toks = tokenize('${d.title} ${d.title} ${d.text}');
      _len.add(toks.length);
      final tf = <String, int>{};
      for (final t in toks) {
        tf[t] = (tf[t] ?? 0) + 1;
      }
      _tf.add(tf);
      for (final t in tf.keys) {
        (_postings[t] ??= []).add(i);
      }
    }
    _avg = _len.isEmpty ? 1 : _len.reduce((a, b) => a + b) / _len.length;
  }

  final List<KnowledgeDoc> docs;
  final _tf = <Map<String, int>>[];
  final _len = <int>[];
  final _postings = <String, List<int>>{};
  late final double _avg;

  /// BM25 with prefix expansion for terms of 4+ characters.
  ///
  /// [minCoverage] (0–1) is the share of the query's information (IDF mass)
  /// a document must match. Words the library does not contain at all count
  /// with maximal weight, so "Bitcoin-Kurs morgen" does not match a morning
  /// dua just because of "morgen": SIRAJ AI then says it has no source.
  List<Hit> search(String query, {int limit = 5, Set<DocKind>? kinds, double minScore = 1.5, double minCoverage = 0}) {
    final q = tokenize(query);
    if (q.isEmpty) return const [];
    final scores = <int, double>{};
    final matched = <int, double>{};
    final n = docs.length;
    final maxIdf = log(1 + (n + 0.5) / 0.5);
    var total = 0.0;
    for (final term in q) {
      final terms = term.length >= 4 ? _postings.keys.where((k) => k.startsWith(term)) : [term].where(_postings.containsKey);
      var termIdf = 0.0;
      final docsWithTerm = <int>{};
      for (final k in terms) {
        final post = _postings[k]!;
        final idf = log(1 + (n - post.length + 0.5) / (post.length + 0.5));
        termIdf = max(termIdf, idf);
        final exact = k == term ? 1.0 : 0.7;
        for (final i in post) {
          if (kinds != null && !kinds.contains(docs[i].kind)) continue;
          final f = _tf[i][k]!;
          final s = idf * (f * 2.2) / (f + 1.2 * (0.25 + 0.75 * _len[i] / _avg));
          scores[i] = (scores[i] ?? 0) + s * exact;
          docsWithTerm.add(i);
        }
      }
      final w = termIdf == 0 ? maxIdf : termIdf;
      total += w;
      for (final i in docsWithTerm) {
        matched[i] = (matched[i] ?? 0) + w;
      }
    }
    final hits = [
      for (final e in scores.entries)
        if (e.value >= minScore && (matched[e.key] ?? 0) / total >= minCoverage) Hit(docs[e.key], e.value),
    ]..sort((a, b) => b.score.compareTo(a.score));
    return hits.take(limit).toList();
  }
}

/// Builds the documents of the approved knowledge base for [lang].
List<KnowledgeDoc> buildDocs({required ContentLibrary lib, required String lang, List<List<String>>? translation, List<String>? surahNames}) {
  final docs = <KnowledgeDoc>[];
  for (final l in lib.lessons) {
    final parts = [l.intro, ...l.steps, ...l.madhab];
    docs.add(KnowledgeDoc(
      kind: DocKind.lesson,
      id: l.id,
      lessonId: l.id,
      title: pickText(l.title, lang) ?? l.id,
      text: [for (final p in parts) pickText(p.text, lang) ?? ''].join(' '),
    ));
  }
  for (final d in lib.duas) {
    if (d.kind != DuaKind.hadith) continue;
    final cat = lib.categories.where((c) => d.inCategory(c.id)).map((c) => c.name(lang)).join(' ');
    final h = lib.hadith[d.ref];
    docs.add(KnowledgeDoc(kind: DocKind.dua, id: d.id, title: '$cat · Dua', text: '${d.de ?? ''} ${d.translit ?? ''} ${h?.en ?? ''}'));
  }
  for (final h in lib.hadith.values) {
    docs.add(KnowledgeDoc(kind: DocKind.hadith, id: h.key, title: hadithCitation(h.collection, h.number, lang), text: h.en));
  }
  for (final h in lib.nawawi) {
    docs.add(KnowledgeDoc(kind: DocKind.nawawi, id: 'nawawi:${h.n}', title: hadithCitation('nawawi', '${h.n}', lang), text: h.en));
  }
  if (translation != null) {
    for (var s = 0; s < translation.length; s++) {
      for (var a = 0; a < translation[s].length; a++) {
        docs.add(KnowledgeDoc(
          kind: DocKind.ayah,
          id: '${s + 1}:${a + 1}',
          title: '${surahNames != null ? surahNames[s] : 'Quran'} ${s + 1}:${a + 1}',
          text: translation[s][a],
          surah: s + 1,
          ayah: a + 1,
        ));
      }
    }
  }
  return docs;
}

Answer answer(KnowledgeIndex index, ContentLibrary lib, String query) {
  final knowledge = index.search(query, limit: 4, kinds: {DocKind.lesson, DocKind.dua, DocKind.hadith, DocKind.nawawi}, minScore: 2.5, minCoverage: 0.5);
  final ayahs = index.search(query, limit: 3, kinds: {DocKind.ayah}, minScore: 4.0, minCoverage: 0.7);
  final diffs = <String>[];
  for (final h in knowledge) {
    if (h.doc.kind == DocKind.lesson) {
      final l = lib.lesson(h.doc.lessonId!);
      if (l != null && l.madhab.isNotEmpty) diffs.add(l.id);
    }
  }
  return Answer(query: query, knowledge: knowledge, ayahs: ayahs, differences: diffs);
}
