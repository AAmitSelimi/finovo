import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../hifz/hifz_state.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import '../study/study_widgets.dart';
import 'pro_screen.dart';

/// Seiten-Gedächtnis: trains where an ayah stands in the printed Madani
/// mushaf (604 pages). Uses only the verified page boundaries from
/// assets/quran/meta.json; nothing about the position on the page is guessed.

/// All ayahs from [from] up to (not including) [until], in mushaf order.
List<AyahRef> ayahsBetween(QuranMeta m, AyahRef from, AyahRef? until) {
  final out = <AyahRef>[];
  var s = from.surah, a = from.ayah;
  while (s <= 114) {
    final r = AyahRef(s, a);
    if (until != null && m.globalIndex(r) >= m.globalIndex(until)) break;
    out.add(r);
    if (a < m.surah(s).ayahCount) {
      a++;
    } else {
      s++;
      a = 1;
    }
  }
  return out;
}

List<AyahRef> juzAyahs(QuranMeta m, int juz) =>
    ayahsBetween(m, m.juzStarts[juz - 1], juz < QuranMeta.totalJuz ? m.juzStarts[juz] : null);

/// In the Madani mushaf odd pages are on the right of an open spread
/// (page 1, al-Fatiha, faces page 2 on the left).
bool isRightPage(int page) => page.isOdd;

enum PageQuestionKind { page, side, start }

class PageQuestion {
  const PageQuestion({required this.kind, required this.correct, this.ayah, this.page, this.pages = const [], this.starts = const []});
  final PageQuestionKind kind;

  /// Asked ayah (kinds page and side).
  final AyahRef? ayah;

  /// Asked page (kind start).
  final int? page;

  /// Offered page numbers (kind page).
  final List<int> pages;

  /// Offered first ayahs of pages (kind start).
  final List<AyahRef> starts;

  /// Index of the right option; for kind side 0 = right page, 1 = left page.
  final int correct;
}

List<int> _nearPages(int p, Random rnd) {
  final c = [for (var x = p - 3; x <= p + 3; x++) if (x != p && x >= 1 && x <= QuranMeta.totalPages) x]..shuffle(rnd);
  return [p, ...c.take(3)]..shuffle(rnd);
}

PageQuestion buildPageQuestion(QuranMeta m, List<AyahRef> pool, PageQuestionKind kind, Random rnd) {
  final a = pool[rnd.nextInt(pool.length)];
  final p = m.pageOf(a);
  switch (kind) {
    case PageQuestionKind.page:
      final opts = _nearPages(p, rnd);
      return PageQuestion(kind: kind, ayah: a, pages: opts, correct: opts.indexOf(p));
    case PageQuestionKind.side:
      return PageQuestion(kind: kind, ayah: a, correct: isRightPage(p) ? 0 : 1);
    case PageQuestionKind.start:
      final opts = _nearPages(p, rnd);
      return PageQuestion(kind: kind, page: p, starts: [for (final x in opts) m.pageStarts[x - 1]], correct: opts.indexOf(p));
  }
}

/// First [n] words of a verbatim verse, followed by an ellipsis if cut.
String verseOpening(String verse, [int n = 6]) {
  final w = verse.split(' ');
  return w.length <= n ? verse : '${w.take(n).join(' ')} …';
}

const pageRoundLength = 10;

class PageMemoryScreen extends ConsumerStatefulWidget {
  const PageMemoryScreen({super.key, this.random});
  final Random? random;

  @override
  ConsumerState<PageMemoryScreen> createState() => _PageMemoryScreenState();
}

class _PageMemoryScreenState extends ConsumerState<PageMemoryScreen> {
  late final Random _rnd = widget.random ?? Random();

  /// 0 = own hifz verses, 1..30 = juz.
  int? _source;
  PageQuestion? _q;
  int? _picked;
  int _asked = 0, _right = 0;

  List<AyahRef> _pool(QuranMeta m, HifzState h) =>
      _source == 0 ? [for (final r in h.ranges) ...r.ayahs] : juzAyahs(m, _source!);

  void _next(QuranMeta m, HifzState h) {
    final pool = _pool(m, h);
    if (pool.isEmpty) return;
    setState(() {
      _q = buildPageQuestion(m, pool, PageQuestionKind.values[_rnd.nextInt(3)], _rnd);
      _picked = null;
    });
  }

  void _restart(QuranMeta m, HifzState h) {
    _asked = 0;
    _right = 0;
    _next(m, h);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final arabic = ref.watch(quranArabicProvider).value;
    final hifz = ref.watch(hifzProvider);
    final body = <Widget>[];
    if (meta == null || arabic == null) {
      body.add(const LinearProgressIndicator());
    } else {
      _source ??= hifz.ranges.isEmpty ? 30 : 0;
      if (_q == null) _next(meta, hifz);
      final q = _q;
      body.addAll([
        Text(l.pageMemDesc, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.m),
        DropdownButtonFormField<int>(
          initialValue: _source,
          decoration: InputDecoration(labelText: l.pageMemSource),
          items: [
            if (hifz.ranges.isNotEmpty) DropdownMenuItem(value: 0, child: Text(l.pageMemOwnHifz)),
            for (var j = 1; j <= QuranMeta.totalJuz; j++) DropdownMenuItem(value: j, child: Text(l.juzNumber(j))),
          ],
          onChanged: (v) {
            _source = v;
            _restart(meta, hifz);
          },
        ),
        const SizedBox(height: SirajSpace.m),
        if (_asked >= pageRoundLength)
          SirajCard(
            child: InfoState(
              icon: Icons.emoji_events_outlined,
              title: l.quizResult(_right, _asked),
              action: FilledButton(onPressed: () => _restart(meta, hifz), child: Text(l.newRound)),
            ),
          )
        else if (q != null) ...[
          Text(l.stepsDone(_asked + 1, pageRoundLength), style: tt.labelMedium?.copyWith(color: t.textSecondary)),
          const SizedBox(height: SirajSpace.s),
          ..._question(context, meta, arabic, q),
          if (_picked != null) ...[
            const SizedBox(height: SirajSpace.s),
            _Feedback(q: q, meta: meta, right: _picked == q.correct),
            const SizedBox(height: SirajSpace.s),
            FilledButton(onPressed: () => _next(meta, hifz), child: Text(l.next)),
          ],
        ],
        const SizedBox(height: SirajSpace.l),
        SourceNote(l.pageMemSource604),
      ]);
    }
    return SirajPage(title: l.pageMemTitle, showBack: true, children: [
      ProGate(body: l.pageMemDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }

  void _pick(int i, PageQuestion q) => setState(() {
        _picked = i;
        _asked++;
        if (i == q.correct) _right++;
      });

  List<Widget> _question(BuildContext context, QuranMeta meta, VerseTable arabic, PageQuestion q) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    switch (q.kind) {
      case PageQuestionKind.page:
      case PageQuestionKind.side:
        return [
          Text(q.kind == PageQuestionKind.page ? l.pageMemAskPage : l.pageMemAskSide, style: tt.titleMedium),
          const SizedBox(height: SirajSpace.s),
          StudyVerseCard(ayah: q.ayah!, showTranslation: false),
          const SizedBox(height: SirajSpace.s),
          ChoiceBlock(
            options: q.kind == PageQuestionKind.page ? [for (final p in q.pages) l.pageN(p)] : [l.pageRight, l.pageLeft],
            correct: q.correct,
            picked: _picked,
            onPick: (i) => _pick(i, q),
          ),
        ];
      case PageQuestionKind.start:
        return [
          Text(l.pageMemAskStart(q.page!), style: tt.titleMedium),
          const SizedBox(height: SirajSpace.s),
          ChoiceBlock(
            arabic: true,
            options: [for (final s in q.starts) verseOpening(arabic[s.surah - 1][s.ayah - 1])],
            correct: q.correct,
            picked: _picked,
            onPick: (i) => _pick(i, q),
          ),
        ];
    }
  }
}

class _Feedback extends StatelessWidget {
  const _Feedback({required this.q, required this.meta, required this.right});
  final PageQuestion q;
  final QuranMeta meta;
  final bool right;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final a = q.ayah ?? q.starts[q.correct];
    final p = meta.pageOf(a);
    return SirajCard(
      child: Row(children: [
        Icon(right ? Icons.check_circle_outline : Icons.info_outline, color: right ? t.primary : t.danger),
        const SizedBox(width: SirajSpace.s),
        Expanded(
          child: Text(
            '${l.surahRef(meta.surah(a.surah).transliteration, a.surah, a.ayah)} · ${l.pageN(p)} · ${isRightPage(p) ? l.pageRight : l.pageLeft}',
          ),
        ),
        IconButton(
          tooltip: l.openVerse,
          icon: const Icon(Icons.menu_book_outlined),
          onPressed: () => context.push(Routes.surah(a.surah, ayah: a.ayah)),
        ),
      ]),
    );
  }
}
