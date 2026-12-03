import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/prefs.dart';
import '../quran/domain/quran_models.dart';
import '../study/study_state.dart';

/// A memorisation range inside one surah.
class HifzRange {
  const HifzRange(this.surah, this.from, this.to);
  final int surah;
  final int from;
  final int to;

  bool contains(AyahRef r) => r.surah == surah && r.ayah >= from && r.ayah <= to;
  Iterable<AyahRef> get ayahs sync* {
    for (var a = from; a <= to; a++) {
      yield AyahRef(surah, a);
    }
  }

  String get key => '$surah:$from-$to';

  static HifzRange? parse(String s) {
    final m = RegExp(r'^(\d+):(\d+)-(\d+)$').firstMatch(s);
    if (m == null) return null;
    final r = HifzRange(int.parse(m[1]!), int.parse(m[2]!), int.parse(m[3]!));
    return r.from >= 1 && r.to >= r.from ? r : null;
  }

  @override
  bool operator ==(Object other) => other is HifzRange && other.key == key;
  @override
  int get hashCode => key.hashCode;
}

/// How well an ayah was recalled during revision.
enum Recall { again, hard, good, easy }

/// Spaced-repetition state of one memorised ayah (SM-2 style).
class HifzCard {
  const HifzCard({required this.due, this.interval = 0, this.ease = 2.5, this.reps = 0, this.lapses = 0});

  /// Day (midnight) on which the ayah is due again.
  final DateTime due;

  /// Days until the next revision after the last successful one.
  final int interval;
  final double ease;
  final int reps;
  final int lapses;

  /// "Strong" once the ayah survived three weeks between revisions.
  bool get strong => interval >= 21;

  HifzCard review(Recall r, DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    switch (r) {
      case Recall.again:
        return HifzCard(due: day, interval: 0, ease: (ease - 0.2).clamp(1.3, 3.0), reps: 0, lapses: lapses + 1);
      case Recall.hard:
        final i = (interval * 1.2).round().clamp(1, 3650);
        return HifzCard(due: day.add(Duration(days: i)), interval: i, ease: (ease - 0.15).clamp(1.3, 3.0), reps: reps + 1, lapses: lapses);
      case Recall.good:
      case Recall.easy:
        var i = reps == 0 ? 1 : (reps == 1 ? 3 : (interval * ease).round());
        if (r == Recall.easy) i = (i * 1.3).round() + 1;
        i = i.clamp(1, 3650);
        final e = r == Recall.easy ? (ease + 0.15).clamp(1.3, 3.0) : ease;
        return HifzCard(due: day.add(Duration(days: i)), interval: i, ease: e, reps: reps + 1, lapses: lapses);
    }
  }

  Map<String, dynamic> toJson() => {'d': _day(due), 'i': interval, 'e': ease, 'r': reps, 'l': lapses};

  static HifzCard? fromJson(Object? j) {
    if (j is! Map) return null;
    final due = DateTime.tryParse('${j['d']}');
    if (due == null) return null;
    return HifzCard(
      due: due,
      interval: (j['i'] as num?)?.toInt() ?? 0,
      ease: ((j['e'] as num?)?.toDouble() ?? 2.5).clamp(1.3, 3.0),
      reps: (j['r'] as num?)?.toInt() ?? 0,
      lapses: (j['l'] as num?)?.toInt() ?? 0,
    );
  }
}

String _day(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

class HifzState {
  const HifzState({this.ranges = const [], this.cards = const {}});
  final List<HifzRange> ranges;

  /// ayah key -> card
  final Map<String, HifzCard> cards;

  /// Ayahs due on [today], in mushaf order (new ayahs included).
  List<AyahRef> due(DateTime today) {
    final day = DateTime(today.year, today.month, today.day);
    final out = [
      for (final e in cards.entries)
        if (!e.value.due.isAfter(day)) AyahRef.parse(e.key)!,
    ]..sort();
    return out;
  }

  int strongCount(HifzRange r) => r.ayahs.where((a) => cards[a.key]?.strong ?? false).length;

  Map<String, dynamic> toJson() => {
        'ranges': [for (final r in ranges) r.key],
        'cards': {for (final e in cards.entries) e.key: e.value.toJson()},
      };

  static HifzState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const HifzState();
    final ranges = [for (final r in (j['ranges'] as List? ?? const [])) HifzRange.parse('$r')].whereType<HifzRange>().toList();
    final cards = <String, HifzCard>{};
    final raw = j['cards'];
    if (raw is Map) {
      for (final e in raw.entries) {
        final c = HifzCard.fromJson(e.value);
        if (c != null && AyahRef.parse('${e.key}') != null) cards['${e.key}'] = c;
      }
    }
    return HifzState(ranges: ranges, cards: cards);
  }
}

class HifzController extends Notifier<HifzState> {
  @override
  HifzState build() => HifzState.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.hifz));

  Future<void> _save(HifzState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.hifz, s.toJson());
  }

  /// Adds a range; its ayahs become due today (cards that already exist keep their schedule).
  Future<void> addRange(HifzRange r, DateTime today) {
    if (state.ranges.contains(r)) return Future.value();
    final day = DateTime(today.year, today.month, today.day);
    final cards = {...state.cards};
    for (final a in r.ayahs) {
      cards.putIfAbsent(a.key, () => HifzCard(due: day));
    }
    return _save(HifzState(ranges: [...state.ranges, r], cards: cards));
  }

  /// Removes a range and the cards no other range covers.
  Future<void> removeRange(HifzRange r) {
    final ranges = [...state.ranges]..remove(r);
    final cards = {
      for (final e in state.cards.entries)
        if (ranges.any((x) => x.contains(AyahRef.parse(e.key)!))) e.key: e.value,
    };
    return _save(HifzState(ranges: ranges, cards: cards));
  }

  Future<void> review(AyahRef a, Recall r, DateTime today) async {
    final c = state.cards[a.key];
    if (c == null) return;
    await _save(HifzState(ranges: state.ranges, cards: {...state.cards, a.key: c.review(r, today)}));
    await ref.read(studyLogProvider.notifier).record(StudyArea.hifz, wrong: r == Recall.again, today: today);
  }
}

final hifzProvider = NotifierProvider<HifzController, HifzState>(HifzController.new);

/// Words of a verse for the "hide every second word" exercise: every second
/// word is null (hidden); the visible words are the original, unchanged words.
List<String?> alternateWordMask(String verse) {
  final words = verse.split(' ').where((w) => w.isNotEmpty).toList();
  return [for (final (i, w) in words.indexed) i.isOdd ? null : w];
}

class HifzHideModeController extends Notifier<bool> {
  @override
  bool build() => ref.watch(sharedPrefsProvider).getBool(PrefKeys.hifzHideMode) ?? false;

  Future<void> set(bool v) async {
    state = v;
    await ref.read(sharedPrefsProvider).setBool(PrefKeys.hifzHideMode, v);
  }
}

final hifzHideModeProvider = NotifierProvider<HifzHideModeController, bool>(HifzHideModeController.new);

/// Traditional revision groups: sabaq – new lesson (never recalled
/// successfully yet), sabqi – recent memorisation, manzil – established
/// memorisation (survived three weeks).
enum HifzGroup { sabaq, sabqi, manzil }

HifzGroup hifzGroupOf(HifzCard c) => c.reps == 0 ? HifzGroup.sabaq : (c.strong ? HifzGroup.manzil : HifzGroup.sabqi);

extension HifzStateGroups on HifzState {
  /// Due ayahs of one group (or all when [group] is null), in mushaf order.
  List<AyahRef> dueIn(DateTime today, HifzGroup? group) =>
      [for (final a in due(today)) if (group == null || hifzGroupOf(cards[a.key]!) == group) a];

  /// All memorised ayahs per group.
  Map<HifzGroup, int> groupCounts() {
    final out = {for (final g in HifzGroup.values) g: 0};
    for (final c in cards.values) {
      out[hifzGroupOf(c)] = out[hifzGroupOf(c)]! + 1;
    }
    return out;
  }
}
