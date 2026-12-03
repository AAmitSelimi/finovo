import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../hifz/hifz_state.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import '../quran/tools/similar_ayahs.dart';
import 'morphology.dart';
import 'study_state.dart';
import 'study_widgets.dart';
import 'word_quiz.dart';

/// Waits for the morphology asset; shows loading / error states.
class MorphologyGate extends ConsumerWidget {
  const MorphologyGate({super.key, required this.builder});
  final Widget Function(BuildContext context, QuranMorphology m) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return switch (ref.watch(quranMorphologyProvider)) {
      AsyncData(:final value) => builder(context, value),
      AsyncError() => SirajCard(child: InfoState(icon: Icons.error_outline, title: context.l10n.errorLoading)),
      _ => const Padding(padding: EdgeInsets.all(SirajSpace.xl), child: Center(child: CircularProgressIndicator())),
    };
  }
}

/// Button: add a word to / remove it from the learning deck.
class WordDeckButton extends ConsumerWidget {
  const WordDeckButton({super.key, required this.lemmaKey});
  final String lemmaKey;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final on = ref.watch(wordDeckProvider).containsKey(lemmaKey);
    return IconButton(
      tooltip: on ? l.wordDeckRemove : l.wordDeckAdd,
      onPressed: () => ref.read(wordDeckProvider.notifier).toggle(lemmaKey, ref.read(todayProvider)),
      icon: Icon(on ? Icons.style : Icons.style_outlined, color: on ? t.primary : t.textSecondary),
    );
  }
}

class _LemmaTile extends StatelessWidget {
  const _LemmaTile({required this.m, required this.lemma});
  final QuranMorphology m;
  final Lemma lemma;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return ListTile(
      contentPadding: const EdgeInsetsDirectional.only(start: SirajSpace.m, end: SirajSpace.xs),
      onTap: () => context.push(Routes.word(lemma.id)),
      title: Text(lemma.text, textDirection: TextDirection.rtl, style: arabicTextStyle(t, 24)),
      subtitle: Text(
        '${lemma.root >= 0 ? '${l.wordRoot}: ${spacedRoot(m.roots[lemma.root])} · ' : ''}${posLabel(l, lemma.pos)} · ${l.wordOccurrences(m.lemmaCount[lemma.id])}',
        style: tt.bodySmall,
      ),
      trailing: WordDeckButton(lemmaKey: lemmaKey(m, lemma)),
    );
  }
}

/// Entry: Quranic Arabic – the most frequent words of the Quran with root,
/// grammar and every verse they occur in.
class WordStudyScreen extends ConsumerStatefulWidget {
  const WordStudyScreen({super.key});
  @override
  ConsumerState<WordStudyScreen> createState() => _WordStudyScreenState();
}

class _WordStudyScreenState extends ConsumerState<WordStudyScreen> {
  String _query = '';
  String? _pos; // null = all
  int _shown = 40;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final deck = ref.watch(wordDeckProvider);
    final today = ref.watch(todayProvider);
    final due = dueKeys(deck, today).length;
    return SirajPage(
      title: l.wordStudyTitle,
      showBack: true,
      children: [
        Text(l.wordStudyDesc, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.m),
        Row(children: [
          Expanded(
            child: SirajCard(
              onTap: deck.isEmpty ? null : () => context.push(Routes.wordReview),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.style_outlined, color: t.primary),
                const SizedBox(height: 4),
                Text(l.wordCards, style: tt.titleSmall),
                Text(deck.isEmpty ? l.wordDeckEmptyShort : (due == 0 ? l.hifzNothingDue : l.hifzDue(due)), style: tt.bodySmall),
              ]),
            ),
          ),
          const SizedBox(width: SirajSpace.s),
          Expanded(
            child: SirajCard(
              onTap: () => context.push(Routes.wordQuiz),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(Icons.quiz_outlined, color: t.primary),
                const SizedBox(height: 4),
                Text(l.wordQuiz, style: tt.titleSmall),
                Text(deck.length >= 4 ? l.wordQuizFromDeck : l.wordQuizFromTop, style: tt.bodySmall),
              ]),
            ),
          ),
        ]),
        const SizedBox(height: SirajSpace.m),
        TextField(
          decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.wordSearchHint),
          onChanged: (v) => setState(() {
            _query = v.trim();
            _shown = 40;
          }),
        ),
        const SizedBox(height: SirajSpace.s),
        Wrap(spacing: 6, children: [
          for (final (p, label) in [(null, l.wordAll), ('N', l.gNoun), ('V', l.gVerb)])
            ChoiceChip(label: Text(label), selected: _pos == p, onSelected: (_) => setState(() => _pos = p)),
        ]),
        const SizedBox(height: SirajSpace.s),
        MorphologyGate(builder: (context, m) {
          final q = normalizeArabicWord(_query.replaceAll(' ', ''));
          final list = [
            for (final x in m.studyLemmas)
              if ((_pos == null || x.pos == _pos) &&
                  (q.isEmpty || normalizeArabicWord(x.text).contains(q) || normalizeArabicWord(m.roots[x.root]) == q))
                x,
          ];
          if (list.isEmpty) return SirajCard(child: InfoState(icon: Icons.search_off, title: l.wordNoResults));
          return SirajCard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              for (final x in list.take(_shown)) _LemmaTile(m: m, lemma: x),
              if (list.length > _shown)
                TextButton(onPressed: () => setState(() => _shown += 40), child: Text(l.showMore)),
            ]),
          );
        }),
        const SizedBox(height: SirajSpace.m),
        SourceNote(l.wordSourceNote),
        const SizedBox(height: SirajSpace.s),
        SourceNote(l.wordNoMeaningNote, icon: Icons.translate),
      ],
    );
  }
}

/// One word: root, grammar and all verses (verbatim, with the verified
/// translation of the whole verse).
class LemmaScreen extends ConsumerStatefulWidget {
  const LemmaScreen({super.key, required this.lemmaId});
  final int lemmaId;
  @override
  ConsumerState<LemmaScreen> createState() => _LemmaScreenState();
}

class _LemmaScreenState extends ConsumerState<LemmaScreen> {
  int _shown = 15;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return SirajPage(title: l.wordTitle, showBack: true, children: [
      MorphologyGate(builder: (context, m) {
        if (widget.lemmaId < 0 || widget.lemmaId >= m.lemmas.length) {
          return SirajCard(child: InfoState(icon: Icons.search_off, title: l.wordNoResults));
        }
        final lemma = m.lemmas[widget.lemmaId];
        final ayahs = m.ayahsOfLemma(lemma.id);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SirajCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Expanded(child: Text(lemma.text, textDirection: TextDirection.rtl, style: arabicTextStyle(t, 40))),
                WordDeckButton(lemmaKey: lemmaKey(m, lemma)),
              ]),
              Text('${posLabel(l, lemma.pos)} · ${l.wordOccurrences(m.lemmaCount[lemma.id])} · ${l.wordInVerses(ayahs.length)}', style: tt.bodyMedium),
              if (lemma.root >= 0)
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: TextButton.icon(
                    onPressed: () => context.push(Routes.root(lemma.root)),
                    icon: const Icon(Icons.account_tree_outlined),
                    label: Text('${l.wordRoot}: ${spacedRoot(m.roots[lemma.root])}'),
                  ),
                ),
            ]),
          ),
          const SizedBox(height: SirajSpace.s),
          SourceNote(l.wordNoMeaningNote, icon: Icons.translate),
          const SizedBox(height: SirajSpace.m),
          for (final a in ayahs.take(_shown)) ...[
            _Occurrence(m: m, ayah: a, lemma: lemma.id),
            const SizedBox(height: SirajSpace.s),
          ],
          if (ayahs.length > _shown) TextButton(onPressed: () => setState(() => _shown += 15), child: Text(l.showMore)),
        ]);
      }),
    ]);
  }
}

class _Occurrence extends StatelessWidget {
  const _Occurrence({required this.m, required this.ayah, required this.lemma});
  final QuranMorphology m;
  final AyahRef ayah;
  final int lemma;

  @override
  Widget build(BuildContext context) {
    final pos = m.positionsIn(ayah, lemma);
    final words = m.ayahWords(ayah);
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      StudyVerseCard(ayah: ayah, positions: pos, wordCount: words.length),
      if (pos.isNotEmpty)
        Padding(padding: const EdgeInsets.only(top: 4), child: GrammarChips(feat: m.feats[words[pos.first].feat])),
    ]);
  }
}

/// All words of one root.
class RootScreen extends ConsumerWidget {
  const RootScreen({super.key, required this.root});
  final int root;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    return SirajPage(title: l.wordRoot, showBack: true, children: [
      MorphologyGate(builder: (context, m) {
        if (root < 0 || root >= m.roots.length) return SirajCard(child: InfoState(icon: Icons.search_off, title: l.wordNoResults));
        final lemmas = m.lemmasOfRoot(root);
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SirajCard(
            child: Column(children: [
              Text(spacedRoot(m.roots[root]), textDirection: TextDirection.rtl, style: arabicTextStyle(t, 40)),
              Text(l.rootSummary(lemmas.length, m.ayahsOfRoot(root).length), style: tt.bodyMedium, textAlign: TextAlign.center),
            ]),
          ),
          const SizedBox(height: SirajSpace.m),
          SirajCard(padding: EdgeInsets.zero, child: Column(children: [for (final id in lemmas) _LemmaTile(m: m, lemma: m.lemmas[id])])),
          const SizedBox(height: SirajSpace.m),
          SourceNote(l.wordSourceNote),
        ]);
      }),
    ]);
  }
}

/// Spaced revision of the user's word deck: the word and a verse in which it
/// occurs; after revealing: root, grammar and the verse translation.
class WordReviewScreen extends ConsumerStatefulWidget {
  const WordReviewScreen({super.key});
  @override
  ConsumerState<WordReviewScreen> createState() => _WordReviewScreenState();
}

class _WordReviewScreenState extends ConsumerState<WordReviewScreen> {
  List<String>? _queue;
  int _i = 0;
  int _done = 0;
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SirajPage(title: l.wordCards, showBack: true, children: [
      MorphologyGate(builder: (context, m) {
        final deck = ref.watch(wordDeckProvider);
        final queue = _queue ??= dueKeys(deck, ref.read(todayProvider));
        if (deck.isEmpty) return SirajCard(child: InfoState(icon: Icons.style_outlined, title: l.wordDeckEmpty));
        if (_i >= queue.length) {
          return SirajCard(child: InfoState(icon: Icons.check_circle_outline, title: _done == 0 ? l.hifzNothingDue : l.hifzSessionDone(_done)));
        }
        final lemma = lemmaByKey(m, queue[_i]);
        if (lemma == null) {
          // Data changed: drop the unknown card.
          WidgetsBinding.instance.addPostFrameCallback((_) {
            ref.read(wordDeckProvider.notifier).remove(queue[_i]);
            setState(() => _i++);
          });
          return const SizedBox.shrink();
        }
        return _card(context, m, lemma, queue);
      }),
    ]);
  }

  Widget _card(BuildContext context, QuranMorphology m, Lemma lemma, List<String> queue) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final ayahs = m.ayahsOfLemma(lemma.id);
    final card = ref.watch(wordDeckProvider)[queue[_i]];
    // Rotate through the verses so the word is seen in different contexts.
    final ayah = ayahs[(card?.reps ?? 0) % ayahs.length];
    final pos = m.positionsIn(ayah, lemma.id);
    final words = m.ayahWords(ayah);

    Future<void> rate(Recall r) async {
      final key = queue[_i];
      final today = ref.read(todayProvider);
      await ref.read(wordDeckProvider.notifier).review(key, r, today);
      await ref.read(studyLogProvider.notifier).record(StudyArea.words, wrong: r == Recall.again, today: today);
      setState(() {
        if (r == Recall.again) queue.add(key);
        _done++;
        _i++;
        _revealed = false;
      });
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      SirajProgressBar(value: _i / queue.length),
      const SizedBox(height: SirajSpace.m),
      SirajCard(
        borderColor: t.primary,
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(lemma.text, textDirection: TextDirection.rtl, textAlign: TextAlign.center, style: arabicTextStyle(t, 40)),
          const SizedBox(height: SirajSpace.s),
          Text(l.wordReviewPrompt, style: tt.bodySmall, textAlign: TextAlign.center),
        ]),
      ),
      const SizedBox(height: SirajSpace.m),
      StudyVerseCard(ayah: ayah, positions: pos, wordCount: words.length, showTranslation: _revealed),
      const SizedBox(height: SirajSpace.m),
      if (!_revealed)
        FilledButton.icon(onPressed: () => setState(() => _revealed = true), icon: const Icon(Icons.visibility_outlined), label: Text(l.hifzReveal))
      else ...[
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (lemma.root >= 0) Text('${l.wordRoot}: ${spacedRoot(m.roots[lemma.root])}', style: tt.titleMedium),
            const SizedBox(height: 4),
            if (pos.isNotEmpty) GrammarChips(feat: m.feats[words[pos.first].feat]) else Text(posLabel(l, lemma.pos)),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        RecallButtons(onRate: rate),
      ],
    ]);
  }
}

/// The four rating buttons shared by all spaced-repetition sessions.
class RecallButtons extends StatelessWidget {
  const RecallButtons({super.key, required this.onRate});
  final ValueChanged<Recall> onRate;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return Row(children: [
      for (final (i, (r, label)) in [
        (Recall.again, l.recallAgain),
        (Recall.hard, l.recallHard),
        (Recall.good, l.recallGood),
        (Recall.easy, l.recallEasy),
      ].indexed) ...[
        if (i > 0) const SizedBox(width: SirajSpace.xs),
        Expanded(
          child: i == 2
              ? FilledButton(onPressed: () => onRate(r), child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis))
              : OutlinedButton(
                  style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4)),
                  onPressed: () => onRate(r),
                  child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
                ),
        ),
      ],
    ]);
  }
}

/// Quiz on words: root, word type, and in which verse a word occurs.
class WordQuizScreen extends ConsumerStatefulWidget {
  const WordQuizScreen({super.key});
  @override
  ConsumerState<WordQuizScreen> createState() => _WordQuizScreenState();
}

class _WordQuizScreenState extends ConsumerState<WordQuizScreen> {
  List<WordQuestion>? _qs;
  int _i = 0;
  int _score = 0;
  int? _picked;

  void _build(QuranMorphology m, List<List<String>>? tr) {
    final deck = ref.read(wordDeckProvider);
    final fromDeck = [for (final k in deck.keys) ?lemmaByKey(m, k)?.id];
    final pool = fromDeck.length >= 4 ? fromDeck : [for (final x in m.studyLemmas.take(300)) x.id];
    _qs = buildWordQuiz(morph: m, pool: pool, translation: tr);
    _i = 0;
    _score = 0;
    _picked = null;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final trAsync = lang == null ? null : ref.watch(quranTranslationProvider(lang));
    return SirajPage(title: l.wordQuiz, showBack: true, children: [
      MorphologyGate(builder: (context, m) {
        if (trAsync != null && trAsync.isLoading) return const Center(child: CircularProgressIndicator());
        if (_qs == null) _build(m, trAsync?.value);
        final qs = _qs!;
        if (qs.isEmpty) return SirajCard(child: InfoState(icon: Icons.quiz_outlined, title: l.wordNoResults));
        if (_i >= qs.length) {
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            SirajCard(child: InfoState(icon: Icons.emoji_events_outlined, title: l.hifzScore(_score, qs.length))),
            const SizedBox(height: SirajSpace.m),
            FilledButton.icon(onPressed: () => setState(() => _build(m, trAsync?.value)), icon: const Icon(Icons.refresh), label: Text(l.quizRestart)),
          ]);
        }
        final q = qs[_i];
        final key = lemmaKey(m, q.lemma);
        final prompt = switch (q.kind) {
          WordQuestionKind.root => l.wordQRoot,
          WordQuestionKind.pos => l.wordQPos,
          WordQuestionKind.verse => l.wordQVerse,
        };
        final options = q.kind == WordQuestionKind.pos ? [l.gNoun, l.gVerb] : q.options;
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          SirajProgressBar(value: _i / qs.length),
          const SizedBox(height: SirajSpace.m),
          SirajCard(
            borderColor: t.primary,
            child: Column(children: [
              Text(q.lemma.text, textDirection: TextDirection.rtl, style: arabicTextStyle(t, 40)),
              Text(prompt, style: tt.bodyMedium, textAlign: TextAlign.center),
            ]),
          ),
          const SizedBox(height: SirajSpace.m),
          ChoiceBlock(
            options: options,
            correct: q.correct,
            picked: _picked,
            arabic: q.kind == WordQuestionKind.root,
            onPick: (i) async {
              final right = i == q.correct;
              setState(() {
                _picked = i;
                if (right) _score++;
              });
              final today = ref.read(todayProvider);
              await ref.read(studyLogProvider.notifier).record(StudyArea.words, wrong: !right, today: today);
              // A wrong answer brings a deck word back today.
              if (!right && ref.read(wordDeckProvider).containsKey(key)) {
                await ref.read(wordDeckProvider.notifier).review(key, Recall.again, today);
              }
            },
          ),
          if (_picked != null) ...[
            if (q.ayah != null) ...[
              StudyVerseCard(ayah: q.ayah!, positions: m.positionsIn(q.ayah!, q.lemma.id), wordCount: m.ayahWords(q.ayah!).length),
              const SizedBox(height: SirajSpace.s),
            ],
            Row(children: [
              WordDeckButton(lemmaKey: key),
              const Spacer(),
              FilledButton(onPressed: () => setState(() {
                _i++;
                _picked = null;
              }), child: Text(l.next)),
            ]),
          ],
        ]);
      }),
    ]);
  }
}

/// The words of one verse with lemma, root and grammar from the corpus.
class AyahWordsScreen extends ConsumerWidget {
  const AyahWordsScreen({super.key, required this.ayah});
  final AyahRef ayah;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final arabic = ref.watch(quranArabicProvider).value;
    final meta = ref.watch(quranMetaProvider).value;
    return SirajPage(title: l.ayahWordsTitle, showBack: true, children: [
      if (meta != null && meta.isValid(ayah)) StudyVerseCard(ayah: ayah),
      const SizedBox(height: SirajSpace.m),
      MorphologyGate(builder: (context, m) {
        if (arabic == null || meta == null || !meta.isValid(ayah)) return const LinearProgressIndicator();
        final words = m.ayahWords(ayah);
        final verseWords = arabic[ayah.surah - 1][ayah.ayah - 1].split(' ');
        final aligned = verseWords.length == words.length;
        return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          if (!aligned) ...[SourceNote(l.ayahWordsUnaligned), const SizedBox(height: SirajSpace.s)],
          for (final (i, w) in words.indexed)
            Padding(
              padding: const EdgeInsets.only(bottom: SirajSpace.s),
              child: SirajCard(
                onTap: m.lemmas[w.lemma].root >= 0 || m.lemmas[w.lemma].pos != 'P' ? () => context.push(Routes.word(w.lemma)) : null,
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Row(children: [
                    Text('${i + 1}', style: tt.labelMedium?.copyWith(color: t.textSecondary)),
                    const SizedBox(width: SirajSpace.s),
                    if (aligned) Expanded(child: Text(verseWords[i], textDirection: TextDirection.rtl, style: quranTextStyle(t, 26))) else const Spacer(),
                  ]),
                  Text(
                    '${l.wordLemma}: ${m.lemmas[w.lemma].text}'
                    '${m.lemmas[w.lemma].root >= 0 ? ' · ${l.wordRoot}: ${spacedRoot(m.roots[m.lemmas[w.lemma].root])}' : ''}',
                    style: tt.bodyMedium,
                  ),
                  const SizedBox(height: 4),
                  GrammarChips(feat: m.feats[w.feat]),
                ]),
              ),
            ),
          SourceNote(l.wordSourceNote),
          const SizedBox(height: SirajSpace.s),
          SourceNote(l.wordNoMeaningNote, icon: Icons.translate),
        ]);
      }),
    ]);
  }
}
