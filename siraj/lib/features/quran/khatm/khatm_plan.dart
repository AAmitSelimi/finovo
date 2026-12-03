import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/storage/prefs.dart';
import '../domain/quran_models.dart';

String _day(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime _date(DateTime d) => DateTime(d.year, d.month, d.day);

/// Today's portion of a khatm plan: mushaf pages [fromPage]..[toPage].
class KhatmPortion {
  const KhatmPortion({required this.fromPage, required this.toPage, required this.done});
  final int fromPage;
  final int toPage;

  /// The last page read so far (may already exceed [toPage]).
  final int done;
  int get pages => toPage - fromPage + 1;
  bool get complete => done >= toPage;
}

/// A plan to read the whole Quran (pages 1–604, Madani mushaf) by [target].
/// Portions are computed from what is left and the days remaining, so the
/// plan re-plans itself after a missed day.
class KhatmPlan {
  const KhatmPlan({required this.start, required this.target, this.progress = const {}});

  final DateTime start;
  final DateTime target;

  /// day key -> last page read on (or by) that day.
  final Map<String, int> progress;

  static const totalPages = QuranMeta.totalPages;

  int get pagesDone => progress.values.fold(0, (a, b) => b > a ? b : a);
  bool get finished => pagesDone >= totalPages;

  /// Last page read before [today] began.
  int doneBefore(DateTime today) {
    final k = _day(today);
    var m = 0;
    for (final e in progress.entries) {
      if (e.key.compareTo(k) < 0 && e.value > m) m = e.value;
    }
    return m;
  }

  /// Days left including [today] (at least 1, also after the target date).
  int daysLeft(DateTime today) {
    final d = _date(target).difference(_date(today)).inDays + 1;
    return d < 1 ? 1 : d;
  }

  bool overdue(DateTime today) => !finished && _date(today).isAfter(_date(target));

  KhatmPortion today(DateTime today) {
    final before = doneBefore(today);
    final remaining = totalPages - before;
    final per = remaining <= 0 ? 0 : (remaining + daysLeft(today) - 1) ~/ daysLeft(today);
    final from = (before + 1).clamp(1, totalPages);
    final to = (before + per).clamp(from, totalPages);
    return KhatmPortion(fromPage: from, toPage: to, done: pagesDone);
  }

  KhatmPlan withProgress(DateTime day, int page) {
    final p = page.clamp(0, totalPages);
    return KhatmPlan(start: start, target: target, progress: {...progress, _day(day): p});
  }

  Map<String, dynamic> toJson() => {'start': _day(start), 'target': _day(target), 'progress': progress};

  static KhatmPlan? fromJson(Map<String, dynamic>? j) {
    if (j == null) return null;
    final s = DateTime.tryParse('${j['start']}'), t = DateTime.tryParse('${j['target']}');
    if (s == null || t == null) return null;
    final raw = j['progress'];
    return KhatmPlan(start: s, target: t, progress: {
      if (raw is Map)
        for (final e in raw.entries)
          if (e.value is num) '${e.key}': (e.value as num).toInt().clamp(0, totalPages),
    });
  }
}

class KhatmController extends Notifier<KhatmPlan?> {
  @override
  KhatmPlan? build() => KhatmPlan.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.khatm));

  Future<void> _save(KhatmPlan? p) async {
    state = p;
    final prefs = ref.read(sharedPrefsProvider);
    if (p == null) {
      await prefs.remove(PrefKeys.khatm);
    } else {
      await writeJson(prefs, PrefKeys.khatm, p.toJson());
    }
  }

  /// Starts a plan; [alreadyRead] pages (e.g. when continuing a khatm) count as done before today.
  Future<void> start(DateTime today, DateTime target, {int alreadyRead = 0}) {
    final t = _date(today);
    return _save(KhatmPlan(
      start: t,
      target: _date(target).isBefore(t) ? t : _date(target),
      progress: alreadyRead > 0 ? {_day(t.subtract(const Duration(days: 1))): alreadyRead.clamp(0, KhatmPlan.totalPages)} : const {},
    ));
  }

  /// Records that the user has read up to [page] today. Never goes backwards.
  Future<void> readUpTo(DateTime today, int page) {
    final p = state;
    if (p == null || page <= p.pagesDone) return Future.value();
    return _save(p.withProgress(today, page));
  }

  /// Undoes today's entry.
  Future<void> undoToday(DateTime today) {
    final p = state;
    if (p == null) return Future.value();
    return _save(KhatmPlan(start: p.start, target: p.target, progress: {...p.progress}..remove(_day(today))));
  }

  Future<void> stop() => _save(null);
}

final khatmProvider = NotifierProvider<KhatmController, KhatmPlan?>(KhatmController.new);
