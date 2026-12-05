import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' show NumberFormat;
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../hifz/hifz_state.dart';
import '../study/morphology.dart';
import '../study/study_state.dart';
import '../study/study_widgets.dart';
import '../study/word_quiz.dart';
import 'pro_screen.dart';

/// Wortschatz-Abdeckung: which share of all word occurrences in the Quran
/// belongs to the words in the user's word deck. Counted from the Quranic
/// Arabic Corpus annotation; one occurrence = one annotated word.

class Coverage {
  const Coverage({required this.total, required this.contentTotal, required this.learning, required this.strong});

  /// All word occurrences / occurrences of content words (nouns and verbs
  /// with a root, the words that can be learned in SIRAJ).
  final int total, contentTotal;

  /// Occurrences covered by deck words / by deck words that are strong.
  final int learning, strong;
}

Coverage wordCoverage(QuranMorphology m, Map<String, HifzCard> deck) {
  final total = m.lemmaCount.fold<int>(0, (a, b) => a + b);
  var content = 0, learning = 0, strong = 0;
  for (final l in m.studyLemmas) {
    final n = m.lemmaCount[l.id];
    content += n;
    final c = deck[lemmaKey(m, l)];
    if (c != null) {
      learning += n;
      if (c.strong) strong += n;
    }
  }
  return Coverage(total: total, contentTotal: content, learning: learning, strong: strong);
}

/// The [count] most frequent content words not yet in the deck.
List<Lemma> bestNextWords(QuranMorphology m, Map<String, HifzCard> deck, [int count = 10]) =>
    [for (final l in m.studyLemmas) if (!deck.containsKey(lemmaKey(m, l))) l].take(count).toList();

/// How many of the most frequent content words cover [fraction] of all
/// content-word occurrences.
int wordsNeededFor(QuranMorphology m, double fraction) {
  final counts = [for (final l in m.studyLemmas) m.lemmaCount[l.id]]..sort((a, b) => b.compareTo(a));
  final goal = counts.fold<int>(0, (a, b) => a + b) * fraction;
  var sum = 0;
  for (final (i, c) in counts.indexed) {
    sum += c;
    if (sum >= goal) return i + 1;
  }
  return counts.length;
}

String percentText(String lang, int part, int whole) => NumberFormat('0.0', lang).format(whole == 0 ? 0 : part * 100 / whole);

class WordCoverageScreen extends ConsumerWidget {
  const WordCoverageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final morph = ref.watch(quranMorphologyProvider).value;
    final deck = ref.watch(wordDeckProvider);
    final lang = context.langCode;
    final body = <Widget>[Text(l.coverageDesc, style: tt.bodyMedium), const SizedBox(height: SirajSpace.m)];
    if (morph == null) {
      body.add(const LinearProgressIndicator());
    } else {
      final c = wordCoverage(morph, deck);
      final next = bestNextWords(morph, deck);
      final gain = next.fold<int>(0, (a, x) => a + morph.lemmaCount[x.id]);
      body.addAll([
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.coverageLearning(percentText(lang, c.learning, c.contentTotal)), style: tt.titleMedium),
            const SizedBox(height: SirajSpace.s),
            SirajProgressBar(value: c.contentTotal == 0 ? 0 : c.learning / c.contentTotal),
            const SizedBox(height: SirajSpace.s),
            Text(l.coverageStrong(percentText(lang, c.strong, c.contentTotal)), style: tt.bodyMedium),
            Text(l.coverageDeck(deck.length), style: tt.bodySmall?.copyWith(color: t.textSecondary)),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        SectionHeader(l.coverageMilestones, icon: Icons.stairs_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            for (final f in [0.5, 0.75, 0.9]) Text(l.coverageNeeded(wordsNeededFor(morph, f), (f * 100).round()), style: tt.bodyMedium),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        SectionHeader(l.coverageNext, icon: Icons.trending_up),
        const SizedBox(height: SirajSpace.s),
        if (next.isEmpty)
          SirajCard(child: Text(l.coverageAll))
        else ...[
          Text(l.coverageGain(percentText(lang, gain, c.contentTotal)), style: tt.bodyMedium),
          const SizedBox(height: SirajSpace.s),
          SirajCard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              for (final w in next)
                ListTile(
                  dense: true,
                  title: Text(w.text, textDirection: TextDirection.rtl, style: arabicTextStyle(t, 20)),
                  subtitle: Text(l.coverageWordLine(morph.lemmaCount[w.id], spacedRoot(morph.roots[w.root]))),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push(Routes.word(w.id)),
                ),
            ]),
          ),
          const SizedBox(height: SirajSpace.s),
          FilledButton.icon(
            onPressed: () async {
              final today = ref.read(todayProvider);
              for (final w in next) {
                await ref.read(wordDeckProvider.notifier).add(lemmaKey(morph, w), today);
              }
            },
            icon: const Icon(Icons.playlist_add),
            label: Text(l.coverageAddAll(next.length)),
          ),
        ],
        const SizedBox(height: SirajSpace.l),
        SourceNote(l.coverageSource(c.total, c.contentTotal)),
      ]);
    }
    return SirajPage(title: l.coverageTitle, showBack: true, children: [
      ProGate(body: l.coverageDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}
