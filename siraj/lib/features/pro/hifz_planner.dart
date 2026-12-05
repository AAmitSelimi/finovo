import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../hifz/hifz_state.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import '../study/study_widgets.dart';
import 'pro_screen.dart';

/// Hifz-Planer: how many revisions are due on each of the next days (from
/// the spaced-repetition schedule as it stands today) and how long a goal
/// takes at a chosen pace. Plain arithmetic on the user's own plan.

/// Revisions due per day for [days] days; day 0 includes overdue ones.
List<int> reviewForecast(HifzState h, DateTime today, int days) {
  final d0 = DateTime.utc(today.year, today.month, today.day);
  final out = List.filled(days, 0);
  for (final c in h.cards.values) {
    final i = DateTime.utc(c.due.year, c.due.month, c.due.day).difference(d0).inDays;
    if (i < days) out[max(0, i)]++;
  }
  return out;
}

/// Ayahs of the goal (0 = whole Quran, else a surah) not yet in the plan.
int remainingAyahs(QuranMeta m, HifzState h, int scope) {
  final inPlan = <String>{for (final r in h.ranges) for (final a in r.ayahs) a.key};
  if (scope == 0) return QuranMeta.totalAyahs - inPlan.length;
  final n = m.surah(scope).ayahCount;
  return n - [for (var a = 1; a <= n; a++) if (inPlan.contains('$scope:$a')) a].length;
}

/// Day on which the last new ayah is added at [perDay] new ayahs a day,
/// starting [today]; null when nothing is left.
DateTime? finishDate(int remaining, int perDay, DateTime today) {
  if (remaining <= 0) return null;
  final days = (remaining / max(1, perDay)).ceil();
  return DateTime(today.year, today.month, today.day + days - 1);
}

/// New ayahs per day needed to finish by [target] (inclusive).
int perDayFor(int remaining, DateTime today, DateTime target) {
  final days = DateTime.utc(target.year, target.month, target.day).difference(DateTime.utc(today.year, today.month, today.day)).inDays + 1;
  return remaining <= 0 ? 0 : (remaining / max(1, days)).ceil();
}

class HifzGoal {
  const HifzGoal({this.scope = 0, this.perDay = 3});
  final int scope, perDay;
}

class HifzGoalController extends Notifier<HifzGoal> {
  @override
  HifzGoal build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.proHifzGoal);
    final s = (j?['s'] as num?)?.toInt() ?? 0, p = (j?['p'] as num?)?.toInt() ?? 3;
    return HifzGoal(scope: s.clamp(0, 114), perDay: p.clamp(1, 50));
  }

  Future<void> set(HifzGoal g) async {
    state = g;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.proHifzGoal, {'s': g.scope, 'p': g.perDay});
  }
}

final hifzGoalProvider = NotifierProvider<HifzGoalController, HifzGoal>(HifzGoalController.new);

const forecastDays = 30;

class HifzPlannerScreen extends ConsumerWidget {
  const HifzPlannerScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final hifz = ref.watch(hifzProvider);
    final goal = ref.watch(hifzGoalProvider);
    final today = ref.watch(todayProvider);
    final fmt = DateFormat.yMMMMd(context.langCode);
    final body = <Widget>[Text(l.plannerDesc, style: tt.bodyMedium), const SizedBox(height: SirajSpace.m)];
    if (meta == null) {
      body.add(const LinearProgressIndicator());
    } else {
      final fc = reviewForecast(hifz, today, forecastDays);
      final peak = fc.fold<int>(0, max);
      final week = fc.take(7).fold<int>(0, (a, b) => a + b);
      final remaining = remainingAyahs(meta, hifz, goal.scope);
      final end = finishDate(remaining, goal.perDay, today);
      body.addAll([
        SectionHeader(l.plannerForecast, icon: Icons.event_repeat),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Text(l.plannerToday(fc.first), style: tt.titleMedium),
            Text(l.plannerWeek(week, peak), style: tt.bodySmall),
            const SizedBox(height: SirajSpace.s),
            SizedBox(
              height: 80,
              child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
                for (final (i, n) in fc.indexed)
                  Expanded(
                    child: Tooltip(
                      message: '${fmt.format(DateTime(today.year, today.month, today.day + i))}: $n',
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 1),
                        height: peak == 0 ? 2 : max(2, 76 * n / peak),
                        color: i == 0 ? t.accent : t.primary,
                      ),
                    ),
                  ),
              ]),
            ),
            Row(children: [
              Text(l.today, style: tt.labelSmall),
              const Spacer(),
              Text(l.plannerInDays(forecastDays - 1), style: tt.labelSmall),
            ]),
            const SizedBox(height: 4),
            Text(l.plannerForecastNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        SectionHeader(l.plannerGoal, icon: Icons.flag_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            DropdownButtonFormField<int>(
              initialValue: goal.scope,
              isExpanded: true,
              decoration: InputDecoration(labelText: l.plannerScope),
              items: [
                DropdownMenuItem(value: 0, child: Text(l.plannerWholeQuran)),
                for (final s in meta.surahs) DropdownMenuItem(value: s.number, child: Text('${s.number}. ${s.transliteration}')),
              ],
              onChanged: (v) => ref.read(hifzGoalProvider.notifier).set(HifzGoal(scope: v ?? 0, perDay: goal.perDay)),
            ),
            const SizedBox(height: SirajSpace.s),
            Text(l.plannerPace(goal.perDay), style: tt.bodyMedium),
            Slider(
              value: goal.perDay.toDouble(),
              min: 1,
              max: 30,
              divisions: 29,
              label: '${goal.perDay}',
              onChanged: (v) => ref.read(hifzGoalProvider.notifier).set(HifzGoal(scope: goal.scope, perDay: v.round())),
            ),
            Text(l.plannerRemaining(remaining), style: tt.bodyMedium),
            const SizedBox(height: 4),
            Text(
              end == null ? l.plannerDone : l.plannerFinish(fmt.format(end), end.difference(DateTime(today.year, today.month, today.day)).inDays + 1),
              style: tt.titleMedium?.copyWith(color: t.primary),
            ),
            if (end != null) ...[
              const SizedBox(height: SirajSpace.s),
              Wrap(spacing: SirajSpace.s, runSpacing: 4, children: [
                for (final months in [3, 6, 12])
                  SirajChip(l.plannerByMonths(months, perDayFor(remaining, today, DateTime(today.year, today.month + months, today.day)))),
              ]),
            ],
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        SourceNote(l.plannerNote),
      ]);
    }
    return SirajPage(title: l.plannerTitle, showBack: true, children: [
      ProGate(body: l.plannerDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}
