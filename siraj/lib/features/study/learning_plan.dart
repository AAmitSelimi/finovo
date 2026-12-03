import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../hifz/hifz_state.dart';
import '../learn/dua_memo.dart';
import '../quran/data/quran_repository.dart';
import '../quran/khatm/khatm_plan.dart';
import 'daily_challenge.dart';
import 'journey.dart';
import 'morphology.dart';
import 'study_state.dart';
import 'word_quiz.dart';

enum PlanArea { hifz, words, duas }

/// Priority of a due card: forgotten (last answer "again") before overdue
/// before due today.
enum PlanTier { forgotten, overdue, due }

PlanTier planTier(HifzCard c, DateTime today) {
  if (c.reps == 0 && c.lapses > 0) return PlanTier.forgotten;
  return c.due.isBefore(dayOf(today)) ? PlanTier.overdue : PlanTier.due;
}

class PlanItem {
  const PlanItem(this.area, this.key, this.tier, this.due);
  final PlanArea area;
  final String key;
  final PlanTier tier;
  final DateTime due;
}

/// Today's revision: all due cards of all decks, forgotten first, then the
/// longest overdue, cut to [capacity]. What does not fit waits for tomorrow.
List<PlanItem> planRevision({
  required Map<PlanArea, Map<String, HifzCard>> decks,
  required DateTime today,
  required int capacity,
}) {
  final day = dayOf(today);
  final items = [
    for (final d in decks.entries)
      for (final e in d.value.entries)
        if (!e.value.due.isAfter(day)) PlanItem(d.key, e.key, planTier(e.value, today), e.value.due),
  ];
  items.sort((a, b) {
    final t = a.tier.index.compareTo(b.tier.index);
    if (t != 0) return t;
    final d = a.due.compareTo(b.due);
    if (d != 0) return d;
    return a.area.index.compareTo(b.area.index);
  });
  return items.take(capacity).toList();
}

/// Weak cards per area (forgotten repeatedly or low ease).
Map<PlanArea, int> weakCounts(Map<PlanArea, Map<String, HifzCard>> decks) => {
      for (final d in decks.entries) d.key: d.value.values.where(isWeak).length,
    };

/// Daily revision target.
class StudyCapacity extends Notifier<int> {
  @override
  int build() => ref.watch(sharedPrefsProvider).getInt(PrefKeys.studyCapacity) ?? 30;

  Future<void> set(int v) async {
    state = v;
    await ref.read(sharedPrefsProvider).setInt(PrefKeys.studyCapacity, v);
  }
}

final studyCapacityProvider = NotifierProvider<StudyCapacity, int>(StudyCapacity.new);

Map<PlanArea, Map<String, HifzCard>> _decks(WidgetRef ref) => {
      PlanArea.hifz: ref.watch(hifzProvider).cards,
      PlanArea.words: ref.watch(wordDeckProvider),
      PlanArea.duas: ref.watch(duaMemoProvider),
    };

/// Compact entry card on the Learn tab.
class StudyPlanCard extends ConsumerWidget {
  const StudyPlanCard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final today = ref.watch(todayProvider);
    final plan = planRevision(decks: _decks(ref), today: today, capacity: ref.watch(studyCapacityProvider));
    final ch = ref.watch(challengeProvider);
    final challengeOpen = ch.day != dayKey(today) || ch.answers.length < ch.today.length;
    return SirajCard(
      color: t.heroBackground,
      onTap: () => context.push(Routes.studyPlan),
      child: Row(children: [
        Icon(Icons.event_note_outlined, color: t.heroForeground, size: 30),
        const SizedBox(width: SirajSpace.m),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.planTitle, style: tt.titleMedium?.copyWith(color: t.heroForeground)),
            Text(
              [
                if (plan.isNotEmpty) l.planReviews(plan.length) else l.hifzNothingDue,
                if (challengeOpen) l.challengeTitle,
              ].join(' · '),
              style: tt.bodySmall?.copyWith(color: t.heroForeground),
            ),
          ]),
        ),
        const CircleChevron(onDark: true),
      ]),
    );
  }
}

class StudyPlanScreen extends ConsumerWidget {
  const StudyPlanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final today = ref.watch(todayProvider);
    final decks = _decks(ref);
    final capacity = ref.watch(studyCapacityProvider);
    final plan = planRevision(decks: decks, today: today, capacity: capacity);
    final allDue = planRevision(decks: decks, today: today, capacity: 1 << 30).length;
    final log = ref.watch(studyLogProvider);
    final rate = log.successRate(today);
    final newWords = adaptiveNewPerDay(rate);
    final weak = weakCounts(decks);
    final ch = ref.watch(challengeProvider);
    final challengeDone = ch.day == dayKey(today) && ch.today.isNotEmpty && ch.answers.length >= ch.today.length;
    final journeys = ref.watch(journeysProvider);
    final meta = ref.watch(quranMetaProvider).value;
    final khatm = ref.watch(khatmProvider);

    int count(PlanArea a) => plan.where((x) => x.area == a).length;
    int tier(PlanArea a, PlanTier tr) => plan.where((x) => x.area == a && x.tier == tr).length;

    String areaLabel(PlanArea a) => switch (a) { PlanArea.hifz => l.hifzTitle, PlanArea.words => l.wordCards, PlanArea.duas => l.duaMemoTitle };
    String areaRoute(PlanArea a) => switch (a) { PlanArea.hifz => Routes.hifzReview, PlanArea.words => Routes.wordReview, PlanArea.duas => Routes.duaMemo };
    IconData areaIcon(PlanArea a) => switch (a) { PlanArea.hifz => Icons.psychology_outlined, PlanArea.words => Icons.style_outlined, PlanArea.duas => Icons.volunteer_activism_outlined };

    // Next open journey section.
    (int, int)? nextSection;
    if (meta != null) {
      for (final e in journeys.entries) {
        final n = journeySections(meta, e.key).length;
        final open = [for (var i = 0; i < n; i++) if (!e.value.done.contains(i)) i];
        if (open.isNotEmpty) {
          nextSection = (e.key, open.first);
          break;
        }
      }
    }

    final areaStats = [
      for (final a in StudyArea.values)
        if (log.successRate(today, area: a) case final r?) (a, r),
    ];
    final weakAreas = [for (final (a, r) in areaStats) if (r < 0.7) a];

    return SirajPage(title: l.planTitle, showBack: true, children: [
      Text(l.planDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.planToday, icon: Icons.today_outlined),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          for (final a in PlanArea.values)
            if (count(a) > 0)
              ListTile(
                leading: Icon(areaIcon(a), color: t.primary),
                title: Text('${areaLabel(a)} · ${count(a)}'),
                subtitle: Text([
                  if (tier(a, PlanTier.forgotten) > 0) l.planForgotten(tier(a, PlanTier.forgotten)),
                  if (tier(a, PlanTier.overdue) > 0) l.planOverdue(tier(a, PlanTier.overdue)),
                  if (tier(a, PlanTier.due) > 0) l.planDueToday(tier(a, PlanTier.due)),
                ].join(' · ')),
                trailing: const CircleChevron(),
                onTap: () => context.push(areaRoute(a)),
              ),
          if (plan.isEmpty) ListTile(leading: Icon(Icons.check_circle_outline, color: t.primary), title: Text(l.hifzNothingDue)),
          ListTile(
            leading: Icon(challengeDone ? Icons.check_circle : Icons.bolt_outlined, color: t.primary),
            title: Text(l.challengeTitle),
            subtitle: Text(challengeDone ? l.planChallengeDone : l.planChallengeOpen),
            trailing: const CircleChevron(),
            onTap: () => context.push(Routes.challenge),
          ),
          if (nextSection case (final s, final i)?)
            ListTile(
              leading: Icon(Icons.route_outlined, color: t.primary),
              title: Text(l.journeysTitle),
              subtitle: Text('${meta!.surah(s).transliteration} · ${l.journeySection(i + 1)}'),
              trailing: const CircleChevron(),
              onTap: () => context.push(Routes.journeySection(s, i)),
            ),
          if (khatm != null && !khatm.finished)
            ListTile(
              leading: Icon(Icons.auto_stories_outlined, color: t.primary),
              title: Text(l.khatmTitle),
              subtitle: Text(khatm.today(today).complete ? l.khatmTodayDone : l.khatmToday(khatm.today(today).fromPage, khatm.today(today).toPage)),
              trailing: const CircleChevron(),
              onTap: () => context.push(Routes.khatm),
            ),
        ]),
      ),
      if (allDue > plan.length) ...[
        const SizedBox(height: SirajSpace.s),
        Text(l.planDeferred(allDue - plan.length), style: tt.bodySmall?.copyWith(color: t.textSecondary)),
      ],
      const SizedBox(height: SirajSpace.m),
      Text(l.planCapacity, style: tt.labelLarge),
      Wrap(spacing: 6, children: [
        for (final c in [15, 30, 60]) ChoiceChip(label: Text('$c'), selected: capacity == c, onSelected: (_) => ref.read(studyCapacityProvider.notifier).set(c)),
      ]),
      const SizedBox(height: SirajSpace.l),
      SectionHeader(l.planAdapt, icon: Icons.tune),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          Text(rate == null ? l.planNoData : l.planRate((rate * 100).round()), style: tt.bodyMedium),
          const SizedBox(height: 4),
          Text(l.planNewWords(newWords), style: tt.bodyMedium),
          const SizedBox(height: SirajSpace.s),
          _AddNewWords(count: newWords),
        ]),
      ),
      const SizedBox(height: SirajSpace.l),
      SectionHeader(l.planWeak, icon: Icons.trending_down),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          for (final (a, r) in areaStats) Text('${studyAreaLabel(l, a)}: ${(r * 100).round()} %', style: tt.bodyMedium?.copyWith(color: r < 0.7 ? t.danger : null)),
          if (areaStats.isEmpty) Text(l.planNoData, style: tt.bodyMedium),
          for (final a in PlanArea.values)
            if ((weak[a] ?? 0) > 0) Text(l.planWeakCards(areaLabel(a), weak[a]!), style: tt.bodySmall),
          if (weakAreas.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(l.planWeakHint, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
          ],
        ]),
      ),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        padding: EdgeInsets.zero,
        child: ListTile(
          leading: Icon(Icons.insights_outlined, color: t.primary),
          title: Text(l.statsTitle),
          subtitle: Text(l.proTitle),
          trailing: const Icon(Icons.workspace_premium_outlined),
          onTap: () => context.push(Routes.learningStats),
        ),
      ),
      const SizedBox(height: SirajSpace.m),
      Text(l.planPrivacy, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
    ]);
  }
}

/// Adds the next most frequent Quran words that are not yet in the deck.
class _AddNewWords extends ConsumerWidget {
  const _AddNewWords({required this.count});
  final int count;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final m = ref.watch(quranMorphologyProvider).value;
    if (m == null) return const SizedBox.shrink();
    final deck = ref.watch(wordDeckProvider);
    final next = [for (final x in m.studyLemmas) if (!deck.containsKey(lemmaKey(m, x))) x].take(count).toList();
    if (next.isEmpty) return const SizedBox.shrink();
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: OutlinedButton.icon(
        onPressed: () async {
          final today = ref.read(todayProvider);
          for (final x in next) {
            await ref.read(wordDeckProvider.notifier).add(lemmaKey(m, x), today);
          }
        },
        icon: const Icon(Icons.add),
        label: Text(l.planAddWords(next.length)),
      ),
    );
  }
}

String studyAreaLabel(AppLocalizations l, StudyArea a) => switch (a) {
      StudyArea.hifz => l.hifzTitle,
      StudyArea.duas => l.duaMemoTitle,
      StudyArea.words => l.wordCards,
      StudyArea.challenge => l.challengeTitle,
      StudyArea.exam => l.examTitle,
    };
