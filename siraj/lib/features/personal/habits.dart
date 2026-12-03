import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' hide TextDirection;
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../../core/widgets/text_input_dialog.dart';
import 'personal_records.dart';

String _day(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class Habit {
  const Habit(this.id, this.name);
  final String id;
  final String name;
}

/// Private habits: which habits were done on which day. No streaks, no
/// ranking – only "on how many of the last N days".
class HabitsState {
  const HabitsState({this.habits = const [], this.log = const {}});
  final List<Habit> habits;

  /// day key -> ids done that day
  final Map<String, Set<String>> log;

  bool done(String id, DateTime day) => log[_day(day)]?.contains(id) ?? false;

  /// Days among the last [n] (ending [today]) on which [id] was done.
  int daysDone(String id, DateTime today, int n) {
    var c = 0;
    for (var i = 0; i < n; i++) {
      if (done(id, DateTime(today.year, today.month, today.day - i))) c++;
    }
    return c;
  }

  Map<String, dynamic> toJson() => {
        'habits': [for (final h in habits) {'id': h.id, 'n': h.name}],
        'log': {for (final e in log.entries) if (e.value.isNotEmpty) e.key: e.value.toList()..sort()},
      };

  static HabitsState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const HabitsState();
    final habits = [
      for (final h in (j['habits'] as List? ?? const []))
        if (h is Map && h['id'] is String && h['n'] is String && (h['n'] as String).trim().isNotEmpty) Habit(h['id'] as String, h['n'] as String),
    ];
    final ids = {for (final h in habits) h.id};
    final raw = j['log'];
    return HabitsState(habits: habits, log: {
      if (raw is Map)
        for (final e in raw.entries)
          if (e.value is List) '${e.key}': {for (final id in e.value as List) if (ids.contains(id)) id as String},
    });
  }
}

class HabitsController extends Notifier<HabitsState> {
  @override
  HabitsState build() => HabitsState.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.habits));

  Future<void> _save(HabitsState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.habits, s.toJson());
  }

  Future<void> add(String name, DateTime now) {
    final n = name.trim();
    if (n.isEmpty) return Future.value();
    return _save(HabitsState(habits: [...state.habits, Habit(newRecordId(now), n)], log: state.log));
  }

  /// Removes a habit together with its history.
  Future<void> remove(String id) => _save(HabitsState(
        habits: state.habits.where((h) => h.id != id).toList(),
        log: {for (final e in state.log.entries) e.key: {...e.value}..remove(id)},
      ));

  Future<void> toggle(String id, DateTime day) {
    final k = _day(day);
    final set = {...?state.log[k]};
    set.contains(id) ? set.remove(id) : set.add(id);
    return _save(HabitsState(habits: state.habits, log: {...state.log, k: set}));
  }
}

final habitsProvider = NotifierProvider<HabitsController, HabitsState>(HabitsController.new);

class HabitsScreen extends ConsumerWidget {
  const HabitsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final s = ref.watch(habitsProvider);
    final today = ref.watch(todayProvider);
    final ctl = ref.read(habitsProvider.notifier);
    final days = [for (var i = 6; i >= 0; i--) DateTime(today.year, today.month, today.day - i)];
    final wd = DateFormat.E(context.langCode);

    Future<void> add([String? suggestion]) async {
      final name = suggestion ??
          await showTextInputDialog<String>(
            context,
            title: l.habitAdd,
            label: l.habitName,
            keyboardType: TextInputType.text,
            parse: (v) => v.trim().isEmpty ? null : v.trim(),
          );
      if (name != null) await ctl.add(name, ref.read(clockProvider)());
    }

    final suggestions = [l.habitSugQuran, l.habitSugMorning, l.habitSugEvening, l.habitSugSadaqah]
        .where((x) => !s.habits.any((h) => h.name == x))
        .toList();

    return SirajPage(
      title: l.habitsTitle,
      showBack: true,
      children: [
        Row(children: [
          Icon(Icons.lock_outline, size: 18, color: t.textSecondary),
          const SizedBox(width: SirajSpace.s),
          Expanded(child: Text(l.habitsDesc, style: tt.bodySmall?.copyWith(color: t.textSecondary))),
        ]),
        const SizedBox(height: SirajSpace.m),
        for (final h in s.habits)
          Padding(
            padding: const EdgeInsets.only(bottom: SirajSpace.s),
            child: SirajCard(
              padding: const EdgeInsets.fromLTRB(SirajSpace.m, SirajSpace.s, SirajSpace.s, SirajSpace.m),
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                Row(children: [
                  Expanded(child: Text(h.name, style: tt.titleMedium)),
                  IconButton(
                    tooltip: l.delete,
                    icon: const Icon(Icons.delete_outline, size: 20),
                    onPressed: () async {
                      final ok = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          title: Text(l.habitDeleteConfirm(h.name)),
                          actions: [
                            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
                            FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.delete)),
                          ],
                        ),
                      );
                      if (ok == true) await ctl.remove(h.id);
                    },
                  ),
                ]),
                Row(children: [
                  for (final d in days)
                    Expanded(
                      child: Column(children: [
                        Text(wd.format(d), style: tt.labelSmall, maxLines: 1, overflow: TextOverflow.clip),
                        Checkbox(
                          value: s.done(h.id, d),
                          onChanged: (_) => ctl.toggle(h.id, d),
                          semanticLabel: '${h.name} ${DateFormat.MMMMEEEEd(context.langCode).format(d)}',
                        ),
                      ]),
                    ),
                ]),
                Text(
                  l.habitSummary(s.daysDone(h.id, today, 7), s.daysDone(h.id, today, 30)),
                  style: tt.bodySmall?.copyWith(color: t.textSecondary),
                ),
              ]),
            ),
          ),
        if (s.habits.isEmpty) SirajCard(child: InfoState(icon: Icons.checklist, title: l.habitsEmpty)),
        const SizedBox(height: SirajSpace.m),
        FilledButton.icon(onPressed: add, icon: const Icon(Icons.add), label: Text(l.habitAdd)),
        if (suggestions.isNotEmpty) ...[
          const SizedBox(height: SirajSpace.s),
          Wrap(spacing: 6, runSpacing: 4, children: [
            for (final x in suggestions) ActionChip(avatar: const Icon(Icons.add, size: 16), label: Text(x), onPressed: () => add(x)),
          ]),
        ],
        const SizedBox(height: SirajSpace.m),
        Text(l.habitsNote, style: tt.labelSmall?.copyWith(color: t.textSecondary)),
      ],
    );
  }
}
