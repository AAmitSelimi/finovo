import 'dart:math';

import '../quran/domain/quran_models.dart';
import '../quran/tools/similar_ayahs.dart';
import 'hifz_state.dart';

enum HifzQuestionKind { nextAyah, whichSurah, missingWord, verseStart, verseEnd, order }

/// One memorisation test question. All texts are verbatim verses (or single
/// verbatim words) from the verified Quran asset; nothing is generated.
class HifzQuestion {
  const HifzQuestion({
    required this.kind,
    required this.ayah,
    required this.options,
    required this.correct,
    this.blankIndex,
    this.optionRefs = const [],
    this.prompt,
  });

  /// verseStart / verseEnd: the verbatim words shown as the prompt (the end
  /// or the beginning of [ayah]).
  final String? prompt;

  final HifzQuestionKind kind;

  /// The ayah shown as the prompt.
  final AyahRef ayah;

  /// Answer options: verse texts (nextAyah), surah numbers as strings
  /// (whichSurah), single words (missingWord), the first/last words of verses
  /// (verseStart/verseEnd) or, for [HifzQuestionKind.order], consecutive
  /// verses in shuffled order (correct == -1; the order is in [optionRefs]).
  final List<String> options;
  final int correct;

  /// For missingWord: index of the hidden word in the prompt ayah.
  final int? blankIndex;

  /// For nextAyah: the reference behind each option (to show after answering).
  final List<AyahRef> optionRefs;
}

/// Builds up to [count] questions from the user's own memorisation ranges.
/// [similar] supplies near-identical verses as the hardest distractors.
List<HifzQuestion> buildHifzQuiz({
  required List<List<String>> arabic,
  required QuranMeta meta,
  required List<HifzRange> ranges,
  Map<String, List<AyahRef>> similar = const {},
  int count = 10,
  Random? random,
  List<HifzQuestionKind> kinds = const [HifzQuestionKind.nextAyah, HifzQuestionKind.whichSurah, HifzQuestionKind.missingWord],
}) {
  final rnd = random ?? Random();
  final pool = <AyahRef>{for (final r in ranges) ...r.ayahs.where(meta.isValid)}.toList();
  if (pool.isEmpty) return const [];
  String text(AyahRef r) => arabic[r.surah - 1][r.ayah - 1];
  int words(AyahRef r) => text(r).split(' ').length;

  HifzQuestion? nextAyah(AyahRef a) {
    final info = meta.surah(a.surah);
    if (a.ayah >= info.ayahCount) return null;
    final answer = AyahRef(a.surah, a.ayah + 1);
    if (words(answer) > 24) return null;
    final cands = <AyahRef>[
      ...?similar[answer.key]?.where((x) => x != answer && words(x) <= 24),
      ...(List.generate(info.ayahCount, (i) => AyahRef(a.surah, i + 1))..shuffle(rnd)).where((x) => x != answer && x != a && words(x) <= 24),
    ];
    final distractors = <AyahRef>[];
    for (final c in cands) {
      if (distractors.length == 3) break;
      if (!distractors.contains(c) && text(c) != text(answer)) distractors.add(c);
    }
    if (distractors.length < 3) return null;
    final refs = [answer, ...distractors]..shuffle(rnd);
    return HifzQuestion(
      kind: HifzQuestionKind.nextAyah,
      ayah: a,
      options: [for (final r in refs) text(r)],
      optionRefs: refs,
      correct: refs.indexOf(answer),
    );
  }

  HifzQuestion? whichSurah(AyahRef a) {
    final surahs = <int>{
      ...?similar[a.key]?.map((x) => x.surah),
      ...ranges.map((r) => r.surah),
    }..remove(a.surah);
    final rest = List.generate(114, (i) => i + 1)..shuffle(rnd);
    final picked = <int>[...surahs.take(3)];
    for (final s in rest) {
      if (picked.length == 3) break;
      if (s != a.surah && !picked.contains(s)) picked.add(s);
    }
    final opts = [a.surah, ...picked]..shuffle(rnd);
    return HifzQuestion(kind: HifzQuestionKind.whichSurah, ayah: a, options: [for (final s in opts) '$s'], correct: opts.indexOf(a.surah));
  }

  HifzQuestion? missingWord(AyahRef a) {
    final w = text(a).split(' ');
    if (w.length < 3) return null;
    final idx = [for (var i = 0; i < w.length; i++) if (normalizeArabicWord(w[i]).length >= 3) i];
    if (idx.isEmpty) return null;
    final blank = idx[rnd.nextInt(idx.length)];
    final answer = w[blank];
    final seen = {normalizeArabicWord(answer)};
    final distractors = <String>[];
    final others = [for (final r in pool) ...text(r).split(' ')]..shuffle(rnd);
    for (final o in others) {
      if (distractors.length == 3) break;
      final n = normalizeArabicWord(o);
      if (n.length >= 3 && seen.add(n)) distractors.add(o);
    }
    if (distractors.length < 3) return null;
    final opts = [answer, ...distractors]..shuffle(rnd);
    return HifzQuestion(kind: HifzQuestionKind.missingWord, ayah: a, options: opts, correct: opts.indexOf(answer), blankIndex: blank);
  }

  // First/last words: about a third of the verse, 2 to 5 words.
  int part(int n) => (n / 3).round().clamp(2, 5);
  String head(AyahRef r) {
    final w = text(r).split(' ');
    return w.take(part(w.length)).join(' ');
  }

  String tail(AyahRef r) {
    final w = text(r).split(' ');
    return w.skip(w.length - part(w.length)).join(' ');
  }

  HifzQuestion? startOrEnd(AyahRef a, bool askStart) {
    if (text(a).split(' ').length < 5) return null;
    final answer = askStart ? head(a) : tail(a);
    final cands = <AyahRef>[
      ...?similar[a.key],
      ...([...pool]..shuffle(rnd)),
      ...(List.generate(meta.surah(a.surah).ayahCount, (i) => AyahRef(a.surah, i + 1))..shuffle(rnd)),
    ];
    final seen = {answer};
    final refs = <AyahRef>[];
    for (final c in cands) {
      if (refs.length == 3) break;
      if (c == a || !meta.isValid(c) || text(c).split(' ').length < 5) continue;
      if (seen.add(askStart ? head(c) : tail(c))) refs.add(c);
    }
    if (refs.length < 3) return null;
    final all = [a, ...refs]..shuffle(rnd);
    return HifzQuestion(
      kind: askStart ? HifzQuestionKind.verseStart : HifzQuestionKind.verseEnd,
      ayah: a,
      prompt: askStart ? tail(a) : head(a),
      options: [for (final r in all) askStart ? head(r) : tail(r)],
      optionRefs: all,
      correct: all.indexOf(a),
    );
  }

  HifzQuestion? order(AyahRef a) {
    final refs = [for (var i = 0; i < 4; i++) AyahRef(a.surah, a.ayah + i)];
    if (!refs.every((r) => meta.isValid(r) && pool.contains(r) && text(r).split(' ').length <= 30)) return null;
    final shuffled = [...refs];
    while (shuffled.indexed.every((e) => e.$2 == refs[e.$1])) {
      shuffled.shuffle(rnd);
    }
    return HifzQuestion(kind: HifzQuestionKind.order, ayah: a, options: [for (final r in shuffled) text(r)], optionRefs: shuffled, correct: -1);
  }

  final all = <HifzQuestionKind, HifzQuestion? Function(AyahRef)>{
    HifzQuestionKind.nextAyah: nextAyah,
    HifzQuestionKind.whichSurah: whichSurah,
    HifzQuestionKind.missingWord: missingWord,
    HifzQuestionKind.verseStart: (a) => startOrEnd(a, true),
    HifzQuestionKind.verseEnd: (a) => startOrEnd(a, false),
    HifzQuestionKind.order: order,
  };
  final out = <HifzQuestion>[];
  final order0 = [...pool]..shuffle(rnd);
  var k = 0;
  for (final a in order0) {
    if (out.length >= count) break;
    final makers = [for (final kind in kinds) all[kind]!];
    for (var t = 0; t < makers.length; t++) {
      final q = makers[(k + t) % makers.length](a);
      if (q != null) {
        out.add(q);
        break;
      }
    }
    k++;
  }
  return out;
}
