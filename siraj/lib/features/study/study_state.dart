import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/prefs.dart';
import '../hifz/hifz_state.dart';

String dayKey(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

DateTime dayOf(DateTime d) => DateTime(d.year, d.month, d.day);

/// Spaced-repetition deck (same schedule as Hifz) stored under one pref key.
/// key -> card.
abstract class SrsDeckController extends Notifier<Map<String, HifzCard>> {
  String get prefKey;

  @override
  Map<String, HifzCard> build() {
    final j = readJson(ref.watch(sharedPrefsProvider), prefKey);
    return {
      if (j != null)
        for (final e in j.entries) e.key: ?HifzCard.fromJson(e.value),
    };
  }

  Future<void> _save(Map<String, HifzCard> m) async {
    state = m;
    await writeJson(ref.read(sharedPrefsProvider), prefKey, {for (final e in m.entries) e.key: e.value.toJson()});
  }

  Future<void> toggle(String key, DateTime today) {
    if (state.containsKey(key)) return _save({...state}..remove(key));
    return _save({...state, key: HifzCard(due: dayOf(today))});
  }

  Future<void> add(String key, DateTime today) =>
      state.containsKey(key) ? Future.value() : _save({...state, key: HifzCard(due: dayOf(today))});

  Future<void> review(String key, Recall r, DateTime today) {
    final c = state[key];
    return c == null ? Future.value() : _save({...state, key: c.review(r, today)});
  }

  Future<void> remove(String key) => state.containsKey(key) ? _save({...state}..remove(key)) : Future.value();
}

/// Keys due on [today]: most overdue first, then the weakest (most lapses,
/// lowest ease).
List<String> dueKeys(Map<String, HifzCard> deck, DateTime today) {
  final day = dayOf(today);
  final due = [for (final e in deck.entries) if (!e.value.due.isAfter(day)) e];
  due.sort((a, b) {
    final c = a.value.due.compareTo(b.value.due);
    if (c != 0) return c;
    final l = b.value.lapses.compareTo(a.value.lapses);
    if (l != 0) return l;
    return a.value.ease.compareTo(b.value.ease);
  });
  return [for (final e in due) e.key];
}

/// A card counts as weak when it was forgotten at least twice or its ease
/// dropped clearly below the start value.
bool isWeak(HifzCard c) => c.lapses >= 2 || c.ease < 2.1;

class WordDeckController extends SrsDeckController {
  @override
  String get prefKey => PrefKeys.wordDeck;
}

/// Quranic words the user learns (key = lemma key, see [lemmaKey]).
final wordDeckProvider = NotifierProvider<WordDeckController, Map<String, HifzCard>>(WordDeckController.new);

/// Areas whose answers feed the adaptive plan.
enum StudyArea { hifz, duas, words, challenge, exam }

/// Per day and area: how many answers, how many of them wrong/forgotten.
/// Kept for 90 days, only on this device.
class StudyLog {
  const StudyLog(this.days);
  final Map<String, Map<StudyArea, (int, int)>> days;

  static StudyLog fromJson(Map<String, dynamic>? j) {
    final out = <String, Map<StudyArea, (int, int)>>{};
    for (final e in (j ?? const {}).entries) {
      final v = e.value;
      if (v is! Map) continue;
      final m = <StudyArea, (int, int)>{};
      for (final a in StudyArea.values) {
        final x = v[a.name];
        if (x is List && x.length == 2 && x[0] is int && x[1] is int) m[a] = (x[0] as int, x[1] as int);
      }
      if (m.isNotEmpty) out[e.key] = m;
    }
    return StudyLog(out);
  }

  Map<String, dynamic> toJson() => {
        for (final e in days.entries)
          e.key: {for (final a in e.value.entries) a.key.name: [a.value.$1, a.value.$2]},
      };

  /// (answers, wrong) over the last [n] days ending [today].
  (int, int) totals(DateTime today, {int n = 14, StudyArea? area}) {
    var total = 0, wrong = 0;
    for (var i = 0; i < n; i++) {
      final d = days[dayKey(DateTime(today.year, today.month, today.day - i))];
      if (d == null) continue;
      for (final e in d.entries) {
        if (area != null && e.key != area) continue;
        total += e.value.$1;
        wrong += e.value.$2;
      }
    }
    return (total, wrong);
  }

  /// Share of correct answers, or null with fewer than 10 answers.
  double? successRate(DateTime today, {int n = 14, StudyArea? area}) {
    final (t, w) = totals(today, n: n, area: area);
    return t < 10 ? null : (t - w) / t;
  }
}

class StudyLogController extends Notifier<StudyLog> {
  @override
  StudyLog build() => StudyLog.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.studyLog));

  Future<void> record(StudyArea area, {required bool wrong, required DateTime today}) async {
    final k = dayKey(today);
    final day = {...?state.days[k]};
    final (n, w) = day[area] ?? (0, 0);
    day[area] = (n + 1, w + (wrong ? 1 : 0));
    final cutoff = dayKey(DateTime(today.year, today.month, today.day - 90));
    final days = {
      for (final e in state.days.entries)
        if (e.key.compareTo(cutoff) > 0) e.key: e.value,
      k: day,
    };
    state = StudyLog(days);
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.studyLog, state.toJson());
  }
}

final studyLogProvider = NotifierProvider<StudyLogController, StudyLog>(StudyLogController.new);

/// How many new cards to introduce per day, adapted to recent results:
/// below 70 % correct → fewer, above 90 % → more. Without data: [base].
int adaptiveNewPerDay(double? successRate, {int base = 5}) {
  if (successRate == null) return base;
  if (successRate < 0.7) return (base / 2).ceil();
  if (successRate > 0.9) return base * 2;
  return base;
}
