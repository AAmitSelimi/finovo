import 'dart:math';

import '../content/content_models.dart';
import '../quran/domain/quran_models.dart';
import 'kids_data.dart';

/// A multiple-choice question generated only from verified data
/// (alphabet, Quran metadata, prophets list) – nothing is invented.
class QuizQuestion {
  const QuizQuestion({required this.kind, required this.prompt, required this.options, required this.answer, this.arabicPrompt = false});
  final QuizKind kind;
  final String prompt;
  final List<String> options;
  final int answer;
  final bool arabicPrompt;
}

enum QuizKind { letterName, ayahCount, prophetArabic }

List<QuizQuestion> generateQuiz({required QuranMeta meta, required List<Prophet> prophets, int count = 10, int? seed}) {
  final rnd = Random(seed);
  final out = <QuizQuestion>[];
  List<String> options(String correct, List<String> pool) {
    final o = <String>{correct};
    final shuffled = [...pool]..shuffle(rnd);
    for (final p in shuffled) {
      if (o.length == 4) break;
      o.add(p);
    }
    return o.toList()..shuffle(rnd);
  }

  for (var i = 0; i < count; i++) {
    final kind = QuizKind.values[i % QuizKind.values.length];
    switch (kind) {
      case QuizKind.letterName:
        final l = arabicAlphabet[rnd.nextInt(arabicAlphabet.length)];
        final o = options(l.name, [for (final x in arabicAlphabet) x.name]);
        out.add(QuizQuestion(kind: kind, prompt: l.char, options: o, answer: o.indexOf(l.name), arabicPrompt: true));
      case QuizKind.ayahCount:
        final n = kidsSurahs[rnd.nextInt(kidsSurahs.length)];
        final s = meta.surah(n);
        final correct = '${s.ayahCount}';
        final o = options(correct, [for (var c = 3; c <= 11; c++) '$c']);
        out.add(QuizQuestion(kind: kind, prompt: s.transliteration, options: o, answer: o.indexOf(correct)));
      case QuizKind.prophetArabic:
        final p = prophets[rnd.nextInt(prophets.length)];
        final o = options(p.name, [for (final x in prophets) x.name]);
        out.add(QuizQuestion(kind: kind, prompt: p.ar, options: o, answer: o.indexOf(p.name), arabicPrompt: true));
    }
  }
  return out;
}
