import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/clock.dart';
import '../../core/design/siraj_tokens.dart';
import '../../core/l10n/locale_controller.dart';
import '../../core/storage/prefs.dart';
import '../../core/widgets/components.dart';
import '../calendar/hijri.dart';
import '../personal/personal_records.dart';
import '../ramadan/ramadan_logic.dart';
import '../study/study_state.dart';
import '../study/study_widgets.dart';
import 'pro_screen.dart';

/// Ramadan-Zeitkapsel: a letter to oneself that stays closed until the next
/// Ramadan begins. The date is calculated (Umm al-Qura + the user's Hijri
/// offset). The letter is stored only on this device; it is hidden, not
/// encrypted, and it is part of the data export.
class Capsule {
  const Capsule({required this.id, required this.written, required this.opens, required this.text});
  final String id;
  final DateTime written, opens;
  final String text;

  bool isOpen(DateTime today) => !dayOf(today).isBefore(opens);

  Map<String, dynamic> toJson() => {'id': id, 'w': dayKey(written), 'o': dayKey(opens), 't': text};

  static Capsule? fromJson(Object? j) {
    if (j is! Map || j['id'] is! String || j['t'] is! String) return null;
    final w = DateTime.tryParse('${j['w']}'), o = DateTime.tryParse('${j['o']}');
    if (w == null || o == null || (j['t'] as String).trim().isEmpty) return null;
    return Capsule(id: j['id'] as String, written: w, opens: o, text: j['t'] as String);
  }
}

/// First day of the next Ramadan that starts after [today] (if [today] is in
/// Ramadan, the one of the following year).
DateTime capsuleOpeningDate(DateTime today, {int offsetDays = 0}) {
  final r = ramadanFor(today, offsetDays: offsetDays);
  if (r.days.isEmpty) return DateTime(today.year + 1, today.month, today.day);
  if (r.indexOf(today) == null) return r.start;
  final next = ramadanFor(r.eidAlFitr, offsetDays: offsetDays);
  return next.days.isEmpty ? DateTime(today.year + 1, today.month, today.day) : next.start;
}

const maxCapsuleLength = 4000;

class CapsuleController extends Notifier<List<Capsule>> {
  @override
  List<Capsule> build() {
    final j = readJson(ref.watch(sharedPrefsProvider), PrefKeys.proTimeCapsule);
    return [for (final e in (j?['c'] as List? ?? const [])) Capsule.fromJson(e)].whereType<Capsule>().toList()
      ..sort((a, b) => b.written.compareTo(a.written));
  }

  Future<void> _save(List<Capsule> l) async {
    state = l;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.proTimeCapsule, {'c': [for (final c in l) c.toJson()]});
  }

  /// Seals a new letter. It can not be changed afterwards, only deleted.
  Future<Capsule?> seal(String text) async {
    final t = text.trim();
    if (t.isEmpty) return null;
    final now = ref.read(clockProvider)();
    final today = dayOf(now);
    final c = Capsule(
      id: newRecordId(now),
      written: today,
      opens: capsuleOpeningDate(today, offsetDays: ref.read(hijriOffsetProvider)),
      text: t.length > maxCapsuleLength ? t.substring(0, maxCapsuleLength) : t,
    );
    await _save([c, ...state]);
    return c;
  }

  Future<void> remove(String id) => _save(state.where((c) => c.id != id).toList());
}

final capsuleProvider = NotifierProvider<CapsuleController, List<Capsule>>(CapsuleController.new);

class TimeCapsuleScreen extends ConsumerStatefulWidget {
  const TimeCapsuleScreen({super.key});

  @override
  ConsumerState<TimeCapsuleScreen> createState() => _TimeCapsuleScreenState();
}

class _TimeCapsuleScreenState extends ConsumerState<TimeCapsuleScreen> {
  final _c = TextEditingController();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _seal(String date) async {
    final l = context.l10n;
    if (_c.text.trim().isEmpty) return;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.capsuleSealTitle),
        content: Text(l.capsuleSealConfirm(date)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.capsuleSeal)),
        ],
      ),
    );
    if (ok != true) return;
    await ref.read(capsuleProvider.notifier).seal(_c.text);
    _c.clear();
  }

  Future<void> _delete(Capsule c) async {
    final l = context.l10n;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        content: Text(l.capsuleDeleteConfirm),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.delete)),
        ],
      ),
    );
    if (ok == true) await ref.read(capsuleProvider.notifier).remove(c.id);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l10n;
    final tt = Theme.of(context).textTheme;
    final today = ref.watch(todayProvider);
    final list = ref.watch(capsuleProvider);
    final fmt = DateFormat.yMMMMd(context.langCode);
    final opens = capsuleOpeningDate(today, offsetDays: ref.watch(hijriOffsetProvider));
    final body = <Widget>[
      Text(l.capsuleDesc, style: tt.bodyMedium),
      const SizedBox(height: SirajSpace.m),
      SirajCard(
        child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
          TextField(controller: _c, maxLines: 6, maxLength: maxCapsuleLength, decoration: InputDecoration(labelText: l.capsuleWrite)),
          Text(l.capsuleOpensOn(fmt.format(opens)), style: tt.bodySmall),
          const SizedBox(height: SirajSpace.s),
          FilledButton.icon(onPressed: () => _seal(fmt.format(opens)), icon: const Icon(Icons.lock_outline), label: Text(l.capsuleSeal)),
        ]),
      ),
      const SizedBox(height: SirajSpace.m),
      for (final c in list) ...[
        SirajCard(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(children: [
              Icon(c.isOpen(today) ? Icons.mark_email_read_outlined : Icons.lock_clock_outlined),
              const SizedBox(width: SirajSpace.s),
              Expanded(child: Text(l.capsuleWrittenOn(fmt.format(c.written)), style: tt.labelLarge)),
              IconButton(tooltip: l.delete, icon: const Icon(Icons.delete_outline), onPressed: () => _delete(c)),
            ]),
            const SizedBox(height: 4),
            if (c.isOpen(today)) SelectableText(c.text, style: tt.bodyLarge) else Text(l.capsuleSealed(fmt.format(c.opens)), style: tt.bodyMedium),
          ]),
        ),
        const SizedBox(height: SirajSpace.s),
      ],
      SourceNote(l.capsuleNote, icon: Icons.lock_outline),
    ];
    return SirajPage(title: l.capsuleTitle, showBack: true, children: [
      ProGate(body: l.capsuleDesc, child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: body)),
    ]);
  }
}
