import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_theme.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/widgets/components.dart';
import 'tasbih_controller.dart';

String dhikrMeaning(BuildContext context, String id) {
  final l = context.l10n;
  return switch (id) {
    'subhanallah' => l.dhikrSubhanallah,
    'alhamdulillah' => l.dhikrAlhamdulillah,
    'allahuakbar' => l.dhikrAllahuakbar,
    'lailahaillallah' => l.dhikrLailahaillallah,
    'astaghfirullah' => l.dhikrAstaghfirullah,
    'subhanallahwabihamdihi' => l.dhikrSubhanallahWabihamdihi,
    'lahawla' => l.dhikrLahawla,
    'salawat' => l.dhikrSalawat,
    _ => '',
  };
}

class TasbihScreen extends ConsumerWidget {
  const TasbihScreen({super.key});

  Future<void> _tap(BuildContext context, WidgetRef ref) async {
    final s = ref.read(tasbihProvider);
    final reached = await ref.read(tasbihProvider.notifier).increment();
    if (s.vibration) {
      reached ? HapticFeedback.heavyImpact() : HapticFeedback.selectionClick();
    }
    if (reached && context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(context.l10n.targetReached)));
    }
  }

  Future<void> _confirmReset(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.resetCounterTitle),
        content: Text(l.resetCounterBody),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.reset)),
        ],
      ),
    );
    if (ok == true) await ref.read(tasbihProvider.notifier).reset();
  }

  Future<void> _pickTarget(BuildContext context, WidgetRef ref) async {
    final l = context.l10n;
    final current = ref.read(tasbihProvider).target;
    final controller = TextEditingController(text: '$current');
    final v = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.target),
        content: Column(mainAxisSize: MainAxisSize.min, children: [
          Wrap(spacing: 8, children: [
            for (final n in [33, 99, 100, 1000])
              ActionChip(label: Text('$n'), onPressed: () => Navigator.pop(ctx, n)),
            ActionChip(label: Text(l.noTarget), onPressed: () => Navigator.pop(ctx, 0)),
          ]),
          const SizedBox(height: SirajSpace.m),
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(5)],
            decoration: InputDecoration(labelText: l.customTarget),
          ),
        ]),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, int.tryParse(controller.text)), child: Text(l.save)),
        ],
      ),
    );
    if (v != null) await ref.read(tasbihProvider.notifier).setTarget(v);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.siraj;
    final l = context.l10n;
    final textTheme = Theme.of(context).textTheme;
    final s = ref.watch(tasbihProvider);
    final d = dhikrById(s.dhikrId);
    final today = ref.watch(todayProvider);
    final todayCount = s.daily[dayKey(today)] ?? 0;
    final lang = context.langCode;

    return SirajPage(
      title: l.tasbihTitle,
      showBack: true,
      actions: [
        IconButton(tooltip: l.reset, onPressed: () => _confirmReset(context, ref), icon: const Icon(Icons.restart_alt)),
      ],
      children: [
        SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: dhikrList.length,
            separatorBuilder: (_, _) => const SizedBox(width: SirajSpace.s),
            itemBuilder: (context, i) {
              final x = dhikrList[i];
              return ChoiceChip(
                label: Text(x.transliteration),
                selected: x.id == s.dhikrId,
                onSelected: (_) => ref.read(tasbihProvider.notifier).selectDhikr(x),
              );
            },
          ),
        ),
        const SizedBox(height: SirajSpace.l),
        Text(d.arabic, textAlign: TextAlign.center, textDirection: TextDirection.rtl, style: arabicTextStyle(t, 34)),
        Text(d.transliteration, textAlign: TextAlign.center, style: textTheme.titleMedium?.copyWith(color: t.primary)),
        Text(dhikrMeaning(context, d.id), textAlign: TextAlign.center, style: textTheme.bodyMedium),
        const SizedBox(height: SirajSpace.xl),
        Center(
          child: Semantics(
            button: true,
            label: l.tasbihTapLabel(s.count),
            child: GestureDetector(
              onTap: () => _tap(context, ref),
              child: _CounterRing(count: s.count, target: s.target),
            ),
          ),
        ),
        const SizedBox(height: SirajSpace.m),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          TextButton.icon(
            onPressed: () => _pickTarget(context, ref),
            icon: const Icon(Icons.flag_outlined),
            label: Text(s.target > 0 ? l.targetValue(s.target) : l.noTarget),
          ),
          const SizedBox(width: SirajSpace.s),
          FilterChip(
            avatar: const Icon(Icons.vibration, size: 18),
            label: Text(l.vibration),
            selected: s.vibration,
            onSelected: (v) => ref.read(tasbihProvider.notifier).setVibration(v),
          ),
        ]),
        const SizedBox(height: SirajSpace.xl),
        Row(children: [
          Expanded(child: _Stat(label: l.today, value: '$todayCount')),
          const SizedBox(width: SirajSpace.m),
          Expanded(child: _Stat(label: l.last7Days, value: '${_sumLastDays(s.daily, today, 7)}')),
        ]),
        const SizedBox(height: SirajSpace.xl),
        SectionHeader(l.sessionHistory, icon: Icons.history,
            trailing: s.history.isEmpty
                ? null
                : TextButton(onPressed: () => ref.read(tasbihProvider.notifier).clearHistory(), child: Text(l.clear))),
        const SizedBox(height: SirajSpace.s),
        if (s.history.isEmpty)
          Text(l.noSessions, style: textTheme.bodySmall)
        else
          SirajCard(
            padding: EdgeInsets.zero,
            child: Column(children: [
              for (final h in s.history.take(15))
                ListTile(
                  dense: true,
                  title: Text(dhikrById(h.dhikrId).transliteration),
                  subtitle: Text(DateFormat.yMMMd(lang).add_Hm().format(h.endedAt)),
                  trailing: Text(h.target > 0 ? '${h.count} / ${h.target}' : '${h.count}', style: textTheme.titleSmall),
                ),
            ]),
          ),
        const SizedBox(height: SirajSpace.l),
        Text(l.tasbihSourceNote, style: textTheme.bodySmall),
      ],
    );
  }

  static int _sumLastDays(Map<String, int> daily, DateTime today, int n) {
    var sum = 0;
    for (var i = 0; i < n; i++) {
      sum += daily[dayKey(DateTime(today.year, today.month, today.day - i))] ?? 0;
    }
    return sum;
  }
}

class _CounterRing extends StatelessWidget {
  const _CounterRing({required this.count, required this.target});
  final int count;
  final int target;

  @override
  Widget build(BuildContext context) {
    final t = context.siraj;
    final progress = target > 0 ? (count / target).clamp(0.0, 1.0) : 0.0;
    return SizedBox(
      width: 230,
      height: 230,
      child: Stack(alignment: Alignment.center, children: [
        Container(
          width: 210,
          height: 210,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: t.heroBackground,
            border: Border.all(color: t.border),
            boxShadow: t.glass ? null : [BoxShadow(color: t.shadow, blurRadius: 24, offset: const Offset(0, 10))],
          ),
        ),
        SizedBox(
          width: 230,
          height: 230,
          child: CircularProgressIndicator(
            value: target > 0 ? progress : 0,
            strokeWidth: 8,
            color: t.accent,
            backgroundColor: t.progressTrack,
            strokeCap: StrokeCap.round,
          ),
        ),
        Column(mainAxisSize: MainAxisSize.min, children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 120),
            transitionBuilder: (c, a) => ScaleTransition(scale: Tween(begin: 0.85, end: 1.0).animate(a), child: c),
            child: Text('$count', key: ValueKey(count), style: Theme.of(context).textTheme.displayLarge?.copyWith(color: t.heroForeground)),
          ),
          if (target > 0)
            Text('/ $target', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: t.heroMuted)),
          const SizedBox(height: 4),
          Icon(Icons.touch_app_outlined, color: t.heroMuted, size: 20),
        ]),
      ]),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return SirajCard(
      child: Column(children: [
        Text(value, style: Theme.of(context).textTheme.headlineMedium),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ]),
    );
  }
}
