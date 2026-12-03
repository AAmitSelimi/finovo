import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import '../quran/tools/similar_ayahs.dart';
import '../study/study_state.dart';
import 'hifz_quiz.dart';
import 'hifz_state.dart';

String examKindLabel(AppLocalizations l, HifzQuestionKind k) => switch (k) {
      HifzQuestionKind.nextAyah => l.examKindNext,
      HifzQuestionKind.whichSurah => l.examKindSurah,
      HifzQuestionKind.missingWord => l.examKindWord,
      HifzQuestionKind.verseStart => l.examKindStart,
      HifzQuestionKind.verseEnd => l.examKindEnd,
      HifzQuestionKind.order => l.examKindOrder,
    };

/// Memorisation exam over a freely chosen surah or verse range, with all
/// question types. Every text is a verbatim verse or part of one.
class HifzExamScreen extends ConsumerStatefulWidget {
  const HifzExamScreen({super.key});
  @override
  ConsumerState<HifzExamScreen> createState() => _HifzExamScreenState();
}

class _HifzExamScreenState extends ConsumerState<HifzExamScreen> {
  int _surah = 1;
  int _from = 1;
  int _to = 7;
  int _count = 10;
  final Set<HifzQuestionKind> _kinds = {...HifzQuestionKind.values};
  bool _initFromHifz = false;

  List<HifzQuestion>? _qs;
  int _i = 0;
  int _score = 0;
  int? _picked;
  final List<int> _orderPicked = [];
  final List<HifzQuestion> _mistakes = [];

  void _start(QuranMeta meta, List<List<String>> arabic) {
    _qs = buildHifzQuiz(
      arabic: arabic,
      meta: meta,
      ranges: [HifzRange(_surah, _from, _to)],
      similar: ref.read(similarAyahsProvider).value ?? const {},
      count: _count,
      kinds: HifzQuestionKind.values.where(_kinds.contains).toList(),
    );
    _i = 0;
    _score = 0;
    _picked = null;
    _orderPicked.clear();
    _mistakes.clear();
  }

  Future<void> _answered(HifzQuestion q, bool right) async {
    final today = ref.read(todayProvider);
    await ref.read(studyLogProvider.notifier).record(StudyArea.exam, wrong: !right, today: today);
    // A verse the user memorises and got wrong comes back for revision today.
    if (!right && ref.read(hifzProvider).cards.containsKey(q.ayah.key)) {
      await ref.read(hifzProvider.notifier).review(q.ayah, Recall.again, today);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final meta = ref.watch(quranMetaProvider).value;
    final arabic = ref.watch(quranArabicProvider).value;
    ref.watch(similarAyahsProvider);
    if (meta == null || arabic == null) {
      return SirajPage(title: l.examTitle, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    }
    if (!_initFromHifz) {
      _initFromHifz = true;
      final r = ref.read(hifzProvider).ranges.firstOrNull;
      if (r != null) {
        _surah = r.surah;
        _from = r.from;
        _to = r.to;
      } else {
        _to = meta.surah(1).ayahCount;
      }
    }
    final qs = _qs;
    if (qs == null) return _setup(context, meta, arabic);
    if (qs.isEmpty) {
      return SirajPage(title: l.examTitle, showBack: true, children: [
        SirajCard(child: InfoState(icon: Icons.quiz_outlined, title: l.examEmpty)),
        const SizedBox(height: SirajSpace.m),
        OutlinedButton(onPressed: () => setState(() => _qs = null), child: Text(l.examChange)),
      ]);
    }
    if (_i >= qs.length) return _result(context, meta, qs);
    return _question(context, meta, arabic, qs[_i], qs.length);
  }

  Widget _setup(BuildContext context, QuranMeta meta, List<List<String>> arabic) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final n = meta.surah(_surah).ayahCount;
    return SirajPage(title: l.examTitle, showBack: true, children: [
      Text(l.examDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          DropdownButtonFormField<int>(
            initialValue: _surah,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.examSurah),
            items: [for (final s in meta.surahs) DropdownMenuItem(value: s.number, child: Text('${s.number}. ${s.transliteration}'))],
            onChanged: (v) => setState(() {
              _surah = v ?? 1;
              _from = 1;
              _to = meta.surah(_surah).ayahCount;
            }),
          ),
          const SizedBox(height: SirajSpace.s),
          Text(l.examRange(_from, _to), style: tt.labelLarge),
          RangeSlider(
            values: RangeValues(_from.toDouble(), _to.toDouble()),
            min: 1,
            max: n.toDouble(),
            divisions: n > 1 ? n - 1 : null,
            labels: RangeLabels('$_from', '$_to'),
            onChanged: n == 1
                ? null
                : (v) => setState(() {
                      _from = v.start.round();
                      _to = v.end.round();
                    }),
          ),
          const SizedBox(height: SirajSpace.s),
          Text(l.examKinds, style: tt.labelLarge),
          const SizedBox(height: 4),
          Wrap(spacing: 6, runSpacing: 6, children: [
            for (final k in HifzQuestionKind.values)
              FilterChip(
                label: Text(examKindLabel(l, k)),
                selected: _kinds.contains(k),
                onSelected: (on) => setState(() {
                  if (on) {
                    _kinds.add(k);
                  } else if (_kinds.length > 1) {
                    _kinds.remove(k);
                  }
                }),
              ),
          ]),
          const SizedBox(height: SirajSpace.s),
          Text(l.examCount, style: tt.labelLarge),
          Wrap(spacing: 6, children: [
            for (final c in [10, 20, 30]) ChoiceChip(label: Text('$c'), selected: _count == c, onSelected: (_) => setState(() => _count = c)),
          ]),
        ]),
      ),
      const SizedBox(height: SirajSpace.m),
      FilledButton.icon(
        onPressed: () => setState(() => _start(meta, arabic)),
        icon: const Icon(Icons.play_arrow),
        label: Text(l.examStart),
      ),
      const SizedBox(height: SirajSpace.s),
      Text(l.examNote, style: tt.labelSmall?.copyWith(color: context.siraj.textSecondary)),
    ]);
  }

  Widget _result(BuildContext context, QuranMeta meta, List<HifzQuestion> qs) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    return SirajPage(title: l.examTitle, showBack: true, children: [
      SirajCard(child: InfoState(icon: Icons.emoji_events_outlined, title: l.hifzScore(_score, qs.length))),
      const SizedBox(height: SirajSpace.m),
      if (_mistakes.isNotEmpty) ...[
        Text(l.examMistakes, style: tt.titleMedium),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final q in _mistakes)
              ListTile(
                title: Text(l.surahRef(meta.surah(q.ayah.surah).transliteration, q.ayah.surah, q.ayah.ayah)),
                subtitle: Text(examKindLabel(l, q.kind)),
                trailing: const Icon(Icons.menu_book_outlined),
                onTap: () => context.push(Routes.surah(q.ayah.surah, ayah: q.ayah.ayah)),
              ),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.examMistakesNote, style: tt.bodySmall),
        const SizedBox(height: SirajSpace.m),
      ],
      FilledButton.icon(onPressed: () => setState(() => _qs = null), icon: const Icon(Icons.refresh), label: Text(l.examChange)),
    ]);
  }

  Widget _question(BuildContext context, QuranMeta meta, List<List<String>> arabic, HifzQuestion q, int total) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final isOrder = q.kind == HifzQuestionKind.order;
    final answered = isOrder ? _orderPicked.length == q.options.length : _picked != null;
    final right = isOrder
        ? answered && [for (final i in _orderPicked) q.optionRefs[i]].indexed.every((e) => e.$2 == AyahRef(q.ayah.surah, q.ayah.ayah + e.$1))
        : _picked == q.correct;
    final text = arabic[q.ayah.surah - 1][q.ayah.ayah - 1];

    void finish(bool ok) {
      if (ok) _score++;
      if (!ok) _mistakes.add(q);
      _answered(q, ok);
    }

    final prompt = switch (q.kind) {
      HifzQuestionKind.nextAyah => l.hifzQuestionNext,
      HifzQuestionKind.whichSurah => l.hifzQuestionSurah,
      HifzQuestionKind.missingWord => l.hifzQuestionWord,
      HifzQuestionKind.verseStart => l.examQStart,
      HifzQuestionKind.verseEnd => l.examQEnd,
      HifzQuestionKind.order => l.examQOrder,
    };

    Widget promptCard() {
      final String shown = switch (q.kind) {
        HifzQuestionKind.verseStart => '… ${q.prompt}',
        HifzQuestionKind.verseEnd => '${q.prompt} …',
        HifzQuestionKind.order => '',
        HifzQuestionKind.missingWord when !answered => [
            for (final (k, w) in text.split(' ').indexed) k == q.blankIndex ? '_____' : w,
          ].join(' '),
        _ => text,
      };
      if (isOrder) return Text(meta.surah(q.ayah.surah).transliteration, style: tt.titleSmall);
      return Text(shown, textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 26));
    }

    String option(int k) => q.kind == HifzQuestionKind.whichSurah
        ? '${q.options[k]}. ${meta.surah(int.parse(q.options[k])).transliteration}'
        : (q.kind == HifzQuestionKind.verseStart ? '${q.options[k]} …' : (q.kind == HifzQuestionKind.verseEnd ? '… ${q.options[k]}' : q.options[k]));

    return SirajPage(title: l.examTitle, showBack: true, children: [
      SirajProgressBar(value: _i / total),
      const SizedBox(height: SirajSpace.m),
      Text(prompt, style: tt.titleMedium),
      const SizedBox(height: SirajSpace.s),
      SirajCard(child: promptCard()),
      const SizedBox(height: SirajSpace.m),
      for (var k = 0; k < q.options.length; k++)
        Padding(
          padding: const EdgeInsets.only(bottom: SirajSpace.s),
          child: SirajCard(
            onTap: answered || (isOrder && _orderPicked.contains(k))
                ? null
                : () => setState(() {
                      if (isOrder) {
                        _orderPicked.add(k);
                        if (_orderPicked.length == q.options.length) {
                          finish([for (final i in _orderPicked) q.optionRefs[i]].indexed.every((e) => e.$2 == AyahRef(q.ayah.surah, q.ayah.ayah + e.$1)));
                        }
                      } else {
                        _picked = k;
                        finish(k == q.correct);
                      }
                    }),
            borderColor: isOrder
                ? (_orderPicked.contains(k) ? t.primary : null)
                : (!answered ? null : (k == q.correct ? t.primary : (k == _picked ? t.danger : null))),
            child: Row(children: [
              if (isOrder)
                CircleAvatar(
                  radius: 14,
                  backgroundColor: _orderPicked.contains(k) ? t.primary : t.surfaceAlt,
                  child: Text(_orderPicked.contains(k) ? '${_orderPicked.indexOf(k) + 1}' : '', style: TextStyle(color: t.onPrimary, fontSize: 13)),
                ),
              if (isOrder) const SizedBox(width: SirajSpace.s),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                  Text(
                    option(k),
                    textDirection: q.kind == HifzQuestionKind.whichSurah ? null : TextDirection.rtl,
                    textAlign: q.kind == HifzQuestionKind.whichSurah ? TextAlign.start : TextAlign.right,
                    style: q.kind == HifzQuestionKind.whichSurah ? tt.titleSmall : quranTextStyle(t, 22),
                  ),
                  if (answered && q.optionRefs.isNotEmpty) Text(q.optionRefs[k].key, style: tt.labelSmall),
                ]),
              ),
            ]),
          ),
        ),
      if (isOrder && _orderPicked.isNotEmpty && !answered)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton.icon(onPressed: () => setState(_orderPicked.removeLast), icon: const Icon(Icons.undo), label: Text(l.examUndo)),
        ),
      if (answered) ...[
        Text(right ? l.hifzCorrect : l.hifzWrong, style: tt.titleSmall?.copyWith(color: right ? t.primary : t.danger)),
        if (!right && q.kind != HifzQuestionKind.whichSurah)
          Text(l.surahRef(meta.surah(q.ayah.surah).transliteration, q.ayah.surah, q.ayah.ayah), style: tt.labelMedium),
        const SizedBox(height: SirajSpace.s),
        FilledButton(
          onPressed: () => setState(() {
            _i++;
            _picked = null;
            _orderPicked.clear();
          }),
          child: Text(l.next),
        ),
      ],
    ]);
  }
}
