import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import '../study/learning_plan.dart';
import '../study/study_state.dart';
import 'pro_screen.dart';

/// (week start, answers, wrong) for the 12 weeks ending with [today]'s week,
/// oldest first. Weeks start on Monday.
List<(DateTime, int, int)> weeklyTotals(StudyLog log, DateTime today, {int weeks = 12}) {
  final monday = DateTime(today.year, today.month, today.day - (today.weekday - 1));
  return [
    for (var w = weeks - 1; w >= 0; w--)
      () {
        final start = DateTime(monday.year, monday.month, monday.day - 7 * w);
        var n = 0, wrong = 0;
        for (var d = 0; d < 7; d++) {
          final day = log.days[dayKey(DateTime(start.year, start.month, start.day + d))];
          for (final v in day?.values ?? const <(int, int)>[]) {
            n += v.$1;
            wrong += v.$2;
          }
        }
        return (start, n, wrong);
      }(),
  ];
}

/// SIRAJ Pro: learning statistics from the local study log.
class LearningStatsScreen extends ConsumerWidget {
  const LearningStatsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    return SirajPage(title: l.statsTitle, showBack: true, children: [ProGate(body: l.proFeatureStats, child: const _Stats())]);
  }
}

class _Stats extends ConsumerWidget {
  const _Stats();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final today = ref.watch(todayProvider);
    final log = ref.watch(studyLogProvider);
    final weeks = weeklyTotals(log, today);
    final max = weeks.fold<int>(0, (m, w) => w.$2 > m ? w.$2 : m);
    final lang = context.langCode;

    if (max == 0) {
      return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Text(l.statsDesc, style: tt.bodyMedium),
        const SizedBox(height: SirajSpace.m),
        SirajCard(child: InfoState(icon: Icons.insights_outlined, title: l.statsNoData)),
      ]);
    }
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Text(l.statsDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
      SectionHeader(l.statsWeekly, icon: Icons.bar_chart),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        child: SizedBox(
          height: 172,
          child: Row(crossAxisAlignment: CrossAxisAlignment.end, children: [
            for (final (start, n, wrong) in weeks)
              Expanded(
                child: Tooltip(
                  message: l.statsWeekOf(DateFormat.MMMd(lang).format(start), n),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                      // correct answers in the main colour, wrong ones stacked on top
                      if (wrong > 0)
                        Container(height: 120 * wrong / max, color: t.danger.withValues(alpha: 0.55)),
                      Container(height: 120 * (n - wrong) / max, color: t.primary),
                      const SizedBox(height: 4),
                      Text(DateFormat.d(lang).format(start), style: tt.labelSmall),
                    ]),
                  ),
                ),
              ),
          ]),
        ),
      ),
      const SizedBox(height: SirajSpace.l),
      SectionHeader(l.statsByArea, icon: Icons.category_outlined),
      const SizedBox(height: SirajSpace.s),
      SirajCard(
        padding: EdgeInsets.zero,
        child: Column(children: [
          for (final a in StudyArea.values)
            if (log.totals(today, n: 84, area: a) case (final n, final wrong) when n > 0)
              ListTile(
                title: Text(studyAreaLabel(l, a)),
                subtitle: Text(l.statsAreaLine(n, ((n - wrong) * 100 / n).round())),
              ),
        ]),
      ),
      const SizedBox(height: SirajSpace.s),
      Text(l.statsKept, style: tt.bodySmall?.copyWith(color: t.textSecondary)),
    ]);
  }
}
