import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/storage/prefs.dart';
import 'ramadan_logic.dart';

/// Private, local Ramadan records (synced to `ramadan_records` once the
/// backend is connected). Never shown publicly.
class RamadanState {
  const RamadanState({this.days = const {}, this.qadaDone = const [], this.juzDone = const {}, this.goals = const [], this.goalsDone = const {}});

  /// 'YYYY-MM-DD' -> status
  final Map<String, FastStatus> days;

  /// Dates on which a missed fast was made up.
  final List<String> qadaDone;

  /// Quran plan: completed juz (1..30) for the current Ramadan.
  final Set<int> juzDone;

  /// User-defined daily goals.
  final List<String> goals;

  /// 'YYYY-MM-DD' -> indices of goals completed that day
  final Map<String, Set<int>> goalsDone;

  int get missedCount => days.values.where((s) => s == FastStatus.missed || s == FastStatus.excused).length;
  int get fastedCount => days.values.where((s) => s == FastStatus.fasted).length;
  int get qadaOutstanding => (missedCount - qadaDone.length).clamp(0, 1 << 30);

  RamadanState copyWith({Map<String, FastStatus>? days, List<String>? qadaDone, Set<int>? juzDone, List<String>? goals, Map<String, Set<int>>? goalsDone}) =>
      RamadanState(
        days: days ?? this.days,
        qadaDone: qadaDone ?? this.qadaDone,
        juzDone: juzDone ?? this.juzDone,
        goals: goals ?? this.goals,
        goalsDone: goalsDone ?? this.goalsDone,
      );

  Map<String, dynamic> toJson() => {
        'days': {for (final e in days.entries) e.key: e.value.name},
        'qadaDone': qadaDone,
        'juzDone': juzDone.toList()..sort(),
        'goals': goals,
        'goalsDone': {for (final e in goalsDone.entries) e.key: e.value.toList()..sort()},
      };

  static RamadanState fromJson(Map<String, dynamic>? j) {
    if (j == null) return const RamadanState();
    final days = <String, FastStatus>{};
    if (j['days'] is Map) {
      for (final e in (j['days'] as Map).entries) {
        final s = FastStatus.values.asNameMap()['${e.value}'];
        if (s != null && dateKeyValid('${e.key}')) days['${e.key}'] = s;
      }
    }
    final gd = <String, Set<int>>{};
    if (j['goalsDone'] is Map) {
      for (final e in (j['goalsDone'] as Map).entries) {
        if (e.value is List) gd['${e.key}'] = {for (final i in e.value as List) if (i is int) i};
      }
    }
    return RamadanState(
      days: days,
      qadaDone: [for (final d in (j['qadaDone'] as List? ?? const [])) if (d is String && dateKeyValid(d)) d],
      juzDone: {for (final i in (j['juzDone'] as List? ?? const [])) if (i is int && i >= 1 && i <= 30) i},
      goals: [for (final g in (j['goals'] as List? ?? const [])) if (g is String && g.trim().isNotEmpty) g],
      goalsDone: gd,
    );
  }
}

String dateKey(DateTime d) => '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';
bool dateKeyValid(String s) => RegExp(r'^\d{4}-\d{2}-\d{2}$').hasMatch(s) && DateTime.tryParse(s) != null;

class RamadanController extends Notifier<RamadanState> {
  @override
  RamadanState build() => RamadanState.fromJson(readJson(ref.watch(sharedPrefsProvider), PrefKeys.ramadan));

  Future<void> _save(RamadanState s) async {
    state = s;
    await writeJson(ref.read(sharedPrefsProvider), PrefKeys.ramadan, s.toJson());
  }

  /// Sets the status for a day; passing the current status again clears it.
  Future<void> setDay(DateTime d, FastStatus s) {
    final days = {...state.days};
    final k = dateKey(d);
    if (days[k] == s) {
      days.remove(k);
    } else {
      days[k] = s;
    }
    return _save(state.copyWith(days: days));
  }

  Future<void> addQada(DateTime d) {
    if (state.qadaOutstanding == 0) return Future.value();
    return _save(state.copyWith(qadaDone: [...state.qadaDone, dateKey(d)]));
  }

  Future<void> removeLastQada() {
    if (state.qadaDone.isEmpty) return Future.value();
    return _save(state.copyWith(qadaDone: state.qadaDone.sublist(0, state.qadaDone.length - 1)));
  }

  Future<void> toggleJuz(int juz) {
    final s = {...state.juzDone};
    if (!s.remove(juz)) s.add(juz);
    return _save(state.copyWith(juzDone: s));
  }

  Future<void> addGoal(String g) {
    if (g.trim().isEmpty || state.goals.length >= 12) return Future.value();
    return _save(state.copyWith(goals: [...state.goals, g.trim()]));
  }

  Future<void> removeGoal(int i) {
    if (i < 0 || i >= state.goals.length) return Future.value();
    final goals = [...state.goals]..removeAt(i);
    // Re-index completion sets.
    final gd = <String, Set<int>>{
      for (final e in state.goalsDone.entries) e.key: {for (final x in e.value) if (x != i) (x > i ? x - 1 : x)},
    };
    return _save(state.copyWith(goals: goals, goalsDone: gd));
  }

  Future<void> toggleGoal(DateTime d, int i) {
    final gd = {for (final e in state.goalsDone.entries) e.key: {...e.value}};
    final set = gd.putIfAbsent(dateKey(d), () => <int>{});
    if (!set.remove(i)) set.add(i);
    return _save(state.copyWith(goalsDone: gd));
  }
}

final ramadanProvider = NotifierProvider<RamadanController, RamadanState>(RamadanController.new);
