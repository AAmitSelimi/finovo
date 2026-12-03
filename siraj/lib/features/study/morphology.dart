import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';

/// A dictionary form (lemma) of the Quranic Arabic Corpus.
/// [id] is also its frequency rank (0 = most frequent).
class Lemma {
  const Lemma(this.id, this.text, this.root, this.pos);
  final int id;
  final String text;

  /// Index into [QuranMorphology.roots], or -1 when the corpus gives none.
  final int root;

  /// 'N' (noun), 'V' (verb) or 'P' (particle).
  final String pos;
}

/// One word of a verse: its lemma and the corpus tags of its stem.
typedef WordTag = ({int lemma, int feat});

/// Word-level lemmas, roots and grammar for the whole Quran, exactly as
/// annotated by the Quranic Arabic Corpus (see SOURCES.json "morphology").
/// It contains no meanings; meanings are only shown via the verified verse
/// translations.
class QuranMorphology {
  QuranMorphology._(this.roots, this.lemmas, this.feats, this.words);

  final List<String> roots;
  final List<Lemma> lemmas;
  final List<String> feats;

  /// words[surah-1][ayah-1] = the words in order.
  final List<List<List<WordTag>>> words;

  static QuranMorphology parse(String raw) {
    final j = jsonDecode(raw) as Map<String, dynamic>;
    final lemmas = [
      for (final (i, l) in (j['lemmas'] as List).indexed) Lemma(i, (l as List)[0] as String, l[1] as int, l[2] as String),
    ];
    final words = [
      for (final s in j['words'] as List)
        [
          for (final a in s as List)
            [
              for (final w in (a as String).split(' '))
                (lemma: int.parse(w.substring(0, w.indexOf('.'))), feat: int.parse(w.substring(w.indexOf('.') + 1))),
            ],
        ],
    ];
    return QuranMorphology._(
      [for (final r in j['roots'] as List) r as String],
      lemmas,
      [for (final f in j['feats'] as List) f as String],
      words,
    );
  }

  List<WordTag> ayahWords(AyahRef a) => words[a.surah - 1][a.ayah - 1];

  late final List<int> lemmaCount = () {
    final c = List.filled(lemmas.length, 0);
    for (final s in words) {
      for (final a in s) {
        for (final w in a) {
          c[w.lemma]++;
        }
      }
    }
    return c;
  }();

  late final List<List<AyahRef>> _lemmaAyahs = () {
    final out = List.generate(lemmas.length, (_) => <AyahRef>[]);
    for (final (si, s) in words.indexed) {
      for (final (ai, a) in s.indexed) {
        final seen = <int>{};
        for (final w in a) {
          if (seen.add(w.lemma)) out[w.lemma].add(AyahRef(si + 1, ai + 1));
        }
      }
    }
    return out;
  }();

  /// Verses containing [lemma], in Mushaf order.
  List<AyahRef> ayahsOfLemma(int lemma) => _lemmaAyahs[lemma];

  late final Map<int, List<int>> _rootLemmas = () {
    final m = <int, List<int>>{};
    for (final l in lemmas) {
      if (l.root >= 0) (m[l.root] ??= []).add(l.id);
    }
    return m;
  }();

  /// Lemmas of a root, most frequent first.
  List<int> lemmasOfRoot(int root) => _rootLemmas[root] ?? const [];

  /// Verses containing any lemma of [root], in Mushaf order.
  List<AyahRef> ayahsOfRoot(int root) {
    final set = <AyahRef>{for (final l in lemmasOfRoot(root)) ...ayahsOfLemma(l)};
    return set.toList()..sort();
  }

  int rootIndex(String root) => roots.indexOf(root);

  /// Word positions (0-based) of [lemma] in a verse.
  List<int> positionsIn(AyahRef a, int lemma) => [
        for (final (i, w) in ayahWords(a).indexed)
          if (w.lemma == lemma) i,
      ];

  /// Content words worth learning: nouns and verbs that have a root.
  /// Ordered by frequency.
  late final List<Lemma> studyLemmas = [for (final l in lemmas) if (l.root >= 0 && l.pos != 'P') l];
}

final quranMorphologyProvider = FutureProvider<QuranMorphology>((ref) async {
  final raw = await ref.watch(quranRepositoryProvider).morphologyJson();
  return ref.read(quranRepositoryProvider).decode(QuranMorphology.parse, raw);
});

/// Root letters spaced for reading: "صبر" -> "ص ب ر".
String spacedRoot(String root) => root.split('').join(' ');

/// Grammatical terms used in the corpus tags (only those the app explains).
enum GrammarTerm {
  noun, verb, particle, properNoun, adjective, activeParticiple, passiveParticiple, verbalNoun,
  pronoun, demonstrative, relative, timeAdverb, placeAdverb, interrogative,
  perfect, imperfect, imperative, passive,
  person1, person2, person3, masculine, feminine, singular, dual, plural,
  nominative, accusative, genitive, definite, indefinite,
  preposition, conjunction, negation,
}

/// Parsed corpus tags of one word.
class WordGrammar {
  const WordGrammar(this.terms, this.verbForm);
  final List<GrammarTerm> terms;

  /// Verb form (1 = I … 12), from the "VF:n" tag.
  final int? verbForm;
}

const _romans = ['I', 'II', 'III', 'IV', 'V', 'VI', 'VII', 'VIII', 'IX', 'X', 'XI', 'XII'];
String romanForm(int n) => n >= 1 && n <= _romans.length ? _romans[n - 1] : '$n';

WordGrammar parseGrammar(String feat) {
  final parts = feat.split('|');
  final terms = <GrammarTerm>[];
  int? form;
  final pos = parts.first;
  const sub = {
    'PN': GrammarTerm.properNoun, 'ADJ': GrammarTerm.adjective, 'ACT_PCPL': GrammarTerm.activeParticiple,
    'PASS_PCPL': GrammarTerm.passiveParticiple, 'VN': GrammarTerm.verbalNoun, 'PRON': GrammarTerm.pronoun,
    'DEM': GrammarTerm.demonstrative, 'REL': GrammarTerm.relative, 'T': GrammarTerm.timeAdverb,
    'LOC': GrammarTerm.placeAdverb, 'INTG': GrammarTerm.interrogative,
    'PERF': GrammarTerm.perfect, 'IMPF': GrammarTerm.imperfect, 'IMPV': GrammarTerm.imperative, 'PASS': GrammarTerm.passive,
    'NOM': GrammarTerm.nominative, 'ACC': GrammarTerm.accusative, 'GEN': GrammarTerm.genitive,
    'DET': GrammarTerm.definite, 'INDEF': GrammarTerm.indefinite,
  };
  const particles = {'P': GrammarTerm.preposition, 'CONJ': GrammarTerm.conjunction, 'NEG': GrammarTerm.negation};
  terms.add(switch (pos) { 'V' => GrammarTerm.verb, 'P' => GrammarTerm.particle, _ => GrammarTerm.noun });
  final png = RegExp(r'^([123])?([MF])?([SDP])?$');
  for (final p in parts.skip(1)) {
    if (p.startsWith('VF:')) {
      form = int.tryParse(p.substring(3));
      continue;
    }
    if (pos == 'P') {
      if (particles[p] case final t?) terms.add(t);
      continue;
    }
    if (sub[p] case final t?) {
      // Case and definiteness only make sense for nouns.
      if (pos == 'V' && (t == GrammarTerm.accusative || t == GrammarTerm.nominative)) continue;
      terms.add(t);
      continue;
    }
    final m = png.firstMatch(p);
    if (m != null && p.isNotEmpty) {
      if (m[1] != null) terms.add(const [GrammarTerm.person1, GrammarTerm.person2, GrammarTerm.person3][int.parse(m[1]!) - 1]);
      if (m[2] != null) terms.add(m[2] == 'M' ? GrammarTerm.masculine : GrammarTerm.feminine);
      if (m[3] != null) terms.add(switch (m[3]) { 'S' => GrammarTerm.singular, 'D' => GrammarTerm.dual, _ => GrammarTerm.plural });
    }
  }
  return WordGrammar(terms.toSet().toList(), form);
}
