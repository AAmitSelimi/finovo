import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../../core/clock.dart';
import '../../../core/design/siraj_tokens.dart';
import '../../../core/l10n/locale_controller.dart';
import '../../../core/widgets/components.dart';
import '../data/prayer_providers.dart';
import '../domain/prayer_calculator.dart';
import '../domain/prayer_models.dart';
import '../presentation/prayer_labels.dart';
import 'prayer_log.dart';

/// Private prayer diary with qada counter.
class PrayerLogScreen extends ConsumerStatefulWidget {
  const PrayerLogScreen({super.key});
  @override
  ConsumerState<PrayerLogScreen> createState() => _PrayerLogScreenState();
}

class _PrayerLogScreenState extends ConsumerState<PrayerLogScreen> {
  int _back = 0; // days before today

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final log = ref.watch(prayerLogProvider);
    final today = ref.watch(todayProvider);
    final now = ref.watch(minuteProvider);
    final loc = ref.watch(locationProvider);
    final settings = ref.watch(prayerSettingsProvider);
    final day = DateTime(today.year, today.month, today.day - _back);
    final times = loc == null ? null : PrayerCalculator.forDay(loc, settings, day);
    final ctl = ref.read(prayerLogProvider.notifier);

    String summaryText(int n) {
      final s = log.summary(today, n);
      return s.logged == 0 ? l.logSummaryEmpty : l.logSummary(s.prayed, s.logged, s.onTime);
    }

    return SirajPage(
      title: l.prayerLogTitle,
      showBack: true,
      children: [
        Row(children: [
          Icon(Icons.lock_outline, size: 18, color: t.textSecondary),
          const SizedBox(width: SirajSpace.s),
          Expanded(child: Text(l.prayerLogPrivacy, style: tt.bodySmall?.copyWith(color: t.textSecondary))),
        ]),
        const SizedBox(height: SirajSpace.m),
        Row(children: [
          IconButton(
            tooltip: l.previousDay,
            onPressed: _back >= 60 ? null : () => setState(() => _back++),
            icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_right : Icons.chevron_left),
          ),
          Expanded(
            child: Text(
              _back == 0 ? '${l.today} · ${DateFormat.MMMMEEEEd(context.langCode).format(day)}' : DateFormat.yMMMMEEEEd(context.langCode).format(day),
              textAlign: TextAlign.center,
              style: tt.titleSmall,
            ),
          ),
          IconButton(
            tooltip: l.nextDay,
            onPressed: _back == 0 ? null : () => setState(() => _back--),
            icon: Icon(Directionality.of(context) == TextDirection.rtl ? Icons.chevron_left : Icons.chevron_right),
          ),
        ]),
        SirajCard(
          child: Column(children: [
            for (final p in fardPrayers) ...[
              Padding(
                padding: const EdgeInsets.symmetric(vertical: SirajSpace.xs),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Expanded(child: Text(prayerLabel(context, p), style: tt.titleMedium)),
                    if (times != null) Text(formatTime(context, times[p]), style: tt.bodySmall),
                  ]),
                  const SizedBox(height: 4),
                  if (times != null && times[p].isAfter(now))
                    Text(l.prayerNotYet, style: tt.bodySmall?.copyWith(color: t.textSecondary))
                  else
                    Wrap(spacing: 6, runSpacing: 4, children: [
                      for (final (m, label) in [
                        (PrayerMark.jamaah, l.markJamaah),
                        (PrayerMark.onTime, l.markOnTime),
                        (PrayerMark.late, l.markLate),
                        (PrayerMark.missed, l.markMissed),
                      ])
                        ChoiceChip(
                          label: Text(label),
                          selected: log.mark(day, p) == m,
                          onSelected: (_) => ctl.setMark(day, p, m),
                        ),
                    ]),
                ]),
              ),
              if (p != fardPrayers.last) Divider(color: t.border),
            ],
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        SectionHeader(l.prayerLogOverview, icon: Icons.insights_outlined),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(l.last7Days, style: tt.labelLarge),
            Text(summaryText(7), style: tt.bodyMedium),
            const SizedBox(height: SirajSpace.s),
            Text(l.last30Days, style: tt.labelLarge),
            Text(summaryText(30), style: tt.bodyMedium),
          ]),
        ),
        const SizedBox(height: SirajSpace.l),
        SectionHeader(l.qadaTitle, icon: Icons.history),
        const SizedBox(height: SirajSpace.s),
        SirajCard(
          padding: const EdgeInsets.symmetric(vertical: SirajSpace.s),
          child: Column(children: [
            for (final p in fardPrayers)
              ListTile(
                title: Text(prayerLabel(context, p)),
                subtitle: Text(l.prayerQadaOpen(log.outstanding(p))),
                onTap: () => _editEarlier(p, log.qadaEarlier[p] ?? 0),
                trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                  IconButton(
                    tooltip: l.qadaUndo,
                    onPressed: (log.qadaDone[p] ?? 0) == 0 ? null : () => ctl.addDone(p, -1),
                    icon: const Icon(Icons.undo),
                  ),
                  FilledButton.tonal(
                    onPressed: log.outstanding(p) == 0 ? null : () => ctl.addDone(p, 1),
                    child: Text(l.qadaMadeUpOne),
                  ),
                ]),
              ),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
        Text(l.qadaNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
      ],
    );
  }

  Future<void> _editEarlier(PrayerName p, int current) async {
    final l = context.l10n;
    final c = TextEditingController(text: '$current');
    final v = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('${l.qadaEarlier} · ${prayerLabel(context, p)}'),
        content: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(l.qadaEarlierDesc),
          TextField(
            controller: c,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            autofocus: true,
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, int.tryParse(c.text) ?? 0), child: Text(l.save)),
        ],
      ),
    );
    c.dispose();
    if (v != null) await ref.read(prayerLogProvider.notifier).setEarlier(p, v);
  }
}
