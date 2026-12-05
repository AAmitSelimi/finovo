import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../hifz/hifz_state.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import '../quran/tools/similar_ayahs.dart';
import '../study/study_state.dart';
import '../study/study_widgets.dart';
import 'pro_screen.dart';

/// Verwechslungs-Trainer for near-identical ayahs (mutashabihat). The pairs
/// come from the precomputed list (assets/quran/similar.json), the marked
/// differences from a word comparison of the verified text. The verse text
/// itself is only displayed, never changed.

class SimilarPair {
  const SimilarPair(this.a, this.b);
  final AyahRef a, b;
  String get key => '${a.key}|${b.key}';

  static SimilarPair? parse(String k) {
    final p = k.split('|');
    if (p.length != 2) return null;
    final a = AyahRef.parse(p[0]), b = AyahRef.parse(p[1]);
    return a == null || b == null ? null : SimilarPair(a, b);
  }
}

String _verse(VerseTable t, AyahRef r) => t[r.surah - 1][r.ayah - 1];

/// Every pair once (first ayah in mushaf order), only pairs whose texts
/// differ in at least one word, optionally only where [keep] holds for one
/// of the two ayahs.
List<SimilarPair> similarPairs(Map<String, List<AyahRef>> sim, VerseTable arabic, {bool Function(AyahRef)? keep}) {
  final out = <SimilarPair>[];
  for (final e in sim.entries) {
    final a = AyahRef.parse(e.key)!;
    for (final b in e.value) {
      if (a.compareTo(b) >= 0) continue;
      if (keep != null && !keep(a) && !keep(b)) continue;
      if (!diffWords(_verse(arabic, a), _verse(arabic, b)).any((w) => w.differs)) continue;
      out.add(SimilarPair(a, b));
    }
  }
  out.sort((x, y) => x.a.compareTo(y.a) != 0 ? x.a.compareTo(y.a) : x.b.compareTo(y.b));
  return out;
}

class ConfusionDeckController extends SrsDeckController {
  @override
  String get prefKey => PrefKeys.proConfusions;
}

/// Pairs the user mixed up (key = [SimilarPair.key]), repeated with the
/// Hifz schedule.
final confusionDeckProvider = NotifierProvider<ConfusionDeckController, Map<String, HifzCard>>(ConfusionDeckController.new);

/// A verse with the words that differ from [other] marked.
class DiffVerse extends StatelessWidget {
  const DiffVerse({super.key, required this.text, required this.other, this.size = 22});
  final String text, other;
  final double size;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final words = diffWords(text, other);
    return Text.rich(
      TextSpan(children: [
        for (final (i, w) in words.indexed) ...[
          if (i > 0) const TextSpan(text: ' '),
          TextSpan(text: w.text, style: w.differs ? TextStyle(color: t.accent, backgroundColor: t.accentSoft) : null),
        ],
      ]),
      textDirection: TextDirection.rtl,
      textAlign: TextAlign.right,
      style: quranTextStyle(t, size),
    );
  }
}

class PairCard extends ConsumerWidget {
  const PairCard({super.key, required this.pair});
  final SimilarPair pair;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final arabic = ref.watch(quranArabicProvider).value;
    if (meta == null || arabic == null) return const SizedBox.shrink();
    Widget side(AyahRef r, AyahRef o) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(l.surahRef(meta.surah(r.surah).transliteration, r.surah, r.ayah), style: tt.labelMedium),
          DiffVerse(text: _verse(arabic, r), other: _verse(arabic, o)),
        ]);
    return SirajCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        side(pair.a, pair.b),
        const Divider(height: SirajSpace.l),
        side(pair.b, pair.a),
      ]),
    );
  }
}

class MutashabihatScreen extends ConsumerStatefulWidget {
  const MutashabihatScreen({super.key, this.random});
  final Random? random;

  @override
  ConsumerState<MutashabihatScreen> createState() => _MutashabihatScreenState();
}

class _MutashabihatScreenState extends ConsumerState<MutashabihatScreen> {
  late final Random _rnd = widget.random ?? Random();
  bool _onlyHifz = true;
  bool _drill = false;
  List<SimilarPair> _queue = const [];
  int _i = 0, _right = 0;
  bool _showB = false;
  int? _picked;
  int _visible = 20;

  void _start(List<SimilarPair> pairs) {
    final deck = ref.read(confusionDeckProvider);
    final due = dueKeys(deck, ref.read(todayProvider));
    final dueSet = due.toSet();
    final rest = [...pairs.where((p) => !dueSet.contains(p.key))]..shuffle(_rnd);
    setState(() {
      _queue = [...due.map(SimilarPair.parse).whereType<SimilarPair>(), ...rest].take(10).toList();
      _i = 0;
      _right = 0;
      _picked = null;
      _showB = _rnd.nextBool();
      _drill = _queue.isNotEmpty;
    });
  }

  Future<void> _answer(int i) async {
    final p = _queue[_i];
    final correct = _showB ? 1 : 0;
    setState(() {
      _picked = i;
      if (i == correct) _right++;
    });
    final deck = ref.read(confusionDeckProvider.notifier);
    final today = ref.read(todayProvider);
    if (i != correct) {
      await deck.add(p.key, today);
      await deck.review(p.key, Recall.again, today);
    } else if (ref.read(confusionDeckProvider).containsKey(p.key)) {
      await deck.review(p.key, Recall.good, today);
    }
  }

  void _next() => setState(() {
        _i++;
        _picked = null;
        _showB = _rnd.nextBool();
      });

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final sim = ref.watch(similarAyahsProvider).value;
    final arabic = ref.watch(quranArabicProvider).value;
    final meta = ref.watch(quranMetaProvider).value;
    final hifz = ref.watch(hifzProvider);
    final deck = ref.watch(confusionDeckProvider);
    final body = <Widget>[];
    if (sim == null || arabic == null || meta == null) {
      body.add(const LinearProgressIndicator());
    } else {
      final useHifz = _onlyHifz && hifz.ranges.isNotEmpty;
      final pairs = similarPairs(sim, arabic, keep: useHifz ? (r) => hifz.ranges.any((x) => x.contains(r)) : null);
      String label(AyahRef r) => l.surahRef(meta.surah(r.surah).transliteration, r.surah, r.ayah);
      body.addAll([
        Text(l.mutaDesc, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.s),
        if (hifz.ranges.isNotEmpty)
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.mutaOnlyHifz),
            value: _onlyHifz,
            onChanged: _drill ? null : (v) => setState(() => _onlyHifz = v),
          ),
        Text(l.mutaPairCount(pairs.length, deck.length), style: tt.labelMedium?.copyWith(color: t.textSecondary)),
        const SizedBox(height: SirajSpace.m),
      ]);
      if (_drill && _i < _queue.length) {
        final p = _queue[_i];
        final shown = _showB ? p.b : p.a, other = _showB ? p.a : p.b;
        body.addAll([
          Text(l.stepsDone(_i + 1, _queue.length), style: tt.labelMedium?.copyWith(color: t.textSecondary)),
          const SizedBox(height: SirajSpace.s),
          Text(l.mutaWhich, style: tt.titleMedium),
          const SizedBox(height: SirajSpace.s),
          SirajCard(
            child: _picked == null
                ? Text(_verse(arabic, shown), textDirection: TextDirection.rtl, textAlign: TextAlign.right, style: quranTextStyle(t, 22))
                : DiffVerse(text: _verse(arabic, shown), other: _verse(arabic, other)),
          ),
          const SizedBox(height: SirajSpace.s),
          ChoiceBlock(options: [label(p.a), label(p.b)], correct: _showB ? 1 : 0, picked: _picked, onPick: _answer),
          if (_picked != null) ...[
            Text(l.mutaCompare, style: tt.titleSmall),
            const SizedBox(height: SirajSpace.s),
            PairCard(pair: p),
            const SizedBox(height: SirajSpace.s),
            FilledButton(onPressed: _next, child: Text(l.next)),
          ],
        ]);
      } else if (_drill) {
        body.add(SirajCard(
          child: InfoState(
            icon: Icons.emoji_events_outlined,
            title: l.quizResult(_right, _queue.length),
            body: l.mutaSavedHint,
            action: FilledButton(onPressed: () => setState(() => _drill = false), child: Text(l.mutaBackToList)),
          ),
        ));
      } else if (pairs.isEmpty) {
        body.add(SirajCard(child: InfoState(icon: Icons.compare_arrows, title: l.mutaNone)));
      } else {
        body.addAll([
          FilledButton.icon(onPressed: () => _start(pairs), icon: const Icon(Icons.quiz_outlined), label: Text(l.mutaStartDrill)),
          const SizedBox(height: SirajSpace.m),
          for (final p in pairs.take(_visible)) ...[PairCard(pair: p), const SizedBox(height: SirajSpace.s)],
          if (pairs.length > _visible)
            OutlinedButton(onPressed: () => setState(() => _visible += 20), child: Text(l.showMore)),
        ]);
      }
      body.addAll([const SizedBox(height: SirajSpace.l), SourceNote(l.mutaSource)]);
    }
    return SirajPage(title: l.mutaTitle, showBack: true, children: [
      ProGate(body: l.mutaDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}
