import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../quran/audio/quran_audio.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../quran/domain/quran_models.dart';
import '../quran/tools/similar_ayahs.dart';
import 'hifz_quiz.dart';
import 'hifz_state.dart';

/// Hifz overview: memorisation ranges, what is due today, revision and tests.
class HifzScreen extends ConsumerWidget {
  const HifzScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final hifz = ref.watch(hifzProvider);
    final meta = ref.watch(quranMetaProvider).value;
    final today = ref.watch(todayProvider);
    final due = hifz.due(today);
    final audio = ref.watch(quranAudioProvider);
    return SirajPage(
      title: l.hifzTitle,
      showBack: true,
      children: [
        Text(l.hifzIntro, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.l),
        if (hifz.ranges.isNotEmpty) ...[
          SirajCard(
            color: t.heroBackground,
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Text(due.isEmpty ? l.hifzNothingDue : l.hifzDue(due.length), style: tt.titleMedium?.copyWith(color: t.heroForeground)),
              const SizedBox(height: SirajSpace.s),
              Wrap(spacing: 6, runSpacing: 4, children: [
                for (final g in HifzGroup.values)
                  ActionChip(
                    avatar: Icon(_groupIcon(g), size: 18),
                    label: Text('${hifzGroupLabel(l, g)} · ${hifz.dueIn(today, g).length}/${hifz.groupCounts()[g]}'),
                    tooltip: hifzGroupDesc(l, g),
                    onPressed: hifz.dueIn(today, g).isEmpty ? null : () => context.push(Routes.hifzReviewGroup(g.name)),
                  ),
              ]),
              const SizedBox(height: SirajSpace.m),
              Row(children: [
                Expanded(
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(backgroundColor: t.heroChip, foregroundColor: t.heroChipText),
                    onPressed: due.isEmpty ? null : () => context.push(Routes.hifzReview),
                    icon: const Icon(Icons.replay),
                    label: Text(l.hifzStartReview),
                  ),
                ),
                const SizedBox(width: SirajSpace.s),
                Expanded(
                  child: OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(foregroundColor: t.heroForeground, side: BorderSide(color: t.heroMuted)),
                    onPressed: () => context.push(Routes.hifzTest),
                    icon: const Icon(Icons.quiz_outlined),
                    label: Text(l.hifzStartTest),
                  ),
                ),
              ]),
            ]),
          ),
          const SizedBox(height: SirajSpace.s),
          SirajCard(
            onTap: () => context.push(Routes.hifzExam),
            child: Row(children: [
              Icon(Icons.assignment_outlined, color: t.primary),
              const SizedBox(width: SirajSpace.m),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(l.examTitle, style: tt.titleMedium),
                  Text(l.examCardDesc, style: tt.bodySmall),
                ]),
              ),
              const CircleChevron(),
            ]),
          ),
          const SizedBox(height: SirajSpace.l),
          SectionHeader(l.hifzRanges, icon: Icons.menu_book_outlined),
          const SizedBox(height: SirajSpace.s),
          SirajCard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              for (final r in hifz.ranges)
                ListTile(
                  title: Text('${meta?.surah(r.surah).transliteration ?? r.surah} ${r.surah}:${r.from}–${r.to}'),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      SirajProgressBar(value: hifz.strongCount(r) / (r.to - r.from + 1), height: 5),
                      const SizedBox(height: 2),
                      Text(l.hifzStrong(hifz.strongCount(r), r.to - r.from + 1), style: tt.labelSmall),
                    ]),
                  ),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(
                      tooltip: l.hifzListen,
                      onPressed: () => audio.surah == r.surah && audio.playing
                          ? ref.read(quranAudioProvider.notifier).stop()
                          : ref.read(quranAudioProvider.notifier).play(r.surah, fromAyah: r.from, toAyah: r.to, repeat: 3),
                      icon: Icon(audio.surah == r.surah && audio.playing ? Icons.stop_circle_outlined : Icons.headphones_outlined),
                    ),
                    IconButton(
                      tooltip: l.hifzRemove,
                      onPressed: () => ref.read(hifzProvider.notifier).removeRange(r),
                      icon: const Icon(Icons.delete_outline),
                    ),
                  ]),
                ),
            ]),
          ),
          const SizedBox(height: SirajSpace.m),
        ] else
          SirajCard(child: InfoState(icon: Icons.psychology_outlined, title: l.hifzEmpty)),
        const SizedBox(height: SirajSpace.m),
        FilledButton.icon(
          onPressed: meta == null ? null : () => _addRange(context, ref, meta),
          icon: const Icon(Icons.add),
          label: Text(l.hifzAdd),
        ),
        const SizedBox(height: SirajSpace.m),
        Text(l.hifzScheduleNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
        const SizedBox(height: SirajSpace.s),
        Text(l.hifzGroupsNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
        if (hifz.ranges.isNotEmpty)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: TextButton.icon(
              onPressed: () => context.go(Routes.notifications),
              icon: const Icon(Icons.notifications_active_outlined),
              label: Text(l.hifzReminderTitle),
            ),
          ),
      ],
    );
  }

  static IconData _groupIcon(HifzGroup g) => switch (g) {
        HifzGroup.sabaq => Icons.fiber_new_outlined,
        HifzGroup.sabqi => Icons.history_edu_outlined,
        HifzGroup.manzil => Icons.verified_outlined,
      };

  Future<void> _addRange(BuildContext context, WidgetRef ref, QuranMeta meta) async {
    final r = await showDialog<HifzRange>(context: context, builder: (_) => _AddRangeDialog(meta: meta));
    if (r != null) await ref.read(hifzProvider.notifier).addRange(r, ref.read(todayProvider));
  }
}

class _AddRangeDialog extends StatefulWidget {
  const _AddRangeDialog({required this.meta});
  final QuranMeta meta;
  @override
  State<_AddRangeDialog> createState() => _AddRangeDialogState();
}

class _AddRangeDialogState extends State<_AddRangeDialog> {
  int _surah = 114;
  late final _from = TextEditingController(text: '1');
  late final _to = TextEditingController(text: '${widget.meta.surah(_surah).ayahCount}');

  @override
  void dispose() {
    _from.dispose();
    _to.dispose();
    super.dispose();
  }

  HifzRange? get _range {
    final n = widget.meta.surah(_surah).ayahCount;
    final f = int.tryParse(_from.text.trim()), to = int.tryParse(_to.text.trim());
    if (f == null || to == null || f < 1 || to < f || to > n) return null;
    return HifzRange(_surah, f, to);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final n = widget.meta.surah(_surah).ayahCount;
    return AlertDialog(
      title: Text(l.hifzAdd),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          DropdownButtonFormField<int>(
            initialValue: _surah,
            isExpanded: true,
            decoration: InputDecoration(labelText: l.hifzSurah),
            items: [
              for (final s in widget.meta.surahs) DropdownMenuItem(value: s.number, child: Text('${s.number}. ${s.transliteration}')),
            ],
            onChanged: (v) => setState(() {
              _surah = v ?? _surah;
              _from.text = '1';
              _to.text = '${widget.meta.surah(_surah).ayahCount}';
            }),
          ),
          const SizedBox(height: SirajSpace.m),
          Row(children: [
            Expanded(
              child: TextField(
                controller: _from,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l.hifzFrom),
                onChanged: (_) => setState(() {}),
              ),
            ),
            const SizedBox(width: SirajSpace.m),
            Expanded(
              child: TextField(
                controller: _to,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(labelText: l.hifzTo, helperText: '1–$n'),
                onChanged: (_) => setState(() {}),
              ),
            ),
          ]),
          if (_range == null) ...[
            const SizedBox(height: SirajSpace.s),
            Text(l.hifzInvalidRange, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
        ]),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: _range == null ? null : () => Navigator.pop(context, _range), child: Text(l.hifzAdd)),
      ],
    );
  }
}

/// Revision session: recall each due ayah from memory, reveal, rate.
class HifzReviewScreen extends ConsumerStatefulWidget {
  const HifzReviewScreen({super.key, this.group});

  /// Only this revision group, or everything due when null.
  final HifzGroup? group;
  @override
  ConsumerState<HifzReviewScreen> createState() => _HifzReviewScreenState();
}

class _HifzReviewScreenState extends ConsumerState<HifzReviewScreen> {
  late final List<AyahRef> _queue = ref.read(hifzProvider).dueIn(ref.read(todayProvider), widget.group).take(30).toList();
  int _i = 0;
  bool _revealed = false;
  int _done = 0;

  Future<void> _rate(Recall r) async {
    final a = _queue[_i];
    await ref.read(hifzProvider.notifier).review(a, r, ref.read(todayProvider));
    setState(() {
      if (r == Recall.again) _queue.add(a); // comes back at the end of this session
      _done++;
      _i++;
      _revealed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final arabic = ref.watch(quranArabicProvider).value;
    final meta = ref.watch(quranMetaProvider).value;
    final lang = ref.watch(quranUserProvider).translationFor(context.langCode);
    final translation = lang == null ? null : ref.watch(quranTranslationProvider(lang)).value;
    if (arabic == null || meta == null) {
      return SirajPage(title: l.hifzStartReview, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    }
    if (_i >= _queue.length) {
      return SirajPage(title: l.hifzStartReview, showBack: true, children: [
        SirajCard(child: InfoState(icon: Icons.check_circle_outline, title: l.hifzSessionDone(_done))),
      ]);
    }
    final a = _queue[_i];
    final text = arabic[a.surah - 1][a.ayah - 1];
    final words = text.split(' ');
    final hideMode = ref.watch(hifzHideModeProvider);
    return SirajPage(
      title: l.hifzStartReview,
      showBack: true,
      children: [
        SirajProgressBar(value: _i / _queue.length),
        const SizedBox(height: SirajSpace.m),
        Text(l.surahRef(meta.surah(a.surah).transliteration, a.surah, a.ayah), style: tt.titleMedium),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          value: hideMode,
          onChanged: (v) => ref.read(hifzHideModeProvider.notifier).set(v),
          title: Text(l.hifzHideAlternate),
          subtitle: Text(l.hifzHideAlternateDesc),
        ),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(a.ayah == 1 ? l.hifzSurahStart : l.hifzPrevious, style: tt.labelMedium?.copyWith(color: t.textSecondary)),
            if (a.ayah > 1)
              Text(arabic[a.surah - 1][a.ayah - 2], textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 22).copyWith(color: t.textSecondary)),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        SirajCard(
          borderColor: t.primary,
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.hifzRecallPrompt, style: tt.bodySmall),
            const SizedBox(height: SirajSpace.s),
            if (_revealed) ...[
              Text(text, textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 28)),
              if (translation != null) Text(translation[a.surah - 1][a.ayah - 1], style: tt.bodyMedium),
            ] else if (hideMode)
              // Every second word is hidden; the visible words are the original words, unchanged.
              Text.rich(
                TextSpan(children: [
                  for (final (i, w) in alternateWordMask(text).indexed) ...[
                    if (i > 0) const TextSpan(text: ' '),
                    w == null ? TextSpan(text: '⋯⋯', style: TextStyle(color: t.accent)) : TextSpan(text: w),
                  ],
                ]),
                textDirection: TextDirection.rtl,
                textAlign: TextAlign.right,
                style: quranTextStyle(t, 28),
              )
            else
              // Only the first word is shown as a hint; the verse is revealed in full, never altered.
              Text('${words.first} …', textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 28)),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        if (!_revealed)
          FilledButton.icon(onPressed: () => setState(() => _revealed = true), icon: const Icon(Icons.visibility_outlined), label: Text(l.hifzReveal))
        else
          Row(children: [
            for (final (i, (r, label)) in [
              (Recall.again, l.recallAgain),
              (Recall.hard, l.recallHard),
              (Recall.good, l.recallGood),
              (Recall.easy, l.recallEasy),
            ].indexed) ...[
              if (i > 0) const SizedBox(width: SirajSpace.xs),
              Expanded(
                child: i == 2
                    ? FilledButton(onPressed: () => _rate(r), child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis))
                    : OutlinedButton(
                        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4)),
                        onPressed: () => _rate(r),
                        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
                      ),
              ),
            ],
          ]),
      ],
    );
  }
}

/// Memorisation test drawn from the user's own ranges.
class HifzTestScreen extends ConsumerStatefulWidget {
  const HifzTestScreen({super.key});
  @override
  ConsumerState<HifzTestScreen> createState() => _HifzTestScreenState();
}

class _HifzTestScreenState extends ConsumerState<HifzTestScreen> {
  List<HifzQuestion>? _qs;
  int _i = 0;
  int _score = 0;
  int? _picked;

  void _build() {
    final arabic = ref.read(quranArabicProvider).value;
    final meta = ref.read(quranMetaProvider).value;
    if (arabic == null || meta == null) return;
    _qs = buildHifzQuiz(
      arabic: arabic,
      meta: meta,
      ranges: ref.read(hifzProvider).ranges,
      similar: ref.read(similarAyahsProvider).value ?? const {},
    );
    _i = 0;
    _score = 0;
    _picked = null;
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final arabic = ref.watch(quranArabicProvider).value;
    final meta = ref.watch(quranMetaProvider).value;
    ref.watch(similarAyahsProvider);
    if (_qs == null && arabic != null && meta != null) _build();
    final qs = _qs;
    if (qs == null || arabic == null || meta == null) {
      return SirajPage(title: l.hifzStartTest, showBack: true, children: const [Center(child: CircularProgressIndicator())]);
    }
    if (qs.isEmpty) {
      return SirajPage(title: l.hifzStartTest, showBack: true, children: [SirajCard(child: InfoState(icon: Icons.quiz_outlined, title: l.hifzEmpty))]);
    }
    if (_i >= qs.length) {
      return SirajPage(title: l.hifzStartTest, showBack: true, children: [
        SirajCard(child: InfoState(icon: Icons.emoji_events_outlined, title: l.hifzScore(_score, qs.length))),
        const SizedBox(height: SirajSpace.m),
        FilledButton.icon(onPressed: () => setState(_build), icon: const Icon(Icons.refresh), label: Text(l.quizRestart)),
      ]);
    }
    final q = qs[_i];
    final ayahText = arabic[q.ayah.surah - 1][q.ayah.ayah - 1];
    final answered = _picked != null;
    final prompt = switch (q.kind) {
      HifzQuestionKind.nextAyah => l.hifzQuestionNext,
      HifzQuestionKind.whichSurah => l.hifzQuestionSurah,
      HifzQuestionKind.missingWord => l.hifzQuestionWord,
      HifzQuestionKind.verseStart => l.examQStart,
      HifzQuestionKind.verseEnd => l.examQEnd,
      HifzQuestionKind.order => l.examQOrder,
    };
    Widget promptText() {
      if (q.kind == HifzQuestionKind.missingWord && !answered) {
        final w = ayahText.split(' ');
        return Text.rich(
          TextSpan(children: [
            for (var k = 0; k < w.length; k++) ...[
              if (k > 0) const TextSpan(text: ' '),
              k == q.blankIndex ? TextSpan(text: '_____', style: TextStyle(color: t.accent)) : TextSpan(text: w[k]),
            ],
          ]),
          textDirection: TextDirection.rtl,
          textAlign: TextAlign.right,
          style: quranTextStyle(t, 26),
        );
      }
      return Text(ayahText, textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 26));
    }

    String optionLabel(int k) => q.kind == HifzQuestionKind.whichSurah
        ? '${q.options[k]}. ${meta.surah(int.parse(q.options[k])).transliteration}'
        : q.options[k];

    return SirajPage(
      title: l.hifzStartTest,
      showBack: true,
      children: [
        SirajProgressBar(value: _i / qs.length),
        const SizedBox(height: SirajSpace.m),
        Text(prompt, style: tt.titleMedium),
        const SizedBox(height: SirajSpace.s),
        SirajCard(child: promptText()),
        if (answered && q.kind != HifzQuestionKind.whichSurah)
          Padding(
            padding: const EdgeInsets.only(top: SirajSpace.xs),
            child: Text(l.surahRef(meta.surah(q.ayah.surah).transliteration, q.ayah.surah, q.ayah.ayah), style: tt.labelMedium),
          ),
        const SizedBox(height: SirajSpace.m),
        for (var k = 0; k < q.options.length; k++)
          Padding(
            padding: const EdgeInsets.only(bottom: SirajSpace.s),
            child: SirajCard(
              onTap: answered
                  ? null
                  : () => setState(() {
                        _picked = k;
                        if (k == q.correct) _score++;
                      }),
              borderColor: !answered ? null : (k == q.correct ? t.primary : (k == _picked ? t.danger : null)),
              child: Row(children: [
                if (answered)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: SirajSpace.s),
                    child: Icon(
                      k == q.correct ? Icons.check_circle : (k == _picked ? Icons.cancel : Icons.circle_outlined),
                      color: k == q.correct ? t.primary : (k == _picked ? t.danger : t.border),
                    ),
                  ),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                    Text(
                      optionLabel(k),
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
        if (answered) ...[
          Text(_picked == q.correct ? l.hifzCorrect : l.hifzWrong, style: tt.titleSmall?.copyWith(color: _picked == q.correct ? t.primary : t.danger)),
          const SizedBox(height: SirajSpace.s),
          FilledButton(
            onPressed: () => setState(() {
              _i++;
              _picked = null;
            }),
            child: Text(l.next),
          ),
        ],
      ],
    );
  }
}

String hifzGroupLabel(AppLocalizations l, HifzGroup g) => switch (g) {
      HifzGroup.sabaq => l.hifzSabaq,
      HifzGroup.sabqi => l.hifzSabqi,
      HifzGroup.manzil => l.hifzManzil,
    };

String hifzGroupDesc(AppLocalizations l, HifzGroup g) => switch (g) {
      HifzGroup.sabaq => l.hifzSabaqDesc,
      HifzGroup.sabqi => l.hifzSabqiDesc,
      HifzGroup.manzil => l.hifzManzilDesc,
    };
