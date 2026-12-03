import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/router/app_router.dart';
import '../../core/widgets/components.dart';
import '../calendar/hijri.dart';
import '../content/content_widgets.dart';
import '../prayer/data/prayer_providers.dart';
import '../prayer/domain/prayer_calculator.dart';
import '../prayer/domain/prayer_models.dart';
import '../prayer/presentation/prayer_labels.dart';
import '../quran/data/quran_repository.dart';
import 'ramadan_logic.dart';
import 'ramadan_state.dart';

final ramadanRangeProvider = Provider<RamadanRange>((ref) {
  final today = ref.watch(todayProvider);
  return ramadanFor(today, offsetDays: ref.watch(hijriOffsetProvider));
});

class RamadanScreen extends ConsumerWidget {
  const RamadanScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final lang = context.langCode;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final range = ref.watch(ramadanRangeProvider);
    final today = ref.watch(todayProvider);
    final st = ref.watch(ramadanProvider);
    final loc = ref.watch(locationProvider);
    final settings = ref.watch(prayerSettingsProvider);
    final todayIdx = range.indexOf(today);
    final df = DateFormat.yMMMd(lang);
    final dfShort = DateFormat.MMMEd(lang);
    final daysUntil = range.start.difference(DateTime(today.year, today.month, today.day)).inDays;

    return SirajPage(
      title: l.moduleRamadan,
      showBack: true,
      children: [
        SirajCard(
          color: t.heroBackground,
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text('Ramaḍān ${range.hijriYear}', style: tt.headlineSmall?.copyWith(color: t.heroForeground)),
            const SizedBox(height: SirajSpace.xs),
            Text('${df.format(range.start)} – ${df.format(range.end)}', style: tt.bodyMedium?.copyWith(color: t.heroMuted)),
            const SizedBox(height: SirajSpace.m),
            Text(
              todayIdx != null ? l.ramadanDayOf(todayIdx + 1, range.days.length) : l.ramadanStartsIn(daysUntil),
              style: tt.titleMedium?.copyWith(color: t.heroForeground),
            ),
            Text(l.eidAlFitrOn(df.format(range.eidAlFitr)), style: tt.bodySmall?.copyWith(color: t.heroMuted)),
            const SizedBox(height: SirajSpace.s),
            Text(l.ramadanDateNote, style: tt.labelSmall?.copyWith(color: t.heroMuted)),
          ]),
        ),
        const SizedBox(height: SirajSpace.m),
        if (loc == null)
          SirajCard(
            onTap: () => context.push(Routes.prayerLocation),
            child: Row(children: [
              Icon(Icons.location_on_outlined, color: t.primary),
              const SizedBox(width: SirajSpace.m),
              Expanded(child: Text(l.ramadanNeedsLocation)),
              const CircleChevron(),
            ]),
          )
        else
          Builder(builder: (context) {
            final day = todayIdx != null ? today : range.start;
            final times = PrayerCalculator.forDay(loc, settings, day);
            return Row(children: [
              Expanded(child: _TimeTile(label: l.suhoorEnds, time: formatTime(context, times[PrayerName.fajr]), icon: Icons.nights_stay_outlined)),
              const SizedBox(width: SirajSpace.s),
              Expanded(child: _TimeTile(label: l.iftar, time: formatTime(context, times[PrayerName.maghrib]), icon: Icons.wb_twilight)),
            ]);
          }),
        const SizedBox(height: SirajSpace.l),

        // ---- Fasting tracker / calendar
        SectionHeader(l.fastingTracker, icon: Icons.calendar_month_outlined),
        const SizedBox(height: SirajSpace.s),
        Row(children: [
          Expanded(child: _Stat(value: '${st.fastedCount}', label: l.fastsKept)),
          const SizedBox(width: SirajSpace.s),
          Expanded(child: _Stat(value: '${st.missedCount}', label: l.fastsMissed)),
          const SizedBox(width: SirajSpace.s),
          Expanded(child: _Stat(value: '${st.qadaOutstanding}', label: l.qadaOutstanding)),
        ]),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: const EdgeInsets.symmetric(horizontal: SirajSpace.m, vertical: SirajSpace.s),
          child: Row(children: [
            Expanded(child: Text(l.qadaMadeUp(st.qadaDone.length), style: tt.bodyMedium)),
            IconButton(tooltip: l.undo, onPressed: st.qadaDone.isEmpty ? null : () => ref.read(ramadanProvider.notifier).removeLastQada(), icon: const Icon(Icons.remove_circle_outline)),
            FilledButton.tonal(
              onPressed: st.qadaOutstanding == 0 ? null : () => ref.read(ramadanProvider.notifier).addQada(ref.read(clockProvider)()),
              child: Text(l.qadaAdd),
            ),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            for (final (i, d) in range.days.indexed)
              _DayRow(
                index: i,
                date: d,
                label: dfShort.format(d),
                isToday: i == todayIdx,
                future: d.isAfter(today),
                status: st.days[dateKey(d)],
                times: loc == null ? null : PrayerCalculator.forDay(loc, settings, d),
              ),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),

        // ---- Quran plan
        SectionHeader(l.quranPlan, icon: Icons.menu_book_rounded),
        const SizedBox(height: SirajSpace.xs),
        Text(l.quranPlanDesc(st.juzDone.length), style: tt.bodySmall?.copyWith(color: t.textSecondary)),
        const SizedBox(height: SirajSpace.s),
        SirajProgressBar(value: st.juzDone.length / 30),
        const SizedBox(height: SirajSpace.s),
        Wrap(spacing: 6, runSpacing: 6, children: [
          for (var j = 1; j <= 30; j++)
            FilterChip(
              label: Text('$j'),
              selected: st.juzDone.contains(j),
              onSelected: (_) => ref.read(ramadanProvider.notifier).toggleJuz(j),
            ),
        ]),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton.icon(
            onPressed: () async {
              final meta = await ref.read(quranMetaProvider.future);
              final next = [for (var j = 1; j <= 30; j++) if (!st.juzDone.contains(j)) j].firstOrNull ?? 1;
              final s = meta.juzStarts[next - 1];
              if (context.mounted) context.push(Routes.surah(s.surah, ayah: s.ayah));
            },
            icon: const Icon(Icons.play_arrow_rounded),
            label: Text(l.readNextJuz),
          ),
        ),
        const SizedBox(height: SirajSpace.l),

        // ---- Daily goals
        SectionHeader(l.dailyGoals, icon: Icons.flag_outlined, trailing: IconButton(tooltip: l.addGoal, onPressed: () => _addGoal(context, ref), icon: const Icon(Icons.add))),
        const SizedBox(height: SirajSpace.s),
        if (st.goals.isEmpty)
          Text(l.noGoals, style: tt.bodySmall?.copyWith(color: t.textSecondary))
        else
          SirajCard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              for (final (i, g) in st.goals.indexed)
                CheckboxListTile(
                  value: st.goalsDone[dateKey(today)]?.contains(i) ?? false,
                  onChanged: (_) => ref.read(ramadanProvider.notifier).toggleGoal(today, i),
                  title: Text(g),
                  secondary: IconButton(tooltip: l.delete, icon: const Icon(Icons.close), onPressed: () => ref.read(ramadanProvider.notifier).removeGoal(i)),
                ),
            ]),
          ),
        const SizedBox(height: SirajSpace.l),

        // ---- Duas & knowledge
        SectionHeader(l.ramadanDuas, icon: Icons.volunteer_activism_outlined),
        const SizedBox(height: SirajSpace.s),
        ContentGate(builder: (context, lib) {
          final duas = lib.duasIn('ramadan');
          return Column(children: [
            for (final d in duas) ...[DuaCard(dua: d, lib: lib), const SizedBox(height: SirajSpace.s)],
          ]);
        }),
        const SizedBox(height: SirajSpace.m),
        SirajCard(
          padding: EdgeInsets.zero,
          child: Column(children: [
            ListTile(leading: const Icon(Icons.nightlight_round), title: Text(l.lessonFasting), trailing: const CircleChevron(), onTap: () => context.push(Routes.lesson('fasting'))),
            ListTile(leading: const Icon(Icons.celebration_outlined), title: Text(l.eidInfo), trailing: const CircleChevron(), onTap: () => context.push(Routes.lesson('eid'))),
            ListTile(leading: const Icon(Icons.calculate_outlined), title: Text(l.zakatCalculator), trailing: const CircleChevron(), onTap: () => context.push(Routes.zakat)),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.privateDataNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
      ],
    );
  }

  Future<void> _addGoal(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final c = TextEditingController();
    final v = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.addGoal),
        content: TextField(controller: c, autofocus: true, maxLength: 60, decoration: InputDecoration(hintText: l.goalHint)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text), child: Text(l.save)),
        ],
      ),
    );
    if (v != null) await ref.read(ramadanProvider.notifier).addGoal(v);
  }
}

class _TimeTile extends StatelessWidget {
  const _TimeTile({required this.label, required this.time, required this.icon});
  final String label, time;
  final IconData icon;
  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    return SirajCard(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, color: t.accent),
        const SizedBox(height: SirajSpace.s),
        Text(label, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: t.textSecondary)),
        Text(time, style: Theme.of(context).textTheme.headlineSmall),
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => SirajCard(
        padding: const EdgeInsets.all(SirajSpace.m),
        child: Column(children: [
          Text(value, style: Theme.of(context).textTheme.headlineSmall),
          Text(label, textAlign: TextAlign.center, style: Theme.of(context).textTheme.labelSmall),
        ]),
      );
}

class _DayRow extends ConsumerWidget {
  const _DayRow({required this.index, required this.date, required this.label, required this.isToday, required this.future, required this.status, required this.times});
  final int index;
  final DateTime date;
  final String label;
  final bool isToday, future;
  final FastStatus? status;
  final DayPrayerTimes? times;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    Widget btn(FastStatus s, IconData icon, String tip, Color c) => IconButton(
          tooltip: tip,
          visualDensity: VisualDensity.compact,
          isSelected: status == s,
          onPressed: future ? null : () => ref.read(ramadanProvider.notifier).setDay(date, s),
          icon: Icon(icon, color: status == s ? c : t.textSecondary.withValues(alpha: future ? 0.3 : 1)),
        );
    return Container(
      color: isToday ? t.primarySoft : null,
      padding: const EdgeInsets.symmetric(horizontal: SirajSpace.m, vertical: 2),
      child: Row(children: [
        SizedBox(width: 28, child: Text('${index + 1}', style: tt.titleSmall?.copyWith(color: t.primary))),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(label, style: tt.bodyMedium),
            if (times != null)
              Text('${l.suhoorShort} ${formatTime(context, times![PrayerName.fajr])} · ${l.iftarShort} ${formatTime(context, times![PrayerName.maghrib])}',
                  style: tt.labelSmall?.copyWith(color: t.textSecondary)),
          ]),
        ),
        btn(FastStatus.fasted, Icons.check_circle, l.fastStatusFasted, t.primary),
        btn(FastStatus.missed, Icons.cancel, l.fastStatusMissed, t.danger),
        btn(FastStatus.excused, Icons.medical_services_outlined, l.fastStatusExcused, t.accent),
      ]),
    );
  }
}
