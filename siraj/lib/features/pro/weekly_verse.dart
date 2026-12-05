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
import '../quran/audio/quran_audio.dart';
import '../quran/data/quran_repository.dart';
import '../quran/domain/quran_models.dart';
import '../study/study_state.dart';
import '../study/study_widgets.dart';
import 'pro_screen.dart';

/// "Ein Vers – sieben Tage": one verse per week, one step per day. The
/// suggested verse comes from the same curated list as the verse of the day;
/// the user can choose another one. Reflection and intention are the user's
/// own words and stay on this device.

DateTime weekStart(DateTime d) => DateTime(d.year, d.month, d.day - (d.weekday - 1));

int _daysBetween(DateTime a, DateTime b) => DateTime.utc(b.year, b.month, b.day).difference(DateTime.utc(a.year, a.month, a.day)).inDays;

/// Suggested verse for the week starting on [monday].
AyahRef weeklySuggestion(DateTime monday) {
  final weeks = DateTime.utc(monday.year, monday.month, monday.day).millisecondsSinceEpoch ~/ (7 * 86400000);
  return ayahOfTheDayRefs[weeks % ayahOfTheDayRefs.length];
}

const weeklySteps = 7;

class WeeklyVerse {
  const WeeklyVerse({required this.week, required this.ayah, this.done = const {}, this.reflection = '', this.intention = ''});
  final DateTime week;
  final AyahRef ayah;

  /// Finished steps (0-based).
  final Set<int> done;
  final String reflection, intention;

  /// Steps open today: one more each day of the week.
  int openSteps(DateTime today) => (_daysBetween(week, today) + 1).clamp(1, weeklySteps);

  WeeklyVerse copyWith({AyahRef? ayah, Set<int>? done, String? reflection, String? intention}) => WeeklyVerse(
        week: week,
        ayah: ayah ?? this.ayah,
        done: done ?? this.done,
        reflection: reflection ?? this.reflection,
        intention: intention ?? this.intention,
      );

  Map<String, dynamic> toJson() => {'w': dayKey(week), 'a': ayah.key, 'd': done.toList()..sort(), 'r': reflection, 'i': intention};

  static WeeklyVerse? fromJson(Map<String, dynamic>? j) {
    final w = j == null ? null : DateTime.tryParse('${j['w']}');
    final a = j == null ? null : AyahRef.parse('${j['a']}');
    if (w == null || a == null) return null;
    return WeeklyVerse(
      week: w,
      ayah: a,
      done: {for (final x in (j!['d'] as List? ?? const [])) if (x is int && x >= 0 && x < weeklySteps) x},
      reflection: j['r'] is String ? j['r'] as String : '',
      intention: j['i'] is String ? j['i'] as String : '',
    );
  }
}

class WeeklyVerseController extends Notifier<WeeklyVerse> {
  @override
  WeeklyVerse build() {
    final monday = weekStart(ref.watch(todayProvider));
    final saved = WeeklyVerse.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.proWeeklyVerse));
    if (saved != null && saved.week == monday) return saved;
    return WeeklyVerse(week: monday, ayah: weeklySuggestion(monday));
  }

  Future<void> _save(WeeklyVerse v) async {
    state = v;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.proWeeklyVerse, v.toJson());
  }

  /// Choosing another verse starts the week's steps again.
  Future<void> setAyah(AyahRef a) => _save(WeeklyVerse(week: state.week, ayah: a));
  Future<void> toggleStep(int i) => _save(state.copyWith(done: state.done.contains(i) ? ({...state.done}..remove(i)) : {...state.done, i}));
  Future<void> setReflection(String t) => _save(state.copyWith(reflection: t.trim()));
  Future<void> setIntention(String t) => _save(state.copyWith(intention: t.trim()));
}

final weeklyVerseProvider = NotifierProvider<WeeklyVerseController, WeeklyVerse>(WeeklyVerseController.new);

class WeeklyVerseScreen extends ConsumerWidget {
  const WeeklyVerseScreen({super.key});

  Future<void> _choose(BuildContext context, WidgetRef ref, QuranMeta meta) async {
    final l = context.l10n;
    final c = TextEditingController();
    String? err;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setD) => AlertDialog(
          title: Text(l.weeklyChoose),
          content: TextField(
            controller: c,
            decoration: InputDecoration(labelText: l.weeklyRefLabel, hintText: '2:255', errorText: err),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
            FilledButton(
              onPressed: () {
                final a = AyahRef.parse(c.text.trim());
                if (a == null || !meta.isValid(a)) {
                  setD(() => err = l.weeklyRefInvalid);
                  return;
                }
                ref.read(weeklyVerseProvider.notifier).setAyah(a);
                Navigator.pop(ctx);
              },
              child: Text(l.save),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l10n;
    final t = context.siraj;
    final tt = Theme.of(context).textTheme;
    final meta = ref.watch(quranMetaProvider).value;
    final v = ref.watch(weeklyVerseProvider);
    final today = ref.watch(todayProvider);
    final hifz = ref.watch(hifzProvider);
    final open = v.openSteps(today);
    final a = v.ayah;
    final inHifz = hifz.ranges.any((r) => r.contains(a));

    final titles = [l.weeklyStep1, l.weeklyStep2, l.weeklyStep3, l.weeklyStep4, l.weeklyStep5, l.weeklyStep6, l.weeklyStep7];
    final hints = [l.weeklyHint1, l.weeklyHint2, l.weeklyHint3, l.weeklyHint4, l.weeklyHint5, l.weeklyHint6, l.weeklyHint7];

    Widget action(int i) => switch (i) {
          0 => OutlinedButton.icon(
              onPressed: () => ref.read(quranAudioProvider.notifier).play(a.surah, fromAyah: a.ayah, toAyah: a.ayah, repeat: 3),
              icon: const Icon(Icons.play_arrow),
              label: Text(l.weeklyListen),
            ),
          1 => OutlinedButton(onPressed: () => context.push(Routes.ayahWords(a.surah, a.ayah)), child: Text(l.weeklyOpenWords)),
          2 => OutlinedButton(onPressed: () => context.push(Routes.tafsir(a.surah, a.ayah)), child: Text(l.weeklyOpenTafsir)),
          3 => inHifz
              ? Text(l.weeklyInHifz, style: tt.bodySmall?.copyWith(color: t.primary))
              : OutlinedButton(
                  onPressed: () => ref.read(hifzProvider.notifier).addRange(HifzRange(a.surah, a.ayah, a.ayah), today),
                  child: Text(l.weeklyAddHifz),
                ),
          4 => _NoteField(key: ValueKey('r${dayKey(v.week)}${a.key}'), initial: v.reflection, label: l.weeklyReflection, onSave: ref.read(weeklyVerseProvider.notifier).setReflection),
          5 => _NoteField(key: ValueKey('i${dayKey(v.week)}${a.key}'), initial: v.intention, label: l.weeklyIntention, onSave: ref.read(weeklyVerseProvider.notifier).setIntention),
          _ => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              if (v.reflection.isNotEmpty) Text('${l.weeklyReflection}: ${v.reflection}', style: tt.bodyMedium),
              if (v.intention.isNotEmpty) Text('${l.weeklyIntention}: ${v.intention}', style: tt.bodyMedium),
            ]),
        };

    final body = <Widget>[
      Text(l.weeklyDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
      if (meta == null)
        const LinearProgressIndicator()
      else ...[
        StudyVerseCard(ayah: a),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(onPressed: () => _choose(context, ref, meta), child: Text(l.weeklyChoose)),
        ),
        Text(l.stepsDone(v.done.length, weeklySteps), style: tt.labelMedium?.copyWith(color: t.textSecondary)),
        const SizedBox(height: SirajSpace.s),
        for (var i = 0; i < weeklySteps; i++) ...[
          SirajCard(
            child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
              Row(children: [
                Expanded(child: Text(l.weeklyDayTitle(i + 1, titles[i]), style: tt.titleSmall?.copyWith(color: i < open ? null : t.textSecondary))),
                if (i < open)
                  Checkbox(value: v.done.contains(i), onChanged: (_) => ref.read(weeklyVerseProvider.notifier).toggleStep(i))
                else
                  Icon(Icons.lock_clock_outlined, color: t.textSecondary),
              ]),
              if (i < open) ...[
                Text(hints[i], style: tt.bodySmall),
                const SizedBox(height: SirajSpace.s),
                action(i),
              ] else
                Text(l.weeklyOpensOnDay(i + 1), style: tt.bodySmall?.copyWith(color: t.textSecondary)),
            ]),
          ),
          const SizedBox(height: SirajSpace.s),
        ],
        SourceNote(l.notePrivateHint, icon: Icons.lock_outline),
      ],
    ];
    return SirajPage(title: l.weeklyTitle, showBack: true, children: [
      ProGate(body: l.weeklyDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}

class _NoteField extends StatefulWidget {
  const _NoteField({super.key, required this.initial, required this.label, required this.onSave});
  final String initial, label;
  final Future<void> Function(String) onSave;

  @override
  State<_NoteField> createState() => _NoteFieldState();
}

class _NoteFieldState extends State<_NoteField> {
  late final _c = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        TextField(controller: _c, maxLines: 3, maxLength: 500, decoration: InputDecoration(labelText: widget.label)),
        Align(
          alignment: AlignmentDirectional.centerEnd,
          child: TextButton(
            onPressed: () async {
              await widget.onSave(_c.text);
              if (context.mounted) FocusScope.of(context).unfocus();
            },
            child: Text(context.l10n.save),
          ),
        ),
      ]);
}
