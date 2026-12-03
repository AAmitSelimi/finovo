import 'dart:math';

import '../quran/domain/quran_models.dart';
import 'morphology.dart';

/// Stable key of a lemma for the learning deck (independent of its index).
String lemmaKey(QuranMorphology m, Lemma l) => '${l.text}|${l.root >= 0 ? m.roots[l.root] : ''}';

/// Looks up a lemma by [lemmaKey].
Lemma? lemmaByKey(QuranMorphology m, String key) {
  final i = key.indexOf('|');
  if (i < 0) return null;
  final text = key.substring(0, i);
  final root = key.substring(i + 1);
  for (final l in m.lemmas) {
    if (l.text == text && (l.root >= 0 ? m.roots[l.root] : '') == root) return l;
  }
  return null;
}

enum WordQuestionKind { root, pos, verse }

/// A question about a Quranic word. Every option is data from the corpus or a
/// verbatim verse translation; nothing is generated.
class WordQuestion {
  const WordQuestion({required this.kind, required this.lemma, required this.options, required this.correct, this.ayah, this.optionAyahs = const []});
  final WordQuestionKind kind;
  final Lemma lemma;

  /// root: spaced roots; pos: 'N'/'V'; verse: translations.
  final List<String> options;
  final int correct;

  /// A verse in which the word occurs (shown with the answer).
  final AyahRef? ayah;
  final List<AyahRef> optionAyahs;
}

List<WordQuestion> buildWordQuiz({
  required QuranMorphology morph,
  required List<int> pool,
  List<List<String>>? translation,
  int count = 10,
  Random? random,
}) {
  final rnd = random ?? Random();
  if (pool.isEmpty) return const [];
  final order = [...pool]..shuffle(rnd);
  final allRoots = {for (final l in morph.studyLemmas.take(600)) l.root}.toList();

  WordQuestion? rootQ(Lemma l) {
    if (l.root < 0) return null;
    final letters = morph.roots[l.root].split('').toSet();
    final cands = [...allRoots]..shuffle(rnd);
    // Prefer roots sharing letters: harder to tell apart.
    cands.sort((a, b) => morph.roots[b].split('').where(letters.contains).length.compareTo(morph.roots[a].split('').where(letters.contains).length));
    final d = <int>[];
    for (final r in cands) {
      if (d.length == 3) break;
      if (r != l.root && !d.contains(r)) d.add(r);
    }
    if (d.length < 3) return null;
    final opts = [l.root, ...d]..shuffle(rnd);
    return WordQuestion(
      kind: WordQuestionKind.root,
      lemma: l,
      options: [for (final r in opts) spacedRoot(morph.roots[r])],
      correct: opts.indexOf(l.root),
      ayah: morph.ayahsOfLemma(l.id).first,
    );
  }

  WordQuestion? posQ(Lemma l) {
    if (l.pos != 'N' && l.pos != 'V') return null;
    return WordQuestion(kind: WordQuestionKind.pos, lemma: l, options: const ['N', 'V'], correct: l.pos == 'N' ? 0 : 1, ayah: morph.ayahsOfLemma(l.id).first);
  }

  WordQuestion? verseQ(Lemma l) {
    final tr = translation;
    if (tr == null) return null;
    String text(AyahRef a) => tr[a.surah - 1][a.ayah - 1];
    final occ = morph.ayahsOfLemma(l.id).where((a) => text(a).length <= 260).toList();
    if (occ.isEmpty) return null;
    final answer = occ[rnd.nextInt(occ.length)];
    final has = morph.ayahsOfLemma(l.id).toSet();
    final d = <AyahRef>[];
    var guard = 0;
    while (d.length < 3 && guard++ < 200) {
      final s = rnd.nextInt(114) + 1;
      final a = AyahRef(s, rnd.nextInt(tr[s - 1].length) + 1);
      if (has.contains(a) || d.contains(a) || text(a).length > 260 || text(a) == text(answer)) continue;
      d.add(a);
    }
    if (d.length < 3) return null;
    final refs = [answer, ...d]..shuffle(rnd);
    return WordQuestion(
      kind: WordQuestionKind.verse,
      lemma: l,
      options: [for (final r in refs) text(r)],
      correct: refs.indexOf(answer),
      ayah: answer,
      optionAyahs: refs,
    );
  }

  final makers = [rootQ, verseQ, posQ];
  final out = <WordQuestion>[];
  for (final (k, id) in order.indexed) {
    if (out.length >= count) break;
    final l = morph.lemmas[id];
    for (var t = 0; t < makers.length; t++) {
      final q = makers[(k + t) % makers.length](l);
      if (q != null) {
        out.add(q);
        break;
      }
    }
  }
  return out;
}
