import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../content/content_models.dart';
import '../content/content_widgets.dart';
import '../hifz/hifz_state.dart';
import '../quran/data/quran_repository.dart';
import '../quran/data/quran_user_state.dart';
import '../study/study_state.dart';

/// Spaced-repetition cards for duas the user wants to learn by heart
/// (same schedule as Hifz). dua id -> card.
class DuaMemoController extends Notifier<Map<String, HifzCard>> {
  @override
  Map<String, HifzCard> build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.duaMemo);
    return {
      if (j != null)
        for (final e in j.entries) e.key: ?HifzCard.fromJson(e.value),
    };
  }

  Future<void> _save(Map<String, HifzCard> m) async {
    state = m;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.duaMemo, {for (final e in m.entries) e.key: e.value.toJson()});
  }

  Future<void> toggle(String id, DateTime today) {
    if (state.containsKey(id)) return _save({...state}..remove(id));
    return _save({...state, id: HifzCard(due: DateTime(today.year, today.month, today.day))});
  }

  Future<void> review(String id, Recall r, DateTime today) async {
    final c = state[id];
    if (c == null) return;
    await _save({...state, id: c.review(r, today)});
    await ref.read(studyLogProvider.notifier).record(StudyArea.duas, wrong: r == Recall.again, today: today);
  }
}

final duaMemoProvider = NotifierProvider<DuaMemoController, Map<String, HifzCard>>(DuaMemoController.new);

/// Ids of duas due on [today], in the order of the library.
List<String> dueDuas(Map<String, HifzCard> cards, Iterable<Dua> library, DateTime today) {
  final day = DateTime(today.year, today.month, today.day);
  return [for (final d in library) if (cards[d.id] case final c? when !c.due.isAfter(day)) d.id];
}

/// Button on a dua card: add to / remove from the memorisation list.
class DuaMemoButton extends ConsumerWidget {
  const DuaMemoButton({super.key, required this.duaId});
  final String duaId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final on = ref.watch(duaMemoProvider).containsKey(duaId);
    return IconButton(
      tooltip: on ? l.duaMemoRemove : l.duaMemoAdd,
      onPressed: () => ref.read(duaMemoProvider.notifier).toggle(duaId, ref.read(todayProvider)),
      icon: Icon(on ? Icons.school : Icons.school_outlined, color: on ? t.primary : t.textSecondary),
    );
  }
}

/// Entry card on the duas screen.
class DuaMemoCard extends ConsumerWidget {
  const DuaMemoCard({super.key, required this.lib, required this.onOpen});
  final ContentLibrary lib;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final cards = ref.watch(duaMemoProvider);
    final due = dueDuas(cards, lib.duas, ref.watch(todayProvider)).length;
    return SirajCard(
      onTap: onOpen,
      child: Row(children: [
        Icon(Icons.school_outlined, color: t.primary),
        const SizedBox(width: SirajSpace.m),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.duaMemoTitle, style: Theme.of(context).textTheme.titleMedium),
            Text(
              cards.isEmpty ? l.duaMemoEmpty : (due == 0 ? l.hifzNothingDue : l.duaMemoDue(due)),
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ]),
        ),
        const CircleChevron(),
      ]),
    );
  }
}

/// Revision session: the meaning is shown, the user recites, then the dua is
/// revealed exactly as in the library (verbatim with its sources).
class DuaMemoScreen extends ConsumerStatefulWidget {
  const DuaMemoScreen({super.key});
  @override
  ConsumerState<DuaMemoScreen> createState() => _DuaMemoScreenState();
}

class _DuaMemoScreenState extends ConsumerState<DuaMemoScreen> {
  List<String>? _queue;
  int _i = 0;
  int _done = 0;
  bool _revealed = false;

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    return SirajPage(
      title: l.duaMemoTitle,
      showBack: true,
      children: [
        ContentGate(builder: (context, lib) {
          final cards = ref.watch(duaMemoProvider);
          final queue = _queue ??= dueDuas(cards, lib.duas, ref.read(todayProvider));
          if (cards.isEmpty) return SirajCard(child: InfoState(icon: Icons.school_outlined, title: l.duaMemoEmpty, body: l.duaMemoHow));
          if (_i >= queue.length) {
            return SirajCard(child: InfoState(icon: Icons.check_circle_outline, title: _done == 0 ? l.hifzNothingDue : l.hifzSessionDone(_done)));
          }
          final dua = lib.duas.firstWhere((d) => d.id == queue[_i]);
          return _session(context, lib, dua, queue);
        }),
      ],
    );
  }

  Widget _session(BuildContext context, ContentLibrary lib, Dua d, List<String> queue) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final lang = context.langCode;
    final category = lib.categories.where((c) => c.id == d.category).map((c) => c.name(lang)).firstOrNull ?? '';
    String? meaning;
    if (d.kind == DuaKind.quran) {
      final tl = ref.watch(quranUserProvider).translationFor(lang);
      final table = tl == null ? null : ref.watch(quranTranslationProvider(tl)).value;
      if (table != null) meaning = [for (final (s, a) in d.ayahs) table[s - 1][a - 1]].join(' ');
    } else if (lang == 'de' && d.de != null) {
      meaning = d.de;
    } else if (d.ref != null && lang != 'ar') {
      meaning = lib.hadith[d.ref]?.en;
    }
    Future<void> rate(Recall r) async {
      final id = queue[_i];
      await ref.read(duaMemoProvider.notifier).review(id, r, ref.read(todayProvider));
      setState(() {
        if (r == Recall.again) queue.add(id);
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
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(category, style: tt.labelLarge?.copyWith(color: t.textSecondary)),
          const SizedBox(height: SirajSpace.s),
          Text(l.duaMemoPrompt, style: tt.bodySmall),
          if (meaning != null) ...[
            const SizedBox(height: SirajSpace.s),
            Text(meaning, style: tt.bodyLarge),
          ],
        ]),
      ),
      const SizedBox(height: SirajSpace.m),
      if (!_revealed)
        FilledButton.icon(onPressed: () => setState(() => _revealed = true), icon: const Icon(Icons.visibility_outlined), label: Text(l.hifzReveal))
      else ...[
        DuaCard(dua: d, lib: lib),
        const SizedBox(height: SirajSpace.m),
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
                  ? FilledButton(onPressed: () => rate(r), child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis))
                  : OutlinedButton(
                      style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 4)),
                      onPressed: () => rate(r),
                      child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
                    ),
            ),
          ],
        ]),
      ],
    ]);
  }
}
